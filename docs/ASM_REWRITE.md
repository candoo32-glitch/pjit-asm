# PJIT assembly rewrite

This public project tracks the conversion of PJIT's runtime implementation to GNU ARM assembly. The existing translator and runtime already contain extensive ARM assembly; this effort replaces the remaining runtime C while preserving the current interfaces and behavior. The table generators remain Python build tools. The 68000 opcode metadata remains data, not runtime logic.

## Converted in this branch

`pjit/pjit.c` has been removed from the runtime source list. Its two helpers are now in [`pjit/helpers.s`](../pjit/helpers.s):

- `pjit_ext_word_count`: reads the opcode's packed source/destination extension classes and returns the opcode plus extension-word count.
- `pjit_arm_reads_reg`: decodes the ARM instruction classes used as PJIT leaders and conservatively reports whether a given guest-independent register is read.

The assembly uses the generated `asm_offsets.inc` constants for the arena layout, so it shares the structure offsets used by the existing runtime. The functions retain their C ABI names and signatures in `pjit/pjit.h`.

## Remaining runtime C

| File | Current role | Conversion direction |
| --- | --- | --- |
| `pjit/cache.c` | Cache, translation-map, and interrupt-latch setup; flush and platform hook glue | Convert runtime state manipulation to ARM assembly; retain only platform-neutral declarations if needed. |
| `pjit/blkstate.c` | Global block-runtime state, ring storage, initialization, and flush wrappers | Move data definitions to assembly sections and implement initialization/wrappers in assembly. |

`pjit/asm_offsets.c` is build-time layout extraction, not part of the runtime image. `pjit/ext_table.c` is a 65,536-byte metadata table parsed by the Python generator, not linked runtime C. They are tracked separately from the runtime conversion so table generation and ABI offsets remain reproducible.

## Build check

The initial assembly conversion built and linked the full default QEMU image set with:

```sh
TMPDIR=/home/candoo/.tmp-pjit-asm make all QEMU=/bin/true PY=.venv/bin/python
```

`QEMU=/bin/true` bypasses the Makefile's QEMU-presence prerequisite because `make all` compiles and links images but does not execute them. This confirms that GNU `as` accepts the new helper and that all configured images link against it. It does not validate helper behavior under emulation; `qemu-system-arm` was unavailable in the build environment.

## Conversion rules

- Keep public symbols, argument registers, return values, and side effects compatible with the declarations in `pjit/pjit.h` and the callers.
- Preserve little-endian ARM-side C ABI behavior; explicit guest big-endian data access stays where it is now.
- Prefer generated `asm_offsets.inc` values for C structure layout instead of duplicating numeric offsets.
- Keep opcode semantic changes separate from language conversion. Differential behavior checks should compare the assembly implementation against the former C behavior before each C module is removed.
