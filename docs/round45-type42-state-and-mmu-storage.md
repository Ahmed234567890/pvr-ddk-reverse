# Round 45 - type-42 state and trailing MMU storage resolved

## 1. Method

AArch64 disassembly of the vendor `pvrsrvkm.ko` with relocation-resolved
calls. Module-relative offsets. No source changes.

## 2. Trailing storage: a per-page PMR-reference bitmap [OBS, corrected]

Round 44 concluded the trailing storage was not a bitmap because no byte
accesses to `[x19+0x38]` storage appeared. That grep missed **indirect**
accesses through the pointer. In `DevmemIntMapPMR2`:

```
1ab08: ldr  x8, [x19, #0x38]     ; trailing storage base
1ab0c: ubfx x24, x21, #3, #29    ; byte index = page >> 3
1ab10: ldrb w8, [x8, x24]
1ab14: and  x9, x21, #7
1ab18: lsl  x27, x23, x9         ; bit = 1 << (page & 7)
1ab1c: tst  x27, x8
      (if set:)
1ab24:   ldr x0, [x19, #0x30]    ; previous PMR
1ab28:   bl  PMRUnrefPMR2
1ab30:   ldrb w9, [x8, x24]
1ab34:   bic  w9, w9, w27       ; clear bit
1ab38:   strb w9, [x8, x24]
1ab3c: ldrb w8, [x26, x21]      ; per-page physical entry
1ab40: cbz  w8, next            ; page not backed -> skip
1ab44: bl  PMRRefPMR2
1ab50:   ldrb w9, [x8, x24]
1ab54:   orr  w9, w9, w27      ; set bit
1ab58:   strb w9, [x8, x24]
```

So: **one bit per page, LSB-first within each byte**, tracking pages for
which a PMR reference is held. Re-mapping a page first releases the old
reference and clears its bit; backed pages then take a fresh reference and
set their bit. This exactly explains the allocation size
`ceil(pages/8)` bytes and the `+0x38 -> +0x40` self-pointer.

Round 44's "not a bitmap" statement is corrected here.

## 3. MMU storage relationship [OBS]

The `MMU_Alloc` call in `DevmemIntReserveRange2` is:

```
MMU_Alloc(x25 /*MMU ctx*/, x20 /*size*/, &sp+8, 0 /*prot*/, 0 /*align*/,
          &sp+0x10, w6 /*heap log2 page size*/)
```

The `+0x38`/`+0x40` pointer is **not** an argument. The trailing storage is
owned by the reservation object itself (the PMR bitmap), not by the MMU
subsystem. `MMU_Alloc` output (base at sp+0x10) is stored at object +0x08,
and the actual size at sp+8 is stored at +0x10.

## 4. `+0x20` is a map reference count [OBS]

In `DevmemIntMapPMR2`:

```
1a9a8: ldr x8, [x19, #0x30]; cbnz x8 -> error    ; already mapped rejected
1a9b0: w8 = [x19, #0x20]
1a9b4: cmp w8, #0x7fffffff; b.ne continue         ; overflow rejected at INT_MAX
...
1aa0c: w8 = w8 + 1;  str w8, [x19, #0x20]         ; increment on map
...
1ad64: w8 = [x19, #0x20]; w8 = w8 - 1             ; rollback
1ad6c: b.ne keep;  (if zero -> further cleanup)
1adb0: str w8, [x19, #0x20]
```

So `+0x20` is not a boolean or a bit field: it is a 32-bit mapping count,
bounded by `INT_MAX`, incremented when a mapping is established and
decremented when it is rolled back or released. `1` means mapped once.

## 5. Final object model

| Offset | Size | Field | Evidence | Confidence |
|---|---:|---|---|---|
| +0x00 | 8 | heap pointer | `[heap+0x34]` page-size read | observed |
| +0x08 | 8 | reservation base | `MMU_Alloc` output stored | observed |
| +0x10 | 8 | reservation size | size checks | observed |
| +0x18 | 8 | mutex object pointer | `mutex_lock/unlock` | observed |
| +0x20 | 4 | mapping reference count | INT_MAX check, inc/dec | observed |
| +0x28 | 8 | PMR flag compatibility mask | compared with `PMR_Flags` | observed |
| +0x30 | 8 | mapped PMR pointer | set on map, cleared on unmap | observed |
| +0x38 | 8 | PMR-reference bitmap pointer (`= object+0x40`) | ldrb/strb users | observed |
| +0x40 | ceil(pages/8) | PMR-reference bitmap | bit ops above | observed |

## 6. Comparison with the stock DDK [DDK]

The stock model uses a 24-byte `DEVMEMINT_RESERVATION` plus a separate
`DEVMEMINT_MAPPING {reservation, PMR, num pages}`. The vendor model folds
the mapping into the reservation, adds a per-reservation mutex, a map
reference count and a per-page PMR-reference bitmap (which the stock model
does not have - it assumes one PMR reference per mapping object).

## 7. Implementation status

No wrappers implemented. The object model and the map path are now
resolved, but the complete `DevmemIntUnmapPMR2` release sequence (PMR
reference release per page through the bitmap, GPU resource count
decrement, lock ordering on every failure path) still needs the same
instruction-level treatment before code is written. The round's rule is
correctness over registration count.

Registration parity unchanged: MM 40/49, RGXTA3D 14/17.

## 8. Next experiment

Decode `DevmemIntUnmapPMR2` (0x1ae74) completely - bitmap scan/clear loop,
PMR unrefs, `PMRGpuResCountDecr`, lock/unlock order - then implement the
v2 backend and the four bridge handlers (45-48).
