# Round 93 - PDS address hypothesis: analysis and verdict

Facts, deductions, hypotheses and unknowns are kept separate. No Mesa
source change was made: the evidence did not establish one. No GPU
workload was run in this round.

## 1. Workers (real subagents)

| Worker | Session | Scope | Outcome |
|---|---|---|---|
| A | `ses_d75b2e267ffersf6SB6GNEWcVi` | firmware/register semantics | `s7` provenance, `0x618`/`0x628` writes, register semantics undetermined |
| B | `ses_d75b2e265ffePxOE36JPZLEt7D` | Mesa PDS address derivation | EOT VA `0xDA00000080`; the CMD3D field is a 28-bit PDS offset, not a VA |
| C | `ses_d75b2e263ffeVTvriAt5ibdQq1` | offline capture analysis | `0x80` hypothesis NOT uniquely supported; no stream dump in the Round 92 capture |

Parent re-verified: the `0x618`/`0x628`/`ISP_CTL` stores in the firmware,
the PDS exec base programming, the 28-bit field width in `cr.xml`, the
heap-relative PDS upload offsets in `pvr_device.c`, and the Round 92 fault
record.

## 2. Confirmed facts

1. **EOT PDS program GPU VA is `0xDA00000080`.** The static PDS VMA is
   allocated at the heap carveout address (`pvr_srv.c:162-169`,
   `pvr_winsys_helper.c:242-248`, `pvr_srv_bo.c:421`), the EOT program is
   written at `pds_vma + 0x80` (`pvr_winsys_helper.c:353-354`), and the
   PDS heap base is `0xDA00000000`. The Round 92 log shows the
   `addr=0xda00000000 size=0x10000` carveout mapping and PDS addresses in
   the `0xDA0003xxxx` range.
2. **`CR_EVENT_PIXEL_PDS_CODE` cannot carry that VA.**
   `cr.xml:484-488`: field `addr` is bits 4..31 (28-bit, 16-byte units,
   4 GB range). `__pvr_address()` masks without asserting, so
   `0xDA00000080` packs to `0x80`. Adding the heap base in Mesa is
   provably a no-op.
3. **PDS code/data fields are heap-relative offsets by convention.**
   `pvr_gpu_upload_pds()` returns `dev_addr - pds_heap_base` for both data
   and code (`pvr_device.c:914-915`, `928-930`); VDM `PDS_STATE1/2`,
   `CR_CDM_CONTEXT_PDS0` and `CR_EVENT_PIXEL_PDS_CODE/DATA` are all fed
   those offsets; `pvr_dump_csb.c` re-adds the base only for printing.
4. **The PDS execution base is `0xDA00000000`.** The KM puts
   `RGX_PDSCODEDATA_HEAP_BASE` into `sPDSExecBase` (`rgxfwutils.c:2500`)
   and the firmware writes it to MMR `0x610/0x614` at init
   (`c0001626`/`c000162a`, from `SYSINIT+8`).
5. **Firmware 3D handler stores** (raw bytes verified):
   `c000e8c6 addiu $2,$zero,0x80` / `c000e8ce sw $2,0x618($4)`;
   `c000e8fc lw $4,0x48($23)` / `c000e904 sw $4,0x628($6)`;
   `c000ea18 lw $14,0x40($23)` / `c000eac2 sw $14,0xf38($4)` (ISP_CTL).
6. **MMR `0x618` and `0x628` have no documented meaning.** They are absent
   from the KM register map, the vendor register dump, vendor headers and
   firmware strings. They are write-only from firmware.
7. **Round 92 fault:** read by `IPF (DBSC)` at device VA `0x80`, page
   catalogue fault (`MMU status 0x1041`), immediately after `Kick 3D`,
   with no PM assertion. The ISP registers in the dump were read after
   HWR reset and are all zero (uninformative).

## 3. What is NOT established

The Round 92 capture has **no VDM stream dump** (PVR_DUMP_STREAM was not
set), so the submitted `event_pixel_pds_code` value is inferred from
source, not observed. The value `0x80` appears in the capture only in the
fault record. The register semantics of `0x618`/`0x628`, and whether the
`0x610` PDS base is applied to them, are unknown.

