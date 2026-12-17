# Round 29 - why the ISP never starts 3D execution

## 1. Starting state

- TA fixed (`f1263ed1397`): TA completes, writes its PR fence, no TA HWR.
- CMD3D ABI corrected and asserted (`28a1ecab227`): 352 bytes, regs@16,
  flags@0x150. Verified effect: the FW trace now reports the real
  `ISPCtl=0x00023000`.
- 3D DM still locks up, `USCSlotsUsedByDM=0`.

## 2. What was checked this round

### ISP launch path (FUN_c000e5a8)

- The handler starts the ISP by writing `ISP_RENDER = 3`
  (MMR 0x0f08, RGX_CR_ISP_RENDER) in two paths (0xfc56 and 0xfef4), both
  preceded by `ISP_CTL = 0x20000` and `ISP 0xf10 = 0`, and by clearing
  0xf30.
- A branch on `ISP 0xf48` bit 4 chooses between the two paths; 0xf48 is
  programmed from the CMD3D field at regs+0x60. Both paths start the ISP.
- The FW also does `ISP_RENDER |= 0x10` in the TA-side context switch
  (0xefc2), reads and writes ISP_CTL from regs+0x30.
- HWR at the timeout prints `RGX DM3 phase count=0x00000000`, i.e. the ISP
  completed no phase at all.

### Register 0x618

FW writes `0x80` to MMR 0x618 unconditionally in the 3D handler
(0xc000e8ce). 0x618 is not present in the KM register map
(rgx_cr_defs_km.h), i.e. it is a firmware-only register; its meaning could
not be established from the DDK sources available. It is not inferred from
its offset.

### TA output validation

- FW MLIST checker enabled (`apphint/CheckMList=Y`): reports
  `MLIST0 is empty` and `MLIST0 SP = 0`.
- For a clear-only render with no geometry this is expected (no parameter
  entries were generated), so it does not by itself prove the TA output is
  invalid - but it also gives no positive evidence that the 3D has valid
  tiling work.
- `TE Region headers base 0x8000092000 (RGNHDR Init: 1)` appears in the RTD
  trace; the region-header contents are kernel-managed memory that is not
  readable from userspace without kernel instrumentation.

### 3D PDS configuration

- The EOT PDS code lives at the static PDS offset 0x80
  (`FWIF_PDS_HEAP_EOT_OFFSET_BYTES`) and is now sent (regs+0x38).
- The DOUTU execution-address field is 30 bits at bit 2, i.e. a 32-bit
  address. The USC heap is at 0x10_00000000, so the truncated value equals
  the intended heap offset - not a bug.
- `event_pixel_pds_info` (0x201) folds into PDS state 0 (MMR 0x1780) as
  expected from the PDS_STATE0 field map.

### Partition / tiles-in-flight hypothesis

The GE8322 device table carries `max_partitions = 10` marked
"[GE8300] TODO". A new knob `PVR_MAX_PARTITIONS` allows overriding it.
Tested on hardware with 1: the 3D still locks up (3D HWR count increases by
two per run - main 3D and TQ 3D).

## 3. Execution timeline (current evidence)

| # | Stage | Status |
|---|---|---|
| 1 | 3D job submitted | proven (submit returns) |
| 2 | FW receives kick | proven (`Kick 3D` trace) |
| 3 | CMD3D decoded | proven (FW programs ISP regs from our fields) |
| 4 | ISP control initialized | proven (ISP_CTL = 0x23000) |
| 5 | TA output consumed | unobservable (region headers kernel-owned) |
| 6 | ISP launch condition | unknown (ISP_RENDER=3 is written on both paths, but the phase count stays 0) |
| 7 | PDS program fetched | not reached (PDS checksums and USC slots stay 0; poisoning PDS data gives no fault) |
| 8 | USC execution | not reached |

Last confirmed stage: 4. First missing: 6.

## 4. Conclusion

The 3D wedge is not caused by s3DRegs content, the PDS data address, the
partition count, or the CMD3D ABI (all tested). It occurs between ISP
control initialization and the first PDS fetch. The remaining candidates
are the ISP start condition itself and the TA-produced tiling input, both
of which need kernel-side observability (region-header memory, ISP
registers during the hang) that is not available from userspace.

## 5. Artifacts

- Phone logs: `persist/logs/phone/round29/`.
- Mesa knob: `PVR_MAX_PARTITIONS`.
