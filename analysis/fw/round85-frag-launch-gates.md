# Round 85 - FRAG/3D launch gates (static)

Status: worker B (PDS/ISP helpers) integrated; CFG worker and host-ABI
worker still running at the time of writing.

## FUN_c00050b0 - page-catalogue base programmer (corrected)

Not a PDS code launcher. It programs `RGX_CR_BIF_CAT_BASE(1+idx)` and the
`RGX_CR_BIF_CAT_BASE_INDEX` requestor fields.

- args: a0 = FW mem-context pointer (`FWCC+0x88 & 0xc1fffffc`),
  a1 = requestor selector (0 HOST, 1 ?, 2 TA, 3 PIXEL, 4 CDM),
  a2 = trace only.
- reads a0+0/4 (PC base), a0+8 (CAT base index), a0+0x14 (flags bit 3).
- writes `0xcf801208+idx*8` (base), `0xcf801240/0xcf801244` (index fields).
- calls `FUN_c0003360(0x1c)` -> SLC flush/invalidate `0xcf803818=0x10`,
  BIF invalidate `0xcf8012a0=4`, then bounded polls.
- returns 1 on success, 0 on null context / no table entry / failed poll.

Call sites: c000b656, c000dcc6, c000e650 (3D), c000f7c6 (TQ_3D),
c001001e, c001111a (TA), c001445e (CDM).

## FUN_c000e418 - ISP context restore

- extent c000e418..c000e5a5; a0 = &psContextState[0xc], i.e.
  `&RGXFWIF_3DCTX_STATE.au3DReg_ISP_STORE[0]`.
- writes seven 32-bit values: a0+0 -> 0xcf801020, +4 -> 0xcf801028,
  +8 -> 0xcf801030, +0xc -> 0xcf801078, +0x10 -> 0xcf801080,
  +0x14 -> 0xcf801088, +0x18 -> 0xcf8010b0.
- only conditional code is trace gating on global bit 4; no error paths.

## 0xcf800f08 = RGX_CR_ISP_RENDER (DDK rgx_cr_defs_km.h:2830)

- 3D handler: `c000e8ca` clears it; after the restore `c000efc2/cc`
  read-modify-write bit 4 (RESUME_EN per DDK field name).
- TQ_3D handler: `c000f804` writes a full value; `c000f9da/e2` sets bit 4.
- function c000fafc writes MODE=3 then 0; readers test bits 0-1.
- Bit 4 is a documented field bit, but its exact role at this site is not
  proven.

## Corrections to earlier notes

- The `gp-0x1540` bit-4 branch at c000efb0 does **not** skip the ISP
  restore: it detours through a trace (`0x70013008`) and rejoins at
  c000efb4.
- s0 at the restore call comes from `FWCC+0x18` (psContextState), not
  `FWCC+0x88` (FW memory context).

## Pending

- Complete CFG of FUN_c000e5a8 (worker A).
- Host structure correlation for every prerequisite (worker C).

## Worker C: host/firmware prerequisite correlation

| Prerequisite | Mesa supplies | Verdict |
|---|---|---|
| HWRTDATA.psPMMListDevVAddr (+0x00) | reservation handle; kernel derives base + i*size | valid (Mesa's own MList BO is dead) |
| HWRTDATA.sMacrotileArrayDevVAddr (+0x98) | 0 (pm_mlist array zeroed) | accepted; MTA unused on GE8322 |
| HWRTDATA.sRgnHeaderDevVAddr (+0xa0) | real address | valid |
| HWRTDATA.sRTCDevVAddr (+0xa8) | real only if layers > 1, else 0 | conditional |
| HWRTDATA.sTailPtrsDevVAddr (+0x90) | real address (TPC BO) | valid |
| HWRTDATA.psVHeapTableDevVAddr (+0x60) | real address | valid |
| HWRTDATA.sHWRTDataCommonFwAddr (+0x44) | none; kernel allocates | valid (kernel) |
| HWRTDATA.sRTACtl (+0x70) | only max_rts = layers; arrays kernel-owned | partial |
| HWRTDATA.apsFreeLists (+0x50) | two FW freelist handles | valid |
| HWRTDATA.eState (+0x4c) | none; zero = NONE | valid initial |
| FWCC.psContextState (+0x18) | none; kernel allocates | valid (kernel), Mesa gap |
| FWCC.psFWMemContext (+0x88) | memory-context handle | valid |
| 3DCTX_STATE.au3DReg_ISP_STORE (+0xc) | none | never host-initialized (FW-owned) |
| CMD3D PDS info/code/data | sizes, EOT offset 128, per-view data | valid; data high dword relies on zero-init |

Other verified facts: FWCOMMONCONTEXT is 0xa8 with psContextState at
0x18 and psFWMemContext at 0x88; RGXFWIF_3DCTX_STATE is 16 bytes + 7
ISP store words (NUM_ISP_IPP_PIPES = 7 for this BVNC); the DDK allocates
but never writes au3DReg_ISP_STORE (ISP saves it on context store).
PDS heap base is 0xDA00000000 (DDK) and matches the runtime heap.

## Worker A: complete CFG of FUN_c000e5a8 (e5a8-e742)

- 273 basic blocks (258 reachable; 15 in a dead fragment f6c6-f742 that
  is unreachable from entry), 123 conditional branches, 38 call sites
  (25 distinct), 4 return blocks (one dead).
- All 177 branch/jump targets resolve to instruction starts; delay-slot
  rules (16-bit branches: PC+2+imm; 32-bit: PC+4+imm) validated against a
  fresh capstone decode and LLVM.
- Paths reaching the PDS-launcher call at e650: exactly 64.
- Paths reaching the ISP-restore call at efb8: exactly 189583229583360.
  e650 dominates efb4: every path to the ISP restore passes the PDS
  call first.
- Paths returning without either call: exactly 57 (ecca 1, e6f6 8,
  e67c 48).
- At e650 a1 is always 3; a0 = masked FWCC+0x88 (memory-context pointer).
- At efb8 a0 = [sp+0x38]+0xc, and [sp+0x38] is written once at e5ea from
  the masked context pointer (psContextState+0xc at runtime).
- The efb0 debug-flag branch does not skip the restore; both edges rejoin
  at efb4.
- Runtime branch outcomes are deliberately not inferred.

## Round 86 terminology correction (supersedes "PDS launcher" wording)

`FUN_c00050b0` is the **BIF page-catalogue base programmer**, not a PDS
code/data launcher. It configures `RGX_CR_BIF_CAT_BASE`,
`RGX_CR_BIF_CAT_BASE_INDEX`, SLC invalidation and BIF invalidation. At
`c000e650`: `a0` = FW memory-context pointer, `a1` = 3 (PIXEL requestor),
and its return value decides whether execution continues.

Consequences for earlier statements in this document:
- "Paths reaching FUN_c00050b0 (call at c000e650)" = paths reaching the
  catalogue setup, not a PDS launch.
- The dominance result (every path to the ISP restore passes `e650`)
  means page-catalogue configuration precedes the ISP restore. It does
  NOT establish PDS execution.
- Worker B's section already used the corrected name; the CFG summary
  above used the old wording. All other CFG results are unchanged.

Original results are preserved; only the terminology is corrected.
