# pvr-ddk-reverse

Reverse-engineering notes and annotated disassembly for the PowerVR DDK 1.18
stack used by the Samsung Galaxy A03 Core (SM-A032F, Spreadtrum/Unisoc
SC9863A, Android 4.14 vendor kernel).

**No proprietary binaries are distributed here.** The `pvrsrvkm.ko` kernel
module and vendor userspace libraries stay on the device. Everything in this
repo is analysis: disassembly listings, relocation-resolved call annotations
and written documentation, reproducible with `scripts/regen.sh` from a copy
of the module you already own.

## Contents

| Path | What |
|---|---|
| `docs/PVRSRVBridgeRGXKickTA3D2.md` | Analysis of the RGXKickTA3D2 bridge handler |
| `asm/*.S` | Plain aarch64 disassembly |
| `asm/*.annotated.S` | Same, with `bl` targets resolved from relocations |
| `scripts/regen.sh` | Reproduce the listings from a local `pvrsrvkm.ko` |

## Why

The goal is a fully native, open-source Vulkan driver for the PowerVR Rogue
GE8322 (`mesa-pvr-ge8322`). This repo documents the closed-source kernel
side so the userspace driver can be debugged with facts instead of guesses.

## Toolchain note

Host binutils often cannot disassemble aarch64; use LLVM:
`llvm-objdump -d --disassemble-symbols=<sym> pvrsrvkm.ko`
