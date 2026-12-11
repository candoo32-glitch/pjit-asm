# PJIT assembly rewrite

This public project tracks the conversion of PJIT's runtime implementation to GNU ARM assembly. The existing translator and runtime already contain extensive ARM assembly; this effort replaces the remaining runtime C while preserving the current interfaces and behavior. The table generators remain Python build tools. The 68000 opcode metadata remains data, not runtime logic.

## Converted in this branch

`pjit/pjit.c` has been removed from the runtime source list. Its two helpers are now in [`pjit/helpers.s`](../pjit/helpers.s):

- `pjit_ext_word_count`: reads the opcode's packed source/destination extension classes and returns the opcode plus extension-word count.
- `pjit_arm_reads_reg`: decodes the ARM instruction classes used as PJIT leaders and conservatively reports whether a given guest-independent register is read.

The assembly uses the generated `asm_offsets.inc` constants for the arena layout, so it shares the structure offsets used by the existing runtime. The functions retain their C ABI names and signatures in `pjit/pjit.h`.

The remaining PJIT runtime C modules have also been converted to checked-in GNU ARM assembly: [`pjit/cache.s`](../pjit/cache.s) and [`pjit/blkstate.s`](../pjit/blkstate.s). They retain cache setup/flush, translation mapping, interrupt-latch, block-ring initialization, and optional block-link debug-check behavior. These two files were emitted by GCC for ARMv7-A/Cortex-A8 at `-O1`; the smaller helper module was written directly in assembly. The PJIT build source list now contains no runtime C files.

## Remaining runtime C

| File | Current role | Conversion direction |
| --- | --- | --- |
There are no remaining runtime C modules in `pjit/`'s build list.

`pjit/asm_offsets.c` remains a build-time layout extractor, not runtime code. `pjit/ext_table.c` is a 65,536-byte metadata table parsed by the Python generator, not runtime logic or a compiled PJIT C module. The table generators remain Python build tools. These data/build inputs are kept separate from the assembly conversion so table generation and ABI offsets remain reproducible.

## Build check

The initial all-assembly runtime built and linked the full default QEMU image set with:

```sh
make all
make bundle-boot
```

Both targets completed in the development environment. `make all` compiled and linked the default QEMU image set, and `make bundle-boot` built the Cortex-A8 Buffee payload bundle (361,216-byte `.lzt`). QEMU was unavailable, so the emulator images were not executed. The assembly and link checks do not substitute for runtime behavior checks.

## Conversion rules

- Keep public symbols, argument registers, return values, and side effects compatible with the declarations in `pjit/pjit.h` and the callers.
- Preserve little-endian ARM-side C ABI behavior; explicit guest big-endian data access stays where it is now.
- Prefer generated `asm_offsets.inc` values for C structure layout instead of duplicating numeric offsets.
- Keep opcode semantic changes separate from language conversion. Differential behavior checks should compare the assembly implementation against the former C behavior before each C module is removed.
