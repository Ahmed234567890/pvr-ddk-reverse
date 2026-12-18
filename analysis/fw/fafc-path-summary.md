# FUN_c000fafc - compressed path/guard summary to the FUN_c000e5a8 call

Static only. Source artifacts: `analysis/tmp-preserve/fafc.cfg2.txt`
(225-block CFG) and `analysis/tmp-preserve/fafc.ann.txt` (annotated
disassembly). No runtime outcome is inferred.

Method: each conditional CFG block is a Boolean variable (taken = 1,
fall = 0). The BDD for "entry `c000fafc` reaches `c0010446`" is built by
topological propagation over the 165-block entry/target slice. All
numbers below are exact for that model. Script: `fafc_guards.py`.

## Exact metrics

- CFG blocks: 225; slice (reaches target and reachable from entry): 165;
  conditional nodes in slice: 68; slice is acyclic.
- CFG path count (edge-sum over the DAG, counts reconvergent
  duplicates): **85,573,093,226,544** paths to `c0010446`.
- Reduced BDD: 304 cubes with topological variable order and 256 with
  reverse order (two non-minimal covers of the same function);
  8,945,626,603,585,536,000 full assignments over all 83 branch
  variables satisfy "reaches c0010446".

## Dominance

`c000fb9a` dominates `c0010446`: removing that block makes the target
unreachable from entry. Every target path executes
`c000fb9a lw $s1,-0x12f4($gp)` and `c000fba2 addu $s1,$s7,$s1`.

## Forced branch outcomes on every target path

TAKEN (1 branch):

- `c000ff9e bnezc $v1,0x47e -> c001042a`:
  `$v1 = sltu($a1, $a2-1)` with `$a1=[$s5+0x70]`, `$a2=[$s5+0x78]`
  (`c000ff9e..c000ffa8`), so `[s5+0x70] < [s5+0x78]-1` on all target paths.

FALL (3 branches):

- `c000fafc beqz $s6,0x4de -> c000fffa`: `s6 != 0`, where
  `s6 = [0xc003270c]` (`c000fb0e`). Otherwise the function returns.
- `c000fb92 bne $s1,$zero,0x6d6 -> c001026c`: `s1 == 0` at this point.
  `s1` is still the entry value `ISP_RENDER(0xcf800f08) & 3`
  (`c000fb0a`, `c000fb16`; no other write before `fb92`), so entry
  **ISP MODE == 0** on every target path. `c001026c` cannot reach
  `c0010446`.
- `c000ff88 beqz $a2,0xfa -> c0010094`: `a2 = [s5+0x78] != 0`.

Note: the MODE=3 write block at `c000fc5a..c000fe8a` IS in the ancestor
slice, i.e. some target paths program MODE=3 (at `c000fc76` or
`c000ff06`) before reaching `c001044e`. The `fb92` guard applies to the
entry value only; `s1` is not re-read from ISP_RENDER afterwards.

## Values

Entry (`c000fafc..c000fb52`):

| Register | Value | Evidence |
|---|---|---|
| `s0` | `([0xc0032940] == 4)` | `fb06 lw`, `fb12 xori 4`, `fb1c sltiu 1` (delay) |
| `s6` | `[0xc003270c]` | `fb0e lw -0x12f8($gp)` |
| `s1` | `ISP_RENDER & 3` | `fb0a lw 0xf08`, `fb16 andi16 3` |
| `s7` | `[s6+4] & 0xc1fffffc` | `fb20 lw 4($s6)`, mask via `fb30 lui 0xc1ff` / `fb34 ori 0xfffc`, `fb40 and`, `fb48 movz` |
| `s2` | `[s6+0x88] & 0xc1fffffc` | `fb24 lw 0x88($s6)`, `fb38 and`, `fb4e movz` |

The `movz` forms only substitute zero when the source word is zero, which
equals the masked value in that case; so both equalities hold
unconditionally.

After `c000fb9a..c000fba2` (no later write to `s1` in the slice):

- `s1 = ([s6+4] & 0xc1fffffc) + [0xc0032710]`
- `s5 = [s1+0x14] & 0xc1fffffc` (`c000fba6 lw $s4,0x14($s1)`;
  `c000fbae and $s5,$s4,mask` is the delay slot of `beqz $s4`; the
  `s4==0` arm rejoins at `c000fbb4` via `c00102dc`)

At `c0010446/c001044e` (call `jals 0xe5a8`, delay `move $a2,$s1`):

| Location | Value | Evidence |
|---|---|---|
| `a3` | `[0xc0032710]` | `c0010442 lw -0x12f4($gp)` or delay `c00104fc lw -0x12f4($gp)` |
| `a0` | `0xc0032708` | `c001044a addiu $a0,$gp,-0x12fc` |
| `a1` | `s6 = [0xc003270c]` | `c0010448 move $a1,$s6` |
| `a2` | `s1 = ([s6+4]&0xc1fffffc)+[0xc0032710]` | `c0010452 move $a2,$s1` |
| `0x10(sp)` | `s0 = ([0xc0032940]==4)` | `c0010446 sw $s0,0x10(sp)` |

After return, `c0010454..c0010460` tail-calls `c0005344` with
`a0 = s2 = [s6+0x88]&0xc1fffffc`, `a1 = 3`.

## Not proven

- What `0xc0032708`, `[0xc003270c]` and `[0xc0032710]` contain at runtime.
  `FUN_c0013b50` (TA path) writes `0xc003270c` from `[gp-0x10b8]` and
  `0xc0032710` from `[gp-0x10ac]` (`c0013bde`, `c0013be6`; cleared at
  `c0013c16`), but the object types are not established.
- Which branches are taken at runtime; only the four forced outcomes
  above hold on all target paths.
