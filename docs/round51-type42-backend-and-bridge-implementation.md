# Round 51 - type-42 backend and bridge implementation

## 1. Implementation source root

`persist/ddk-1.18-source/ums9230-ddksrc/kernel_modules/kernel5.4/gpu/rogue/driver`
(DDK 1.18@6267915, vendor tree; built with `BOARD_NAME=sharkl3`,
`PVR_SYSTEM=rgx_sprd` against the recovered Samsung 4.14.199 kernel tree).

## 2. Modified files

- `services/server/include/devicemem_server.h` - added the type-42 backend
  object and helpers:
  - `PVR_DEVMEM_V2_RESERVATION` with the exact vendor layout
    (heap +0x00, MMU base +0x08, size +0x10, mutex +0x18, lifecycle count
    +0x20, PMR flag mask +0x28, PMR +0x30, bitmap +0x38, bitmap storage
    +0x40).
  - `PVR_DEVMEM_V2_HDR_SIZE` (0x40), `PVR_DEVMEM_V2_BITMAP_BYTES(pages)` =
    `(pages + 7) >> 3`, `PVR_DEVMEM_V2_ALLOC_SIZE(pages)`.
  - Compile-time checks (negative-array typedefs, C89-safe) for the header
    size and the +0x18/+0x20/+0x30/+0x40 offsets.
  - LSB-first bitmap helpers `PvrDevmemV2BitmapByteIndex` (`page >> 3`),
    `PvrDevmemV2BitmapMask` (`1U << (page & 7)`), and
    referenced/set/clear accessors.

The type-42 object is deliberately distinct from `DEVMEMINT_RESERVATION`
and has no cast relationship with it.

## 3. Build result

The DDK was rebuilt with the change (`make -f Makefile.rogue kbuild ...`):

- Build completed, `pvrsrvkm.ko` relinked.
- vermagic:
  `4.14.199-27418755-abA032FXXS9CZA2 SMP preempt mod_unload modversions aarch64`
- candidate SHA256:
  `48385b0af989b44e7c234e41ad2335eaf96657415b5efb5775f762d749c0c994`

The candidate was not loaded or deployed.

## 4. Bridge handler status

Handlers 45-48 are **not implemented**. `persist/bridge_parity.py`
reports MM 40/49 against the vendor's 49 (missing 40-48), RGXTA3D 14/17.
No registration count is claimed beyond that.

## 5. Remaining limitations

- Reservation creation, MapPMR2 (sparse and non-sparse), UnmapPMR2,
  UnreserveRange2, the release callback and the four bridge handlers are
  not yet implemented in source.
- The sparse physical-table construction is the least documented path and
  must be matched to `MMU_MapPages` before it is implemented.

## 6. Safety

The original vendor module is untouched and running
(sha256 `6843bf0e...`). No candidate was loaded, no cold boot, no
deployment.
