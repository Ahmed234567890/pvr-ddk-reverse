# Round 35 - GE8322 3D ISP/USC initialization call chain

## 1. State

Mesa `93e3ade35ff` (PVR_3D_RAW byte offsets), pvr-reverse `b863be8`.
TA fix, CMD3D ABI and diagnostics preserved.

## 2. FUN_c000e418 - ISP context-state restore

Boundaries: 0xc000e418 - 0xc00054xx (returns via `jraddiusp 0x18`).

Callers (whole-image scan): only 0xc000efb8 inside the 3D handler
`FUN_c000e5a8`, with delay slot `addiur2 $a0, $s0, 0xc`.

Callees: `0x22b0` (trace helper) only, and only when PVR debug bit
`gp-0x1540 & 0x10` is set.

Behaviour (register write inventory):

| source (u16 load) | MMR written |
|---|---|
| `[a0+0x00]` | 0x1020 |
| `[a0+0x04]` | 0x1028 |
| `[a0+0x08]` | 0x1030 |
| `[a0+0x0c]` | 0x1078 |
| `[a0+0x10]` | 0x1080 |
| `[a0+0x14]` | 0x1088 |
| `[a0+0x18]` | 0x10b0 |

Each value is a zero-extended 16-bit load stored as a 32-bit MMR write.

Provenance: `s0 = [sp+0x38]` is set at 0xc000e5ea from
`(FWCC->psContextState) & 0xc1fffffc` (FWCC+0x18, masked to the FW address
window; zero if the field is zero). The argument is `s0 + 0xc`, so the
seven values are at `psContextState+0xc .. +0x24`. For the 3D context,
`psContextState` is `RGXFWIF_3DCTX_STATE`, whose tail is
`au3DReg_ISP_STORE[]` - i.e. this restores ISP store registers from kernel
context state. It is a context-restore step, not a launch.

## 3. FUN_c0012368 - debug register tracer

Called twice from the 3D handler: 0xc000efa0 (`jals`, delay
`move $a3,$zero`) and 0xc000f572 (`jal`, delay `sw $v0,0x10($sp)`).

It only reads registers (no MMR writes): 0x2b0, 0x2078/0x207c, 0x218/0x21c,
0x2008, 0x270/0x274, 0x2c0, 0x1248..0x1254, 0x1260/0x1264 (second branch:
0x280/0x284, 0x2d0, 0x1268..0x1284), then emits trace records with SFIDs
`0x700a4001` and `0x70074010` when PVR debug bit `gp-0x1540 & 0x40` is set.
It is a diagnostic, not an initialization path.

## 4. FUN_c0005344 - buffer-state allocator

Called twice from the 3D handler (0xc000e6cc, 0xc000e706, each with delay
slot `sw $v0,0x30($sp)`).

It manages a 7-entry byte table at FW address 0xc0032480 indexed by
`[a0+8]` (u16): marks an entry used, chains entries through a free index
stored at table+0xf, and traces with `0x70018002` (BIF group) and
`0x70028005` (CLEANUP group) when debug is enabled. It also inspects
`[a0+0x14]` bit 3. This is a per-context buffer bookkeeping helper (the
cleanup/BIF trace groups indicate it is part of the render-target/PR
buffer lifecycle), not a USC/ISP launch.

## 5. Verified call graph (edges from the 3D handler)

```
FUN_c000e5a8 (3D handler)
  ├── 0xc000e6cc: jal 0x5344    delay: sw $v0,0x30($sp)
  ├── 0xc000e706: jal 0x5344    delay: sw $v0,0x30($sp)
  ├── 0xc000efa0: jals 0x12368  delay: move $a3,$zero
  ├── 0xc000efb8: jals 0xe418  delay: addiur2 $a0,$s0,0xc
  └── 0xc000f572: jal 0x12368   delay: sw $v0,0x10($sp)
```

Other handler calls: 0x2088 (7x, trace), 0x1c98 (3x), 0x4f8 (2x),
0x22b0 (2x), 0x1e90 (2x), plus 0x50b0, 0x3fe4, 0xa28c, 0xac24, 0xdc70,
0xdd5c, 0xde34 once each.

## 6. Comparison with the working TA path

The TA handler calls `FUN_c0012d7c` (the TA scheduling/launch state machine)
before starting the VDM. The 3D handler never calls it; its equivalents are
the ISP-side writes (ISP_RENDER = 3, ISP_CTL, ISP store restore). So the
TA and 3D launch mechanisms are structurally different and the TA's PDS
fix has no 3D counterpart in these three functions.

## 7. Register inventory before the ISP start (proven writes)

From the handler (regs = CMD3D+0x10, all values from the command unless
noted):

- 0x4070..0x4090 <- regs 0x10..0x20 (five u32)
- 0xf80 <- regs 0x24, 0xf88 <- regs 0x28, 0xf30 <- regs 0x2c,
  0xf38 (ISP_CTL) <- regs 0x30
- 0x1780 <- (old & 0x10) | regs 0x34
- 0x628 and 0xfc8 <- regs 0x38
- 0x620 <- regs 0x40 and 0x44
- 0xfb0, 0xfb8, 0xfc0 <- regs 0x48, 0x50, 0x58 (u64)
- 0xf48, 0xf50/0xf58, 0xf60/0xf68 <- regs 0x60, 0x68, 0x70 (u64)
- PBE state MMRs 0x1510..0x158c <- regs 0x78..0xf7 (16 u64)
- 0x1790 <- regs 0xf8
- 0x6a0/0x6a4, 0x6a8/0x6ac, 0x6b8/0x6bc <- regs 0x100..0x114
- ISP_RENDER (0xf08): cleared early, then started with the value 3.

The 0x618 write (value 0x80) has no identified meaning.

## 8. Proven vs hypothetical

- Proven: the three functions' roles (restore / trace / allocator), the
  call edges, the ISP_RENDER = 3 start write, ISP_CTL programming from the
  command.
- Hypothetical: which of the handler's remaining callees drives the USC
  PDS launch, and whether the ISP start is conditionally skipped for this
  command.
- Not observable from userspace: ISP_RENDER/``ISP_STATUS`` during the
  hang window (kprobe MMR reads are unsafe; the module rebuild is blocked
  by missing Module.symvers and the vendor DDK build configuration).

## 9. Exact next hardware experiment

None can be justified from userspace right now: all remaining candidates
require reading ISP state during the ~100 ms window, which needs the
instrumented pvrsrvkm (round 31 plan). The next experiment is therefore
the module build, not a register poke.
