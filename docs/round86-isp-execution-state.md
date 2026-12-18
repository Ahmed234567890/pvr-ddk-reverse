# Round 86 - ISP execution and first-use context (static)

Status: worker B (ISP_RENDER) integrated; workers A (FUN_c0012d7c) and
C (first-use ISP context) pending at the time of writing.

## ISP_RENDER (0xcf800f08) inventory - complete

DDK: `RGX_CR_ISP_RENDER (0x0F08)` mask 0x1FF; MODE bits 0-1
(NORM=0, FAST_2D=2, FAST_SCALE=3), RESUME_EN bit 4.

| Address | Access | Function | Value / guard |
|---|---|---|---|
| c000e8ca | write | FUN_c000e5a8 (FRAG/3D) | 0 (clear) |
| c000efc2 | read | FUN_c000e5a8 | - |
| c000efcc | RMW | FUN_c000e5a8 | old \| 0x10 |
| c000f6dc | read | FUN_c000f6c8 | tests MODE == 3 |
| c000f804 | write | FUN_c000f744 (TQ_3D) | [cmd+0x4c] |
| c000f9da | read | FUN_c000f744 | - |
| c000f9e2 | RMW | FUN_c000f744 | old \| 0x10 |
| c000fb0a | read | FUN_c000fafc | MODE into s1 |
| c000fc76 | write | FUN_c000fafc | 3 (FAST_SCALE) |
| c000ff06 | write | FUN_c000fafc | 3 (FAST_SCALE) |
| c0010392 | write | FUN_c000fafc | 0 |
| c0011aee | read | FUN_c0011a84 | tests MODE != 0 |
| c0011b20 | read | FUN_c0011a84 | tests MODE != 0 |
| c0012f28 | read | FUN_c0012d7c | tests MODE != 0 |

## FRAG/3D vs TQ_3D

- FUN_c000e5a8 never writes MODE=3. It clears ISP_RENDER at c000e8ca and
  sets RESUME_EN after the ISP restore at c000efcc. Its `.pdr` extent is
  c000e5a8..c000f6c7 (the f6c6-f742 fragment belongs to FUN_c000f6c8,
  correcting the round-85 "dead fragment" description).
- FUN_c000f744 writes the full [cmd+0x4c] value at c000f804 and sets
  RESUME_EN at c000f9e2.
- The literal MODE=3 writes are in FUN_c000fafc (c000fc76, c000ff06),
  not in either DM handler.
- Both DM handlers call FUN_c000e418 with masked psContextState+0xc, and
  both require a FWCC+0x1c condition (e5a8: whole byte != 0;
  f744: bit 0 != 0).
- After the restore, e5a8 additionally writes 0x298/0x1c8 from
  psContextState+0xc/+0x10.

## Corrections to earlier notes

- Round 29's 0xfc56/0xfef4 ISP_RENDER sequences belong to FUN_c000fafc
  (writes c000fc76/c000ff06), not FUN_c000e5a8.
- Round 29's "ISP 0xf48 bit 4" is bit 2 (mask 4) and bit 30
  (mask 0x40000000).
- Round 29's "0xefc2 ISP_CTL" is the ISP_RENDER RMW; ISP_CTL from
  CMD3D regs+0x30 is c000eac2.

## Execution-state diagram (preliminary, corrected ordering)

```
3D client CCB cmd cb
  -> FUN_c000e5a8
  -> FWCC validation (a1 != 0, [FWCC+0x88])
  -> BIF PIXEL catalogue setup (FUN_c00050b0, a1=3)
  -> FUN_c0012d7c (reads ISP_RENDER MODE)
  -> HWRT/ISP preparation
  -> ISP context restore (FUN_c000e418, psContextState+0xc)
  -> ISP_RENDER = old | RESUME_EN
  -> [unknown] first ISP phase
  -> [unknown] EOT PDS
  -> [unknown] USC/PBE
```