## 4. The `s7` identity conflict (unresolved)

Two self-consistent models fit the firmware reads:

- **Model 1 - Mesa header correct, `s7` = CMD3D base.** Then regs =
  `s7+0x10` and every anchor matches the Mesa header exactly
  (`isp_ctl` 0x30, `pds_info` 0x34, `pds_code` 0x38, `view_idx` 0x3c,
  `pds_data` 0x40, `pbe_word` 0x78, `pds_bgnd` 0x100, mirror 0x130), and
  the `0x628` source is our `pds_code = 0x80`, matching the fault address.
  Weakness: `0x160(s7)` is used as the flags word, which would lie past
  the 0x160-byte command.
- **Model 2 - Mesa header has 0x10 extra at the start, `s7` = CCB header.**
  Then regs = `s7+0x20` and the same anchors map to Mesa offsets minus
  0x10; `0x160(s7)` is exactly `CMD3D+0x150` (flags), and Round 33's
  "CMD3D+0x34 -> 0x1780" note agrees. Weakness: `0x628` would receive
  `isp_bgobjvals` (historically `0x1ff`), not `0x80`, so the fault would
  have to come from the constant `0x80` written to `0x618`.

Neither model is proven. Mesa's own header is the subject under test in
Model 2, so it cannot arbitrate. No authoritative DDK FWIF header for the
3D regs is available locally.

## 5. Verdict on the Round 92 hypothesis

**NOT proven.** The "absolute address in the field" variant is disproven
(28-bit field, truncation). The "field value 0x80" variant survives only
under Model 1, and the evidence is not unique: `0x618` receives `0x80`
unconditionally in both models.

## 6. Source changes, builds, regressions

None. No Mesa patch was applied: one candidate fix is provably a no-op
and the other rests on a contested layout. No build or regression run was
performed because there was no change to build. The Round 92 harness
`vk-triangle-diag.c` and host collector `round92-collector.sh` remain
valid and unchanged.

## 7. Hardware

- At round start the authorized candidate `d9f855e2...` was already
  installed and loaded (file hash verified); no new deployment was
  performed.
- No triangle was run: this round's validation precondition - an
  implemented, reviewed and built address fix - was not met, and a run
  would only reproduce the same fault without testing a hypothesis.
- The vendor module was restored and verified as the final state:
  `6843bf0e...486d2c` on disk and at `/root/pvrsrvkm.ko.orig`, loaded
  `pvrsrvkm` 1261568, no `event_recorder` parameter, `/proc/pvr/gpu00`
  present, `[drm] Initialized pvr 1.18.6267915`, Debian boots normally.

Secondary defect observed in Round 92 (documented, not fixed): after the
GPU fault the KM debug path NULL-dereferenced in
`CheckGpuPowClkState -> regmap_read` (`kernel.log:4080-4114`).

## 8. Git and publication

- Mesa (`mesa-pvr/mesa`, branch `ge8322-bringup`): no change.
- DDK (`ums9230-ddksrc`): no change this round.
- `pvr-ddk-reverse` (`pvr-reverse`, master): this document and the PDS
  evidence are published.

## 9. Single next action

One discriminating triangle run (needs authorization):

```
PVR_DUMP_STREAM=1 PVR_3D_RAW=0x28=0x100,0x38=0x104 ./vk-triangle-diag
```

`PVR_3D_RAW` offsets are byte offsets relative to `s3DRegs`
(`pvr_arch_srv_job_render.c:916-930`). Two distinct poison values are
written to the two candidate `pds_code` offsets. The BIF fault address
then decides:

- `0x100` -> firmware consumes regs+0x28 (Model 2; the Mesa header is
  shifted).
- `0x104` -> firmware consumes regs+0x38 (Model 1; `pds_code` confirmed).
- stays `0x80` -> neither; the source is the `0x618` constant or an
  unrelated unit.

The stream dump also records every submitted register, which settles the
layout question independently.
