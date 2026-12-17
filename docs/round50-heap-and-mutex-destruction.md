# Round 50 - heap teardown and mutex destruction

## 1. Heap reference count [OBS]

Field: `[heap + 0x30]`, 32-bit reference count. All observed accesses:

| Address | Op | Context | Guard |
|---|---|---|---|
| 0x1b4d0 | `ldr w9,[x19,#0x30]!` + cmpxchg increment | reservation creation | rejects at INT_MAX |
| 0x1b1e0 | `ldr w8,[x20,#0x30]!` + cmpxchg decrement | reservation destruction | underflow guard |
| 0x1b6dc | decrement + cmpxchg | creation failure rollback | underflow guard |

### Atomic decrement pseudocode (0x1b1e0)

```
ptr = &heap->refcount
old = *(volatile u32 *)ptr
loop:
    if (old == 1) {                       /* would underflow */
        PVRSRVDebugPrintf(2, 377,
            "DevmemIntHeapRelease(): Failed to acquire the device memory
             heap, reference count has underflowed.");
        return 0;                          /* no store, no free */
    }
    new = old - 1
    prev = cmpxchg(ptr, old, new)           /* __ll_sc___cmpxchg_case_mb_4 */
    if (prev != old) { old = prev; goto loop }
    return 0
```

The zero transition is an **underflow guard**, not a heap-free path: it logs
and leaves the count unchanged. The heap's own lifetime is owned elsewhere
(device/heap table), so this path neither frees nor transfers heap memory.

### Acquisition/release balance

| Event | Operation | Transition | Evidence |
|---|---|---|---|
| Reservation creation | atomic increment (INT_MAX guarded) | +1 | OBS 0x1b4d0 |
| Creation failure | atomic decrement | -1 | OBS 0x1b6dc |
| Reservation destruction | atomic decrement | -1 | OBS 0x1b1e0 |
| Heap final release | not performed here | - | OBS |

## 2. Mutex destruction [OBS + DDK]

- The vendor module imports only `__mutex_init`, `mutex_lock`,
  `mutex_trylock`, `mutex_unlock`. **No `mutex_destroy` import exists.**
- Matching Samsung 4.14 source: `mutex_destroy()` is a static inline
  no-op unless `CONFIG_DEBUG_MUTEXES` (`include/linux/mutex.h:98`).
- `DevmemIntUnreserveRange2` order: unlock mutex -> MMU_Free -> bitmap PMR
  unrefs -> `OSFreeMem(mutex object)` -> `+0x18 = NULL` -> `OSFreeMem(obj)`.

Conclusion: the vendor path does not destroy the mutex, and none should be
added to the reimplementation.

## 3. Callback error propagation [OBS + DDK]

`DevmemIntUnreserveRangeAndUnmapPMR2` (0x1ae3c):

```
if (obj->pmr != NULL) {
    err = DevmemIntUnmapPMR2(obj)
    if (err) return err          ; w0 preserved, unreserve skipped
}
return DevmemIntUnreserveRange2(obj)   ; 0 or 25
```

The callback at 0xa4b10 is `bl helper` followed by `ret`, so it returns the
helper's value unchanged (no conversion). DDK `HandleFreePrivData` aborts
handle destruction on a non-OK callback return and keeps the callback for a
later retry (Round 49). So: unmap failure -> callback error -> handle and
object preserved -> retry possible. A count-mismatch error (25) from
UnreserveRange2 propagates the same way.

## 4. Updated ownership map

| Resource | Acquired | Released | Conditional | Failure propagated |
|---|---|---|---|---|
| Reservation object (bitmap included) | ReserveRange2 | OSFreeMem in UnreserveRange2 | count==1 and unmap OK | via callback |
| Mutex object | ReserveRange2 | OSFreeMem in UnreserveRange2 | same | via callback |
| MMU VA reservation | MMU_Alloc | MMU_Free | same | via callback |
| Heap reference | atomic inc | atomic dec | same | not (guarded, logged) |
| Per-page PMR references | MapPMR2 | PMRUnrefPMR2 per bit (unmap/unreserve) | per set bit | yes in unmap |
| Type-42 handle | AllocHandle | handle framework | client release | retry on callback error |

## 5. Round 51 readiness checklist

| Prerequisite | Status |
|---|---|
| Reservation layout (+0x00..+0x40) | ESTABLISHED (round 45) |
| Allocation size and bitmap layout | ESTABLISHED (rounds 43/45) |
| Mutex ownership and cleanup | ESTABLISHED (this round) |
| Heap reference acquisition | ESTABLISHED (0x1b4d0) |
| Heap reference release | ESTABLISHED (0x1b1e0) |
| Heap zero-reference teardown | ESTABLISHED - underflow guard only |
| MapPMR2 semantics | ESTABLISHED (round 44/45) |
| UnmapPMR2 semantics | ESTABLISHED (round 46) |
| UnreserveRange2 semantics | ESTABLISHED (round 48, this round) |
| Release callback return contract | ESTABLISHED (this round) |
| Handle framework retry behavior | ESTABLISHED (round 49) |
| MM bridge ABI for 45-48 | ESTABLISHED (client structs) |
| Bridge registration positions | ESTABLISHED (round 38) |
| Error and rollback behavior | ESTABLISHED for map/unmap/destroy paths |

## 6. Remaining unknowns

- None critical for the destruction path. Sparse mapping details remain the
  least documented part (the sparse branch reuses the DDK's MMU_MapPages
  with a temporary physical table).

## 7. Safety

The vendor module was not modified, unloaded or replaced; it remains the
running module (sha256 `6843bf0e...`). No build or deployment.
