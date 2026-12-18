# Round 71 - DevmemSubAllocateAndMap call decode

## 1. DDK signature [DDK]

`services/shared/include/devicemem.h:344`

```c
PVRSRV_ERROR DevmemSubAllocateAndMap(IMG_UINT8 uiPreAllocMultiplier,
                                    DEVMEM_HEAP *psHeap,
                                    IMG_DEVMEM_SIZE_T uiSize,
                                    IMG_DEVMEM_ALIGN_T uiAlign,
                                    PVRSRV_MEMALLOCFLAGS_T uiFlags,
                                    const IMG_CHAR *pszText,
                                    DEVMEM_MEMDESC **ppsMemDescPtr,
                                    IMG_DEV_VIRTADDR *psDevVirtAddr);
```

## 2. Vendor call site 0x7a60c [OBS]

| Arg | Register | Value at the call |
|---|---|---|
| uiPreAllocMultiplier | w0 | 1 |
| psHeap | x1 | set earlier in the function (provenance not yet resolved) |
| uiSize | w2 | 0x38 (56) on the main path, 0x10000 on one branch |
| uiAlign | x3 | 0x10, `pages >> 3`, 0x10000 or 0 depending on the branch |
| uiFlags | x4 | set earlier (not in the inspected window) |
| pszText | x5 | NULL |
| ppsMemDescPtr | x6 | `x29 - 0x20` |
| psDevVirtAddr | x7 | `x29 - 0x10` |

The call returns an error in w0 which is stored and checked (`cbz w0,
0x7a6a8`), and the two outputs are consumed later by
`RGXSetFirmwareAddress` / `DevmemAcquireCpuVirtAddr`.

## 3. What is resolved

- The exact DDK signature and the register mapping of six of the eight
  parameters.
- The outputs are a `DEVMEM_MEMDESC` and an `IMG_DEV_VIRTADDR`.
- The allocation comes from a `DEVMEM_HEAP`, not directly from a
  reservation object - so the v2 reservation must be resolved to its heap
  (or its MMU context) earlier in the function.

## 4. Still unresolved

- Provenance of x1 (which heap) and the value of x4 (flags) - set before the
  inspected window.
- The reservation handle lookup and how the reservation relates to the heap
  used here.
- Therefore the RGXCreateFreeList2 backend and RGXTA3D command 15 are not
  implemented: two kernel allocation parameters would have to be guessed.

## 5. State

No source change. MM parity 48/49, RGXTA3D 14/17. Latest candidate
`ea73b43f923aafd5f5ff67ae12d7e2b520001a37eb738d9d24c48a387eac161c`.
The original vendor module is untouched and running
(sha256 `6843bf0e...`).

## 6. Next

Inspect 0x7a470-0x7a570 to recover x1 (heap) and x4 (flags) origins and the
reservation handle lookup, then implement.
