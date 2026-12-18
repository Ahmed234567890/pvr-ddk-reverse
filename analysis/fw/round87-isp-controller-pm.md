# Round 87 - ISP controller, PM context and vectored-interrupt entry

Static analysis only. Round-87 workers were stopped at the user's
request; this document integrates their preserved artifacts
(`pvr-reverse/analysis/tmp-preserve/`) with parent verification.
Runtime outcomes are never inferred.

## 1. FUN_c00075cc, FUN_c00073ac and the vectored-interrupt entry

- The sole direct `jals 0xfafc` is at `c00075cc`.
- Owning function: `FUN_c00073ac` - a 5-entry loop; the call is in the
  `s5==3` arm (`c0007590 beq $s5,$v0,0x38` with `v0=3`).
- `FUN_c00073ac` has no direct `jal`/`jals` caller, but it is NOT an
  orphan: the `.exctext` vectored-interrupt entry at `0x9fc02600`
  trampolines to it. Boot CP0 setup (below) proves `0x9fc02600` is
  vectored interrupt vector 4.

Boot CP0 setup (raw bytes decoded with the Ghidra `mipsmicro.sinc` CP0
bitfields; LLVM/Capstone misdecode these words):

| Address | Instruction | Effect |
|---|---|---|
| bfc006a0 | `lui $2,0x9fc0` | |
| bfc006a4 | `addiu $2,$2,0x2000` | `$2 = 0x9fc02000` |
| bfc006a8 | `mtc0 $2,$15,sel1` | **EBase = 0x9fc02000** |
| bfc006b0 | `mfc0 $3,$13` | read Cause |
| bfc006b4 | `lui $2,0x80` | `0x00800000` |
| bfc006b8 | `or16 $2,$3` | `$2 = Cause \| 0x00800000` |
| bfc006ba | `mtc0 $2,$13` | **Cause.IV = 1** |
| bfc006c2 | `mfc0 $2,$12,sel1` | read IntCtl |
| bfc006c6 | `addiu $3,$0,-0x3e1` | mask `~0x3e0` |
| bfc006ca | `and16 $2,$3` | clear VS |
| bfc006cc | `ori $2,$2,0x100` | **VS = 8** |
| bfc006d0 | `mtc0 $2,$12,sel1` | write IntCtl |

These are the only EBase and IntCtl writes in the whole firmware (a scan
of all code sections finds none elsewhere). Cause is written at
`bfc00670` (0) and `bfc006ba`; nothing later clears IV.

Vector address = `EBase + 0x200 + n*0x100` when IV=1 (VS=8 gives 0x100
spacing; the extracted SM-A032F kernel agrees: `arch/mips/kernel/traps.c`
uses `VECTORSPACING 0x100` and `change_c0_intctl(0x3e0, VECTORSPACING)`).

| .exctext address | Class |
|---|---|
| 0x9fc02000 | TLB refill (offset 0) |
| 0x9fc02100 | cache-error slot (nops) |
| 0x9fc02180 | general exception (0x180) |
| 0x9fc02200 | vectored interrupt 0 |
| 0x9fc02400 | vectored interrupt 2 |
| 0x9fc02500 | vectored interrupt 3 |
| 0x9fc02600 | vectored interrupt 4 |

Trampolines decoded from raw bytes (`jalr $k0` with the microMIPS ISA
bit set in the target):

- 0x9fc02432: `lui $k0,0x9fc0; addiu $k0,$k0,0x2ce5; jalr $k0` -> `0x9fc02ce4`
- 0x9fc02532: `lui $k0,0xc000; addiu $k0,$k0,0x70c1; jalr $k0` -> `0xc00070c0`
- 0x9fc0267e: `lui $k0,0xc000; addiu $k0,$k0,0x73ad; jalr $k0` -> `0xc00073ac`

The `0x9fc02600` stub saves the full register set (frame 0xb4) before the
call. Runtime entry into it is not proven statically: it requires an
interrupt taken with vector number 4. Which hardware source drives each
vector number is not established (no SoC interrupt map in the artifacts).

## 2. FUN_c000fafc - ISP controller

