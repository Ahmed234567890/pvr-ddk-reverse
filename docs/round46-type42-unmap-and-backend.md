# Round 46 - type-42 unmap lifecycle

## 1. DevmemIntUnmapPMR2 (0x1ae74) - complete decode [OBS]

Entry: x0 = reservation object (x19).

```
x22 = [obj+0x00]  ; heap        x20 = [obj+0x08]  ; MMU base
w21 = [x22+0x34]  ; log2 page   x23 = [obj+0x10]  ; size
mutex_lock([obj+0x18])
if ([obj+0x30] == NULL)                 -> return 3 (unlock)
if ((x20 >> 30) == 0x3e8 && [obj+0x20] > 2) -> return 3 (unlock)
pages = x23 >> w21
PMRLockPMR([obj+0x30]); flags = PMR_Flags(...)
if (flags & 1) {                        ; sparse PMR
    MMU_UnmapPages(ctx, 0, base, pages, 0)
    for (page = 0; page < pages; page++) {
        byte = bitmap[page >> 3]; bit = 1 << (page & 7)
        if (!(byte & bit)) continue
        PMRUnrefPMR2([obj+0x30])
        bitmap[page >> 3] &= ~bit        ; cleared AFTER the unref
    }
} else {                               ; non-sparse
    MMU_UnmapPagesFast(pmr_ctx, base, pages, log2)
}
PMRGpuResCountDecr([obj+0x30])
PMRUnlockPMR([obj+0x30])
PMRUnlockSysPhysAddresses([obj+0x30])
w8 = [obj+0x20] - 1
[obj+0x30] = NULL                       ; PMR pointer cleared here
if (w8 != 0) [obj+0x20] = w8
else        <diagnostic path, see below>
mutex_unlock([obj+0x18])
return 0
```

Key facts:

- The mutex is held across the whole operation and released on every
  path.
- `+0x20`, `+0x30` and the bitmap are only inspected under the mutex.
- A NULL PMR pointer is rejected with 3 (nothing to unmap).
- The bitmap is scanned over the PMR's page count; clear bits are skipped;
  each set bit releases exactly one `PMRUnrefPMR2` and is then cleared.
- The unmap is per mapping, not per page: the MMU unmap is one call for
  the whole range, but the PMR references are per page.
- `+0x30` is cleared after the PMR unlocks, and the count is decremented
  after that.
- Sparse and non-sparse PMRs use different MMU unmap calls.

## 2. Unresolved branch

When `[obj+0x20]` was 1, the decremented value is 0 and the code enters a
diagnostic sequence (PVRSRVDebugPrintf with line 446) instead of storing
the value. Whether this is an assertion on an invariant violation or a
deliberate "last mapping" path needs further analysis. The stored count is
therefore not updated in that case, which is itself important.

## 3. Unified lifecycle (proven entries)

| Stage | Mutex | +0x20 | +0x30 | Bitmap | PMR locks | GPU res count |
|---|---|---|---|---|---|---|
| Fresh reservation | - | 1 | NULL | all clear | none | 0 |
| Map (success) | held | +1 | PMR | set per backed page | Lock + SysPhys | Incr |
| Map (rollback) | held | -1 | NULL | cleared per page | unlocked | Decr |
| Unmap (success) | held | -1 | NULL | cleared per page | unlocked | Decr |
| Unmap (no PMR) | held | unchanged | NULL | unchanged | none | unchanged |
| Handle release | - | - | - | - | - | - |

`+0x20` starts at 1 (the reservation itself) and is incremented per map;
the map path rejects a second map while `+0x30` is non-NULL, so the count
only exceeds 1 transiently or via re-entrancy, which is exactly why the
overflow and `>2` checks exist.

## 4. Comparison with the stock DDK [DDK]

Stock `DEVMEMINT_MAPPING` holds one PMR reference for the whole mapping and
has no bitmap. The vendor implementation keeps a reference per page in the
bitmap, so it can release references for pages that were mapped before a
partial failure. This is a real semantic difference: the vendor design is
more failure-tolerant and must not be replaced with a single-reference
model.

## 5. Implementation status

No wrappers were implemented. The remaining unresolved item is the
count==0 diagnostic branch, and the destruction sequence
(`DevmemIntUnreserveRange2` / release callback) still needs the same
instruction-level treatment. Per the round's rule, that must be proven
before code is written.

Registration parity unchanged: MM 40/49, RGXTA3D 14/17.

## 6. Next experiment

Resolve the count==0 branch (0x1af8c..0x1afd8) and decode
`DevmemIntUnreserveRange2` (0x1b0bc) cleanup, then implement the type-42
backend and handlers 45-48.

## 7. Safety

The vendor module is unmodified, not unloaded and still running
(sha256 `6843bf0e...`). No build or deployment occurred.
