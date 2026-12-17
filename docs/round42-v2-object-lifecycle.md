# Round 42 - type-42 Devmem reservation object

## 1. Method

Relocation resolution (section symbol + addend) over `.rela.text` of the
vendor `pvrsrvkm.ko`, combined with symbol disassembly. All addresses are
module-relative.

## 2. Type-42 allocation site [OBS]

In `PVRSRVBridgeDevmemIntReserveRange2` (0xa4384):

- `PVRSRVAllocHandleUnlocked` (reloc 0xa4444 -> 0x1d2f4) is called with
  handle type `42`, flags 1 and a release callback whose MOVZ/MOVK
  relocations (0xa4428..0xa4434, all G-slices of the same value) resolve
  to **0xa4b10**.
- `0xa4b10` = `_DevmemIntReserveRange2psReservationIntRelease`.

The object pointer passed to the allocator is the value returned by the KM
function `DevmemIntReserveRange2` (0x1b278).

## 3. Release callback identification [OBS]

| Handle type | Release callback | Resolved target |
|---:|---|---|
| 11 (DevmemX reservation) | `_DevmemXIntReserveRangepsReservationIntRelease` (0xa4afc) | **DevmemXIntUnreserveRange** (0x19e30) |
| 42 (v2 reservation) | `_DevmemIntReserveRange2psReservationIntRelease` (0xa4b10) | **DevmemIntUnreserveRangeAndUnmapPMR2** (0x1ae3c) |

Both callbacks are single relocated calls.

## 4. Two-stage teardown [OBS]

`DevmemIntUnreserveRangeAndUnmapPMR2` (0x1ae3c) resolves to:

```
call DevmemIntUnmapPMR2(reservation)        ; 0x1ae58 -> 0x1ae74
if (returned 0)
    call DevmemIntUnreserveRange2(reservation) ; 0x1ae64 -> 0x1b0bc
return
```

Safe teardown order: **unmap the PMR first, then unreserve the range**,
and the unreserve only happens if the unmap succeeded. On a failed unmap
the reservation object remains valid and is not unreserved.

## 5. Ownership (proven parts)

- The type-42 object owns the PMR mapping (`UnmapPMR2` releases it) and the
  reserved VA range (`UnreserveRange2` releases it).
- Destroying the handle therefore tears down both resources, in that
  order.
- The type-11 object owns only the reservation (its release is
  `DevmemXIntUnreserveRange`).
- The client-visible handle value is a 32-bit kernel handle stored in a
  64-bit client slot.

## 6. Object identity [INFERRED]

The object is a DEVMEMINT_RESERVATION-style object with vendor-added
mapping state: the release callback performs a PMR unmap before the range
unreserve, and `DevmemIntMapPMR2` associates a PMR with the reservation.
Whether it is literally `DEVMEMINT_RESERVATION` or a vendor-specific
wrapper struct has NOT been proven - that requires the allocation inside
`DevmemIntReserveRange2` (0x1b278), whose body analysis is incomplete.

## 7. What remains

- Type-42 struct layout and allocation size.
- `DevmemIntMapPMR2` / `DevmemIntUnmapPMR2` mappings to existing DDK
  primitives.
- The six wrapper implementations.
- Registration parity (still MM 40/49, RGXTA3D 14/17).

No source changes this round; the vendor module is untouched and running
(sha256 `6843bf0e...`).

## 8. Next experiment

Complete `DevmemIntReserveRange2` and `DevmemIntMapPMR2` body analysis
(allocation size, fields written, MMU calls) to decide whether our existing
`DEVMEMINT_RESERVATION` can represent the object, then implement the
wrappers.
