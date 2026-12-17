# Round 66 - DevmemXIntUnreserveRange

## 1. Complete function map (KM 0x19e30)

| Address | Operation |
|---|---|
| 0x19e44-0x19e50 | load heap `[obj+0x00]`, size `[obj+0x10]`, page shift `[heap+0x34]`, page count |
| 0x19e54 | no pages -> skip the scan |
| 0x19e58-0x19e64 | scan setup: page index 0, run length 0, run start -1 |
| 0x19e88-0x19e8c | load array pointer `[obj+0x20]`, then entry `[array+page*8]` |
| 0x19e90 / 0x19e68-0x19e70 | non-zero entry: run length++, run start = page if the run was empty |
| 0x19e94-0x19eb8 | zero entry with a non-empty run: call `DevmemXIntUnmapPages(obj, run_start, run_len)`, abort on error, reset the run |
| 0x19e74-0x19e84 | advance page, compare with `size >> shift` |
| 0x19ebc-0x19ed8 | release the final run if any, abort on error |
| 0x19edc-0x19eec | `MMU_Free(mmu_ctx, base [obj+0x08], size [obj+0x10], log2)` |
| 0x19ef0-0x19f24 | heap reference cmpxchg decrement (underflow guarded) |
| 0x19f28-0x19f60 | underflow diagnostic (severity 2, line 377) |
| 0x19f64-0x19f68 | `OSFreeMem(mutex)` (relocation resolved) |
| 0x19f6c | `[obj+0x18] = NULL` |
| 0x19f70-0x19f74 | `OSFreeMem(obj)` |
| 0x19f78 | return 0 |

## 2. Array-scan semantics

The scan looks for maximal runs of **non-zero** entries over the whole
reservation (`size >> log2_page` pages). Each run is released with
`DevmemXIntUnmapPages(reservation, run_start, run_length)` - confirmed by
relocation (0x19ea4 and 0x19ecc -> 0x19f8c). A release error aborts the
teardown and the object is not freed. The scan itself does not modify the
array; the entries are cleared inside `DevmemXIntUnmapPages`.

## 3. Supporting implementation: DevmemXIntUnmapPages (KM 0x19f8c)

Required by the run release above, so it was implemented from its own
decode: range validated against the reservation size, mutex held,
`MMU_UnmapPages(mmu_ctx, 0, base + (virt << log2), page_count, NULL,
log2, 0)`, then for each populated entry `PMRUnrefPMR2(entry)` (0x1a038)
followed by clearing it (0x1a040), then mutex unlock.

## 4. Cleanup order

`runs -> MMU_Free -> heap reference decrement -> OSFreeMem(mutex) ->
+0x18 = NULL -> OSFreeMem(object)`.

## 5. Release callback

The type-11 handle release callback for the X reservation is
`_DevmemXIntReserveRangepsReservationIntRelease` (0xa4afc), which calls
`DevmemXIntUnreserveRange` (0x19e30) - established in Rounds 42/50 by
relocation. A bridge handler for index 41 will use
`PVRSRVDestroyHandleStagedUnlocked` on the type-11 handle, exactly like the
v1 unreserve wrapper.

## 6. Files changed (DDK commit e073b68)

- `services/server/common/devicemem_server.c`
- `services/server/include/devicemem_server.h`

Type-42 code and commands 45-48 untouched.

## 7. Build

DDK build succeeded.

vermagic:
`4.14.199-27418755-abA032FXXS9CZA2 SMP preempt mod_unload modversions aarch64`

candidate SHA256:
`47030df05959839dc4a9ee020035191e6b1d4d2db51a71cae06206288b5e01ca`

Symbols: `DevmemXIntReserveRange` 0x19ab8, `DevmemXIntUnmapPages` 0x19dbc,
`DevmemXIntUnreserveRange` 0x19e98, plus the type-42 backend.

## 8. Remaining uncertainties

- `DevmemXIntMapPages` is not implemented yet (commands 40 and 42-43 remain
  unregistered; MM parity 44/49, RGXTA3D 14/17).
- The exact flag handling of the MMU unmap call in UnmapPages was passed as
  0/NULL following the decoded vendor arg setup; the vendor flag validation
  in that function is only partially decoded.

## 9. Safety

The original vendor module is untouched and running
(sha256 `6843bf0e...`); the candidate was not loaded or deployed.
