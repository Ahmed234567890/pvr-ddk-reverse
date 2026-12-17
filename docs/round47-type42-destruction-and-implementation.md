# Round 47 - type-42 destruction semantics

## 1. Part A - the count-zero branch, resolved [OBS]

Relocations in `DevmemIntUnmapPMR2` at 0x1af8c..0x1afb8 resolve to:

- format string (0x26b4b):
  `"%s(): Failed to release the device memory reservation, reference count has underflowed."`
- function name (0x12350): `DevmemIntReservationReleaseUnlocked`

Control flow:

```
w8 = [obj+0x20] - 1
[obj+0x30] = NULL
if (w8 != 0) { [obj+0x20] = w8; }
else {
    PVRSRVDebugPrintf(severity 2, line 446,
        "DevmemIntReservationReleaseUnlocked(): Failed to release the
         device memory reservation, reference count has underflowed.");
}
mutex_unlock([obj+0x18])
return 0
```

Meaning: the zero case is an **invariant-violation guard**, not a valid
final-release condition and not a reference-count decrement to zero. The
count is deliberately *not* stored when it would reach zero. Execution
continues: the error is only logged, then the mutex is released and the
function returns 0.

This confirms the Round 46 model: `+0x20` starts at 1 (the reservation's
own reference, released by `DevmemIntReservationReleaseUnlocked`), each
mapping adds one, and an unmap must leave at least one. Reaching zero means
an unbalanced unmap.

### All proven accesses to +0x20

| Address | Op | Value | Locked | Context |
|---|---|---|---|---|
| ReserveRange2 (store) | str w | 1 | no | allocation |
| MapPMR2 0x1a9b0 | ldr w | current | yes | before mapping |
| MapPMR2 0x1a9b4 | cmp | == INT_MAX -> error | yes | overflow guard |
| MapPMR2 0x1aa14 | str w | old + 1 | yes | successful map path |
| MapPMR2 0x1ad64..0x1adb0 | ldr/sub/str | old - 1 if != 0 | yes | rollback |
| UnmapPMR2 0x1af7c..0x1afd4 | ldr/sub/str | old - 1 if != 0 | yes | normal unmap |
| UnmapPMR2 0x1af8c..0x1afc4 | underflow guard | logs, does not store | yes | invariant violation |

No other reads or writes exist in the v2 KM functions.

## 2. Parts B-F - not completed

`DevmemIntUnreserveRange2` (0x1b0bc) cleanup, the release-callback call
graph, the backend implementation and handlers 45-48 were not completed in
this session. The evidence standard for the ownership/cleanup rules is not
yet met, and the round requires stopping before an unsafe assumption.

Registration parity remains MM 40/49, RGXTA3D 14/17. No build was made.

## 3. Preserved facts

- Type-42 object: heap +0x00, base +0x08, size +0x10, mutex +0x18,
  count +0x20, flags +0x28, PMR +0x30, bitmap +0x38, bitmap storage +0x40.
- Map: whole-PMR only, mutex-protected, rejects when PMR already set,
  per-page PMR references tracked in the bitmap (LSB-first,
  `page>>3` / `1<<(page&7)`).
- Unmap: sparse and non-sparse MMU paths differ, per-set-bit
  `PMRUnrefPMR2` then bit clear, `PMRGpuResCountDecr`, PMR unlocks,
  PMR pointer cleared, count decremented, underflow guarded.
- Release order: unmap first, unreserve only on success (Round 42).
- Original vendor module untouched and running
  (sha256 `6843bf0e...`).

## 4. Next experiment

Decode `DevmemIntUnreserveRange2` (0x1b0bc) cleanup call graph (mutex
destroy, bitmap/object frees, `MMU_Free`, heap release, handle release),
reconcile the lifecycle table, then implement the backend and handlers
45-48.