Entry reads `ISP_RENDER` (`c000fb0a`) and masks bits 0-1 (MODE) into
`s1`. It is the only function that writes MODE=3.

### MODE=3 path 1 (write at c000fc76)

Instruction evidence (`tmp-preserve/fafc.ann.txt`):

```
c000fc36  lw  $v0, 0xf48($a3)      ; ISP 0xf48
c000fc3a  lw  $v1, 0xf4c($a3)
c000fc3e  andi16 $v0, $v0, 4        ; bit 2
c000fc40  beqzc $v0, -> c000fe8c   ; else no MODE=3
c000fc44  lw  $v0, 0xf48($a3)
c000fc48  lw  $v1, 0xf4c($a3)
c000fc4c  lui $v1, 0x40             ; 0x40000000
c000fc50  and16 $v0, $v1
c000fc52  beqz $v0, -> c000fe8c
c000fc56  lui $v0, 1
c000fc5a  addiur2 $v0, $v0, 1       ; 0x10001
c000fc5c  lwp $a0, 0x158($s1)       ; context field
c000fc60  sw $v0, 0xf18($a3)
c000fc64  lui $v0, 2
c000fc68  sw $zero, 0xf10($a3)
c000fc6c  sw $v0, 0xf38($a3)        ; ISP_CTL = 0x20000
c000fc70  li16 $v0, 3
c000fc72  sw $zero, 0xf30($a3)
c000fc76  sw $v0, 0xf08($a3)        ; ISP_RENDER = 3 (MODE=FAST_SCALE)
```

Prerequisites (with the earlier round-86 guards): `s6 != 0`, entry
MODE == 0, `ISP 0xf48` bit 2 set, `ISP 0xf48` bit 30 set. ISP_CTL is
programmed to 0x20000 immediately before MODE=3.

### MODE=3 path 2 (write at c000ff06)

```
c000fe90  andi16 $v0, $v0, 0x20
c000fe92  beqz $v0, -> c000ff5c
c000fe98  lw  $v1, -0x10c4($gp)
c000fe9c  li16 $v0, 4
c000fe9e  beq $v1, $v0, -> c000ff5c
c000fea2  lui $a3, 0xcf80
          ... reads 0x1550/0x1554 ...
c000fef0  sw  $v0, 0x1514($a3)
c000fef4  lui $v0, 2
c000fef8  sw  $zero, 0xf10($a3)
c000fefc  sw  $v0, 0xf38($a3)        ; ISP_CTL = 0x20000
c000ff00  li16 $v0, 3
c000ff02  sw  $zero, 0xf30($a3)
c000ff06  sw  $v0, 0xf08($a3)        ; ISP_RENDER = 3
```

Additional prerequisites: `[s5+0x48] & 0x20` set and `[gp-0x10c4] != 4`.

### Clear

`c0010392 sw $zero, 0xf08($a3)` clears ISP_RENDER together with
`0x298/0x1c8` and writes `0xf00`. It is guarded by `[s1+0x160]` bit 22,
`s3 == 0`, and matching `0xf20/0xf24` reads.

MODE=3 is a request programmed by the ISP controller, not proof of a
successful render. Both MODE=3 writes preserve the same structure:
ISP_CTL = 0x20000, ISP 0xf30 = 0, then MODE=3.

### Exact path summary to the FUN_c000e5a8 call

See `analysis/fw/fafc-path-summary.md` (script `fafc_guards.py`) for the
full BDD result. Key exact facts for the call at `c001044e`:

- 165-block entry/target slice, acyclic, 68 conditional nodes;
  85,573,093,226,544 CFG paths (304 distinct branch-outcome cubes).
- `c000fb9a` dominates `c0010446`; every target path loads
  `s1 = [0xc0032710]` there and adds `s7 = [s6+4] & 0xc1fffffc`.
- Forced on every target path: `s6 != 0`, entry ISP MODE == 0
  (`c000fb92` fall), `[s5+0x78] != 0`, and
  `[s5+0x70] < [s5+0x78]-1` (`c000ff9e` taken -> `c001042a`).
