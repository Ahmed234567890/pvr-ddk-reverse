# Vendor libsrv_um.so - RGXKickTA

Vendor DDK 1.18 userspace (`libsrv_um.so`, ELF32 ARM, stripped, bionic) as
shipped for the SM-A032F / SC9863A / PowerVR GE8322.

Tool: `llvm-objdump -d --triple=thumbv7-linux-gnueabihf` (the code is Thumb;
the exported symbol addresses are odd, e.g. RGXSubmitTransfer @ 0x4f911).
Listing: `asm/vendor_libsrv_um_RGXKickTA.S` (analysis only, binary not
distributed).

## How it was located

`radare2 -A` found the string xrefs:
- "BridgeRGXKickTA3D2: BridgeCall failed"      @ .rodata 0x15a41
- "BridgeRGXKickTA3D2: compat_BridgeCall failed" @ 0x11059
- "BridgeRGXKickTA3D2: Could not allocate the buffer." @ 0xc778

referenced from code in the function r2 named `RGXKickTA`, spanning
0x41230..~0x42560 (~4.9 KB Thumb).

## Observations

- Bridge setup at 0x419d2: `movs r1, #0x82` -> bridge_id 130 (RGXTA3D),
  function id 0x25 stored at [sp, #0x41c], output size 0xc
  (`movs r2, #0xc`). Second setup at 0x41e3e.
- Two calls to a helper at 0x54a50 (llvm labels it near
  `PVRSRVIsKernel64Bit`): once with a hard failure path (0x41ab2), once
  with a conditional struct-layout branch (0x41f58, `cbz r0`).
  This is the 32-bit client <-> 64-bit kernel layout handling
  (the "compat_BridgeCall" path).
- Error path at 0x42166 prints the BridgeCall-failed message via
  `PVRSRVDebugPrintf` (0x54bc8).
- `ioctl@plt` is at 0x61c00.
- The stack frame is large (sp offsets up to ~0x600): it assembles the
  whole kick struct, the aux arrays and command stream pointers locally.

## Not yet analyzed

- Which stack slots map to which kick-struct fields (needs a field-offset
  table built from the stores before the bridge call).
- How the compat path transforms the struct for a 64-bit kernel
  (the branch at 0x41f58).
- The TA command stream itself (built elsewhere; our captured stream is in
  captures/).
