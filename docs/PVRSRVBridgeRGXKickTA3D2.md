# PVRSRVBridgeRGXKickTA3D2

Kernel bridge handler for the `RGXTA3D` / `RGXKickTA3D2` ioctl of the
PowerVR DDK 1.18 `pvrsrvkm` driver (SM-A032F, SC9863A, kernel 4.14.199).

Binary: `pvrsrvkm.ko` (aarch64, not stripped).
Tool: `llvm-objdump -d --disassemble-symbols=PVRSRVBridgeRGXKickTA3D2`
(host binutils cannot disassemble aarch64).

Source: `asm/PVRSRVBridgeRGXKickTA3D2.S` (plain) and
`asm/PVRSRVBridgeRGXKickTA3D2.annotated.S` (relocation-resolved call targets).

## ABI

- Input: 256-byte struct `pvr_srv_rgx_kick_ta3d2_cmd` followed (in the same
  kernel-visible buffer) by up to 0x1F00 bytes of auxiliary data.
- Output: 12-byte return struct.

The struct is the *64-bit* layout even for a 32-bit (armhf) client, which is
why all pointer-sized fields in the Mesa bridge header are `uint64_t`.
A 32-bit build that uses native pointers produces a smaller struct and the
kernel reads garbage -> EINVAL or a firmware fault.

## What the function does (from the ASM)

1. Stack-protector prologue; saves x19-x30.
2. Copies the user input struct into a local kernel buffer.
3. Validates 9 handle fields: each is `PVRSRVLookupHandle` +
   `PVRSRVReleaseHandle` against the kernel handle table
   (invalid/stale handle -> error return).
4. Copies 16 pointers from the struct with `OSCopyFromUser`
   (command streams, sync prim blocks, fences, names...).
5. `LockHandle` / `UnlockHandle` around the submission.
6. `OSAllocMemNoStats` + `memset` for the kernel-side kick struct,
   then calls the real handler `PVRSRVRGXKickTA3DKM` (0x7c8a4).
7. On error: frees the kernel struct and returns the DDK error code.

## Why it matters

- The 9 handle lookups are the first EINVAL source: every handle field
  (HWRT dataset, render context, free lists, sync prim blocks, ...) must be a
  handle previously created by the kernel and still alive.
- The 16 user pointers must be zero-extended 32-bit user VAs in a 32-bit
  client; the kernel dereferences them with copy_from_user.
- Once the bridge accepts the struct, the firmware executes the TA/3D
  commands. A hung GPU after a *successful* submit therefore points at the
  command stream content, not at this function.

## Not yet analyzed

- Exact field-to-handle mapping (which struct offset is looked up).
- Aux-data area layout (the 0x1F00 bytes after the struct).
- Comparison with `RGXSubmitTransfer2` (0xaf060) and `RGXKickCDM2` (0xad5bc).
