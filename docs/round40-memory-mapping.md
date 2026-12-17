# Round 40 - memory mapping bridge wrappers

## 1. Evidence classes used below

- **[OBS]** directly observed in the vendor `pvrsrvkm.ko` AArch64 disassembly.
- **[CLI]** client-side ABI from Mesa headers (structs the vendor kernel accepted).
- **[DDK]** existing behavior in the preserved DDK 1.18 source.
- **[INF]** inference, clearly marked, not proven.

## 2. Wrapper-level observations (server bridge wrappers)

Handle types seen (PVRSRVLookupHandleUnlocked immediates):

| Type | Object | Seen in |
|---:|---|---|
| 9 | DEVMEMINT_HEAP | DevmemXIntReserveRange, DevmemIntReserveRange2, DevmemIntMapPMR2 |
| 11 | DEVMEMINT_RESERVATION (DevmemX API) | DevmemXIntReserveRange, DevmemXIntMapPages, DevmemXIntUnmapPages, DevmemXIntUnreserveRange |
| 42 | vendor reservation type for the `...2` API | DevmemIntReserveRange2, DevmemIntMapPMR2, DevmemIntUnmapPMR2, DevmemIntUnreserveRange2 |
| 4 | PHYSMEM_PMR | DevmemXIntMapPages, DevmemIntMapPMR2 |

Input field offsets (IN pointer in x1) [OBS]:

| Wrapper | IN offsets read |
|---|---|
| DevmemXIntMapPages | 0x00 PMR, 0x08 reservation, 0x10 page_count, 0x14 phys_page_offset, 0x18 virt_page_offset, 0x1c flags (u64) |
| DevmemXIntUnmapPages | 0x00 reservation, 0x08 page_count, 0x0c virt_page_offset |
| DevmemIntMapPMR2 | 0x10 heap handle (others via KM call) |
| DevmemIntUnmapPMR2 | 0x00 reservation |
| DevmemXIntUnreserveRange | 0x00 reservation |
| DevmemIntUnreserveRange2 | 0x00 reservation |

These match the Mesa client structures exactly [CLI], including the
unaligned u64 flags at 0x1c in DevmemXIntMapPages.

## 3. KM functions

The vendor KM functions are themselves symbolized in the module, so their
semantics were recovered rather than guessed:

- `DevmemXIntMapPages` (0x1a178)
- `DevmemXIntUnmapPages` (0x19f8c)
- `DevmemXIntReserveRange` (0x198e0)
- `DevmemXIntUnreserveRange` (0x19e30)
- `DevmemIntReserveRange2` (0x1b278)
- `DevmemIntUnreserveRange2` (0x1b0bc)
- `DevmemIntMapPMR2` (0x1a748), `DevmemIntUnmapPMR2` (0x1ae74)
- `DevmemIntUnreserveRangeAndUnmapPMR2` (0x1ae3c)

`DevmemIntMapPages` and `DevmemIntUnmapPages` at 0x198d0/0x198d8 are
8-byte veneers into the shared services code [OBS].

### DevmemXIntMapPages (KM) - decoded

Arguments [OBS]: `(psReservation, psPMR, page_count, phys_page_offset,
flags, virt_page_offset)`.

Validation [OBS]:
- phys_page_offset + page_count must not overflow 32 bits and must be
  within the PMR's page count;
- virt_page_offset + page_count must not overflow and must be within the
  reservation size in pages: `([reservation+0x10] >> log2_page_size)`,
  where `log2_page_size = [psReservation->heap + 0x34]`;
- flags are masked against a fixed mask (0x710 bits rejected).

Address computation [OBS]:

```
1a430: lsl x8, x28, x8      ; x28 = virt_page_offset, x8 = log2 page size
1a434: add x2, x8, x9       ; x2 = reservation base + (virt_page_offset << shift)
1a450: bl  <MMU map>
```

So the mapping is `dev_addr = reservation_base + (virt_page_offset <<
log2_page_size)` and page offsets are **device pages**, not bytes.

## 4. Comparison with the preserved DDK

[DDK] `DevmemIntMapPages(psReservation, psPMR, ui32PageCount,
ui32PhysicalPgOffset, uiFlags, sDevVAddr)` takes an explicit device address;
`DevmemIntUnmapPages(psReservation, ui32PageCount, sDevVAddr)` likewise.
The vendor X/2 API instead takes a page offset inside the reservation.

Equivalence [INF, strongly supported by the arithmetic above]:
`sDevVAddr = psReservation->sBase + ((u64)virt_page_offset << heap->uiLog2PageSize)`
then call the existing DDK functions. The base field and shift source are
the same objects the vendor code uses ([reservation+0x8] base,
[heap+0x34] shift).

The vendor `...2` reservation handle type (42) is internal bookkeeping; the
client only sees opaque u64 handles, so our implementation can use the
existing DEVMEMINT_RESERVATION type consistently.

## 5. Return convention

The vendor wrappers return 8 on success [OBS], but the preserved
`srvcore.c` treats any non-zero handler return as
`PVRSRV_ERROR_BRIDGE_EPERM` [DDK]. The vendor's dispatcher therefore
differs from our source. Our implementations must return 0; this is a DDK
behavior requirement, not a copy of the vendor value.

## 6. Implementation status

Not yet merged. The evidence now supports the MapPages/UnmapPages pair
(section 3-4), but the `...2` wrappers additionally require the vendor
`DevmemIntReserveRange2`/`UnreserveRange2`/`MapPMR2` KM bodies, which have
not been decoded yet, and the round forbids speculative implementations.

No registration parity is claimed: MM is 40/49 and RGXTA3D 14/17.

## 7. Next step

Decode `DevmemIntMapPMR2` and `DevmemIntUnreserveRangeAndUnmapPMR2` KM
bodies (they carry the `...2` lifetime semantics), then implement the six
wrappers with the proven equivalences, rerun `persist/bridge_parity.py`
and rebuild.
