# Round 65 - X reservation creation backend

## 1. Files changed (DDK local commit 4193906)

- `services/server/include/devicemem_server.h`
- `services/server/common/devicemem_server.c`

The type-42 implementation and MM commands 45-48 were not touched.

## 2. X reservation structure

```c
typedef struct _PVR_DEVMEM_X_RESERVATION_
{
    DEVMEMINT_HEAP *psHeap;        /* +0x00 */
    IMG_DEV_VIRTADDR sBase;        /* +0x08 */
    IMG_DEVMEM_SIZE_T uiSize;      /* +0x10 */
    struct mutex *psLock;         /* +0x18 */
    IMG_UINT64 *pui64PageArray;    /* +0x20 */
    IMG_UINT64 aui64Pages[];       /* +0x28 */
} PVR_DEVMEM_X_RESERVATION;
```

Compile-time checks: `sizeof == 0x28`, `aui64Pages @ 0x28`,
`psLock @ 0x18`. Allocation size `PVR_DEVMEM_X_ALLOC_SIZE(pages)` =
`0x28 + pages * 8` in 64-bit arithmetic (the vendor computes it in 32
bits at 0x19b7c-0x19b80).

## 3. DevmemXIntReserveRange implementation

Followed the vendor KM 0x198e0:

| Vendor | Our code |
|---|---|
| heap cmpxchg increment with INT_MAX guard (0x19b40-0x19b70) | `DevmemIntHeapAcquire()` |
| `pages = size >> [heap+0x34]` (0x19b74-0x19b78) | `uiAllocationSize >> ui32Log2PageSize`, 32-bit range checked |
| `OSAllocZMem(0x28 + pages*8)` (0x19b84) | same, 64-bit size arithmetic |
| `OSAllocMem(0x20)` + `__mutex_init` (0x19b94-0x19bc0) | `OSAllocMem` + `mutex_init` |
| `+0x08 base, +0x10 size, +0x20 = obj+0x28` (0x19bc8-0x19bcc) | same |
| `MMU_Alloc(ctx, size, &actual, 0, 0, &base, log2)` (0x19bf0) | same argument order |
| `+0x00 heap`, output pointer (0x19bfc-0x19c00) | same |
| rollback: free object/mutex, heap decrement | reverse-order cleanup |

Additional check: rejects `uiActualSize != uiAllocationSize` (defensive;
`MMU_Alloc` does not change the actual size in this DDK).

## 4. Failure-path ownership

| Failure point | Object | Mutex | Heap ref | Action |
|---|---|---|---|---|
| Heap acquire fails | - | - | not taken | return overflow |
| Object allocation | - | - | held | release heap |
| Mutex allocation | held | - | held | free object, release heap |
| `MMU_Alloc` / size mismatch | held | held | held | free mutex, free object, release heap |

No resource is released that was not acquired, and the heap reference is
released exactly once. No `mutex_destroy` (vendor does not use it).

## 5. Build

DDK build succeeded. `DevmemXIntReserveRange` is present at 0x19ab8;
all type-42 backend and bridge symbols remain.

vermagic:
`4.14.199-27418755-abA032FXXS9CZA2 SMP preempt mod_unload modversions aarch64`

candidate SHA256:
`3746edadbb337b52625ad4983c31da902f359536d9bf48cadfce5f11f0631c6f`

## 6. Remaining X backend functions

- `DevmemXIntUnreserveRange` (teardown details still being decoded)
- `DevmemXIntMapPages`
- `DevmemXIntUnmapPages`

MM bridge commands 40-43 are still unregistered (parity MM 44/49,
RGXTA3D 14/17).

## 7. Safety

The original vendor module is untouched and running
(sha256 `6843bf0e...`); the candidate was not loaded or deployed.
