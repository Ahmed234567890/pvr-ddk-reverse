# TA hang root cause and fix (GE8322, DDK 1.18, Mesa pvr)

## 1. Original failure signature

- `vkQueueSubmit` succeeds but `vkWaitForFences` times out, or the fence is
  signalled only after a hardware-recovery (HWR) reset.
- FW trace at the hang:
  `HWRTData [0xc0038a80] HW Context is busy: submitted = 2, executed = 0`
  (raw SFID `0x70032011`), repeated.
- FW trace: `UFO PR-Check: [0xc003a008] is 0x00000000 requires >= 0x00000001`
  - the 3D waits on the TA's partial-render fence, which the TA never writes.
- HWR check log: `USC Slots result for Core0, DM2 is HWRNeeded=1
  USCSlotsUsedByDM=0` - the TA never launched a single USC (PDS) program.
- `VDM_CONTEXT_STORE_STATUS = 1` (complete, no resume pending), FW MIPS PC at
  the idle loop - the firmware itself is healthy.

## 2. Correction to the earlier bisection table

Earlier rounds recorded `PVR_ZERO_TA_REGS=1` as "job COMPLETES". Round 26
re-measured it: the fence completes, but the HWR counters advance
(TA 33 -> 34, 3D 35 -> 36) and the clear colour never reaches the buffer.
**Every "completes" entry in the bisection table is an HWR-forced fence, not
a TA completion.** The table only distinguishes "HWR fires quickly (invalid
pointer -> immediate fault)" from "HWR fires late (silent wedge on a valid
stream)". The TA had not completed a single job before this round.

## 3. Verified register configuration (firmware side)

The TA kick handler in the firmware (`FUN_c0011090`, listing in
`asm/fw/ta_kick_handler.dis.S`) reads the client TA command at
`CMDTA = a2 + 0x10` (the 16-byte CCB command header precedes it) and, among
other things:

```
c00112a2: lw   $a2, 0x600($v0)        ; old PDS control
c00112a6: lw   $a0, 0x40($fp)         ; CMDTA+0x30
c00112aa: lwp  $t2, 0x28($fp)         ; CMDTA+0x18 (border table)
c00112ae: and16 $a1, $a2
c00112b0: andi $a0, $a0, 0xff00
c00112b4: or16  $a0, $a1
c00112b6: sw   $a0, 0x600($v0)        ; MMR 0x600 bits 15:8 = CMDTA+0x30 bits 15:8
```

At firmware init the same register is set to `0x27939300`
(`lui $t0,0x2793; ori $t0,$t0,0x9300` at `c0001664/166c`, stored at
`c0001672`). Its bits 15:8 are therefore `0x93` by default.

Mesa's `struct rogue_fwif_ta_regs` had a field `tpu` at CMDTA+0x30 which was
never set (the struct is zeroed and the KMD stream parser does not fill it),
so the firmware replaced the `0x93` with `0x00` on every TA kick.

## 4. Vendor comparison

- DDK 1.11-based open port (img-pvr,
  `fw-api/pvr_rogue_fwif_ddk111.h`): the TA register block carries
  `pds_ctrl` and the comment "CR_PDS_CTRL, loaded by the firmware on every
  TA kick. Bits 15:8 cap the vertex tasks per USC: with a cap of 1, a draw
  that needs a second VS task deadlocks the TA. The vendor driver sends
  `DDK111_FWIF_TA_PDS_CTRL` on every kick." Value: `0x9300`.
- The DDK 1.18 firmware's own init value `0x27939300` has the same low half.
- A vendor Vulkan binary scan finds `mov.w r0, 0x9300` in its render setup.

## 5. Root cause (TA)

The TA PDS control field at CMDTA+0x30 was left at zero. The firmware folds
it into MMR 0x600 bits 15:8, clearing the PDS task limits. The TA then never
launches its context/USC programs (HWR sees `USCSlotsUsedByDM=0`) and locks
up; the firmware waits forever for the TA completion event, and the HWR
watchdog eventually resets the GPU and force-signals the fence.

## 6. Experiment and verification

- Phone, clear-only workload, `PVR_TA_PDS_CTRL=0x9300`:
  - FW trace: `Kick TA ... First kick:1, Last kick:1` followed by
    `TA finished`.
  - `UFO Update: [0xc003a008] = 0x00000001`, then
    `UFO PR-Check ... is 0x1 requires >= 0x1` passes and the 3D is kicked.
  - `Number of HWR: TA(0/0+0)` - no TA recovery at all (was 1-9 per run).
  - Zero `HWRTD_BUSY` trace records (was 1071 in a comparable dump).
- Fresh boot with the fix committed (no environment knobs):
  - `TA finished` in the FW trace, `TA(0/0+0)` HWR counters.
  - Remaining: `Number of HWR: 3D(2/2+0)`; the 3D locks up
    (`USCSlotsUsedByDM=0` for DM3) and the clear still does not reach the
    buffer.

## 7. Implemented Mesa change

`src/imagination/vulkan/winsys/pvrsrvkm/pvr_arch_srv_job_render.c`:
`regs->tpu = 0x9300U` on every geometry kick (with `PVR_TA_PDS_CTRL` as an
experiment override). The field is at CMDTA+0x30 and is what the firmware
reads as the TA PDS control.

## 8. Remaining limitation: the 3D

With the TA working, the 3D DM now runs and locks up on its own
(`DM3 has locked up`, `USCSlotsUsedByDM=0`). Strong static evidence points
at the 3D command layout:

- FW alignment table (in `rgx.fw`): `CMD3D` is 352 bytes with `s3DRegs` at 16.
- Mesa's `struct rogue_fwif_cmd_3d`: 488 bytes with `regs` at 16
  (`s3DRegs` = 448 bytes).
- The FW 3D handler reads s3DRegs fields at fixed offsets (0x10..0x140) and
  writes them to MMRs; e.g. it reads the render flags at CMD3D+0x150, which
  in Mesa's layout is inside `pbe_word[7]`. The FW's PBE array starts at
  s3DRegs+0x78 with 16 u64 (8 targets x 2 words), while Mesa's starts at
  0x98 with 8 x 3 words.

So the 3D command is being decoded with shifted fields. Recovering the exact
DDK 1.18 `s3DRegs` layout is the next step; the FW read table is recorded in
NEXT.md and `persist/logs/phone/round26/`.

## 9. Artifacts

- `persist/logs/phone/round26/exp-pdsctrl/` - run with the PDS control value.
- `persist/logs/phone/round26/exp-verify/` - fresh-boot verification run.
