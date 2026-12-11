# PJIT 68000 bus timing changes

This document records the bus-timing work on `timing/68000-variable`, with code excerpts so the implementation is visible here without opening each source file. The goal from the project discussion was to execute translated instructions as quickly as possible while making external bus cycles respond like a real 68000, including waiting for the bus and attached hardware to become ready.

The design keeps instruction execution fast and lets the hardware bus protocol determine external access timing. It does not attempt to reproduce every internal 68000 instruction microcycle. These changes are in the bootloader, GreenPAK/PRU setup, and build configuration surrounding PJIT.

## 1. Run translated code without estimated instruction pacing

The firmware build sets `PACE=0`; the PJIT pace governor is omitted. Bus waits remain hardware-driven, rather than adding an estimated delay to instruction execution.

```make
# mk/board.mk
FIRMWARE_CEXTRA = -DCLEAN -DPACE=0
FIRMWARE_ASX    = -Wa,--defsym,PJIT_PACE=1
```

`PACE=0` disables the firmware's estimated instruction pace governor. The payload still observes the physical bus handshake and GPMC/GreenPAK wait behavior for I/O and memory cycles. This is the fast-execution side of the timing goal; it does not mean bus cycles are allowed to ignore DTACK/WAIT.

## 2. Measure the host bus and fit GPMC cycles to four CLK7 clocks

At boot, the PRU measures Amiga CLK7 and `BusClockMHz()` supplies the measured rate. The GPMC is clocked from the ARM L3F clock; `GPMCUnits()` converts the measured bus rate into GPMC timing units. Each unit is four L3F clock cycles (20 ns at 200 MHz). The integer is rounded down with a safety margin and capped at the GPMC field width, so the configured cycle does not exceed the four-clock host window.

```c
/* bootloader/hal/gpmc.c */
int GPMCUnits(double bus_khz) {
    int u = (int)(200000.0 / (bus_khz * (1.0 + PLL_MARGIN_PPM * 1e-6)));
    return u > 31 ? 31 : u;
}
```

`InitGPMC()` places the address select, output enable, write enable, and data-valid point within that measured cycle. The proportions below preserve the intended edges as cycle lengths change:

```c
/* bootloader/hal/gpmc.c */
int cycle_time = GPMCUnits((double)bus_clock * 1000.0);
default_timing.CYCLETIME  = cycle_time;
default_timing.ACCESSTIME = (14 * cycle_time + 14) / 28;
default_timing.CSONTIME   = ( 2 * cycle_time + 14) / 28;
default_timing.CSOFFTIME  = (19 * cycle_time + 14) / 28;
default_timing.OEONTIME  = ( 0 * cycle_time + 14) / 28;
default_timing.OEOFFTIME = (17 * cycle_time + 14) / 28;
default_timing.WEONTIME  = ( 2 * cycle_time + 14) / 28;
default_timing.WEOFFTIME = (19 * cycle_time + 14) / 28;
```

This supports host clock variation instead of assuming one fixed GPMC cycle. The supported M4/PLL experiment paths in the same function can alter the L3F rate; the default firmware path retains the established 200 MHz L3F clock because tests found other rates less reliable on the A500+.

## 3. Calibrate the GreenPAK ASn phase for the attached host

The GreenPAK can gate ASn on either phase of CLK7. Which phase gives the best Amiga response can vary after startup. `ASNPhaseScore()` tries each phase, writes and reads two patterns in chip RAM, and measures repeated read time. A data error dominates the score; when both phases return correct data, the faster one wins. If neither phase produces clean data after retries, the code disables the parity gate and uses the deliberately slower path.

```c
/* bootloader/hal/gpmc.c */
score[0] = data[0] * 100000 + flop[0];
score[1] = data[1] * 100000 + flop[1];
chosen = score[1] < score[0] ? 1 : 0;
clean = (data[chosen] == 0);
```

Calibration waits until the CIA confirms the ROM overlay is actually off before treating `$20000` as chip RAM. A reset can leave CIA writes ignored during its power-on settling period, so the probe waits up to one second and fails closed if the overlay cannot be verified. Before the probe overwrites its 512-word (1 KiB) scratch range, it snapshots the original contents. It restores and verifies every word under the ungated slow timing, retrying up to three times; a failed restore stops PJIT.

```c
/* bootloader/hal/gpmc.c — guard before touching scratch RAM */
if ((AmigaRead8(CIAA_DDRA) & 3) == 3 && (AmigaRead8(CIAA_PRA) & 3) == 0) {
    overlay_off = 1;
    break;
}
if (!overlay_off) {
    GPSetPhase(ASN_PHASE_OFF);
    EnableRomOverlay();
    return -1;
}
for (k = 0; k < CAL_WORDS; k++) cal_saved_ram[k] = ram[k];
```

