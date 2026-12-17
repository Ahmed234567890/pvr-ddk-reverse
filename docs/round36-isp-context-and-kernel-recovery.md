# Round 36 - ISP context state and kernel build environment recovery

## Track A - RGXFWIF_3DCTX_STATE.au3DReg_ISP_STORE

### Producer analysis

The whole preserved DDK 1.18 tree contains exactly three kinds of
occurrence:

| Location | Kind |
|---|---|
| rgx_fwif_km.h:787 | declaration (`IMG_UINT32 au3DReg_ISP_STORE[]`, last member, runtime-sized) |
| rgxta3d.c:2732 | `sizeof` for the allocation size |
| rgxtransfer.c:161 | `sizeof` for the allocation size |

There is no initializer, assignment, memcpy or any host write to the array
anywhere in the DDK. The DDK comment states it is "FW-accessible ISP state
which must be written out to memory on context store": the ISP itself
writes it on context store, and the firmware restores it (in
`FUN_c000e418`) on resume. The host only allocates the memory
(`sizeof(RGXFWIF_3DCTX_STATE) + uiNumISPStoreRegs * sizeof(u32)`).

Consequence: there is no host-side mis-initialization to find. The seven
values restored into MMRs

```
0x1020 0x1028 0x1030 0x1078 0x1080 0x1088 0x10b0
```

come from `au3DReg_ISP_STORE[0..6]` (low 16 bits of each u32, read as
`lw16` at offsets 0xc, 0x10, ... 0x24). They are hardware-saved ISP state;
on the first use of a context they are whatever the allocation contained.
Their per-index register meanings are not published in the DDK and are not
invented here. Mesa controls none of them directly.

## Track B - matching kernel build environment

### Source provenance

The official Samsung Opensource package `SM-A032F.zip` (Downloads) contains
`SM-A032F_13_Opensource.zip` -> `Kernel.tar.gz`, a full 4.14.199 kernel
tree with `arch/arm64`, `scripts/`, `build_kernel.sh` and
`arch/arm64/configs/a3core_eur_open_defconfig`, built for
`BSP_BUILD_FAMILY=sharkl3`. The package version list includes
`A032FXXS9CZA2`, matching the running kernel's build string
`4.14.199-27418755-abA032FXXS9CZA2`.

Extracted to `Downloads/SM-A032F-extract/kernel` (1.6 GB).

### Live configuration comparison

`/proc/config.gz` from the running phone was used as `.config` and
processed with `olddefconfig` in this tree:

- live config: 4985 lines, 1494 `CONFIG_*` set options
- after `olddefconfig`: **zero differences** in all CONFIG lines

That is strong evidence the tree's Kconfig matches the running kernel's
configuration. The shipped defconfig alone is only the base (1494 options);
the live config remains authoritative.

The tree does NOT contain the PowerVR driver source (only the DT binding
`Documentation/devicetree/bindings/gpu/img,rogue.txt`); pvrsrvkm source
comes from the separately preserved DDK 1.18 tree.

### Toolchain

`build_kernel.sh` expects:
- CROSS_COMPILE: `aarch64-linux-android-4.9` (GCC 4.9 binutils)
- CC: clang `clang-r383902`, LD: `ld.lld`, `CLANG_TRIPLE=aarch64-linux-gnu-`

All are preserved locally in `/home/ahmed/toolchains` (`clang-r383902`,
`gcc-4.9.tar.gz` - both verified to run). Nothing needs to be installed.

### Build

`make O=kbuild/out ARCH=arm64 CC=clang LD=ld.lld
CLANG_TRIPLE=aarch64-linux-gnu- vmlinux` with the live config.

