# Round 43 - type-42 object layout and bridge implementation

## 1. Method

AArch64 disassembly of the preserved vendor `pvrsrvkm.ko` plus
relocation resolution (section symbol + addend) over `.rela.text`.
Module-relative addresses. No source changes were made.

## 2. Type-42 allocation inside DevmemIntReserveRange2 (0x1b278) [OBS]

At 0x1b52c..0x1b544:

```
w8  = [psHeap + 0x34]          ; log2 page size
x8  = reservation_size >> w8  ; number of pages
tst x8, #7
ubfx x8, x8, #3, #29
cinc w8, w8, ne               ; ceil(pages / 8)
w0  = w8 + 0x40
bl  OSAllocZMem               ; ZEROED allocation, result -> x24
```

So the v2 reservation object is:

- **0x40 bytes of header**, followed by
- **one byte per 8 pages** of the reservation (a mapped-page bitmap,
  zero-initialized).

Immediately afterwards (0x1b550..0x1b580):

```
bl OSAllocMem(0x20)            ; separate 32-byte object
str x0, [x24 + 0x18]           ; stored in the header
bl __mutex_init               ; initialized as a mutex
```

and then the range is reserved with `MMU_Alloc` (0x1b5bc), using the heap's
page size and the reservation base.

## 3. Reconstructed field table (observed only)

| Offset | Size | Interpretation | Evidence | Confidence |
|---|---:|---|---|---|
| +0x08 | 8 | value from stack (base or size argument) | `stp x8, x20, [x24, #8]` at 0x1b598 | observed store |
| +0x10 | 8 | x20 = size (same register used for `size >> log2`) | 0x1b530 / 0x1b598 | observed |
| +0x18 | 8 | pointer to the 32-byte mutex object | 0x1b558 | observed |
| +0x20 | 4 | constant 1 (state or reference count) | 0x1b58c | observed store |
| +0x28 | 8 | x23 (heap or flags argument) | 0x1b588 | observed store |
| +0x38 | 8 | pointer to +0x40 (list node / bitmap start) | 0x1b59c | observed |
| +0x40 | ceil(pages/8) | mapped-page bitmap (zeroed) | allocation size | observed |

## 4. Comparison with the stock DDK [DDK]

Stock `DEVMEMINT_RESERVATION` (devicemem_server.c:129):

```c
struct _DEVMEMINT_RESERVATION_ {
   struct _DEVMEMINT_HEAP_ *psDevmemHeap;
   IMG_DEV_VIRTADDR sBase;
   IMG_DEVMEM_SIZE_T uiLength;
};
```

24 bytes, no mutex, no bitmap, no PMR state; `DevmemIntReserveRange`
allocates it with `OSAllocMem`.

**Answer to the central question: the vendor type-42 object cannot be
represented by the existing `DEVMEMINT_RESERVATION`.** It is a distinct
structure. The minimum additional state is:

- a 32-byte mutex-protected sub-object (per-reservation lock),
- a mapped-page bitmap sized from the reservation length,
- stored heap/base/length and mapping state, plus a list node.

## 5. Release lifecycle (from round 42, still valid)

- Type-42 release callback `_DevmemIntReserveRange2psReservationIntRelease`
  (0xa4b10) -> `DevmemIntUnreserveRangeAndUnmapPMR2` (0x1ae3c) ->
  `DevmemIntUnmapPMR2` (0x1ae74), then `DevmemIntUnreserveRange2`
  (0x1b0bc) only if the unmap succeeded.
- Type-11 release -> `DevmemXIntUnreserveRange` (0x19e30).

## 6. Implementation

**No wrappers were implemented this round.** The v2 API needs the
vendor-specific object above (bitmap + mutex + mapping state), whose full
field map and bitmap update rules are not yet decoded; writing it from
partial evidence would be speculation, which the round forbids.

Registration parity is unchanged: **MM 40/49, RGXTA3D 14/17.**

## 7. Facts versus inferences

Observed facts: allocation sizes and zeroing, mutex creation, MMU_Alloc,
the stored fields, both release-callback targets and the teardown order.

DDK source facts: the stock reservation is 24 bytes with three fields.

Inference (not proven): that the bitmap at +0x40 tracks mapped pages and
that +0x20 is a state field. These are consistent with the unmap-before-
unreserve teardown.

## 8. Next experiment

Decode `DevmemIntMapPMR2` (0x1a748) and `DevmemIntUnmapPMR2` (0x1ae74)
bitmap updates to confirm the field meanings, then implement the v2 object
in the DDK source.

## 9. Safety

The vendor module was not modified, not unloaded and not replaced; its
sha256 (`6843bf0e...`) is unchanged and it remains the running module.
