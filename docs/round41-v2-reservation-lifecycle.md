# Round 41 - Devmem v2 reservation lifecycle

## 1. Results obtained this round

### ABI discrepancy resolved [OBS]

Full disassembly of `PVRSRVBridgeDevmemIntMapPMR2` shows:

```
ldp x22, x20, [x1]     ; x22 = IN+0x00, x20 = IN+0x08
ldr x21, [x1, #0x10]   ; x21 = IN+0x10
mov x2, x22 ; lookup type 9   -> IN+0x00 = DEVMEMINT_HEAP
mov x2, x21 ; lookup type 42  -> IN+0x10 = v2 reservation object
mov x2, x20 ; lookup type 4   -> IN+0x08 = PHYSMEM_PMR
```

So the client layout is `server_heap@0x00, pmr@0x08, reservation@0x10`,
exactly as declared in Mesa. The round-40 note "vendor wrapper reads the
heap handle at IN+0x10" was a documentation error in that table; it is
retracted here. Handle types 9 (heap), 42 (v2 reservation), 4 (PMR) are
confirmed from the lookup immediates.

### KM function locations [OBS]

The v2 KM functions are real functions in the module's shared-services
code (not veneers):

| Function | Address |
|---|---:|
| DevmemIntMapPMR | 0x1a740 |
| DevmemIntMapPMR2 | 0x1a748 |
| DevmemIntUnmapPMR2 | 0x1ae74 |
| DevmemIntUnreserveRangeAndUnmapPMR2 | 0x1ae3c |
| DevmemIntUnreserveRange2 | 0x1b0bc |
| DevmemIntReserveRange2 | 0x1b278 |

`DevmemIntUnreserveRangeAndUnmapPMR2` (0x1ae3c) is short: it calls a
helper (0x1ae58) with the reservation object, and only when that returns 0
calls a second helper (0x1ae64) on the same object - i.e. a conditional
two-stage teardown.

## 2. What is NOT complete

The full decode of the v2 reservation object (type 42) - its allocation,
internal fields, callbacks, mapping state and release ordering - and the
implementation of the six wrappers. The round requires these to be proven,
not guessed, and the remaining analysis does not fit in this session.

## 3. Preserved state

- No source changes were made this round.
- Registration counts unchanged: MM 40/49, RGXTA3D 14/17.
- The vendor module is untouched and running; no candidate was built.
- Original module sha256:
  `6843bf0ee967ba623dc5038e1967f0769c083f18b6a0c5b91f4ddfdf19486d2c`.

## 4. Exact next action

Continue the disassembly of `DevmemIntReserveRange2` (0x1b278) ->
`DevmemIntMapPMR2` (0x1a748) -> `DevmemIntUnmapPMR2` (0x1ae74) ->
`DevmemIntUnreserveRangeAndUnmapPMR2` (0x1ae3c) -> `DevmemIntUnreserveRange2`
(0x1b0bc), recording the type-42 object's allocation site
(`PVRSRVAllocHandleUnlocked` with type 42), its release callback, and the
fields accessed, then implement.
