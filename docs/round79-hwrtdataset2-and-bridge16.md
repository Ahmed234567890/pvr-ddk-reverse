# Round 79 - RGXCreateHWRTDataSet2 and RGXTA3D bridge command 16

Vendor function `RGXCreateHWRTDataSet2` at KM `0x790d4`, bridge
`PVRSRVBridgeRGXCreateHWRTDataSet2` at `0xab2c8`, destroy pair
`RGXDestroyHWRTData_aux` `0x7a1a0` / `RGXDestroyHWRTDataSet` `0x7a278`.
Analysis only; no vendor binaries are included.

## 1. Client ABI (146 bytes in, 12 bytes out)

From the client `pvr_srv_rgx_create_hwrt_dataset_cmd` (packed):

| Offset | Size | Field |
|---|---|---|
| 0x00 | 8 | flipped_multi_sample_ctl |
| 0x08 | 8 | multi_sample_ctl |
| 0x10 | 8 | hwrt_reservation (type-42 handle) |
| 0x18 | 8 | pm_mlist_dev_addrs (2 x IMG_DEV_VIRTADDR) |
| 0x20 | 8 | rtc_dev_addrs (1) |
| 0x28 | 8 | rgn_header_dev_addrs (2) |
| 0x30 | 8 | tail_ptrs_dev_addrs (1) |
| 0x38 | 8 | vheap_table_dev_adds (1) |
| 0x40 | 8 | hwrt_dataset (user array for 2 output handles) |
| 0x48 | 8 | free_lists (2 handles) |
| 0x50 | 4 | isp_merge_lower_x |
| 0x54 | 4 | isp_merge_lower_y |
| 0x58 | 4 | isp_merge_scale_x |
| 0x5c | 4 | isp_merge_scale_y |
| 0x60 | 4 | isp_merge_upper_x |
| 0x64 | 4 | isp_merge_upper_y |
| 0x68 | 4 | isp_mtile_size |
| 0x6c | 4 | mtile_stride |
| 0x70 | 4 | ppp_screen |
| 0x74 | 4 | rgn_header_size |
| 0x78 | 4 | te_aa |
| 0x7c | 4 | te_mtile1 |
| 0x80 | 4 | te_mtile2 |
| 0x84 | 4 | te_screen |
| 0x88 | 4 | tpc_size |
| 0x8c | 4 | tpc_stride |
| 0x90 | 2 | max_rts |

Output: `{ u64 hwrt_dataset_user_ptr; u32 error; }` (12 bytes). The kernel
echoes the user array pointer and copies the two created handles into it.

## 2. KM signature (29 arguments)

Derived from the bridge call site (`0xab650`-`0xab708`) and the callee's
register/stack reads. `RGXMKIF_NUM_GEOMDATAS = 1`,
`RGXMKIF_NUM_RTDATAS = 2`, `RGXFW_MAX_FREELISTS = 2`.

| # | Argument | Source |
|---|---|---|
| 1 | psConnection | bridge x0 |
| 2 | psDeviceNode | OSGetDevNode(psConnection) |
| 3 | IMG_DEV_VIRTADDR *psVHeapTableDevVAddr | client vheap array (1) |
| 4 | PVR_DEVMEM_V2_RESERVATION *psReservation | client hwrt_reservation handle |
| 5 | RGX_FREELIST **apsFreeLists | client free_lists handles (2) |
| 6 | ui32ScreenPixelMax | ppp_screen |
| 7 | ui64MultiSampleCtl | multi_sample_ctl |
| 8 | ui64FlippedMultiSampleCtl | flipped_multi_sample_ctl |
| 9 | ui32TPCStride | tpc_stride |
| 10 | IMG_DEV_VIRTADDR *psTailPtrsDevVAddr | tail array (1) |
| 11 | ui32TPCSize | tpc_size |
| 12 | ui32TEScreen | te_screen |
| 13 | ui32TEMTILE1 | te_mtile1 |
| 14 | ui32TEMTILE2 | te_mtile2 |
| 15 | ui32TEAA | te_aa |
| 16 | ui32MTileStride | mtile_stride |
| 17 | ui32ISPMergeLowerX | isp_merge_lower_x |
| 18 | ui32ISPMergeLowerY | isp_merge_lower_y |
| 19 | ui32ISPMergeUpperX | isp_merge_upper_x |
| 20 | ui32ISPMergeUpperY | isp_merge_upper_y |
| 21 | ui32ISPMergeScaleX | isp_merge_scale_x |
| 22 | ui32ISPMergeScaleY | isp_merge_scale_y |
| 23 | IMG_DEV_VIRTADDR *psPMMListDevVAddr | pm_mlist array (2) |
| 24 | IMG_DEV_VIRTADDR *psRgnHeaderDevVAddr | rgn header array (2) |
| 25 | IMG_DEV_VIRTADDR *psRTCDevVAddr | rtc array (1) |
| 26 | ui32RgnHeaderSize | rgn_header_size |
| 27 | ui32ISPMtileSize | isp_mtile_size |
| 28 | ui16MaxRTs | max_rts |
| 29 | RGX_KM_HW_RT_DATASET **ppsKMHWRTDataSet | bridge local dataset array (2) |

