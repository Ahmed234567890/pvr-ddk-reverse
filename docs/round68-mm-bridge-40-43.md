# Round 68 - MM bridge commands 40-43

## 1. Files changed (DDK commit 4eef2fa)

- `generated/rogue/mm_bridge/common_mm_bridge.h`
- `generated/rogue/mm_bridge/server_mm_bridge.c`
- `services/server/common/devicemem_server.c` (X release callback)
- `services/server/include/devicemem_server.h`

`handle_types.h` was not changed: the X reservation uses the existing
`DEVMEMINT_RESERVATION` handle type, whose local numeric value is **10**
(the vendor's enum value is 11; the number is kernel-internal, so the local
symbolic value is used consistently).

## 2. ABI structures (all `__packed`)

| Command | IN | OUT |
|---|---|---|
| 40 ReserveRange | 24: address u64 @0, size u64 @8, heap u64 @16 | 12: reservation u64 @0, error u32 @8 |
| 41 UnreserveRange | 8: reservation u64 | 4: error |
| 42 MapPages | 36: PMR u64 @0, reservation u64 @8, page count u32 @16, physical offset u32 @20, virtual offset u32 @24, flags u64 @28 (unaligned) | 4: error |
| 43 UnmapPages | 16: reservation u64 @0, page count u32 @8, virtual offset u32 @12 | 4: error |

## 3. Release callback

`DevmemXReservationRelease(void *pvData)` was added to the backend
(`PFN_HANDLE_RELEASE` compatible) and calls `DevmemXIntUnreserveRange`,
matching the vendor `_DevmemXIntReserveRangepsReservationIntRelease`
(0xa4afc -> 0x19e30).

## 4. Wrappers and registration

| Index | Wrapper |
|---:|---|
| 40 | PVRSRVBridgeDevmemXIntReserveRange |
| 41 | PVRSRVBridgeDevmemXIntUnreserveRange |
| 42 | PVRSRVBridgeDevmemXIntMapPages |
| 43 | PVRSRVBridgeDevmemXIntUnmapPages |

- 40: heap lookup (type 9), backend call, handle allocation of
  `DEVMEMINT_RESERVATION` with `DevmemXReservationRelease`, u64 output slot;
  on post-allocation failure the object is unreserved exactly once.
- 41: `PVRSRVDestroyHandleStagedUnlocked` on the X reservation handle,
  tolerating `PVRSRV_OK`, `KERNEL_CCB_FULL` and `RETRY`.
- 42: reservation (type 11-equivalent local type) and PMR (type 4) lookups,
  then `DevmemXIntMapPages(reservation, PMR, page_count, phys_offset,
  flags, virt_offset)` - the packed flags word at IN+28 is read in place.
- 43: reservation lookup, then `DevmemXIntUnmapPages(reservation,
  virt_page_offset, page_count)`.

All wrappers return 0 (the preserved dispatcher's success convention).
Indices 45-48 are unchanged and index 44 remains undefined (`DummyBW`).

## 5. Parity

`persist/bridge_parity.py --vendor persist/bridge_vendor_mm.tsv --ours
persist/bridge_ours_mm.tsv`:

```
vendor entries: 49
our entries:    48
FAIL: missing registration 44: PVRSRVBridgeChangeSparseMem2
RESULT: MISMATCH (1 problem(s))
```

Every other index matches the vendor by name, including 40-43 and 45-48.
RGXTA3D remains 14/17.

## 6. Build

DDK build succeeded.

vermagic:
`4.14.199-27418755-abA032FXXS9CZA2 SMP preempt mod_unload modversions aarch64`

candidate SHA256:
`ea73b43f923aafd5f5ff67ae12d7e2b520001a37eb738d9d24c48a387eac161c`

All eight MM handlers (40-43, 45-48), the four X backend functions and the
six type-42 backend functions are present.

## 7. Remaining

- Index 44 (`ChangeSparseMem2`) is not used by the current Mesa client and
  remains unimplemented.
- RGXTA3D 14-16 remain unimplemented.
- No runtime testing: the candidate was not loaded or deployed.

## 8. Safety

The original vendor module is untouched and running
(sha256 `6843bf0e...`).
