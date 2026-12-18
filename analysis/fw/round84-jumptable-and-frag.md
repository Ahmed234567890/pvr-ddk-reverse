# Round 84 - dispatcher jump table and FRAG/3D entry (parent-verified)

## ELF / table mapping

- `fw-analysis/rgx.fw`: ELF32 MIPS LE, microMIPS, stripped.
- `0xc003344c` is in `.rodata` (VA `0xc0033308`, file offset `0x18748`,
  size `0x6fc`), so file offset = `0x1888c`.
- PT_LOAD containing it: VA `0xc0032008`, file offset `0x17448`, filesz
  `0x20a4`.
- Independent extraction (`tools/fw_jumptable.py`, and worker A via
  `readelf`/`od`/`llvm-objdump`) agrees on the 44 raw bytes.

## Encoding

`lwxs $v0,$v0($v1)` is the SmartMIPS indexed load: word address =
`0xc003344c + index*4`. `jrc $v0` jumps to the loaded value. Entries are
absolute `.text` addresses with bit 0 set as the microMIPS ISA-mode tag
(the ELF entry is `0xbfc00001` for base `0xbfc00000`); the fetch address is
`value & ~1`.

## Table (index = command_type - 0x2abc80c9)

| Idx | Command type | Raw | Target | Handler |
|---:|---|---|---|---|
| 0 | 0x2abc80c9 | 0xc000617d | 0xc000617c | GEOM/TA kick -> FUN_c0011090 |
| 1 | 0x2abc80ca | 0xc000619f | 0xc000619e | TQ/transfer -> FUN_c000f744 |
| 2 | 0x2abc80cb | 0xc00061bb | 0xc00061ba | FRAG/3D -> FUN_c000e5a8 |
| 3 | 0x2abc80cc | 0xc0006165 | 0xc0006164 | generic -> FUN_c0006028 |
| 4 | 0x2abc80cd | 0xc00061cb | 0xc00061ca | CDM -> FUN_c0014404 |
| 5 | 0x2abc80ce | 0xc0006265 | 0xc0006264 | shared generic/default |
| 6 | 0x2abc80cf | 0xc0006265 | 0xc0006264 | shared generic/default |
| 7 | 0x2abc80d0 | 0xc0006265 | 0xc0006264 | shared generic/default |
| 8 | 0x2abc80d1 | 0xc00061d9 | 0xc00061d8 | timestamp/aux path |
| 9 | 0x2abc80d2 | 0xc000622d | 0xc000622c | sync/other |
| 10 | 0x2abc80d3 | 0xc0006159 | 0xc0006158 | flag test -> FUN_c0006028 |

Out-of-range (`index >= 11`) also lands at `c0006264`.

Evidence: command IDs `c9/ca/cd/d2` are built by
`PVRSRVRGXKickTA3DKM`, `PVRSRVRGXSubmitTransferKM`, `PVRSRVRGXKickCDMKM`
and `PVRSRVRGXKickSyncKM` respectively (kernel disassembly).

## FRAG/3D handler FUN_c000e5a8 - direct calls (static)

Recovered from the capstone listing for `c000e5a8..c000f744`:

`0x11fbc`, `0x50b0` (PDS task launcher), `0x12d7c`, `0x12290`, `0x122f8`,
`0x2e80`, `0x2088`, `0x5344`, `0xa28c`, `0xdc70`, `0x3b18`, `0x2748`,
`0x14238`, `0x1e90`, `0x24d8`, `0x12368`, `0xe418`, `0x22b0`.

The PDS launcher call means the 3D handler does contain a PDS launch path;
whether it is reached before the observed wedge is a branch-condition
question, not a missing-code question. No branch was claimed taken at
runtime.

## Still open

- Downstream branch structure of FUN_c000e5a8 to the PDS launch.
- ISP initialization registers/functions.
- Whether the host CMD3D fields satisfy the handler's prerequisites.

## Worker B: dispatcher semantics (independent, cross-checked with Ghidra flow)

- FUN_c0006118 extent `c0006118..c00063e6`; all 32 branches resolve to
  instruction starts (16-bit: PC+2+imm, 32-bit: PC+4+imm), matching Ghidra.
- DDK enum identity confirmed: GEOM=201, TQ_3D=202, 3D=203, 3D_PR=204,
  CDM=205, TQ_TDM=206, FBSC_INVALIDATE=207, TQ_2D=208, PRE_TIMESTAMP=209,
  NULL=210, ABORT=211; ids `0x2abc80c9..d3`.
- Error path prints "firmware/rgxfw_client_ccb.c" line 0x82a,
  "Unknown Client CCB command".
- GEOM idx0 and 3D idx2 share a post-kick test: nonzero handler return
  falls into the FUN_c0006028 tail (returns 0); synchronous completion
  returns 1.
- FUN_c000e418 (ISP context restore) has two call sites: `c000efb8`
  (3D handler FUN_c000e5a8) and `c000f9ce` (TQ_3D FUN_c000f744).
- FUN_c0011090 writes: 0x248/24c, 0x258, 0x400, 0x408/40c, 0x418/41c,
  0x600, 0x1780, 0x17a0/17a4, 0xb00, 0xc00/08/10/18/20/28/38/3c/40/44/
  68/80/84/88/98/b0/b4/b8/ce0/cf0/d20/4098, and `sw16 0xcf800000`
  (mask -0x301, set 0x100) at c00113d8.

## Parent: ISP gate instructions around the 3D restore call

```
c000efa8  lw   $v0, 0x30($sp)
c000efaa  lw   $a0, -0x1540($gp)
c000efae  andi16 $a0, $a0, 0x10     ; global debug flag bit 4
c000efb0  bnezc $a0, 0x5ce         ; if set, skip the ISP restore call
c000efb4  lw   $s0, 0x38($sp)
c000efb6  sw   $v0, 0x30($sp)
c000efb8  jals 0xe418             ; ISP context restore
c000efbc  addiur2 $a0, $s0, 0xc
c000efbe  lui  $a0, 0xcf80
c000efc2  lw   $a1, 0xf08($a0)
c000efc6  lw   $v0, 0x30($sp)
c000efc8  ori  $a1, $a1, 0x10
c000efcc  sw   $a1, 0xf08($a0)     ; set bit 4 of 0xcf800f08
```

Static reading: the ISP restore is conditional only on the global debug
flag bit 4; after it, the 3D path sets bit 4 of `0xcf800f08`. Whether this
register bit is the ISP launch enable is not yet proven.