- The MODE=3 write block `c000fc5a..c000fe8a` is on some target paths, so
  MODE=3 can be programmed before the `c001044e` call; the MODE==0 guard
  applies only to the entry read.

## 3. Call graph and argument provenance at c001044e

`FUN_c000fafc` calls `FUN_c000e5a8` at `c001044e` with:

| Location | Value | Instruction |
|---|---|---|
| a0 | 0xc0032708 (`gp-0x12fc`) | `c001044a addiu $a0,$gp,-0x12fc` |
| a1 | `s6 = [0xc003270c]` | `c0010448 move $a1,$s6` |
| a2 | `s1 = ([s6+4]&0xc1fffffc)+[0xc0032710]` | delay `c0010452 move $a2,$s1` |
| a3 | `[0xc0032710]` | `c0010442` or delay `c00104fc lw $a3,-0x12f4($gp)` |
| 0x10(sp) | `s0 = ([0xc0032940]==4)` | `c0010446 sw $s0,0x10(sp)` |

Inside `FUN_c000e5a8` (verified over its CFG):

- `s3 = a0` at `e5ce`; `s7 = a2` at `e5cc`; `s4 = [s7+0x14] & 0xc1fffffc`
  at `e5fa` (delay slot of `e5f6 beqz $a0`). The block `e5c8` dominates
  `e65c`, and no other block on any `e5c8 -> e65c` path writes
  `s3/s4/s7`; the block only falls through to `e65c` when `a0 != 0`
  and `s4 != 0`. So on every path reaching `c000e65e`:
  `s3 = a0`, `s7 = a2`, `s4 = [s7+0x14] & 0xc1fffffc`.
- Because `e5c8` can be re-executed (loops from `ecf4`, `ed18`, ...),
  `s7` is the value of `a2` at the last `e5cc`, not necessarily the
  original argument; the `s4` invariant holds for that last pass.
- `c000e65e` bytes `fc 86` = `movep a0,a1,s3,s4` -> `a0 = s3`,
  `a1 = s4` (LLVM 23 reassembly and Ghidra Sleigh pcode agree; Capstone
  5.0.9 wrongly prints `a1,a2,s3,s4` and `annot_e5a8.txt` inherited it).
- `c000e660 li16 $a2,4`; `c000e662 jals FUN_c0012d7c`; delay
  `c000e666 move $a3,$zero`; stack arg 1 (`e658/e65c`).

Therefore `FUN_c0012d7c` is called with `a1 = s4` (the HWRTDATA-like
pointer), NOT with `0xc0032708`. `0xc0032708` is `a0` to `FUN_c000e5a8`
and becomes `a0` to `FUN_c0012d7c` (unused by it per round 86). The old
round-87 statement "0xc0032708 is passed as a1" was wrong.

Provenance of the 0xc003270c/0xc0032710 slots:

- TA path `FUN_c0013b50`: `c0013bde sw $s1,-0x12f8($gp)` sets
  `0xc003270c = [gp-0x10b8]`; delay `c0013be6 sw $2,-0x12f4($gp)` sets
  `0xc0032710 = [gp-0x10ac]`; `c0013c16 sw $zero,-0x12f8($gp)` clears
  `0xc003270c` on one path. The same function calls `FUN_c000e5a8` at
  `c0013be2` with `a0 = 0xc0032708`, `a1 = [gp-0x10b8]`,
  `a2 = ([a1+4]&0xc1fffffc)+[gp-0x10ac]`, `a3 = [gp-0x10ac]`,
  stack arg 1.
- Dispatcher path `c00061c0` (`FUN_c0006118`): `movep a0,a1,s2,s1`
  (`c00061be`, bytes `9a 86`) with `s2 =` original `a0`, `s1 =`
  original `a2`; delay `c00061c4 move $a2,s0` with
  `s0 = [sp+0x64]`; `a3 = [sp+0x68]`; stack arg 0.
- The object types behind `0xc0032708`, `[0xc003270c]` and
  `[0xc0032710]` are NOT resolved. `0xc0032708` is a `.shdatabss`
  object (`gp-0x12fc`); it is a context/register-block pointer used by
  `FUN_c000e5a8` (`sw a2,0xc(s3)`, `sw v0,0x10(s3)`, `sb $zero,0x44(s3)`),
  not the HWRTDATA argument.