```c
/* bootloader/hal/gpmc.c — verified restoration and fail-closed result */
GPSetPhase(ASN_PHASE_OFF);
for (restore_try = 0; restore_try < 3; restore_try++) {
    restore_bad = 0;
    for (k = 0; k < CAL_WORDS; k++) ram[k] = cal_saved_ram[k];
    for (k = 0; k < CAL_WORDS; k++)
        restore_bad += ram[k] != cal_saved_ram[k];
    if (!restore_bad) break;
}
if (restore_bad) {
    EnableRomOverlay();
    return -1;
}
```

`ASNCalibrate()` now reports success/failure. `PJITPrepareBus()` refuses to run PJIT if calibration fails, and optionally runs the Amiga bus line test before launch.

## 4. Prepare and recalibrate the bus at PJIT lifecycle boundaries

The bus must be ready before PJIT runs. Boot marks it unavailable if no usable GreenPAK/clock exists or if the host does not release RESET. Bus calibration runs before the first payload access and is registered as the host-reset callback. The same preparation runs again after host RESET and after a PJIT re-roll that restarts bus hardware.

```c
/* bootloader/src/payload.c */
int PJITPrepareBus(int test_bus) {
    if (!boot.bus) return -1;
    if (ASNCalibrate()) return -1;
    if (test_bus && AmigaBusTest()) return -1;
    return 0;
}

void PJITBusReset(void) { (void)PJITPrepareBus(0); }
```

The PJIT runner checks readiness before entering the payload and on its reset/re-roll paths. It restores the bootloader's idle pin state while it owns setup, then recalibrates before resuming the payload. This accounts for the host's reset settling and possible CLK7 phase changes; it avoids starting translated execution against an unprepared bus.

## 5. Hold a valid 68000 function-code state while PJIT is not driving the bus

The board straps FC0 high. The bootloader configures FC1 and FC2 as outputs and sets FC2:FC1:FC0 to `101`, the 68000 supervisor-data function code. It first asserts host RESET, then sets the GPIO output latch and enables the pins. PJIT takes over as it runs; the bootloader restores supervisor-data idle when PJIT returns or during bus recovery.

```c
/* bootloader/hal/gpio.c */
GPIO2_REG(G_CLEARDATAOUT) = FC1_BIT;
GPIO2_REG(G_SETDATAOUT) = FC2_BIT;
GPIO2_REG(G_OE) &= ~(FC1_BIT | FC2_BIT);  /* output enable is active low */
__asm__ volatile ("dsb sy" : : : "memory");
```

## 6. Guest RESET pulse timing

When translated code requests a guest RESET instruction, the payload returns control to the bootloader, which asserts the open-drain RESET line for 124 measured host bus clocks. It converts the measured CLK7 interval into ARM PMU cycles using the current ARM clock and rounds up so the pulse is not shorter than 124 clocks. A PAL-derived rate is only a fallback when valid boot clock information is absent.

```c
/* platform/buffee/buffee.c */
bus_hz = bootinfo[0] == 0x544F4F42u ? bootinfo[8] : 0;
arm_hz = buffee_cpu_mhz() * 1000000u;
if (bus_hz < 5000000u || bus_hz > 16000000u) bus_hz = 7090000u;
pulse_cycles = (uint32_t)(((uint64_t)arm_hz * 124u + bus_hz - 1u) / bus_hz);

REG32(GPIO3 + G_CLEARDATAOUT) = RESET_BIT;
REG32(GPIO3 + G_OE) &= ~RESET_BIT;       /* open-drain: drive low */
for (t = bbb_pmu_cycles(); bbb_pmu_cycles() - t < pulse_cycles; ) { }
REG32(GPIO3 + G_OE) |= RESET_BIT;        /* release; host pull-up raises RESET */
```

This 124-clock duration is for a guest RESET instruction. A clean PJIT launch still has a separate bootloader sequence that asserts RESET for 100 ms before releasing it. The implementation therefore does not claim that the initial power-on/clean-launch reset is limited to 124 bus clocks.

## Scope and exclusions

The documented timing changes cover fast translated execution without estimated pacing, measured variable GPMC cycles, ASn phase calibration and safe RAM preservation, bus-ready gating/recalibration, valid idle function-code pins, and guest RESET duration. The branch also changes byte-lane detection and GreenPAK image selection. Those changes are excluded here because they concern data-lane mapping rather than bus timing.

The calibration routine remains in bootloader code. PJIT lifecycle hooks request calibration before execution and after reset/re-roll; the routine was not moved into PJIT's translated-code runtime. The document excerpts are illustrative; the linked source remains authoritative for surrounding setup and error handling.

## Source files

- [GPMC cycle calculation and ASn calibration](../bootloader/hal/gpmc.c)
- [Bus clock measurement interface](../bootloader/src/busclock.h)
- [Boot sequencing, bus readiness, and reset callback](../bootloader/src/main.c)
- [PJIT bus preparation and restart paths](../bootloader/src/payload.c)
- [Function-code idle pins](../bootloader/hal/gpio.c)
- [Firmware pacing build setting](../mk/board.mk)
- [Guest RESET pulse](../platform/buffee/buffee.c)

## Verification status

These are source-level changes. No physical Buffee flash, logic-analyzer timing capture, build, or test suite is claimed by this document update.
