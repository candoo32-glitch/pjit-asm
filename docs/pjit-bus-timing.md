# PJIT and the Buffee 68000 bus timing work

This note isolates the Buffee-facing bus-timing changes on the `timing/68000-variable` branch. It summarizes the current implementation and points to its source. It does not describe the separate byte-lane detection work in the same branch.

## Timing model

PJIT aims to run translated 68000 instructions as quickly as possible. The physical Amiga-facing bus is configured separately by the Buffee bootloader: its GPMC cycle represents four measured host bus clocks, and the GreenPAK/PRU path produces and samples the bus signals. The software does not claim that every translated instruction reproduces the 68000's internal bus microcycles.

The bootloader measures the host's CLK7 rate and records it in the boot information. `InitGPMC()` converts that rate into GPMC timing units with a conservative margin, then places the address, read, write, and data-valid edges within the cycle. The quantized GPMC cycle is selected so it does not run later than the measured host cycle. See [`bootloader/src/busclock.h`](../bootloader/src/busclock.h), [`bootloader/hal/amiga.c`](../bootloader/hal/amiga.c), and [`bootloader/hal/gpmc.c`](../bootloader/hal/gpmc.c).

The GreenPAK can gate ASn on either CLK7 phase. `ASNCalibrate()` evaluates both candidates using the DTACK phase indicator and chip-RAM read/write checks, selects a clean phase, and uses the slower ungated path when neither is clean. The follow-up calibration-safety change first confirms that the CIA disabled the ROM overlay, snapshots the 1 KiB chip-RAM test area, restores and verifies its original contents, and returns failure if calibration cannot safely complete. The caller then refuses to start PJIT on that failed calibration. See [`bootloader/hal/gpmc.c`](../bootloader/hal/gpmc.c), [`bootloader/inc/gpak.h`](../bootloader/inc/gpak.h), and [`bootloader/src/payload.c`](../bootloader/src/payload.c).

## Startup and reset behavior

- The bootloader marks the Amiga bus unavailable if it cannot release/wait out host RESET. PJIT entry and bus preparation check `boot.bus`; an unavailable bus is not calibrated or used.
- Bus setup runs before the first PJIT entry and again after an Amiga RESET or a PJIT re-roll that reinitializes the PRU, GreenPAK, or GPMC.
- While the bootloader owns the bus, it sets the Buffee function-code pins to supervisor-data (`FC2:FC1:FC0 = 101`). PJIT takes over those pins when it starts and the bootloader restores the idle state when PJIT returns.
- When PJIT executes a guest RESET, the payload returns to the bootloader, which pulses the open-drain RESET line for 124 measured host bus clocks. It converts the CLK7 interval to ARM PMU cycles using the current ARM clock; a PAL rate is only the fallback when valid boot information is absent. See [`platform/buffee/buffee.c`](../platform/buffee/buffee.c) and [`platform/buffee/buffee.h`](../platform/buffee/buffee.h).

## Important boundary

The calibration algorithm itself remains bootloader code in `ASNCalibrate()`. `PJITPrepareBus()` owns the PJIT lifecycle hook that requests calibration before PJIT runs and after resets/re-rolls; it does not move the calibration routine into PJIT's ARM-side translated-code runtime.

Also, the 124-clock duration applies to a guest RESET instruction. A clean PJIT launch currently has a separate bootloader reset sequence that asserts RESET, waits 100 ms, releases it, waits for the host line, and then prepares the bus. Therefore the current implementation should not be read as guaranteeing that the initial power-on/clean-launch RESET is limited to 124 bus clocks.

## Source areas

| Area | Files | Responsibility |
| --- | --- | --- |
| Host clock measurement and GPMC timing | `bootloader/src/busclock.h`, `bootloader/hal/amiga.c`, `bootloader/hal/gpmc.c` | Measure CLK7; configure the physical four-clock bus cycle and edge positions. |
| ASn phase calibration | `bootloader/hal/gpmc.c`, `bootloader/inc/gpak.h` | Pick the GreenPAK phase, protect test RAM, and report calibration failure. |
| Bus readiness and calibration lifecycle | `bootloader/src/main.c`, `bootloader/src/payload.c`, `bootloader/src/payload.h` | Gate PJIT on bus readiness; prepare after initialization, host RESET, and re-roll. |
| 68000-compatible idle function code | `bootloader/hal/gpio.c`, `bootloader/inc/init.h`, `bootloader/src/main.c` | Hold supervisor-data function-code signals while the bootloader owns the bus. |
| Guest RESET timing | `platform/buffee/buffee.c`, `platform/buffee/buffee.h` | Convert 124 measured host clocks to ARM PMU cycles and pulse RESET. |

## Verification status

This document and the calibration-safety edits are source-level work. This update does not claim a physical Buffee flash or a hardware timing measurement. No test suite or build was run as part of writing this note.
