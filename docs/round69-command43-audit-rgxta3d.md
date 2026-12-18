# Round 69 - command 43 audit and RGXTA3D identification

## 1. Command 43 argument order - VERIFIED CORRECT

Vendor wrapper `PVRSRVBridgeDevmemXIntUnmapPages` loads

```
a402c: ldp w2, w1, [x22, #0x8]
```

i.e. `w2 = IN+0x08` (page_count) and `w1 = IN+0x0c` (virtual_page_offset),
and passes them in that register order to the KM function. The KM
parameter order is therefore:

`DevmemXIntUnmapPages(reservation, virtual_page_offset, page_count)`

- Our declaration: `DevmemXIntUnmapPages(psReservation,
  ui32VirtPageOffset, ui32PageCount)` - matches.
- Our bridge wrapper: passes `IN->ui32VirtPageOffset` then
  `IN->ui32PageCount` - matches the wire layout (count at 8, offset at 12).
- Our `DevmemXIntUnreserveRange` maximal-run calls:
  `DevmemXIntUnmapPages(psReservation, run_start, run_length)` where
  run_start is a page index and run_length a page count - matches.

No correction was needed. The Round 68 specification text that listed
`(reservation, page_count, virtual_page_offset)` is the incorrect one and is
retracted here.

## 2. Command 42 check

The MapPages IN structure is `__packed`, so `ui64Flags` is exactly at
offset 28 as required, and the wrapper passes the backend arguments in the
proven order `(reservation, PMR, page_count, phys_offset, flags,
virt_offset)`. No correction.

## 3. RGXTA3D indices 15 and 16

Identified from the vendor registration extraction (Round 38):

- 15 `RGXCreateFreeList2`
- 16 `RGXCreateHWRTDataSet2`
- 14 `RGXCreateZSBuffer2` (unused by the current Mesa client)

Vendor KM symbols are real implementations, not veneers:
`RGXCreateFreeList2` 0x7a35c and `RGXCreateHWRTDataSet2` 0x790d4 both have
their own prologues (the v1 functions are at 0x7a354 and 0x790cc).

The client ABI (Mesa `pvr_srv_bridge.h`) shows why: the v2 calls replace
raw device pointers with Devmem reservation handles - e.g.
`RGXCreateHWRTDataSet2` takes a type-42 `DEVMEMINT_RESERVATION2` handle
where v1 takes the macrotile array pointer, plus a free-list reservation in
`RGXCreateFreeList2`.

## 4. Backend reuse versus new implementation

Reuse of the v1 KM functions is **not** possible: the v2 signatures take
reservation handles and the memory is carved from those reservations, while
the v1 functions take raw pointers/heap handles. The vendor v2 KM bodies
(0x7a35c, 0x790d4) would have to be reverse-engineered and reimplemented
like the DevmemX functions were.

## 5. Files changed

None. No source change was justified this round: the audit found no
discrepancy and the RGXTA3D pair lacks a proven backend.

## 6. Parity

MM 48/49 (only index 44 missing), RGXTA3D 14/17. Unchanged.

## 7. Build

No rebuild (no source change). Latest candidate remains
`ea73b43f923aafd5f5ff67ae12d7e2b520001a37eb738d9d24c48a387eac161c`
with matching vermagic.

## 8. Remaining

- RGXTA3D 15/16 need their vendor KM bodies decoded first; index 14 is
  unused by Mesa.
- Index 44 (ChangeSparseMem2) remains unimplemented.

## 9. Safety

The original vendor module is untouched and running
(sha256 `6843bf0e...`); no candidate was loaded or deployed.
