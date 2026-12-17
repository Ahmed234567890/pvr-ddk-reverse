# Round 39 - vendor bridge wrapper reconstruction

## 1. Working tree

- pvr-reverse: clean at `0a70dea` (round 38 docs).
- mesa-pvr/mesa (Mesa): clean at `93e3ade35ff` (plus untracked `build-cross/`).
- Artifacts: `persist/extract_bridge_order.py`,
  `persist/bridge_{vendor,ours}_{mm,rgxta3d}.tsv`,
  `persist/bridge_parity.py`.
- DDK source: `persist/ddk-1.18-source/ums9230-ddksrc/.../rogue`.
- Vendor module: `pvr-reverse/pvrsrvkm.ko`
  (sha256 `6843bf0e...`); rebuilt module:
  `kbuild/ddk-out/target_aarch64/kbuild/pvrsrvkm.ko`.

## 2. Reachability matrix (Mesa client call sites)

Bridge indices are the vendor module's (proven in round 38).

| Wrapper | Group/index | Called by Mesa | Where |
|---|---|---|---|
| DevmemXIntReserveRange | MM 40 | yes | `pvr_srv_int_reserve_addr()` (pvr_srv_bridge.c) |
| DevmemXIntUnreserveRange | MM 41 | yes | `pvr_srv_int_unreserve_addr()` |
| DevmemXIntMapPages | MM 42 | yes | pvr_srv_bridge.c vma map path |
| DevmemXIntUnmapPages | MM 43 | yes | pvr_srv_bridge.c vma unmap path |
| ChangeSparseMem2 | MM 44 | no | - |
| DevmemIntReserveRange2 | MM 45 | yes | `pvr_srv_int_reserve_addr2()` |
| DevmemIntUnreserveRange2 | MM 46 | yes | `pvr_srv_int_unreserve_addr2()` |
| DevmemIntMapPMR2 | MM 47 | yes | pvr_srv_bridge.c |
| DevmemIntUnmapPMR2 | MM 48 | yes | pvr_srv_bridge.c |
| RGXCreateZSBuffer2 | RGXTA3D 14 | no | - |
| RGXCreateFreeList2 | RGXTA3D 15 | yes | free-list creation |
| RGXCreateHWRTDataSet2 | RGXTA3D 16 | yes | HWRT dataset creation |

Ten reachable, two not (ChangeSparseMem2, RGXCreateZSBuffer2).

## 3. ABI evidence per wrapper

Directly verified from Mesa client structures (which the vendor kernel
accepted):

| Wrapper | IN size/fields | OUT |
|---|---|---|
| DevmemXIntReserveRange | 24: addr u64, size u64, server_heap u64 | reservation u64, error u32 (12) |
| DevmemXIntUnreserveRange | 8: reservation u64 | error u32 |
| DevmemXIntMapPages | 36: pmr u64, reservation u64, page_count u32, phys_page_offset u32, virt_page_offset u32, flags u64 | error u32 |
| DevmemXIntUnmapPages | 16: reservation u64, page_count u32, virt_page_offset u32 | error u32 |
| DevmemIntReserveRange2 | 32: addr u64, size u64, server_heap u64, flags u64 | reservation u64, error u32 (12) |
| DevmemIntUnreserveRange2 | 8: reservation u64 | error u32 |
| DevmemIntMapPMR2 | 24: server_heap u64, pmr u64, reservation u64 | error u32 |
| DevmemIntUnmapPMR2 | 8: reservation u64 | error u32 |

`RGXCreateFreeList2`/`RGXCreateHWRTDataSet2` client structures were found in
pvr_srv_bridge.h (e.g. free list2: free_list_reservation, mem_ctx_priv_data,
global_free_list u64; grow/grow_param/init/max u32; free_list_check u8).

Evidence classes: all the above are "verified from Mesa client
structures". Kernel-side behaviour (validation, KM calls, handle types,
cleanup) is "unresolved" for every wrapper: the vendor implementations have
not been disassembled yet.

## 4. DDK bridge generation

The preserved DDK source contains the bridge server code as checked-in
generated sources (`driver/generated/rogue/mm_bridge/server_mm_bridge.c`,
`common_mm_bridge.h`, `client_mm_bridge.h`). The generator that produced
them is **not** part of the preserved source, so these files are the
authoritative source in this tree. Editing them is the only option and is
documented as such.

## 5. Registration parity checker

`persist/bridge_parity.py --vendor ... --ours ...` is deterministic and
fails on missing, duplicate, out-of-order or mismatched registrations and
on group-size differences. Current output (expected until the wrappers
exist):

```
MM:      vendor 49, ours 40 - 9 missing (40..48)
RGXTA3D: vendor 17, ours 14 - 3 missing (14..16)
```

## 6. Why no wrapper code was merged this round

Delegating a wrapper to its v1 KM function requires the exact kernel-side
semantics of the vendor wrapper (which KM function, how the 64-bit handle
is stored, how `virt_page_offset` becomes a device address for
DevmemXIntMapPages, what the `flags` fields mean). Those can only be
recovered by disassembling the vendor wrappers - which is the next step.
Writing them from name similarity alone would be guessing, which this round
forbids, and a wrong kernel wrapper would be loaded with the GPU driver.

## 6b. Vendor disassembly progress (AArch64, symbols present)

`PVRSRVBridgeDevmemXIntReserveRange` (vendor 0xa3c80), read against the
v1 source:

- IN fields: heap handle at IN+0x10 (u64), address at IN+0x0, size at
  IN+0x8. OUT: reservation u64 at OUT+0, error u32 at OUT+0x8.
- `PVRSRVLookupHandleUnlocked(..., type 9, TRUE)` for the heap
  (DEVMEMINT_HEAP), then `DevmemIntReserveRange(heap, addr, size, &res)` -
  the same KM function our source uses.
- `PVRSRVAllocHandleUnlocked(..., &OUT->reservation, res, type 11,
  flags 1, release callback from relocation)` - the 32-bit handle is
  stored in the client's 64-bit reservation slot.
- Failure path calls `DevmemIntUnreserveRange(res)`; cleanup releases the
  heap handle (type 9).

`PVRSRVBridgeDevmemIntReserveRange2` (vendor 0xa4384):

- Same heap lookup (type 9), then a KM call with a 4th argument loaded
  from IN+0x18 (the flags field), i.e. a vendor-only
  `DevmemIntReserveRange2(..., flags)` that does not exist in our source.
- Reservation handle type 0x2a (42), different from the DevmemX type 11.
- OUT: reservation u64 at +0, error u32 at +8.

Return convention: the vendor wrappers return 8 on success, but our DDK
`srvcore.c` treats any nonzero handler return as `PVRSRV_ERROR_BRIDGE_EPERM`,
so our implementations must return 0. (Another vendor/source divergence.)

## 7. Next step

Disassemble the vendor `PVRSRVBridgeDevmemXIntReserveRange` and
`PVRSRVBridgeDevmemXIntMapPages` first (they gate initialization), recover
the KM calls and handle types, implement them, then the remaining eight,
then rerun the parity checker and rebuild.
