# Round 55 - type-42 unmap and release callback

## 1. PMR reference compatibility

The vendor calls `PMRRefPMR2`, `PMRUnrefPMR2`, `PMRUnlockPMR` and
`PMRGpuResCountDecr`. None of these exists in the preserved DDK except the
plain reference API:

- `PMRRefPMR` / `PMRUnrefPMR` - the DDK's PMR reference pair (a reference
  is a PMR refcount increment/decrement on the same PMR object).
- `PMRUnlockSysPhysAddresses` - the DDK's counterpart of the vendor's
  combined `PMRUnlockPMR` + `PMRGpuResCountDecr` + sys-phys unlock: the
  GPU resource accounting is owned inside the DDK's sys-phys lock/unlock
  pair.

Conclusion: one `PMRUnrefPMR` per set bitmap bit is the balanced
representation of the vendor's per-page `PMRUnrefPMR2`. The vendor-only
helpers cannot be reproduced individually in this DDK, and the stock
`DevmemIntUnmapPMR` releases the mapping the same way
(`PMRUnlockSysPhysAddresses` only).

## 2. Sparse versus non-sparse reference ownership

- Sparse: `MMU_MapPages` + per-page PMR references recorded in the bitmap
  (set on map, cleared on unmap). The unmap scans the bitmap and releases
  exactly those references.
- Non-sparse: `MMU_MapPMRFast` / `MMU_UnmapPMRFast`; the PMR reference is
  managed inside the MMU fast path and the bitmap loop is not used. The
  stock DDK does the same.

The Round 54 unreserve substitution is therefore consistent: it releases
whatever bits remain, and nothing else.

## 3. DevmemIntUnmapPMR2

Implemented flow:

1. `mutex_lock` the reservation mutex.
2. NULL PMR -> `PVRSRV_ERROR_INVALID_PARAMS` (vendor error 3; confirmed
   from the DDK enum) and unlock.
3. `(base >> 30) == 0x3e8 && lifecycle_count > 2` -> same error, unlock.
4. `page_count = size >> log2_page`.
5. Sparse: `MMU_UnmapPages` (void in this DDK), then per set bit
   `PMRUnrefPMR` followed by the bit clear.
   Non-sparse: `MMU_UnmapPMRFast`.
6. `PMRUnlockSysPhysAddresses`.
7. `+0x30 = NULL`.
8. Count decrement: store `count-1` when non-zero; when the count is 1 emit
   the underflow diagnostic and do not store zero.
9. `mutex_unlock` on every path.

## 4. Two-stage teardown

`DevmemIntUnreserveRangeAndUnmapPMR2`: if `+0x30 != NULL`, call
`DevmemIntUnmapPMR2` and return its error unchanged on failure (no
unreserve); otherwise return `DevmemIntUnreserveRange2`'s result unchanged.

## 5. Release callback

`DevmemIntReservationV2Release(void *pvData)` (vendor
`_DevmemIntReserveRange2psReservationIntRelease`) is a single pass-through
call to the teardown helper. It is `PFN_HANDLE_RELEASE`-compatible
(`PVRSRV_ERROR (*)(void *)`). The handle framework aborts handle
destruction on any non-OK return and keeps the callback, so a failed
teardown (including `PVRSRV_ERROR_RETRY` from the count check) is
retryable.

## 6. Files and functions modified

- `services/server/common/devicemem_server.c`
  - added `DevmemIntUnmapPMR2()`
  - added `DevmemIntUnreserveRangeAndUnmapPMR2()`
  - added `DevmemIntReservationV2Release()`
- `services/server/include/devicemem_server.h`
  - declarations for the three functions.

Creation and unreserve were not modified.

## 7. Build

DDK build (`Makefile.rogue kbuild`, sharkl3/sprd) succeeded:

```
T DevmemIntReserveRange2                 0x18fc4
T DevmemIntUnreserveRange2               0x1939c
T DevmemIntUnmapPMR2                     0x19558
T DevmemIntUnreserveRangeAndUnmapPMR2    0x196f0
T DevmemIntReservationV2Release          0x19734
```

vermagic:
`4.14.199-27418755-abA032FXXS9CZA2 SMP preempt mod_unload modversions aarch64`

candidate SHA256:
`e67ad2aff1e043e44f942b11dd4a03167386e4232e63c6a986b5897319dfb1f9`

## 8. Remaining limitations

- `MapPMR2` is not implemented, so no mapping can exist yet; the sparse
  bitmap and the PMR reference acquisition side are not yet present. The
  lifecycle cases involving a live mapping are documented as the vendor
  contract but cannot be exercised.
- Bridge handlers 45-48 are not implemented; none of these functions is
  reachable at runtime yet.
- Registration parity: MM 40/49, RGXTA3D 14/17.

## 9. Next continuation point

Implement `DevmemIntMapPMR2` (whole-PMR validation, sparse index list via
`MMU_MapPages`, fast path, bitmap set after `PMRRefPMR`, rollback), then
the bridge handlers 45-48.

## 10. Safety

The original vendor module was not touched, unloaded or replaced; the
candidate was not loaded. It remains the running module
(sha256 `6843bf0e...`).
