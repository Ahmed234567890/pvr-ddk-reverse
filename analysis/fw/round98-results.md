# Round 98 - vendor reference obtained; kernel module exonerated; ISP start still unexplained

Status: **no verified fix yet**, but this round produced the first *working*
3D reference on the same firmware and captured both the vendor and the Mesa
3D commands for a field-by-field diff.

## 1. State

- Phone in Debian, vendor `pvrsrvkm` loaded (`6843bf0e...`).
- Mesa ICD `82a13d65...` (then rebuilt variants) at `/opt/vk-a64/`.
- The user explicitly authorized using the Android vendor partition
  read-only and hunting for the fix.

## 2. Experiment A - same Mesa ICD on the vendor kernel module

The same `vk-triangle-diag` + Mesa ICD was run against the **vendor**
`pvrsrvkm` (capture `analysis/round98/vendor-module/`).

Result: **identical failure** - 3D lockup, HWR recovery, `nonblack=0`,
`NO TRIANGLE`, same FW trace sequence (`Kick 3D ... CSW resume:0`, HWR on
`0xC0038568`, then `Kick 3D TQ` and HWR on `0xC00380C0`).

Conclusion: the rebuilt kernel module (heaps, bridges, config, sampler) is
**not** the cause. The bug is in the Mesa stream / firmware interaction.

## 3. Experiment B - bring up the vendor userspace reference

`/usr/local/sbin/pvr-bridge-setup.sh` mounted the Android vendor partition
read-only (`/dev/mmcblk0p49`, loop) at `/vendor` and prepared `/system`
links/properties. The 32-bit vendor Vulkan app `/opt/pvr-native/vk-tri1`
then ran through the libhybris bridge with the vendor ICD
(`/opt/pvr-bridge/share/vulkan/icd.d/sysvk_icd.json`).

Result: the vendor stack **works for the whole 3D submission**:

```
vkCreateInstance -> 0
device: PowerVR Rogue GE8322
vkCreateDevice -> 0
vkCreateImage / vkAllocateMemory / vkBindImageMemory / vkCreateImageView
vkCreateRenderPass / vkCreateFramebuffer / shader modules / pipeline
vkCreateBuffer / vkCreateCommandPool / vkBeginCommandBuffer
vkEndCommandBuffer / vkCreateFence
vkQueueSubmit -> 0
vkWaitForFences -> 0 (ok)
```

It only segfaults afterwards, in the readback path: a NULL entry in a HAL
methods table (`vulkan.sp9863a.so+0x3d9c2: blx r2`, `r2 = [r0+0x90]`), which
is a bridge/gralloc limitation, not a GPU problem. The rendered image is
therefore not readable, but the GPU work completed.

The working firmware trace (`round98-vendor-ref-allgroups.log`) shows:

```
Kick TA: FWCtx 0xc0038540 @ 0 ... TA finished
Updating Tiles In Flight (... ISPCtl=0x00036000)
Kick 3D: FWCtx 0xc00385e8 @ 392 ...
3D finished, HWRTData0State=4, HWRTData1State=7fffffff
Kick 3D TQ: FWCtx 0xc0038040 @ 0 ...
3D Transfer finished
```

No HWR, no lockup. This is the reference the project has been missing.

## 4. Experiment C - firmware trace groups at runtime

`/proc/pvr/gpu00/apphint/EnableLogGroup` is runtime-writable
(`RGXFWTraceSetFilter` -> `PVRSRVRGXFWDebugSetFWLogKM`, a power-locked KCCB
command). `csw` was enabled, then every group.

