# Round 63 - X reservation object and per-page reference array

## 1. Object layout [OBS]

| Offset | Size | Field | Evidence |
|---:|---:|---|---|
| +0x00 | 8 | heap pointer | stored at 0x19bfc |
| +0x08 | 8 | MMU base | 0x19bc8 |
| +0x10 | 8 | reservation size | 0x19bc8 |
| +0x18 | 8 | mutex pointer (separate 0x20-byte allocation) | 0x19b98, `__mutex_init` 0x19bc0 |
| +0x20 | 8 | pointer to the trailing array (= object + 0x28) | 0x19bc4/0x19bcc |
| +0x28 | 8/page | per-page PMR-reference array | allocation `0x28 + pages*8` |

## 2. Array entry semantics - PROVEN

Each 8-byte entry records the PMR for which one reference is held on behalf
of that page. Zero means no reference.

MapPages (`DevmemXIntMapPages`, KM 0x1a178):

- 0x1a460: `lsl x22, x28, #3` - byte offset = page index x 8.
- 0x1a468: `str x19, [x8, x22]` with `x8 = [reservation+0x20]` - the PMR
  pointer is stored in the entry (x19 is the PMR argument).

UnmapPages (`DevmemXIntUnmapPages`, KM 0x19f8c):

- 0x1a018: `lsl x21, x23, #3` - start page x 8.
- 0x1a02c: `x8 = [reservation+0x20]`
- 0x1a030: `x0 = [x8, x21]` - load entry.
- 0x1a034: zero entries are skipped.
- 0x1a038: `bl PMRUnrefPMR2` (relocation resolved) - release one reference.
- 0x1a03c/0x1a040: reload the array pointer, then `str xzr, [x8, x21]` -
  the entry is cleared **after** the release.
- 0x1a020/0x1a024: offset += 8, count -= 1, loop until done.
- 0x1a048: `mutex_unlock([reservation+0x18])`.

So the per-page entry is a PMR reference token, released exactly once and
cleared afterwards - the same ownership rule as the type-42 bitmap, with an
8-byte entry per page instead of one bit.

## 3. ReserveRange (KM 0x198e0) - field map

1. Heap reference cmpxchg increment, INT_MAX guard (0x19b40-0x19b70).
2. `pages = size >> [heap+0x34]`.
3. `OSAllocZMem(0x28 + pages*8)` (0x19b84).
4. `OSAllocMem(0x20)` + `__mutex_init` for the mutex (0x19b94-0x19bc0).
5. `+0x08 = base`, `+0x10 = size`, `+0x20 = object+0x28` (0x19bc8-0x19bcc).
6. `MMU_Alloc(mmu_ctx, size, &actual, 0, 0, &base, log2)` (0x19bf0).
7. `+0x00 = heap`, output pointer (0x19bfc/0x19c00).
8. Error paths free mutex/object and decrement the heap reference.

## 4. UnreserveRange (KM 0x19e30)

Not yet fully decoded; see remaining uncertainties.

## 5. Helper-to-DDK correspondence

| Vendor | DDK equivalent |
|---|---|
| heap cmpxchg increment/decrement | `DevmemIntHeapAcquire` / `DevmemIntHeapRelease` |
| `OSAllocZMem`, `OSAllocMem`, `OSFreeMem` | same DDK APIs |
| `__mutex_init`, `mutex_lock/unlock` | Linux mutex (no destroy, as established) |
| `MMU_Alloc` / `MMU_Free` | same DDK APIs |
| `PMRUnrefPMR2` / `PMRRefPMR2` | `PMRUnrefPMR` / `PMRRefPMR` |

## 6. Remaining uncertainties

- `DevmemXIntUnreserveRange` (0x19e30) teardown order (mutex, `MMU_Free`,
  array entries, object free, heap reference).
- MapPages: exact validation order and how the backed pages are selected
  before the entry store at 0x1a468 (the Round 40 flag checks are
  established).
- UnmapPages MMU call arguments beyond the established unmap of the range.

No kernel source was changed this round. The type-42 implementation and
commands 45-48 are untouched, and the original vendor module remains
untouched and running (sha256 `6843bf0e...`).

## 7. Next step

Decode `DevmemXIntUnreserveRange` (0x19e30), then implement commands
40-43.
