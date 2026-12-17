# Round 54 - type-42 unreserve backend

## 1. Round 53 creation audit

### A1. Allocation/reference ordering

Vendor instruction order (`DevmemIntReserveRange2`, 0x1b278):

1. heap reference atomic increment (0x1b4d0),
2. `OSAllocZMem` for the object (0x1b544),
3. `OSAllocMem(0x20)` + `__mutex_init` (0x1b550..0x1b580),
4. field stores (+0x28, +0x20 = 1, +0x08, +0x10, +0x38) (0x1b588..0x1b59c),
5. `MMU_Alloc` (0x1b5bc).

Round 53 implementation order: heap acquire, `OSAllocZMem`, mutex alloc/init,
`MMU_Alloc`, field init.

Assessment: the **acquisition order matches** (heap reference first, then
object, then mutex, then MMU). The only difference is that fields are
written after `MMU_Alloc` succeeds instead of before. This is intentional
and safe: the object is zeroed, the vendor's pre-MMU stores are either
overwritten by MMU outputs or used as inputs to `MMU_Alloc`, and storing
after success means a failed MMU allocation never leaves a partially
initialised object to be freed. Rollback remains exact.

### A2. Requested versus actual size

- `MMU_Alloc` (mmu_common.c:2680) validates `puActualSize` is non-NULL and
  rejects non page-granular sizes; it **never writes** `*puActualSize` in
  this DDK. Actual size therefore equals the requested size.
- The bitmap is sized from the requested page count, so it always covers
  every page that destruction can scan.
- Defensive hardening added: creation now rejects
  `uiActualSize != uiAllocationSize` after `MMU_Alloc`, so a future MMU
  implementation cannot silently undersize the bitmap.
- Address input semantics: the caller supplies the device VA; `MMU_Alloc`
  validates and uses it (the vendor passes a pointer to the same value).
- Size must be non-zero and its page count must fit 32 bits (checked);
  the page count and bitmap-size arithmetic cannot overflow.

## 2. Files and functions modified

- `services/server/common/devicemem_server.c`
  - `DevmemIntReserveRange2()`: added the actual-size consistency check.
  - `DevmemIntUnreserveRange2()`: new implementation.
- `services/server/include/devicemem_server.h`
  - declared `DevmemIntUnreserveRange2()`.

## 3. DevmemIntUnreserveRange2

Sequence implemented (matching the vendor 0x1b0bc):

1. save heap, mutex, base, size and log2 page size,
2. `mutex_lock` the reservation mutex,
3. require lifecycle count == 1; otherwise unlock and return
   `PVRSRV_ERROR_RETRY`,
4. `mutex_unlock` (the vendor does not hold it across `MMU_Free`),
5. `MMU_Free(mmu_ctx, base, size, log2_page)`,
6. scan pages 0..(size >> log2) - 1:
   - if the bitmap bit is set: `PMRUnrefPMR` once, then clear the bit,
7. `OSFreeMem(mutex)`, set `+0x18 = NULL`,
8. `OSFreeMem(reservation)` (bitmap is inside the same allocation),
9. `DevmemIntHeapRelease(heap)`.

Notes:

- `MMU_Free` returns void in this DDK, so there is no return value to
  preserve (the vendor also ignores it).
- `PMRUnrefPMR2` is a vendor-only variant; the preserved DDK provides
  `PMRUnrefPMR` (returns `PVRSRV_ERROR`). Its result is ignored, matching
  the vendor call site, which does not check it.
- No `mutex_destroy` is used (the vendor does not import it and Linux 4.14
  makes it a no-op without `CONFIG_DEBUG_MUTEXES`).
- The object is not freed when the count check fails.

## 4. Error value 25

Vendor error 25 maps to `PVRSRV_ERROR_RETRY` (the DDK error enumerant at
that index, computed from `include/pvrsrv_errors.h`). This is consistent
with the handle framework's retry handling
(`PVRSRVIsRetryError`), which keeps the handle and the release callback for
a later attempt.

## 5. Ownership table

| Resource | Acquisition | Destruction | Conditional |
|---|---|---|---|
| Reservation + bitmap | `OSAllocZMem` (creation) | `OSFreeMem` (destruction) | count == 1 |
| Mutex allocation | `OSAllocMem` (creation) | `OSFreeMem` (destruction) | count == 1 |
| MMU VA range | `MMU_Alloc` (creation) | `MMU_Free` (destruction) | count == 1 |
| Heap reference | `DevmemIntHeapAcquire` | `DevmemIntHeapRelease` | count == 1 |
| Per-page PMR references | future `MapPMR2` | `PMRUnrefPMR` per set bit (destruction/unmap) | per set bit |

## 6. Build verification

- DDK build (`Makefile.rogue kbuild`, sharkl3/sprd config) succeeded; no
  compile errors.
- `nm` on the candidate:
  - `DevmemIntReserveRange2` T @ 0x18fc4
  - `DevmemIntUnreserveRange2` T @ 0x1939c
- vermagic:
  `4.14.199-27418755-abA032FXXS9CZA2 SMP preempt mod_unload modversions aarch64`
- candidate SHA256:
  `55890cb2217da00ff863e7a07d462930d79e2dc08c373e2195b0f277c155712a`

Registration parity unchanged: MM 40/49, RGXTA3D 14/17.

## 7. Remaining limitations

- Neither function is reachable at runtime yet: no bridge handler registers
  them and the type-42 release callback is not implemented, so nothing can
  call them.
- `MapPMR2`, `UnmapPMR2`, the release callback and handlers 45-48 remain
  unimplemented.

## 8. Next continuation point

Implement the release callback pair
(`_DevmemIntReserveRange2psReservationIntRelease` ->
`DevmemIntUnreserveRangeAndUnmapPMR2`) together with `UnmapPMR2`, then
`MapPMR2` and the four bridge handlers.

## 9. Safety

The original vendor module was not touched, unloaded or replaced; the
candidate was not loaded. It remains the running module
(sha256 `6843bf0e...`).
