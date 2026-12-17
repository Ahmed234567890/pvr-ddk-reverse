# Round 38 - vendor bridge registration reconstruction

## 1. Method

The vendor `pvrsrvkm.ko` keeps its symbols. Every bridge group is
registered by an `Init<Group>Bridge` function that calls
`SetDispatchTableEntry(module, index, pfn, ioc_name, wrapper_name, ...)`.

AArch64 builds the relocated arguments with interleaved MOVZ/MOVK slices,
so slices must be grouped **by destination register**, not by instruction
address; only the G3 slice carries the complete value. String targets are
section-relative and are read through the owning section's file offset.

Tool: `persist/extract_bridge_order.py <pvrsrvkm.ko> <InitMMBridge>`
(deterministic; prints every registration, including unresolved ones).

Commands:

```
python3 persist/extract_bridge_order.py pvr-reverse/pvrsrvkm.ko InitMMBridge      > persist/bridge_vendor_mm.tsv
python3 persist/extract_bridge_order.py pvr-reverse/pvrsrvkm.ko InitRGXTA3DBridge > persist/bridge_vendor_rgxta3d.tsv
```

The rebuilt-source lists are extracted from the generated bridge sources:

```
kbuild/ddk-out/target_aarch64/kbuild/generated/rogue/mm_bridge/server_mm_bridge.c        -> persist/bridge_ours_mm.tsv
kbuild/ddk-out/target_aarch64/kbuild/generated/rogue/rgxta3d_bridge/server_rgxta3d_bridge.c -> persist/bridge_ours_rgxta3d.tsv
```

## 2. Exact registration counts

| Group | Vendor | Rebuilt source |
|---|---:|---:|
| MM (bridge module 6) | **49** (0..48) | **40** (0..39) |
| RGXTA3D (module 130) | **17** (0..16) | **14** (0..13) |

The vendor registrations 0..39 (MM) and 0..13 (RGXTA3D) are **identical**
to the rebuilt source, name for name. The vendor extras are appended at the
end of each group:

- MM 40: DevmemXIntReserveRange
- MM 41: DevmemXIntUnreserveRange
- MM 42: DevmemXIntMapPages
- MM 43: DevmemXIntUnmapPages
- MM 44: ChangeSparseMem2
- MM 45: DevmemIntReserveRange2
- MM 46: DevmemIntUnreserveRange2
- MM 47: DevmemIntMapPMR2
- MM 48: DevmemIntUnmapPMR2
- RGXTA3D 14: RGXCreateZSBuffer2
- RGXTA3D 15: RGXCreateFreeList2
- RGXTA3D 16: RGXCreateHWRTDataSet2

That is 9 MM + 3 RGXTA3D = the 12 Unisoc-specific wrappers found by symbol
diff. The count discrepancy is fully accounted for.

## 3. The DevmemIntReserveRange "21 -> 40" discrepancy

It does not exist. DevmemIntReserveRange is index 21 in **both** the vendor
module and the rebuilt source.

The runtime error log named `..._MM_DEVMEMINTRESERVERANGE` but the call was
made by `pvr_srv_int_reserve_addr()` (pvr_srv_bridge.c), which actually
sends `PVR_SRV_BRIDGE_MM_DEVMEMXINTRESERVERANGE`
(pvr_srv_bridge.h:61 confirms reserve-range = 21, reserve-range2 = 45, and
the DevmemX reserve is 40 in the vendor module). The error string in that
function is simply misleading. The kernel dispatch log showed
`function 40`, i.e. DevmemXIntReserveRange, which our source does not have -
hence `PVRSRV_ERROR_BRIDGE_EINVAL` (dispatch entry 28 + 40 > boundary 67).

Explanation categories from the round brief: "additional compatibility
wrappers" (the 12 Unisoc additions) - proven by index comparison, not by
counting.

## 4. Wrapper ABI (from the client side)

Mesa's client structs, which the vendor kernel accepted, define the ABI:

```c
struct pvr_srv_devmem_x_int_reserve_range_cmd {  // 24 bytes (observed in=24)
   pvr_dev_addr_t addr;      // u64
   uint64_t size;
   uint64_t server_heap;
} PACKED;
struct pvr_srv_devmem_x_int_reserve_range_ret {  // 12 bytes (observed out=12)
   uint64_t reservation;
   enum pvr_srv_error error; // u32
} PACKED;

struct pvr_srv_devmem_int_reserve_range2_cmd {   // 32 bytes
   pvr_dev_addr_t addr;
   uint64_t size;
   uint64_t server_heap;
   uint64_t flags;
} PACKED;
```

These are the same operations as the v1 wrappers (`DevmemIntReserveRange`
etc.) with an explicit 64-bit size/flags, so a kernel-side implementation
can delegate to the existing v1 KM functions after handle lookup and
copy_from_user.

## 5. Classification of the twelve

| Wrapper | Group | Reconstructed? |
|---|---|---|
| DevmemXIntReserveRange | MM 40 | ABI known (client structs), KM equivalent exists |
| DevmemXIntUnreserveRange | MM 41 | ABI analogous to v1 unreserve |
| DevmemXIntMapPages | MM 42 | ABI analogous to v1 map pages |
| DevmemXIntUnmapPages | MM 43 | ABI analogous to v1 unmap pages |
| ChangeSparseMem2 | MM 44 | needs analysis |
| DevmemIntReserveRange2 | MM 45 | ABI known (32-byte cmd) |
| DevmemIntUnreserveRange2 | MM 46 | ABI analogous |
| DevmemIntMapPMR2 | MM 47 | ABI analogous |
| DevmemIntUnmapPMR2 | MM 48 | ABI analogous |
| RGXCreateZSBuffer2 | RGXTA3D 14 | not used by the Mesa client |
| RGXCreateFreeList2 | RGXTA3D 15 | ABI analogous to v1 |
| RGXCreateHWRTDataSet2 | RGXTA3D 16 | ABI analogous to v1 |

Nothing in the registration map is unresolved. What remains unresolved is
the *kernel-side implementation* of each wrapper (their exact validation
and KM calls), which the vendor module contains but which is not in the
preserved DDK source.

## 6. What was proven

- The vendor's complete ordered registration list for MM and RGXTA3D.
- The rebuilt source matches the vendor for every shared entry.
- The client's function 40 is DevmemXIntReserveRange, not
  DevmemIntReserveRange; reserve-range is 21 on both sides.
- The 12 extra wrappers are appended at the end of their groups, so adding
  them cannot shift any existing index.

## 7. Next step

Implement the wrappers the Mesa client actually uses in the DDK source
(DevmemX reserve/unreserve/map/unmap, the four `...2` MM variants,
ChangeSparseMem2, RGXCreateFreeList2, RGXCreateHWRTDataSet2) by delegating
to the existing v1 KM functions with the recovered struct layouts, rebuild,
and cold-boot with the original module preserved.
