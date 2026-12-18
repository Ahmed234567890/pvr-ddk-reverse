# Round 92 - first 3D execution: capture, diagnosis

Facts, deductions, hypotheses and unknowns are kept separate. The one
authorized triangle ran, reached the 3D firmware handler, faulted, and was
followed by HWR recovery and a host watchdog reset. No pixels were
obtained.

## 1. Worker execution (real subagents)

| Worker | Session | Deliverable | Parent verification |
|---|---|---|---|
| A | `ses_d75df2089ffeNC9kL3qDpvx5dA` | verified trace-readout procedure | MMIO/lock-free FW-trace read range and non-destructive recorder readout re-checked in source |
| B | `ses_d75df2088ffepVouvyFxyHo8vp` | `vk-triangle-diag.c` with stage markers, compiled on the phone | diff reviewed (marker-only, one result check added); parent rebuild is bit-identical (`b7a7b01c...`) |
| C | `ses_d75df2085ffewtxbflENlxKECN` | `tools/round92-collector.sh` host collector | code inspected (no `debug_dump`, bounded loops, no reconnect); parent dry-run passed |

## 2. Readout interfaces (Worker A, parent-verified)

- `/sys/module/pvrsrvkm/parameters/event_recorder` (read-only) plus
  writable `event_recorder_enable` / `event_recorder_max` (default 32,
  hard cap 32). Readout is a non-destructive copy of a 32-entry static
  ring under a per-entry seqlock; no locks, no MMIO, no allocation,
  bounded by one page. It never resets; after 32 events it freezes.
- `/proc/pvr/gpu00/firmware_trace`: non-destructive live snapshot of the
  FW trace ring, no MMIO, no PVRSRV lock, bounded by the trace buffer
  (12000 dwords default, max 32768). Safe to poll at 1 Hz.
- `/proc/pvr/gpu00/debug_dump` is NOT polled (register MMIO, unbounded,
  previously hung the driver). `/proc/pvr/status` is not polled either.

## 3. Candidate and deployment

- Candidate `pvrsrvkm-pmmeta-d9f855e2.ko`, SHA256
  `d9f855e29e473176dedfba62e4c7cf28489e7e23b3d013017adfa5e414180d3e`
  (deployed unchanged; no rebuild).
- Both fixes present before deployment: `DevmemXIntMapPages` mask
  `mov x8,#-1808` (`~0x70F`) and the 24-entry heap table with
  `PM Meta Protected` at `0xFA00000000` / 1 GiB / flags 0x1 /
  NULL callbacks (all 24 rows match the vendor table).
- Cold-boot file swap (no `rmmod`); after boot the file hash matched,
  `pvrsrvkm` 1228800, `event_recorder*` parameters present,
  `/proc/pvr/gpu00` present.
- Vendor original `6843bf0e...` was on the phone and at
  `/root/pvrsrvkm.ko.orig` before the swap.
- After the experiment the vendor module was restored and verified:
  `6843bf0e...` on disk and loaded, no `event_recorder` parameter,
  `/proc/pvr/gpu00` present, `[drm] Initialized pvr 1.18.6267915`,
  Debian boots normally.

## 4. Device initialization

`icdtest2` passed: the heap list has 11 entries including
`PM Meta Protected` (`pm_meta=10`), `pm_meta_heap_init -> 0`,
`memctx_init -> 0`, `pvr_winsys_create -> 0`, `vkCreateInstance -> 0`,
`vkEnumeratePhysicalDevices -> 0 count=1`.

## 5. The one triangle (host time 18:29, capture preserved on the host)

Command: instrumented harness `/root/r92-parent/vk-triangle-diag` (full
triangle, not clear-only), recorder armed, FW log groups
`main,cleanup,pm,pow,hwr`, no `debug_dump`. Host collection was started
before the workload by `tools/round92-collector.sh`; it ended with
`ssh-loss rc=255` and preserved `userspace.log` (855 lines),
`event-recorder.log`, `firmware-trace.log` (267 lines) and `kernel.log`
(4176 lines).

### Last reached userspace stage (observed)

`[R92] ... vkQueueSubmit ENTER` is the last marker. Earlier markers all
succeeded, including:

- `vkCreateInstance EXIT result=0`
- `vkEnumeratePhysicalDevices EXIT result=0 count=1`
- `vkCreateDevice ENTER` ... `vkCreateDevice EXIT result=0` (t=194798 us)
- `vkBeginCommandBuffer EXIT result=0`
- `vkEndCommandBuffer EXIT result=0`

`vkQueueSubmit` did not return before the reset. Fence wait and readback
were never reached.

### Host scheduling recorder (observed)

6 entries before SSH loss, all `res=0`, `overflow=0`: DM3 three events
then DM2 three events, KCCB write/read offsets advancing 2 -> 6.

### Firmware trace (observed)

- TA: `Is TA: 1, finished: 1 on HW 0 (HWRTData = 0xc0038a80)`,
  `ALIST0 SP = 2, MLIST0 SP = 9` with non-zero VCE/TE/ALIST bases.
- PM context selection for 3D: `Is TA: 0, finished: 0 on HW 0
  (HWRTData = 0xc0038a80)`, `FL-3D-Base: 0xfa0003f900` (inside the PM Meta
  heap), same MList values.