Note the order is not the client struct order: MSC/flipped MSC are register
arguments 7/8 while TPC stride/size are 9/11, and the array arguments are
interleaved.

## 3. Handle lookups

| Client field | Vendor type | Local symbolic type | Notes |
|---|---|---|---|
| hwrt_reservation | 42 | DEVMEMINT_RESERVATION2 | acquire/release via the reservation lifecycle helpers |
| free_lists[0] | 14 | RGX_FREELIST | ref held by each created HWRTData |
| free_lists[1] | 14 | RGX_FREELIST | same |

Each handle lookup takes a lookup reference that is released at bridge
exit. The reservation's lifecycle reference (taken by
`AcquireValidateRefCriticalBuffer`) and the PMR reference are owned by the
common cookie until the last HWRTData is destroyed.

## 4. Validation and MList sizing

1. `ValidateFreeListSizes(apsFreeLists, &max0, &max1)` (`0x7f9b8`) simply
   returns `ui32MaxFLPages` of both free lists (`+0x28` in the v2 object).
2. `RGXCalcMListSize(max0 << 12, max1 << 12)` (`0x7f978`):
   `pages = max(sum >> 21, 1)`, `blocks = max(pages >> 9, 1)`,
   `groups = max(blocks >> 10, 1)`,
   result `= (((pages + blocks + groups) * 8) + 0xfff) & 0xfffff000`.
3. `AcquireValidateRefCriticalBuffer(reservation, MListSize * 2, &PMR, &base)`.
4. `ValidatePMAddrs` (`0x7ff4c`) checks that each first address word is
   `< 5 << 37`; called for tail (1), PM MList (2), vheap (1), rgn (2), RTC (1).
   - Region headers use a BRN-dependent path: when
     `FIX_HW_BRN_63142` is present, `rgn[0] >> 34 <= 0x36` and
     `rgn[1] <= 0x0000DBFEFFFFFFFF`; otherwise the generic check.
   - The BRN identity is proven by `RGXDevSnoopMode` (`0x725cc`) reading
     `psDevInfo+0x10` as `ui64Features`, which fixes `sDevFeatureCfg` at
     `+0x8`; the branch reads byte `+0x9` bit 4, i.e. `ui64ErnsBrns` bit 12
     = `FIX_HW_BRN_63142` (not the GPU_VIRTUALISATION feature at the same
     bit position of `ui64Features`).

## 5. Allocations

All use `DevmemSubAllocateAndMap(1, heap, ...)` on the heap selected from
the `FW_MAIN` hint, i.e. the firmware main heap. Alignment follows SLC line
size (`SLC_CACHE_LINE_SIZE_BITS / 8`), 16 for MIPS, or 64 KiB (size and
align) when the firmware main and config heaps coincide.

| Object | Size | Flags | Owner |
|---|---|---|---|
| common cookie (host) | 0x20 | OSAllocZMem | bridge output -> dataset |
| FW HWRTDataCommon | 0x58 | 0x8c004333 \| poison | cookie +0x00 |
| per-RTData dataset (host) | 0x50 | OSAllocZMem | output array |
| FW HWRTData | 0xb8 | 0x8c004333 \| poison | dataset +0x18 |
| FW ShadowRTCache | max_rts*4 | 0x8c000103 \| poison | dataset +0x20 |
| FW RendersAccumulation | max_rts*4 | 0x8c000103 \| poison | dataset +0x28 |