Two host-tool obstacles were hit and worked around without patching vendor
source:
- `dtc` links without libyaml in this kbuild: fixed with
  `HOSTLOADLIBES_dtc=-lyaml` (the Makefile sets `HOSTLDLIBS_dtc`, which
  4.14's `Makefile.host` ignores).
- `scripts/extract-cert` uses OpenSSL ENGINE APIs removed in OpenSSL 3:
  avoided by disabling `CONFIG_FS_VERITY_BUILTIN_SIGNATURES` and
  `CONFIG_SYSTEM_TRUSTED_KEYRING` (nothing else selects
  `SYSTEM_DATA_VERIFICATION`; neither affects exported symbol types).

The exact config used for the build is saved at `kbuild/build.config.used`.

### Module.symvers recovery

The original module has 267 `__versions` entries. `__versions` records
only imported-symbol CRCs; it is not a substitute for a full
`Module.symvers`. The trustworthy path is a genuine kernel build, and the
validation is: every one of the 267 CRCs must match the generated
`Module.symvers`. The checking tool is `persist/check_symvers.py`
(parses `__versions` and `Module.symvers`, reports match/mismatch/missing).

The vmlinux build was started in the background; its result and the CRC
comparison are appended when the build completes.

**Result (build completed):**
- `vmlinux` built (234 MB), `Module.symvers` generated with 9831 exported
  symbols.
- CRC validation against the original pvrsrvkm: **267 match, 0 mismatch,
  0 missing** (`persist/check_symvers.py kbuild/out/Module.symvers
  pvr-reverse/pvrsrvkm.ko`).

This proves the recovered Samsung source + live configuration + vendor
clang toolchain reproduce the running kernel's symbol versions exactly,
so the kernel build environment is trustworthy for module work.

### DDK external-module build

The DDK source is a separate tree with its own Makefile system
(`driver/build/linux/...`). Building pvrsrvkm as an external module against
the recovered kernel tree is possible in principle, but the vendor DDK
build configuration (feature set, `PVR_SYSTEM`, `SUPPORT_*`) is still not
recovered, and the pvrsrvkm module's ABI is sensitive to it. The
vermagic-relevant values are known (`4.14.199-...` local version,
MODVERSIONS on, module signing off).

## Track C - safe sampler insertion point

`PVRSRVRGXKickTA3DKM()` holds **no** power lock (verified: no
`PVRSRVPowerLock` in the function). The only correct insertion point is
`RGXScheduleCommandAndGetKCCBSlot()` (rgxfwutils.c:4322), which takes
`PVRSRVPowerLock()` before writing the KCCB ("PVRSRVPowerLock guarantees
atomicity between commands").

The sampler must therefore:
- be added inside that locked section (or in a work item that takes the
  power lock itself),
- use `OSReadHWReg32()` on the register base,
- read only ISP_RENDER (0xf08), ISP_CTL (0xf38), ISP_STATUS (0x1038),
  ISP_PDS_CHECKSUM (0x5038), ISP_TPF_CHECKSUM (0x5040), PBE_CHECKSUM
  (0x5058), PDS_DOUTM_STM_SIGNATURE (0x5060), VDM_CONTEXT_STORE_STATUS
  (0x430),
- never touch 0x618,
- record a fixed-size snapshot, zero impact on the submission itself.

## Track D - deployment safety

Original module preserved with sha256
`6843bf0ee967ba623dc5038e1967f0769c083f18b6a0c5b91f4ddfdf19486d2c`.
Never `rmmod`. Replace the file on the SD card only before a cold boot and
roll back by restoring the file and rebooting. SSH runs over USB, so a
failed GPU probe does not lock us out.

## Next experiment

1. ~~Finish the vmlinux build.~~ Done.
2. ~~Validate the 267 CRCs against Module.symvers.~~ Done - all match.
3. ~~Build pvrsrvkm (unmodified) against the tree with the recovered
   toolchain.~~ Done - see section 8 below.
4. ~~Cold-boot the rebuilt module.~~ Done - the module loads but the client
   bridge numbering differs.
5. Reconstruct the 12 vendor bridge wrappers (Unisoc DDK customizations) or
   align the bridge table with the vendor's, then cold-boot again.
6. Only then add the sampler at
   `RGXScheduleCommandAndGetKCCBSlot()`.

## 8. Update - the module was actually built, validated and cold-booted

The vendor build machinery was found inside the preserved DDK:
`driver/build/linux/sharkl3_android/Makefile.rogue` (the SC9863A platform
entry, including `common/android/$(BOARD_NAME)/features.mk` with
`BOARD_NAME=sharkl3` and `PVR_SYSTEM := rgx_sprd`).

Building it required only local environment fixes:
`PLATFORM_VERSION`/`PLATFORM_RELEASE`, `JAVA_HOME` (Java is a config gate
but is never invoked; the check was relaxed in the local copy),
`HOSTLOADLIBES_dtc=-lyaml`, and a compiler-rt `libgcc.a` placed at the path
the vendor scripts expect. No vendor source was modified except that
config gate.

Result: `pvrsrvkm.ko` built against the recovered kernel tree
(`kbuild/ddk-out/target_aarch64/kbuild/pvrsrvkm.ko`).

Validation before deployment:

- vermagic fixed to `4.14.199-27418755-abA032FXXS9CZA2 SMP preempt
  mod_unload modversions aarch64` (identical to the shipped module).
- All 264 common imported symbols have **identical CRCs** to the shipped
  module (the shipped module has 3 extra imports that this build does not
  need: find_pid_ns, init_pid_ns, put_pid).

Cold-boot test on the phone (original preserved at
`/root/pvrsrvkm.ko.orig`, sha256 recorded): the module **loads**, the device
registers (BVNC 22.86.104.218), the FW image loads, but the Vulkan client
cannot initialize:

- `MM_DEVMEMINTRESERVERANGE` is rejected: the client calls bridge module 6
  function 40, while this build's MM group only has functions 0..39
  (dispatch entry 28 + 40 > boundary 67), so dispatch returns
  `PVRSRV_ERROR_BRIDGE_EINVAL`.
- Cause: the shipped module has 12 more bridge wrappers than this source
  can build: `DevmemIntReserveRange2`, `DevmemIntUnreserveRange2`,
  `DevmemIntMapPMR2`, `DevmemIntUnmapPMR2`, `ChangeSparseMem2`,
  `DevmemXIntReserveRange/MapPages/UnmapPages/UnreserveRange`,
  `RGXCreateFreeList2`, `RGXCreateHWRTDataSet2`, `RGXCreateZSBuffer2`.
  These are Unisoc DDK customizations not present in the preserved DDK
  source, so the client/server bridge numbering differs.
- The original module was restored (hash verified) and the phone works
  normally again (compute verified).

Consequence: to use the instrumented module, the extra bridge functions
must be reconstructed (or the module's bridge table aligned with the
vendor's), which is the next step. Everything else in the build path is
proven.