- `Kick 3D: FWCtx 0xc0038568 @ 392, RTD 0xc0038a80, Partial render:0,
  CSW resume:0`.
- Immediately after: `MMU fault event: 0x00000200 (debug info: mmu pf)`,
  `BIF0 page fault detected`, `GPU-0 has locked up`.
- HWR: `Analysis DM3: Lockup FWCtx: 0xc0038568. Need to skip to next
  command`, hardware reset, `Recovery DM3: ... DM fully recovered`,
  freelist reconstruction.
- No `Unable to choose PM HW context` assertion appears.

### Kernel-side RGX dump (observed)

- `BIF0 - FAULT`, `MMU status 0x1041`: PC = 1, Page Size = 0
  (Page Catalog).
- `Request 0x0004170000000080`: IPF (DBSC), **Reading from
  `0x0000000080`**.
- `No matching Devmem History for fault address`.
- `PERF_3D_PHASE = 0`, `PERF_3D_CYCLE = 0`, `ISP_RENDER = 0`,
  `ISP_CTL = 0`, `ISP_STATUS = 0`, `EVENT_STATUS = 0`.
- HWR count `3D(1/1+0)`; recovery record for PID 1420
  (`vk-triangle-dia`), HWRTData `0xC0038A80`, `Guilty Lockup`.
- FW MIPS state: `PC 0xC0015F60`, `EPC 0xC0015F5C`,
  `CAUSE 0x00800000`, `BAD 0xC002B008`.
- After the dump the host kernel itself hit a NULL-pointer dereference
  (`virtual address 0000016c`) in the DDK debug path; the phone then
  watchdog-reset. This is a secondary host-side bug triggered while
  dumping, not the rendering failure.

## 6. Analysis

Last confirmed successful stage: the 3D command was accepted by firmware
and the PM context was selected (MList/AList valid, no PM assertion).
First confirmed unsuccessful stage: the first 3D hardware access, a BIF0
read at device VA `0x80`.

- A (PM handshake timeout): **not supported** by this capture - no PM
  assertion, PM selection lines present, and the DM3 lockup is attributed
  to the BIF fault. The `FUN_c0012d7c` return value itself is still not
  directly observable.
- B (PM context busy/selection failure): **not excluded**, but the
  context-selection trace looked normal.
- C (PDS/launch configuration): **supported by a strong coincidence** -
  the faulting address `0x80` equals `FWIF_PDS_HEAP_EOT_OFFSET_BYTES`
  (128), the value Mesa writes to `s3DRegs.event_pixel_pds_code`.

Static FW check: in `FUN_c000e5a8`, the 3D handler loads
`s7+0x48` (the CMD3D `event_pixel_pds_code` field when `s7` is the command
base) and writes it verbatim to the unnamed MMR `0xcf80628`
(`c000e8fc lw a0,0x48(s7)`; `c000e904 sw a0,0x628(a2)`), then zeroes
`0xf10/0xfc8/0xfcc`. No PDS heap base is added on that path. The
submitted value is a heap offset (`pds_vma` map + `static_data_offsets.eot`),
while the PDS data address is submitted as an absolute device address.

Hypothesis (NOT proven): MMR 0x628 is an address register, so the ISP
fetched PDS code at `0x80` instead of `PDS-heap-base + 0x80`. Proof would
require observing that `s7+0x48` really is `event_pixel_pds_code` in this
call and that no other unit issued the `0x80` read. A second capture with
a different `event_pixel_pds_code` value (or an offline decode of the PDS
stream) is the discriminator.

## 7. Fixes implemented this round

- None to the driver. The only verified defect fixed earlier is the PM
  Meta heap row (Round 90, built; Round 91/92 deployed and confirmed:
  device creation and heap init succeed).
- No speculative patch was applied: the `0x80` root cause is not yet
  proven, and the directive forbids inventing a correction.

## 8. Proposed minimal fix (pending one confirmation capture)

If confirmed, the smallest correction is to submit the absolute EOT code
address instead of the heap offset, at
`mesa/src/imagination/vulkan/pvr_arch_job_transfer.c` where
`regs->event_pixel_pds_code` is filled (or equivalently in the 3D stream
builder), using
`cmd_buffer->device->heaps.pds_heap->base_addr.addr +
FWIF_PDS_HEAP_EOT_OFFSET_BYTES`, with the PDS static VMA offset verified
(fix location and base need that one check; the PDS heap base is
`0xDA00000000` from the vendor heap table).

## 9. Git and publication

- Mesa (`mesa-pvr/mesa`, branch `ge8322-bringup`, fork
  `Ahmed234567890/mesa-pvr-ge8322`): no new changes this round.
- DDK (`ums9230-ddksrc`): no new changes this round (Round 91 commits
  `c8978183c`, `34f06da3c` remain local; no user-owned remote).
- `pvr-ddk-reverse` (`pvr-reverse`, master): Round 92 documents plus the
  diagnostic harness and collector.

## 10. Single recommended next action

Repeat the same one-triangle capture once with the PDS code value
discriminated: run the harness with an environment override that makes
`event_pixel_pds_code` a recognisably different value (or decode the
submitted PDS stream offline) and compare the BIF fault address. If the
fault address follows the value, the PDS code address hypothesis is
proven and the fix above is justified; if it stays `0x80`, another unit
is responsible and the ISP/PM path (B) must be investigated instead.