`0x8c004333` is exactly `RGX_FWCOMCTX_ALLOCFLAGS` (PMMETA_PROTECT +
FIRMWARE_CACHED + GPU R/W + GPU cache incoherent + CPU R/W + CPU WC +
kernel mappable + zero-on-alloc + FW_MAIN hint). `0x8c000103` is the same
without the CPU bits and with GPU uncached.

## 6. Firmware initialisation

`RGXFWIF_HWRTDATA_COMMON` is filled 1:1 from the arguments
(`bTACachesNeedZeroing=0`, `ui32ScreenPixelMax`, both MSC values,
TPCStride, TPCSize, TEScreen, MTileStride, TEAA, TEMTILE1/2, ISP merge
X/Y, RgnHeaderSize, ISPMtileSize).

Per HWRTData (`RGXFWIF_HWRTDATA`):
- `psPMMListDevVAddr = reservation_base + i * MListSize`
- `sHWRTDataCommonFwAddr = cookie FW address`
- `psVHeapTableDevVAddr = vheap[0]`
- `sTailPtrsDevVAddr = tail[0]`
- `sMacrotileArrayDevVAddr = pm_mlist[i]`
- `sRgnHeaderDevVAddr = rgn[i]`
- `sRTCDevVAddr = rtc[0]`
- `sRTACtl`: render target index 0, active 0, valid RTs 0, partial renders 0,
  max RTs
- `apsFreeLists[0/1]` = free-list FW addresses, HWR snapshots 0.

The dataset links `sNodeHWRTData` into `apsFreeLists[0]->sNodeHWRTDataHead`
and increments both free-list refcounts under `hLockFreeList`.

## 7. Ownership and rollback

The reservation reference is taken before any allocation. The cookie
refcount is incremented only after a HWRTData is fully initialised, so the
error path destroys exactly the completed ones (highest index first) and
then tears down the common object, the cookie and the reservation. The
in-flight dataset unwinds in vendor order: renders-accumulation address ->
renders allocation -> shadow RT address -> shadow allocation (releases CPU
VA and HWRTData) -> HWRTData CPU map -> HWRTData FW address -> HWRTData
allocation. Each memdesc is unset before free unless its own set failed.

## 8. Destruction

`RGXDestroyHWRTData_aux` frees the shadow arrays, decrements both free-list
refcounts under the lock, unlinks the node, then frees the HWRTData
memdesc/object. `RGXDestroyHWRTDataSet` sets the FW address with
`RFW_FWADDR_NOREF_FLAG`, requests firmware cleanup, destroys the dataset,
decrements the cookie refcount and - at zero - unsets/frees the common FW
memdesc, releases the critical buffer (reservation + PMR) and frees the
cookie. A v1 cookie has a NULL reservation and skips that release.

## 9. Bridge command 16

- IN 146 bytes, OUT 12 bytes, both with size and offset assertions.
- User arrays copied with `OSCopyFromUser`: vheap (1), free lists (2),
  tail (1), PM MList (2), rgn (2), RTC (1).
- Reservation (type DEVMEMINT_RESERVATION2) and both free lists
  (RGX_FREELIST) looked up under the handle lock.
- The KM call fills a 2-entry dataset array; two `RGX_KM_HW_RT_DATASET`
  handles are allocated with `RGXDestroyHWRTDataSet` as release callback
  and copied to the user array.
- On failure, handles that own a dataset are destroyed through the handle
  framework (tolerating RETRY/CCB full); datasets without a handle are
  destroyed directly. This avoids double destruction.

## 10. Round-75 audit

- Snoop callback, PMR exclusive-use, reservation lifecycle and
  critical-buffer helpers re-checked against the vendor code: semantics
  match.
- One real defect found: `_PMRCreate` uses `OSAllocMem`, so the new
  `bExclusiveUse` field was uninitialised. Fixed by initialising it to
  `IMG_FALSE`.
- `RGX_FREELIST` is 184 bytes with reservation `+0x20`, memdesc `+0xa8`,
  FW address `+0xb0` (pahole on the built module), matching the vendor.

## Result

RGXTA3D bridge parity is 16/17 (index 14 intentionally absent, the unused
ZSBuffer2) and MM is 48/49 (index 44 intentionally absent,
ChangeSparseMem2). No candidate was deployed and no hardware experiment
was performed.
