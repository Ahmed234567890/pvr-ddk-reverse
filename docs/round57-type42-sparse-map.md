# Round 57 - type-42 sparse MapPMR2

## 1. Sparse branch control flow (vendor, instruction level) [OBS]

At 0x1aa64..0x1aaa4:

```
x8 = [[reservation->heap]]          ; heap->psDevmemCtx
x9 = x24 - 1
x8 = [x8 + 8]                      ; psDevmemCtx->psMMUContext
x9 = x9 >> x21                     ; x21 = log2 page size
x24 = x9 + 1                       ; page count = ((size - 1) >> log2) + 1
if (flag bit 0 == 0) goto 0x1ab60   ; fast path
MMU_MapPages(x0 = MMU ctx,
             x1 = [reservation+0x28]  (mapping flags),
             x2 = reservation base,
             x3 = PMR,
             w4 = 0,                  ; physical page offset
             w5 = page count,
             x6 = NULL,               ; <-- NO index list
             w7 = log2 page size)
```

Key correction to the Round 52/56 premise: the vendor does **not** build a
logical page-index list. It maps the whole range contiguously with
`paui32MapIndices = NULL`.

## 2. Temporary tables [OBS]

After the MMU call:

- `OSAllocMem(page_count * 8)` - `IMG_DEV_PHYADDR` array.
- `OSAllocMem(page_count * 1)` - validity array (one byte per page in the
  vendor build; our DDK's `IMG_BOOL` size must be checked before using the
  same size).
- `PMR_DevPhysAddr(psPMR, log2, page_count, 0, psDevAddr, pbValid)` fills
  them. The DDK documents that this data is only valid while
  `PMRLockSysPhysAddresses` is held.
- Both tables are freed at 0x1ab8c before the PMR pointer is stored.

## 3. Per-page reference loop [OBS]

```
for (page = 0; page < page_count; page++) {
    if (bitmap[page >> 3] & (1 << (page & 7))) {
        PMRUnrefPMR([+0x30]);
        bitmap[page >> 3] &= ~(1 << (page & 7));
    }
    if (valid[page]) {
        PMRRefPMR(psPMR);
        bitmap[page >> 3] |= 1 << (page & 7);
    }
}
[+0x30] = psPMR;
```

The release of an old reference happens before the new acquisition for the
same page, and each bitmap write follows its reference operation.

## 4. Unresolved details (evidence gap)

1. The lifecycle count increment is at 0x1aa0c, i.e. before the MMU call,
   and its rollback at 0x1ad64 - the exact condition for rollback versus the
   normal path has not been fully traced.
2. `IMG_BOOL` size in this DDK (needed to size the validity array for our
   build) has not been checked.
3. Error handling of `PMRRefPMR`/`PMRUnrefPMR` in the loop (the vendor does
   not branch on the unref; the ref return path is not yet traced).

## 5. Implementation status

The sparse branch remains fail-closed:
`PVRSRV_ERROR_NOT_IMPLEMENTED`. No source changes this round. The
non-sparse implementation and all other type-42 functions are unchanged.

- Candidate: `3880f095380754329130c7c68ab70f36b12061aa9d37e5bb8b4920eef9dcbc46`
  (no rebuild this round).
- Registration parity: MM 40/49, RGXTA3D 14/17.

## 6. Sparse unmap audit

`DevmemIntUnmapPMR2` uses `MMU_UnmapPages` (matching the vendor's sparse
unmap) and releases one PMR reference per set bit, clearing the bit after.
That balances the loop above, which sets a bit only after acquiring a
reference.

## 7. Next continuation point

Resolve the three items in section 4 (count rollback condition, `IMG_BOOL`
size, reference error handling), then implement the sparse branch and
rebuild.

## 8. Safety

The original vendor module is untouched and running
(sha256 `6843bf0e...`).
