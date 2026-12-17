# Round 56 - type-42 MapPMR2 backend

## 1. Vendor control flow (from the recovered disassembly)

1. `PMR_LogicalSize(psPMR)` must equal `[reservation+0x10]`.
2. `PMR_GetLog2Contiguity(psPMR)` must equal `[heap+0x34]`.
3. `PMR_Flags(psPMR)` is XORed with `[reservation+0x28]` and tested against
   `0x0c000000`.
4. `mutex_lock([reservation+0x18])`.
5. Reject when `[reservation+0x30]` is non-NULL.
6. Reject when the count at `+0x20` is `INT_MAX`.
7. PMR locks and GPU resource count acquisition.
8. `PMR_IsSparse` selects the sparse index-list path or the fast map.
9. On success the PMR is stored at `+0x30` and the count is incremented.
10. On failure everything is rolled back and the mutex released.

## 2. DDK PMR/sys-phys API compatibility

The vendor-only helpers (`PMRLockPMR`, `PMRGpuResCountIncr`, `PMRRefPMR2`)
map onto the preserved DDK's `PMRLockSysPhysAddresses` /
`PMRUnlockSysPhysAddresses` pair, which owns the GPU-resource accounting,
and `PMRUnrefPMR` for the per-page release. The stock `DevmemIntMapPMR`
uses exactly this pair, so reference ownership stays consistent with the
Round 55 unmap implementation.

## 3. Implemented (this round)

`DevmemIntMapPMR2(PVR_DEVMEM_V2_RESERVATION *psReservation, PMR *psPMR)`:

- whole-PMR validation (`PMR_LogicalSize` equality), contiguity check,
  flag-mask check (`0x0c000000`);
- reservation mutex; reject an already-mapped reservation; reject
  `INT_MAX`;
- `PMRLockSysPhysAddresses`;
- non-sparse path: `MMU_MapPMRFast(mmu_ctx, sBase, psPMR, uiSize,
  0, uiLog2PageSize)` (the DDK signature uses a byte size and mapping
  flags, verified from `mmu_common.h`);
- on success: store the PMR at `+0x30`, increment `+0x20`;
- on every error: release the sys-phys lock and the mutex, storing no
  state.

## 4. Sparse path - isolated, not implemented

`PMR_IsSparse(psPMR)` currently releases the sys-phys lock, unlocks the
mutex and returns `PVRSRV_ERROR_NOT_IMPLEMENTED`. The vendor builds a
per-page physical/validity table and a logical page-index list for
`MMU_MapPages`; the exact index-list construction and its relationship to
the per-page PMR references are not yet proven, so the path fails closed
instead of mapping incorrectly.

## 5. Per-page references and bitmap

The bitmap is written only by the sparse path (not implemented yet).
Round 55's unmap and Round 54's unreserve already release exactly one
`PMRUnrefPMR` per set bit and clear the bit afterwards, so the release side
is ready; the acquisition side lands with the sparse implementation.

## 6. Round 55 unmap audit

The vendor call inventory (Round 46) names `MMU_UnmapPagesFast`, while the
preserved DDK provides `MMU_UnmapPMRFast`. Round 55 used
`MMU_UnmapPMRFast`, which is the DDK's actual fast-unmap function and the
correct equivalent; no source correction was needed, only the naming
clarification recorded here. Non-sparse reference ownership remains
balanced because both fast map and fast unmap are handled inside the MMU
layer.

## 7. Files modified

- `services/server/common/devicemem_server.c`: `DevmemIntMapPMR2()`.
- `services/server/include/devicemem_server.h`: declaration.

## 8. Build

DDK build succeeded:

```
T DevmemIntReserveRange2                 0x18fc4
T DevmemIntUnreserveRange2               0x1939c
T DevmemIntUnmapPMR2                     0x19558
T DevmemIntMapPMR2                       0x196f0
T DevmemIntUnreserveRangeAndUnmapPMR2    0x19888
T DevmemIntReservationV2Release          0x198cc
```

vermagic:
`4.14.199-27418755-abA032FXXS9CZA2 SMP preempt mod_unload modversions aarch64`

candidate SHA256:
`3880f095380754329130c7c68ab70f36b12061aa9d37e5bb8b4920eef9dcbc46`

## 9. Remaining limitations

- Sparse mapping (and therefore any bitmap reference acquisition) is not
  implemented.
- Bridge handlers 45-48 are not implemented, so the backend is unreachable
  at runtime.
- Parity: MM 40/49, RGXTA3D 14/17.

## 10. Next continuation point

Prove the vendor sparse index-list construction from the disassembly
(temporary 8-byte and 1-byte tables, `PMR_DevPhysAddr`, backed-page
selection), implement the sparse branch, then add handlers 45-48.

## 11. Safety

The original vendor module was not touched, unloaded or replaced and the
candidate was not loaded; it remains the running module
(sha256 `6843bf0e...`).
