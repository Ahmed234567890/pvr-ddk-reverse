# Round 99 - bridge (kernel ioctl) call sequence, same app

kprobe `PVRSRV_BridgeDispatchKM` capturing `bridge_id`/`bridge_func_id`
from `struct drm_pvr_srvkm_cmd` for `/root/vktri-a64/vk-tri1-a64`
(aarch64 Mesa) and `/opt/pvr-native/vk-tri1` (armhf vendor).

- Mesa: 209 bridge calls; vendor: 296.
- Most of the difference is memory-management bookkeeping: the vendor
  calls `PVRSRV_BRIDGE_DEVICEMEMHISTORY` (19,0) 90 times, which Mesa never
  does, and the MM allocation/free pattern differs.
- RGXTA3D (130) sequence:
  - Mesa: CreateFreeList2(15), CreateRenderContext(8), CreateFreeList2(15),
    CreateHWRTDataSet2(16), CreateFreeList2(15), CreateHWRTDataSet2(16),
    KickTA3D2(12)
  - Vendor: CreateRenderContext(8), CreateFreeList2(15), (14,24,12),
    CreateFreeList2(15), CreateHWRTDataSet2(16), KickTA3D2(12)
- Function 14 is not in the DDK 1.18 source drop's RGXTA3D dispatch table;
  its 24-byte IN / 12-byte OUT shape is consistent with a render-context
  property/priority style call. This is not yet resolved.
- RGXTQ/RGXCMP calls are otherwise the same; the vendor additionally uses
  four SYNC bridge ops per submission (2,7)/(2,2).
