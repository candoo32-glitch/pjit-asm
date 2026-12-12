# PJIT 1.2 assembly rewrite

This branch starts from the parent project's [`1.2` branch](https://github.com/nonarkitten/pseudo-jit/tree/1.2), commit `ce4bc40`.
It keeps the 1.2 runtime behavior while making the PJIT runtime link from ARM assembly only.

## Runtime sources

The eight PJIT C runtime units in 1.2 were compiled to GNU ARM assembly with `arm-none-eabi-gcc 14.2.1`, targeting Cortex-A8 in ARM state.
The hot translation units use `-O3`; `slotfill` keeps `-fno-jump-tables`. The resulting assembly is checked in under `pjit/` and is the only PJIT runtime linked by QEMU, BeagleBone, and Buffee builds. The C runtime inputs were removed after conversion. `pjit/asm_offsets.c` remains a build-time layout probe; it is not linked into the runtime.

The 1.2 static generator remains Python. `tools/gen/sched_arm.py` assembles and tests `pjit/blksched.s` under Unicorn, so the scheduler check exercises the same source that ships in the runtime.

The assembly snapshots were generated for the project's default configuration: tier threshold 64, block scheduler bounds 0 through 999999, profiling and schedule logging disabled, 16-byte block alignment, and a 256 KiB block ring. Use the default settings on this branch; changing C-only tuning values cannot alter the checked-in assembly.

## Verification and package

The `PJIT ASM build` workflow runs the QEMU suite, verifies that GNU assembler reproduces the generated opcode tables, and runs the golden 68000 tests. It then builds the Buffee bootloader and PJIT bundle and packages `bootloader.bin`, `buffee_boot.lzt`, and `buffee_jtag.py` as `build/artifacts/pjit-buffee-firmware.zip`. GitHub Actions retains that ZIP as a downloadable workflow artifact for 30 days.

Run the same steps locally with:

```sh
make venv
make test check-asm golden
make firmware-artifact
```

## Optimization measurement

The snapshots were compiled with GCC `-O3` for Cortex-A8 (ARM state), with `-fno-jump-tables` for `slotfill`. Against the parent 1.2 C runtime built at its default `-O2`, three identical QEMU Dhrystone runs each used 8,588 ARM instructions for the cached loop with the assembly runtime, versus 8,943 with C (about 4% fewer). This is a QEMU instruction-count comparison, not a measurement of physical Buffee throughput. The `-O3` objects use about 34.4 KiB of `.text`, compared with about 26.9 KiB for the `-O2` C objects.

The firmware package was built locally with `make firmware-artifact`; the GitHub Actions workflow also builds and retains it as a 30-day artifact. The package contains the bootloader, boot payload, and JTAG installer. It does not include a Kickstart ROM.
