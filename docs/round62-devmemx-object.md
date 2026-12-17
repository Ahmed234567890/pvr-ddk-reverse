# Round 62 - vendor DevmemX reservation object

## 1. Recovered object layout [OBS]

`DevmemXIntReserveRange` (KM 0x198e0) allocates
`OSAllocZMem(0x28 + (size >> log2_page) * 8)` and initialises:

| Offset | Size | Field | Evidence |
|---:|---:|---|---|
| +0x00 | 8 | heap pointer | `str x23,[x24]` at 0x19bfc (after MMU_Alloc) |
| +0x08 | 8 | MMU base | `stp x20,x21,[x24,#8]` at 0x19bc8 |
| +0x10 | 8 | reservation size | same store |
| +0x18 | 8 | mutex pointer (separate 32-byte alloc) | 0x19b98, `__mutex_init` 0x19bc0 |
| +0x20 | 8 | pointer to the trailing array (= object + 0x28) | `add x8,x24,#0x28; str x8,[x24,#0x20]` 0x19bc4/0x19bcc |
| +0x28 | 8/page | per-page array | allocation size |

Reserve sequence: heap reference cmpxchg increment with the INT_MAX guard
(0x19b40-0x19b70), page count from `size >> [heap+0x34]`, zeroed
allocation, mutex allocation + init, base/size stores, `MMU_Alloc` with
the same argument shape as type-42 (`mmu_ctx, size, &actual, 0, 0,
&base, log2`), heap store, output pointer. Error paths free the mutex and
object and decrement the heap reference.

## 2. Cross-checks

- `DevmemXIntUnmapPages` (KM 0x19f8c) loads the array pointer from
  `[x19+0x20]` (0x1a02c, 0x1a03c).

## 3. Unresolved

- The meaning of each 8-byte array entry (no indexed store or load has been
  traced yet; the element size alone is not evidence).
- Exact indexing convention, initialisation, and clear/consume paths.
- `DevmemXIntUnreserveRange` (KM 0x19e30) lifecycle and `MMU_Free`
  arguments.
- MapPages page/offset validation details beyond the flags checks already
  recovered in Round 40.

No source was changed. The type-42 implementation and commands 45-48 were
not touched, and the original vendor module remains untouched and running
(sha256 `6843bf0e...`).

## 4. Next step

Trace indexed accesses into the +0x28 array in MapPages/UnmapPages (base
register loaded from +0x20, stride 8) to establish the entry semantics,
then decode UnreserveRange before implementing commands 40-43.
