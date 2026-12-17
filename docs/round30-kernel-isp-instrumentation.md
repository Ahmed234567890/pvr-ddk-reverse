# Round 30 - kernel-side instrumentation attempt for the 3D ISP failure

## 1. Kernel / module environment (verified on the phone)

- Kernel: `4.14.199-27418755-abA032FXXS9CZA2` (vendor Unisoc, aarch64).
- pvrsrvkm: loadable module, DDK 1.18@6267915:
  `/lib/modules/4.14.199-27418755-abA032FXXS9CZA2/extra/android/pvrsrvkm.ko`
  - vermagic: `4.14.199-27418755-abA032FXXS9CZA2 SMP preempt mod_unload modversions aarch64`
    (**CONFIG_MODVERSIONS is enabled**)
  - original sha256: `6843bf0ee967ba623dc5038e1967f0769c083f18b6a0c5b91f4ddfdf19486d2c`
- `CONFIG_DEVMEM` is **not set** -> no userspace MMIO path (`/dev/mem` absent).
- `CONFIG_KPROBES=y`, `CONFIG_KPROBE_EVENTS=y`, `CONFIG_FTRACE=y`,
  tracefs mounted at `/sys/kernel/tracing`.
- kheaders available: `/sys/kernel/kheaders.tar.xz` (3.3 MB, 7898 files).
- On-device toolchain: gcc 14.2.0 (Debian), make 4.4.1.

### Safe deployment / rollback procedure (if a module build is ever done)

1. Keep the original `pvrsrvkm.ko` (hash above) in place as
   `pvrsrvkm.ko.orig` on the SD card.
2. Never `rmmod` the running module.
3. Replace the file only while preparing a cold boot, then reboot.
4. Rollback: restore the file, reboot.
A failed probe leaves the GPU unavailable but the system bootable (SSH is
over USB, not GPU).

## 2. Register mapping (for reference)

- RGX MMR block: physical 0x60000000, ioremapped. The virtual base is
  boot-dependent and listed in `/proc/vmallocinfo`
  (`OSMapPhysToLin ... phys=0x60000000 ioremap`); this boot it was
  `0xffffff800ea00000`.
- Known offsets: 0x0f08 ISP_RENDER, 0x0f38 ISP_CTL, 0x1038 ISP_STATUS,
  0x0430 VDM_CONTEXT_STORE_STATUS, 0x5038 ISP_PDS_CHECKSUM,
  0x5040 ISP_TPF_CHECKSUM, 0x5058 PBE_CHECKSUM,
  0x5060 PDS_DOUTM_STM_SIGNATURE. 0x0f48 and 0x0618 have no KM register
  name; 0x0618 remains excluded from direct reads.

## 3. kprobe instrumentation attempt (and why it was abandoned)

kprobe events with memory fetch (`@ADDR:u32`) were created on
`RGXDeviceAckIrq` and later `PVRSRVRGXKickTA3DKM`, sampling the ISP
registers above.

Results:

- `RGXDeviceAckIrq` is **not called at all** during the 3D workload
  (zero probe hits in a full run) - the host IRQ ack path is not where 3D
  activity is visible.
- Reading RGX MMRs from kprobe context is **unsafe**: with the ISP probe
  enabled the phone hung and the watchdog rebooted it to Android.
- Reading `/proc/pvr/gpu00/debug_dump` during the first hang on a fresh
  boot also hung the driver (known hazard from earlier rounds, reproduced
  twice this round). Both times the phone watchdog-reset back to Android
  and was recovered with `adb reboot recovery`.

Conclusion: raw MMR reads outside the driver's power/lock discipline are
not safe on this device. Any further register observation must be
driver-side (pvrsrvkm), which needs a module rebuild.

## 4. pvrsrvkm rebuild assessment

Feasibility pieces:

| Requirement | Status |
|---|---|
| Kernel headers | available via kheaders |
| `.config` | recoverable from `/proc/config.gz` |
| `Module.symvers` | **MISSING** - kheaders has no Module.symvers, and CONFIG_MODVERSIONS is on. The CRCs for imported symbols could only be reconstructed from the existing module's `__versions` section (partial, and new imports would be unavailable). |
| Vendor DDK build configuration | **MISSING** - the Unisoc pvrsrvkm build config (PVR_SYSTEM, feature set, SUPPORT_* options) is not in the preserved DDK source; the in-tree reference Makefiles target unrelated boards (rk3368 etc.). |
| Toolchain compatibility | gcc 14.2 against 4.14 kernel headers - high risk of build failures. |

So the module cannot be safely rebuilt and deployed at this time. The
precise missing dependencies are `Module.symvers` for the running kernel
and the vendor pvrsrvkm build configuration.

## 5. What the firmware-side evidence already establishes

From the HWR trace (all log groups enabled, Round 29):

- ISP/PBE/PDS signature registers (0x5038, 0x5040, 0x5058, 0x5060) are all
  zero at the failure - no ISP tile, no PBE write, no PDS fetch.
- `RGX DM3 phase count = 0` - the ISP completed no phase.
- `USC slots: 64 empty` / `USCSlotsUsedByDM = 0` for DM3.
- The TA phase is complete and the 3D command is delivered
  (`Kick 3D`), decoded, and ISP registers are programmed
  (`ISP_CTL = 0x23000`).

The first unproven transition remains: whether the ISP start
(`ISP_RENDER = 3`) is reached for our command.

## 6. Remaining unknowns

- ISP_RENDER value during the hang window (needs driver-side read).
- Whether valid TA tiling output exists for the 3D (region headers are
  kernel-owned; MLIST checker says MLIST0 empty, which is expected for a
  clear-only render).

## 7. Highest-value Round 31 experiment

Reconstruct a loadable pvrsrvkm build (Module.symvers from the original
module's `__versions` + `/proc/config.gz` + the DDK source), add a
driver-side sampler that reads ISP_RENDER/ISP_STATUS/checksums under the
driver's power lock right after the 3D kick, and capture one hang. If the
module rebuild is not achievable, the alternative is to obtain
`Module.symvers` / a matching vmlinux from the vendor kernel package.

## 8. Artifacts

- Phone logs: none new (the trace buffer was lost in the watchdog resets;
  the round-29 logs remain the last valid captures).
- Repos: TA fix `f1263ed1397`, CMD3D ABI `28a1ecab227`, partitions knob
  `26dfac55e84` all intact.