## 4. Register 0xcf8002b0

No definition exists anywhere in the local Rogue hardware-definition
headers (parent-verified negative result). Firmware-side,
`FUN_c0012d7c` writes a 2-bit selector at `c0012fdc` derived from the two
PM key comparisons: (no match, no match) -> 2, (match, no match) -> 0,
(no match, match) -> 1, (match, match) -> 3. This is an access-pattern
description only; the register's hardware function is not established.

## 5. ISP_RENDER transition map (static)

| Address | Function | Transition |
|---|---|---|
| c000e8ca | FUN_c000e5a8 (3D) | -> 0 (clear) |
| c000efcc | FUN_c000e5a8 | -> old \| 0x10 (RESUME_EN) |
| c000f804 | FUN_c000f744 (TQ_3D) | -> [cmd+0x4c] |
| c000f9e2 | FUN_c000f744 | -> old \| 0x10 |
| c000fc76 | FUN_c000fafc | -> 3 (MODE=FAST_SCALE) |
| c000ff06 | FUN_c000fafc | -> 3 |
| c0010392 | FUN_c000fafc | -> 0 |
| reads | f6c8, fafc, 11a84, 12d7c | test MODE |

The 3D handler (e5a8) never requests MODE=3; it clears the register and
sets RESUME_EN after restoring context. MODE=3 is requested only by the
ISP controller (fafc), whose lone direct caller `FUN_c00075cc` sits in
`FUN_c00073ac`, reachable from the vector-4 interrupt entry.

## 6. First-use ISP_STORE

Unchanged from round 86: the seven words are zero on first use
(ZERO_ON_ALLOC from the UMA heap plus the suballocation memset; the only
firmware software writer is statically unreachable because
`[gp-0x1494] & 1` is always 0). `FUN_c000fafc` programs ISP control
registers later but does not populate `ISP_STORE`; the context-store path
stays dead in this image.

## 7. Remaining unknowns

- Object identity/role of 0xc0032708 and the values in 0xc003270c/2710.
- Which interrupt source maps to vectored interrupt 4 at runtime, and
  whether the EVENT_STATUS/PIXELBE_END_RENDER path is actually taken.
- The exact trigger that promotes MODE=3 into a first ISP phase.
- Whether the 3D handler's RESUME_EN or the controller's MODE=3 is the
  missing transition on GE8322 - requires runtime capture.

## 8. Round-33 evidence reconciliation

Round-33 runtime evidence (`docs/round33-real-geometry-isp-test.md`):
submit and fence wait returned 0; the TA completed with a populated,
valid MList (`MLIST0 OK`); the 3D kick happened; there was no
`3D finished`; DM3 timed out with `USC slots 0 used by DM3; 64 empty`,
phase count 0, no ISP/PDS/PBE progress; the FRAG and TQ-3D fences were
written only by watchdog recovery; framebuffer readback was
`nonblack=0` of 4096.

Static chain: the 3D handler's PM/ISP work (FUN_c0012d7c, then the ISP
context restore and RESUME_EN) precedes any ISP/PDS phase. The PM
handshake polls are bounded - FUN_c0008860 retries a register field at
most 0x7d0 times and its timeout path tail-calls the firmware logging
helper at c00085f0 (it does not spin forever). A failed or busy
handshake therefore returns an error code to FUN_c000e5a8 instead of
launching PDS/USC work, which is consistent with zero USC slots and
zero phase progress.

The static evidence cannot distinguish between (a) the PM context
handshake failing, (b) the ISP context selection returning busy, and
(c) the round-33 PDS block-type hypothesis. No runtime branch outcome is
inferred from static MODE=3 writes.

Recommended next investigation (needs explicit authorization): one
bounded capture on a fresh boot with the preserved instrumented
pvrsrvkm candidate and the software event recorder enabled, recording
the FUN_c0012d7c return code at c000e668 and the ISP_RENDER value at
e5a8 entry/exit (plus USC slot/phase counters). That single capture
separates the three hypotheses without touching the running vendor
module.
