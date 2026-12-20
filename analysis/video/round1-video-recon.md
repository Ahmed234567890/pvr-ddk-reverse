# Hardware video reconnaissance (round 1)

Read-only recon of the SM-A032F kernel/vendor trees. Summary:

## Platform correction

Despite the Samsung kernel tree, the device is a **Unisoc/Spreadtrum
SC9863A** (board `m168`, `ro.board.platform=sp9863a`), with a
Samsung-branded 4.14.199 vendor kernel. There is no Exynos MFC/VXD.

## Codec hardware

| Block | DT compatible | Driver |
|---|---|---|
| Video codec (VSP) | `sprd,sharkl3-vsp` @ 0x62200000 | `drivers/misc/sprd_vsp/` |
| VSP IOMMU | `sprd,iommuex-vsp` | `drivers/iommu/sprd-iommu.c` |
| JPEG codec (JPG) | `sprd,sharkl3-jpg` @ 0x62300000 | `drivers/misc/sprd_jpg/` |
| JPG IOMMU | `sprd,iommuex-jpg` | `drivers/iommu/sprd-iommu.c` |

Codecs (vendor media_codecs.xml): decode H.264, HEVC, VP8, VP9, MPEG-4,
H.263; encode H.264, HEVC. AV1 and MJPEG are software only.

## Kernel status

The VSP/JPG drivers are already built into the Debian kernel
(`CONFIG_SPRD_VSP=y`, `CONFIG_SPRD_JPG=y`, `CONFIG_SPRD_IOMMU=y`,
`CONFIG_ION=y`) and probe at boot. `CONFIG_MEDIA_SUPPORT` is **off**, so
there is no V4L2 media framework.

## User/kernel split

No firmware is required. The kernel driver provides clocks, power
domain, IOMMU and interrupt handling and mmaps the codec registers to
userspace (`/dev/sprd_vsp`, `/dev/sprd_jpg`, `/dev/ion`); all codec
logic lives in the vendor userspace libraries
(`libomx_*_hw_sprd.so`, `libstagefright_sprd_*.so`, `libjpeg_hw_sprd.so`).

## Recommended path

1. Verify `/dev/sprd_vsp`, `/dev/sprd_jpg`, `/dev/ion` and udev rules.
2. Keep software decode as baseline.
3. Bring up the vendor OMX components through the existing bionic
   bridge (minimal OMX client, `OMX_AllocateBuffer` on both ports so
   ION/gralloc/native window plumbing is not needed).
4. Alternative with fewer Android deps: call the hw codec API directly
   (`H264DecInit` etc. in `libomx_avcdec_hw_sprd.so`), reconstructing the
   parameter structs from the stagefright wrapper.
5. JPEG-first proof is the quickest win (`libjpeg_hw_sprd.so`,
   `/dev/sprd_jpg`, any dma-buf).
6. Integrate as a GStreamer element / daemon, render with kmssink.
7. Long term: a V4L2 mem2mem driver to unlock Fluster, GStreamer v4l2,
   ffmpeg v4l2m2m and VA-API-on-V4L2 - a major effort.

## Open questions

AFBC output modifiers, bionic compatibility of the Android 11 blobs,
OMX core independence from the HIDL service, buffer policy, clocks/QoS,
missing `/dev/sprd_vsp_enc` and `/dev/sprd_jpg1`, secure/DRM playback,
encoder maturity.
