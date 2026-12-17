# Round 52 - type-42 creation and sparse MMU interface

## 1. Sparse MMU interface - RESOLVED [DDK]

`MMU_MapPages` (services/server/include/mmu_common.h:412,
services/server/common/mmu_common.c:2814):

```c
PVRSRV_ERROR MMU_MapPages(MMU_CONTEXT *psMMUContext,
                          PVRSRV_MEMALLOCFLAGS_T uiMappingFlags,
                          IMG_DEV_VIRTADDR sDevVAddrBase,
                          PMR *psPMR,
                          IMG_UINT32 ui32PhysPgOffset,
                          IMG_UINT32 ui32MapPageCount,
                          IMG_UINT32 *paui32MapIndices,
                          IMG_UINT32 uiLog2PageSize);
```

Findings:

- `paui32MapIndices` is a list of **PMR logical page indices**, not physical
  addresses. `NULL` means map contiguously from `ui32PhysPgOffset`.
- Physical addresses are resolved *inside* MMU_MapPages via
  `PMR_DevPhysAddr`, into stack arrays
  (`IMG_DEV_PHYADDR asDevPAddr[PMR_MAX_TRANSLATION_STACK_ALLOC]`,
  `IMG_BOOL abValid[...]`) with a heap fallback for large mappings.
- Unbacked (hole) pages are handled by the validity array inside
  MMU_MapPages; a caller that supplies an index list simply omits holes.
- The index array is consumed synchronously during the call, so a temporary
  allocation can be freed as soon as MMU_MapPages returns.
- Stock `DevmemIntMapPMR` (devicemem_server.c:657) maps contiguously:
  `MMU_MapPages(ctx, uiMapFlags, sAllocationDevVAddr, psPMR, 0,
  ui32NumDevPages, NULL, uiLog2HeapContiguity)`.
- The vendor's `DevmemIntMapPMR2` extends this: it calls `PMR_DevPhysAddr`
  per page into two temporary tables (8 bytes and 1 byte per page) and
  builds the index list for backed pages before calling MMU_MapPages.
  This is the vendor's addition, not a stock structure.

MMU_UnmapPages / MMU_UnmapPagesFast follow the same address-based interface.

## 2. Reservation creation - NOT IMPLEMENTED this round

The type-42 reservation creation function was not written. Only the object
and helpers from Round 51 exist (`PVR_DEVMEM_V2_RESERVATION`,
`PVR_DEVMEM_V2_ALLOC_SIZE`, bitmap helpers) in
`services/server/include/devicemem_server.h`.

Reason: session execution limit. The creation function needs the exact
MMU_Alloc argument order, the heap increment, the handle allocation with the
type-42 release callback and every rollback path - all documented in the
Round 43-50 reports but not yet coded.

## 3. State

- DDK local commit `78361c2` (Round 51); no new DDK commit this round.
- Registration parity: MM 40/49, RGXTA3D 14/17.
- Candidate from Round 51: `48385b0af989b44e7c234e41ad2335eaf96657415b5efb5775f762d749c0c994`
  (vermagic matches). No new candidate built.
- Original vendor module untouched and running (sha256 `6843bf0e...`).

## 4. Continuation point

Implement `PVRSRVBridgeDevmemIntReserveRange2`'s KM backing
(type-42 creation) in `services/server/common/devicemem_server.c` following
the vendor sequence: OSAllocZMem(0x40 + ceil(pages/8)) -> OSAllocMem(0x20)
mutex + __mutex_init -> field init -> heap atomic increment -> MMU_Alloc ->
handle allocation. Then Map/Unmap/Unreserve and handlers 45-48.
