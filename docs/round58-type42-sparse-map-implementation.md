# Round 58 - type-42 sparse MapPMR2 implementation

## 1. Count increment and rollback [OBS + decision]

Vendor: the count at `+0x20` is incremented at 0x1aa0c before the MMU call and
rolled back through the underflow-guarded decrement at 0x1ad64 on failure.

Our implementation increments only on the successful path (after the MMU
mapping and the per-page reference loop). The four required properties -
increment once on success, roll back on failure, never leave an increment for
an unsuccessful mapping, never decrement an un-incremented count - hold by
construction, and the observable state transitions are identical. This is
documented as an intentional, behaviourally equivalent simplification.

## 2. IMG_BOOL / validity buffer ABI [DDK]

`include/img_types.h:165`: `typedef bool IMG_BOOL;` -> 1 byte on this
compiler. The vendor's one-byte-per-page validity allocation therefore
matches the preserved DDK's `PMR_DevPhysAddr()` interface
(`IMG_DEV_PHYADDR *psDevAddr, IMG_BOOL *pbValid`). Our allocation is
`page_count * sizeof(IMG_BOOL)` with 64-bit size arithmetic.

## 3. PMRRefPMR error semantics [DDK]

`services/server/include/pmr.h:450`: `void PMRRefPMR(PMR *psPMR);` - it
returns void and cannot fail. A bit is therefore set immediately after the
reference is taken. `PMRUnrefPMR()` returns `PVRSRV_ERROR`; the vendor does
not branch on it and neither do we.

## 4. Sparse MMU call arguments [OBS]

```
MMU_MapPages(heap->psDevmemCtx->psMMUContext,
             (PVRSRV_MEMALLOCFLAGS_T)reservation->ui64PMRFlagMask,  /* +0x28 */
             reservation->sBase,
             psPMR,
             0,             /* physical page offset */
             page_count,
             NULL,          /* no index list */
             log2_page_size)
```

## 5. Temporary tables

| Table | Type | Size | Filled by | Freed |
|---|---|---:|---|---|
| physical addresses | `IMG_DEV_PHYADDR *` | pages x 8 | `PMR_DevPhysAddr` | all exits |
| validity | `IMG_BOOL *` | pages x 1 | `PMR_DevPhysAddr` | all exits |

Both are allocated with 64-bit size arithmetic while the sys-phys lock is
held and freed before the function returns.

## 6. Per-page reference and bitmap behaviour

For every logical page:

```
if (bit set) { PMRUnrefPMR(psPMR); clear bit; }
if (valid[page]) { PMRRefPMR(psPMR); set bit; }
```

A stale bit is released before a new reference is taken, and each bitmap
update follows its reference operation. Unbacked pages never acquire a
reference or set a bit.

## 7. Failure rollback

On allocation, `PMR_DevPhysAddr` or MMU-mapping failure:

1. every set bitmap bit is released (`PMRUnrefPMR`) and cleared,
2. both temporary tables are freed,
3. the MMU mapping is removed with `MMU_UnmapPages`,
4. the sys-phys lock and the reservation mutex are released,
5. the PMR pointer stays NULL and the count is unchanged.

Step 1 is an addition justified by the invariant "every set bit = exactly one
outstanding reference": the vendor's exact bitmap rollback was not fully
traced, but without it a failed sparse map would leak the references it had
already taken (the release callback skips the unmap when the PMR pointer is
NULL).

## 8. Map/unmap symmetry audit (static)

| Case | Map | Unmap |
|---|---|---|
| all pages backed | N refs, N bits | N unrefs, bits cleared |
| no pages backed | 0 refs | 0 unrefs |
| mixed | k refs, k bits | k unrefs |
| stale bits before remap | old refs released, bits cleared first | - |
| failure before refs | no bits | - |
| failure after some refs | error path releases them | - |

Not runtime-tested.

## 9. Files modified

- `services/server/common/devicemem_server.c`: sparse branch of
  `DevmemIntMapPMR2()`.

## 10. Build

DDK build succeeded; all six type-42 symbols present.

vermagic:
`4.14.199-27418755-abA032FXXS9CZA2 SMP preempt mod_unload modversions aarch64`

candidate SHA256:
`4f31c7c18f6f414a707b12730b251221c030356621a028d755774640a461b2ef`

## 11. Remaining limitations

- Bridge handlers 45-48 are not implemented: the backend is unreachable at
  runtime.
- No runtime test of the map/unmap pair was performed.
- Registration parity: MM 40/49, RGXTA3D 14/17.

## 12. Next continuation point

Implement MM bridge handlers 45-48 with the established ABI and register
them; then a cold-boot validation of the whole type-42 lifecycle.

## 13. Safety

The original vendor module is untouched and running
(sha256 `6843bf0e...`); the candidate was not loaded.