Every transition after RESUME_EN is unproven. Runtime branch outcomes are
not inferred.

## Worker A: FUN_c0012d7c reconstructed

- Extent c0012d7c..c0013663 (next .pdr entry c0013664), frame 0x78, four
  returns. Exactly two callers: c000e662 (3D handler) and c001112e
  (TA kick handler). No indirect references.
- It is a PM hardware-context selection / save-restore state machine for
  an RGXFWIF_HWRTDATA: it binds the HWRTDATA's MMU/page-catalogue state
  to one of two PM HW contexts, programs 0xcf8002d8/2e0, 0x1248-0x1284,
  0x268-0x2e4, performs 0x2a0/0x2a8 and 0x190/0x288 request/ack
  handshakes, and updates HWRTDATA.eState (+0x4c). Firmware assert in
  this path: "Unable to choose PM HW context" (firmware/rogue/rgxfw_pm.c:1204).
- ISP interaction: one read of ISP_RENDER bits 0-1 at c0012f28 as a busy
  gate. It writes no ISP register.
- Call arguments: a0 unused; a1 = HWRTDATA pointer; a2 = new RTDATA state
  (1/2/4 observed); a3 = address tag bits (both callers pass 0); stack
  arg = slot index (0 from TA, 1 from 3D).
- Return: 0 = proceed with kick, 1 = context (re)initialise / abort path,
  2 = busy/handshake failure, 3 = never produced (both callers test it).
- 3D call site passes a static .shdatabss object (0xc0032708) as a1 in
  the fafc-derived paths, while TA passes the real command HWRTDATA;
  this provenance difference is unresolved.

## Worker C: first-use ISP_STORE contents

Verdict: on first use au3DReg_ISP_STORE[0..6] are all zero.

- Allocation: DevmemFwAllocate with RGX_FWCOMCTX_ALLOCFLAGS, which
  includes ZERO_ON_ALLOC (rgxfwutils.h:342-352; rgxta3d.c:3606;
  rgxtransfer.c:178). Size 16 + 7*4 = 44 bytes.
- FW_MAIN resolves to the UMA heap on this platform; OSMEM pages are
  zeroed (__GFP_ZERO / _MemsetPageArray), and DevmemSubAllocate has an
  explicit zero-memset fallback for reused suballocations.
- The host never writes the ISP_STORE words (only the TA call-stack
  pointer is host-initialised, in a different field).
- The only firmware software writer is the 3D context-store block at
  c0010500..c0010676 (+ finalise c001075c..). It is statically
  unreachable: its gate is [gp-0x1494] & 1, and [gp-0x1494] is written
  once at c0000c40 with a value that is 4 or 0.
- FUN_c000e418 therefore restores zeros into
  0xcf801020/28/30/78/80/88/b0 on the first use, then ISP_RENDER
  RESUME_EN is set. Same for TQ-3D. TA has no ISP store array; TQ-2D has
  no context-state buffer at all.
- Refines round36: not "whatever the allocation contained" but
  provably zero.

## Corrected execution-state diagram (static evidence)

```
3D client CCB cmd cb (client CCB dispatcher c0006118)
  -> FUN_c000e5a8                              [proven]
  -> FWCC validation (a1, [FWCC+0x88])          [proven]
  -> BIF PIXEL catalogue setup (FUN_c00050b0)   [proven]
  -> FUN_c0012d7c PM HW-context select/save     [proven; reads ISP_RENDER]
  -> HWRT/ISP preparation                     [partially proven]
  -> ISP context restore (FUN_c000e418)         [proven; loads zeros on first use]
  -> ISP_RENDER |= RESUME_EN                   [proven]
  -> first ISP phase                          [UNKNOWN - no evidence]
  -> EOT PDS                                  [UNKNOWN]
  -> USC/PBE                                  [UNKNOWN]
```

No transition after RESUME_EN is established. Runtime branch outcomes are
not inferred.
