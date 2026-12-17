# Round 44 - type-42 mapping semantics

## 1. Method

AArch64 disassembly of the vendor `pvrsrvkm.ko` with full relocation
resolution over `.rela.text`. Module-relative offsets. No source changes.

## 2. DevmemIntMapPMR2 (0x1a748) - resolved call inventory [OBS]

Validation (before locking):
- `PMR_LogicalSize(psPMR)` must equal `[reservation+0x10]` (the reservation
  size) - **whole-PMR mapping only**, no partial map.
- `PMR_GetLog2Contiguity(psPMR)` must equal `[heap+0x34]` (heap log2 page
  size).
- `PMR_Flags(psPMR)` is checked against `[reservation+0x28]`
  (`eor` + `tst #0xc000000`) - flags consistency.

Locked operation:
- `mutex_lock(psReservation->lock)` (the object at +0x18), `mutex_unlock`
  on every path.
- `PMRLockPMR`, `PMRLockSysPhysAddresses`, `PMRGpuResCountIncr`.
- `PMR_IsSparse`: if sparse, build a physical address table
  (`OSAllocMem`/`PMR_DevPhysAddr`/`OSFreeMem`) and call `MMU_MapPages`;
  otherwise `MMU_MapPMRFast`.
- `PMRRefPMR2` - the reservation takes a PMR reference.
- Error path: `MMU_UnmapPages`, `PMRGpuResCountDecr`, `PMRUnlockPMR`,
  `PMRUnlockSysPhysAddresses`, `PMRUnrefPMR2`, `mutex_unlock`.

This is the stock `DevmemIntMapPMR` operation plus a per-reservation mutex,
a whole-size check and a flags check.

## 3. DevmemIntUnmapPMR2 (0x1ae74) - object accesses [OBS]

- reads `[+0x20]` (state), `[+0x30]` (PMR pointer), `[+0x38]`;
- writes zero to `[+0x30]` after a successful unmap.

Call inventory includes MMU unmap and PMR unlock/release paths (recorded in
`persist/dis/`).

## 4. Field table

| Offset | Size | Field | Evidence | Confidence |
|---|---:|---|---|---|
| +0x00 | 8 | heap pointer | `[x1]` -> `+0x34` log2 in MapPMR2 | observed |
| +0x08 | 8 | base or size argument | store at 0x1b598, read in MapPMR2 | observed |
| +0x10 | 8 | reservation size | size checks | observed |
| +0x18 | 8 | mutex object pointer | `mutex_lock/unlock` on it | observed |
| +0x20 | 4 | mapping state (u32) | 2 reads + 2 writes in MapPMR2, 2 reads in UnmapPMR2 | observed access, meaning inferred |
| +0x28 | 8 | flags | compared with PMR_Flags | observed |
| +0x30 | 8 | mapped PMR pointer | stored on map, zeroed on unmap | observed |
| +0x38 | 8 | trailing-storage pointer | read by both | observed |
| +0x40 | var | trailing storage | allocation size | observed, purpose unresolved |

**Round 43's bitmap hypothesis is not supported**: neither MapPMR2 nor
UnmapPMR2 performs any byte access into the trailing storage. It is more
likely MMU-related storage passed to `MMU_Alloc` (the +0x38 pointer is
`object+0x40`), but this is not proven.

## 5. Comparison with the stock DDK [DDK]

Stock `DEVMEMINT_RESERVATION` (24 bytes, `{heap, base, length}`) plus a
separate `DEVMEMINT_MAPPING` object `{reservation, PMR, num pages}`. The
vendor object folds the mapping into the reservation (PMR pointer + state
at +0x20/+0x30) and adds a mutex and per-reservation MMU storage.

Minimum design for a compatible implementation:
- a distinct `v2 reservation` struct (never cast from the stock one),
- `[heap, base, size, mutex, state, flags, pmr, mmu storage]`,
- map: validate size/page-size/flags under the mutex, then reuse the
  existing `DevmemIntMapPMR` MMU/PMR helpers,
- unmap: clear the PMR under the mutex, reuse the unmap helpers,
- release: unmap then unreserve (round 42 rule).

## 6. Implementation status

**No wrappers implemented.** The object model is now much better understood,
but the exact meaning of +0x20, the trailing storage and the PMR reference
rules on partial failure are not yet proven, and the round forbids
speculative implementations.

Registration parity unchanged: **MM 40/49, RGXTA3D 14/17**.

## 7. Safety

Vendor module unmodified, not unloaded, still running
(sha256 `6843bf0e...`). No candidate was built or deployed.

## 8. Next experiment

Decode the +0x20 state transitions in MapPMR2/UnmapPMR2 (all reads/writes
with their branch conditions) and the MMU_Alloc use of +0x38/+0x40, then
implement the v2 reservation backend.
