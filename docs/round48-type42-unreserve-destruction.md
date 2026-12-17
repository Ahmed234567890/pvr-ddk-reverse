# Round 48 - type-42 unreserve and destruction call graph

## 1. DevmemIntUnreserveRange2 (0x1b0bc) - pseudocode [OBS]

Call targets resolved by relocation: `mutex_lock` (0x1b0dc),
`mutex_unlock` (0x1b0f0, 0x1b1c0), `MMU_Free` (0x1b104),
`PMRUnrefPMR2` (0x1b160), `OSFreeMem` (0x1b1d0, 0x1b1dc),
`__ll_sc___cmpxchg_case_mb_4` (0x1b1f8), `PVRSRVDebugPrintf` (0x1b1b8,
0x1b24c).

```
DevmemIntUnreserveRange2(obj):
    heap = obj->heap                       ; +0x00
    mutex_lock(obj->lock)                  ; +0x18
    if (obj->count != 1) {                  ; +0x20
        PVRSRVDebugPrintf(... line 1690 ...)
        mutex_unlock(obj->lock)
        return 25                          ; cannot destroy while maps are live
    }
    mutex_unlock(obj->lock)
    MMU_Free([heap->[0]+8], obj->base, obj->size, heap->log2_page)
    for (page = 0; page < obj->size >> heap->log2_page; page++) {
        if (bitmap[page >> 3] & (1 << (page & 7))) {
            PMRUnrefPMR2(obj->pmr)          ; +0x30
            bitmap[page >> 3] &= ~(1 << (page & 7))
        }
    }
    OSFreeMem(obj->lock)                   ; mutex object
    obj->lock = NULL                       ; +0x18
    OSFreeMem(obj)                         ; reservation + bitmap (one alloc)
    /* heap reference count at [heap+0x30], atomic decrement;
       hits 0 -> further heap cleanup at 0x1b214 */
```

## 2. Release callback (0xa4b10) [OBS]

`_DevmemIntReserveRange2psReservationIntRelease` is a single relocated
call to `DevmemIntUnreserveRangeAndUnmapPMR2` (0x1ae3c). It performs no
cleanup itself.

## 3. DevmemIntUnreserveRangeAndUnmapPMR2 (0x1ae3c) [OBS]

```
DevmemIntUnreserveRangeAndUnmapPMR2(obj):
    err = DevmemIntUnmapPMR2(obj)          ; 0x1ae58 -> 0x1ae74
    if (err == 0)
        DevmemIntUnreserveRange2(obj)      ; 0x1ae64 -> 0x1b0bc
    return
```

Round 42 invariant confirmed: the VA range is only unreserved after a
successful unmap. If the unmap fails, nothing is freed and the object
stays valid.

## 4. Memory ownership map

| Allocation/resource | Owner | Acquired | Released | Conditional |
|---|---|---|---|---|
| Reservation object (0x40+bitmap) | type-42 handle | DevmemIntReserveRange2 | OSFreeMem in UnreserveRange2 | only when count==1 and unmap succeeded |
| Mutex object (+0x18) | reservation | ReserveRange2 | OSFreeMem in UnreserveRange2 | same |
| Bitmap (+0x40) | reservation | same allocation | same OSFreeMem | same |
| MMU VA reservation | reservation | MMU_Alloc | MMU_Free in UnreserveRange2 | same |
| Heap reference | reservation | ReserveRange2 (heap refcount at [heap+0x30]) | atomic decrement in UnreserveRange2 | same |
| Per-page PMR reference | reservation bitmap bit | MapPMR2 / UnmapPMR2 | PMRUnrefPMR2 per bit (unmap, unreserve) | per set bit |
| Type-42 handle | connection | AllocHandle in ReserveRange2 wrapper | callback via handle release | when client releases |

Handle ownership and memory ownership are separate: releasing the handle
runs the callback, but the callback only frees memory if unmap succeeded
and the count is 1.

## 5. Failure-path analysis

- Unreserve with count != 1: returns error 25, frees nothing
  [OBS].
- Unmap failure inside the callback: UnreserveRange2 is skipped; object
  and handle lifetime then depends on the handle-release framework
  [OBS for the skip, UNKNOWN for the handle outcome].
- Repeated unreserve: after a successful run the object is freed and
  +0x18 is NULL, so a second invocation would be a use-after-free unless
  the handle is gone (it is released by then) [INFERRED].

## 6. Unified lifecycle

| Stage | Mutex | +0x20 | +0x30 | Bitmap | PMR refs | GPU res | VA |
|---|---|---|---|---|---|---|---|
| Allocation | - | 1 | NULL | clear | none | 0 | reserved |
| Map | held | +1 | PMR | set per backed page | per page | +1 | reserved |
| Map rollback | held | -1 | NULL | cleared | released per page | -1 | reserved |
| Unmap | held | -1 | NULL | cleared | released per page | -1 | reserved |
| Unreserve (no PMR) | held/rel | must be 1 | NULL | cleared | none | - | freed |
| Unreserve (after unmap) | held/rel | must be 1 | NULL | clear | none left | - | freed |
| Unmap failure | held | unchanged | PMR | unchanged | unchanged | unchanged | reserved |
| Handle release | callback | - | - | - | - | - | - |

## 7. Remaining unknowns

- Handle-framework outcome when the release callback leaves the object
  alive after an unmap failure.
- The heap-destruction tail at 0x1b214 when the heap refcount reaches 0.
- Whether `mutex_destroy` is a no-op/inlined on this Linux build.

## 8. Safety

The vendor module remains untouched and running
(sha256 `6843bf0e...`). No build and no deployment this round.
