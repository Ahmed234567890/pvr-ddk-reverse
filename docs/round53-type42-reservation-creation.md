# Round 53 - type-42 reservation creation backend

## 1. Source files modified

- `services/server/include/devicemem_server.h`
  - declared `DevmemIntReserveRange2()` (Round 51 object and helpers
    preserved unchanged).
- `services/server/common/devicemem_server.c`
  - implemented `DevmemIntReserveRange2()`.

No other source changed. `DEVMEMINT_RESERVATION` was not modified.

## 2. Heap reference: reusing the DDK implementation [DDK]

The vendor's `[heap+0x30]` reference pair is the DDK's existing heap
reference count:

- `DevmemIntHeapAcquire()`: `OSAtomicAddUnless(&uiRefCount, 1,
  DEVMEMHEAP_REFCOUNT_MAX)` with `DEVMEMHEAP_REFCOUNT_MAX = IMG_INT32_MAX`
  - the same INT_MAX guard as the vendor cmpxchg loop.
- `DevmemIntHeapRelease()`: `OSAtomicSubtractUnless(&uiRefCount, 1,
  DEVMEMHEAP_REFCOUNT_MIN)` and the message
  `"%s(): Failed to acquire the device memory heap, reference count has
  underflowed."` - byte-identical to the string recovered from the vendor
  binary in Round 50.

No new heap field or custom atomic loop was added: the existing helpers are
the verified equivalent.

## 3. Implemented creation sequence

`DevmemIntReserveRange2(heap, devVA, size, pmr_flag_mask, **reservation)`:

1. Parameter validation; output set to NULL.
2. `page_count = size >> log2_page`; reject size 0 or page count above
   32 bits (`> 0xFFFFFFFF`).
3. `bitmap_bytes = (pages >> 3) + ((pages & 7) ? 1 : 0)` - no overflow is
   possible with the 32-bit page count.
4. `DevmemIntHeapAcquire()` (INT_MAX guarded; failure →
   `PVRSRV_ERROR_REFCOUNT_OVERFLOW`).
5. `OSAllocZMem(0x40 + bitmap_bytes)` - object plus zeroed bitmap.
6. `OSAllocMem(sizeof(struct mutex))` + `mutex_init()`.
7. `MMU_Alloc(mmu_context, size, &actual_size, 0, 0, &devVA, log2_page)`.
8. Field initialisation: heap, base (MMU-returned), size (actual),
   mutex pointer, lifecycle count 1, PMR flag mask, PMR NULL,
   bitmap pointer = object + 0x40.

## 4. Failure-path ownership

| Failure point | Object | Mutex | Heap ref | Action |
|---|---|---|---|---|
| Heap acquire fails | - | - | not taken | return overflow |
| Object allocation | - | - | held | free none, release heap |
| Mutex allocation | held | - | held | free object, release heap |
| `MMU_Alloc` | held | held | held | free mutex, free object, release heap |

Cleanup order is the reverse of acquisition
(`OSFreeMem(mutex)` → `OSFreeMem(object)` → `DevmemIntHeapRelease`), and no
resource is released that was not acquired. No `mutex_destroy()` is used,
matching the vendor path.

## 5. Build and verification

DDK build (`Makefile.rogue kbuild`, sharkl3/sprd config) completed:

- `DevmemIntReserveRange2` present in the module (`nm`: T at 0x18fc4).
- type-42 layout assertions from Round 51 still compile.
- vermagic:
  `4.14.199-27418755-abA032FXXS9CZA2 SMP preempt mod_unload modversions aarch64`
- candidate SHA256:
  `56e4c957173363024b175a402ad81f47d7394583e5866ae25d8cea2f42e23ef4`

Registration parity unchanged: MM 40/49, RGXTA3D 14/17.

## 6. Remaining limitations

- The function is not reachable at runtime: no bridge handler registers it
  yet, and there is no in-tree type-42 destruction path
  (`DevmemIntUnreserveRange2`, the release callback) in this build. It
  cannot leak in normal operation because nothing can call it.
- `MapPMR2`, `UnmapPMR2`, `UnreserveRange2`, the release callback and
  handlers 45-48 remain unimplemented.

## 7. Safety

The original vendor module was not touched, unloaded or replaced; the
candidate was not loaded. It is still the running module
(sha256 `6843bf0e...`).
