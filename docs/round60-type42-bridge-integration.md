# Round 60 - type-42 MM bridge integration

## 1. Files changed (DDK, local commit 98f175c)

- `services/server/include/handle_types.h`
- `generated/rogue/mm_bridge/common_mm_bridge.h`
- `generated/rogue/mm_bridge/server_mm_bridge.c`

No other source changed.

## 2. Handle type

`HANDLETYPE(DEVMEMINT_RESERVATION2)` was appended at the end of the list.
Its numeric value in this build is **41**, not the vendor's 42: the
vendor's enum contains additional handle types that our DDK source does
not, and inserting in the middle would have renumbered every later type.
Handle type numbers are internal to the kernel module and are never
visible to the client, so the difference has no ABI effect.
`PHYSMEM_PMR` (4) and `DEVMEMINT_HEAP` (9) already match the vendor.

## 3. ABI structures

| Command | IN | OUT |
|---|---|---|
| 45 ReserveRange2 | 32: addr u64, size u64, heap u64, flags u64 | 12: reservation u64, error u32 |
| 46 UnreserveRange2 | 8: reservation u64 | 4: error u32 |
| 47 MapPMR2 | 24: heap u64, PMR u64, reservation u64 | 4: error u32 |
| 48 UnmapPMR2 | 8: reservation u64 | 4: error u32 |

All structures are `__packed` and match the client ABI exactly. The
64-bit client slots carry 32-bit kernel handles in their low bits.

## 4. Wrappers

- `PVRSRVBridgeDevmemIntReserveRange2` - heap lookup (type 9),
  `DevmemIntReserveRange2()`, handle allocation of type
  `DEVMEMINT_RESERVATION2` with `DevmemIntReservationV2Release`, output
  handle written as u64. A failure after the backend succeeded calls
  `DevmemIntUnreserveRange2()` exactly once.
- `PVRSRVBridgeDevmemIntUnreserveRange2` -
  `PVRSRVDestroyHandleStagedUnlocked()` on the type-42 handle, tolerating
  `PVRSRV_OK`, `PVRSRV_ERROR_KERNEL_CCB_FULL` and `PVRSRV_ERROR_RETRY`
  exactly like the v1 wrapper.
- `PVRSRVBridgeDevmemIntMapPMR2` - lookups in the vendor order
  (heap 9, reservation 42, PMR 4), heap/reservation relationship checked,
  then `DevmemIntMapPMR2()`.
- `PVRSRVBridgeDevmemIntUnmapPMR2` - reservation lookup (type 42) then
  `DevmemIntUnmapPMR2()`.

All wrappers return 0 (the preserved dispatcher's success convention; the
vendor's internal return value 8 is not copied).

## 5. Registration

Registered after `PVRSRVUPDATEOOMSTATS`:

```
45 PVRSRVBridgeDevmemIntReserveRange2
46 PVRSRVBridgeDevmemIntUnreserveRange2
47 PVRSRVBridgeDevmemIntMapPMR2
48 PVRSRVBridgeDevmemIntUnmapPMR2
```

Indices 40-44 remain undefined and dispatch to `DummyBW`.

## 6. Parity output

`persist/bridge_parity.py --vendor persist/bridge_vendor_mm.tsv --ours
persist/bridge_ours_mm.tsv`:

```
vendor entries: 49
our entries:    44
FAIL: missing registration 40: PVRSRVBridgeDevmemXIntReserveRange
FAIL: missing registration 41: PVRSRVBridgeDevmemXIntUnreserveRange
FAIL: missing registration 42: PVRSRVBridgeDevmemXIntMapPages
FAIL: missing registration 43: PVRSRVBridgeDevmemXIntUnmapPages
FAIL: missing registration 44: PVRSRVBridgeChangeSparseMem2
RESULT: MISMATCH (5 problem(s))
```

Every shared index matches the vendor name. Only the five intentionally
excluded entries are missing. RGXTA3D is unchanged at 14/17.

## 7. Build

DDK build succeeded (`Makefile.rogue kbuild`, sharkl3/sprd).

vermagic:
`4.14.199-27418755-abA032FXXS9CZA2 SMP preempt mod_unload modversions aarch64`

candidate SHA256:
`bc53e68623491980ec71d91a893c8ef13f8a47cc14ffabbd42db63d99878a2cb`

Symbols present: all six type-42 backend functions and all four bridge
wrappers.

## 8. Remaining limitations

- No runtime validation: the candidate was not loaded or deployed.
- Indices 40-44 (DevmemX reserve/unreserve/map/unmap and ChangeSparseMem2)
  remain unimplemented; the Mesa client calls the first four in its
  initialization path.
- RGXTA3D 14-16 remain unimplemented.

## 9. Exact next continuation point

Implement MM 40-43 (DevmemX reserve/unreserve/map/unmap) so the Mesa
client's first call succeeds, then a cold-boot validation of the module
against the client, and finally the ISP sampler.

## 10. Safety

The original vendor module is untouched and running
(sha256 `6843bf0e...`); the candidate was not loaded.