- `csw` produced **no** `T0-CSW>` lines anywhere.
- With all groups: the failing 3D job still produces **nothing** between
  `Kick 3D` and the HWR checks; the ISP-restore trace block in
  `FUN_c000e418` never appears (suggestive that the restore never runs, but
  the trace gate's exact meaning is unproven).
- BIF traces show the pixel memory context activated with no MMU fault;
  the kernel dump reports `BIF0 - OK` and all fault statuses zero.

## 5. Experiment D - capture the actual 3D and TA commands (kprobe)

`PVRSRVRGXKickTA3DKM` receives the full DM commands from userspace in host
memory. A kprobe on that symbol (vendor module) dumped them:

```
p:vkick3d PVRSRVRGXKickTA3DKM sz20=$stack20:u32 ptr21=$stack21:u64 \
    d00=+0($stack21):u32 ... d87=+348($stack21):u32
p:vkickta PVRSRVRGXKickTA3DKM sz16=$stack16:u32 ptr17=$stack17:u64 \
    d00=+0($stack17):u32 ... d63=+252($stack17):u32
```

Logs: `round98-vkick3d-{probe,mesa}.log`, `round98-vkickta-{vendor,mesa}.log`.

### 3D command diff (cmd = 0x160 bytes, s3DRegs at +0x10)

| s3DRegs off | field | vendor (working) | Mesa (failing) | note |
|---|---|---|---|---|
| 0x020 | isp_ctl | 0x00036000 | 0x00036000 | was 0x33000; Mesa fixed this round (see 6) |
| 0x024 | event_pixel_pds_info | 0x00000021 | 0x00000201 | shader-dependent (USC SR size) |
| 0x028 | event_pixel_pds_code | 0x00000201 | 0x00000080 | PDS heap allocation |
| 0x030 | event_pixel_pds_data | 0x00074020 | 0x00011980 | PDS heap allocation |
| 0x038 | isp_scissor_base | 0x000532c0 | 0x000b10c0 | heap allocation |
| 0x06c | pbe_word[0][0] hi | 0x02000001 | 0x0200007d | **unexplained** |
| 0x070 | pbe_word[0][1] | 0x00000000 | 0x6000003f6000003f | **unexplained** |
| 0x0e8 | tpu_border_colour_table | 0x00015000 | 0x00010000 | heap allocation |
| 0x0f0.. | pds_bgnd / pr_bgnd / mirror | (distinct set) | (mirror == bgnd) | **unexplained layout** |
| 0x140 | flags (cmd+0x150) | 0x00080000 | 0x00000000 | was 0x8000 (DISABLE_PIXELMERGE); Mesa changed this round |

`isp_ctl`, `isp_bgobjdepth`, `isp_bgobjvals`, `isp_aa`, `view_idx`,
`isp_dbias_base`, `isp_oclqry_base`, `isp_zlsctl`, `isp_zload_store_base`,
`isp_stencil_load_store_base`, `pbe_word[0][0]` low word, and all
zero fields are identical.

### TA command diff (cmd = 0x48 bytes)

| off | vendor | Mesa | note |
|---|---|---|---|
| 0x010 | 0x00097000 | 0x000b3000 | PDS allocation |
| 0x018 | 0x00015000 | 0x00010000 | allocation |
| 0x028 | 0x00000021 | 0x20010000 | **unexplained** |
| 0x02c | 0x00020000 | 0x00000000 | **unexplained** |
| 0x038 | 0x00100003 | 0x00000003 | **unexplained** |
| 0x03c | 0xc00bd000 | 0xc003a008 | sync/prim address (per-context) |

## 6. Changes made and tested this round

In the Mesa fork (`Ahmed234567890/mesa-pvr-ge8322`, branch `ge8322-bringup`,
commit `97b73311941`, pushed):

1. `ge8322.h`: `isp_max_tiles_in_flight` 4 -> 7. The vendor reference
   enables 7 ISP pipes (`ISP_CTL.PIPE_ENABLE = 6`); 4 was a GE8300
   placeholder. **Verified in the FW trace: `ISPCtl` is now `0x36000`,
   identical to the vendor. The triangle still does not render.**
2. `pvr_arch_cmd_buffer.c`: stop forcing
   `RENDERFLAGS_DISABLE_PIXELMERGE` (the vendor does not set it).
   **The triangle still does not render.**

The phone ICD was rebuilt and installed after each change
(`6b759d0d...`, then `244c5a10...`); the old audited ICD is preserved as
`/opt/vk-a64/libvulkan_powervr_mesa.so.bak-r97`.

## 7. Interpretation

- Kernel side is innocent (vendor module reproduces the failure).
- Memory/BIF path is healthy; no fault.
- The ISP never executes: phase 0, USC slots 0, stale ISP signature.
- The 3D handler stalls silently after the kick; every trace group is
  enabled, so the stall is in untraced code.
- The vendor's working command differs from ours mostly in heap addresses
  and shader-dependent PDS fields, which is expected. The PBE words and the
  PDS bgnd/mirror block remain unexplained and are the strongest leads.
- The FWCC resume-gate value at the recovery decision is still unobserved.

## 8. Next steps

1. Decode the PBE word packing against the firmware's PBE register writes
   (`FUN_c000e5a8` reads `pbe_word` and programs the PBE block) and compare
   with the vendor values captured here.
2. Dump the vendor's `RGXFWIF_3DCTX_STATE` and `FWCC.ui32FWComCtxFlags` at the
   kick with a kprobe walking the vendor module's context list (the values
   are host-readable through the FWCC memdesc).
3. If the stream is fully matched and the ISP still stalls, revisit the
   firmware's post-`RESUME_EN` wait with the vendor command as a known-good
   input for static analysis.

## 9. Phone state

Vendor module loaded (`6843bf0e...`, `pvrsrvkm 1261568`); Android vendor
partition mounted read-only at `/vendor` for the reference work; trace
groups reset to the boot default. No files were modified on the phone
outside `/root` and `/opt/vk-a64` (ICD builds) and the runtime trace/apphint
settings.
