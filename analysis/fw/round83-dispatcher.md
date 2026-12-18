# Round 83 - firmware CCB command dispatcher (static analysis)

## Firmware image

- `fw-analysis/rgx.fw`: ELF 32-bit LSB executable, MIPS, MIPS32 rel2,
  statically linked, stripped, 118784 bytes. microMIPS ASE.
- Existing Ghidra project: `persist/ghidra/ghidra_proj` (`rgx_fw`),
  scripts in `persist/ghidra/ghidra_scripts`.
- Ghidra import/analysis is already done in that project.

## Ghidra decompilation result

Headless run over `c0006000..c0007000` (full log:
`analysis/fw/ghidra_dump_c0006000_c0007000.txt`):

- `FUN_c0006028`: decompiled.
- `FUN_c0006118`: **decompiler aborts** - "Control flow encountered bad
  instruction data" (unsupported compact microMIPS pcode).
- `FUN_c0006628`: "unimplemented instructions" and a pcode error at
  `c00066fa`.

Conclusion: for these functions the Ghidra decompiler is not sufficient;
the capstone microMIPS listing (`asm/fw/rgx_fw.micro.dis.S`) is the usable
evidence. This matches the earlier findings in `docs/firmware-ghidra.md`.

## FUN_c0006118 - CCB command dispatcher

Disassembly saved as `analysis/fw/dispatcher_c0006118.dis.S`
(c0006118..c00061fe). Static evidence:

```
c0006118  lw    $v0, -0x1540($gp)
c000611c  addiusp -0x50
c000611e  swm32 $s0,$s1,$s2,$s3,$s4,$ra,0x38($sp)
c0006122  move  $s2, $a0
c0006124  andi16 $v0, $v0, 4
c0006126  move  $s3, $a1          ; context
c0006128  move  $s1, $a2
c000612a  move  $s4, $a3
c000612c  bne   $v0, $zero, 0x186
c0006130  lw    $s0, 0x64($sp)     ; command pointer
c0006132  lw    $t0, ($s0)         ; command word 0 = type
c0006136  lui   $v0, 0xd543
c000613a  addiu $v0, $v0, 0x7f37
c000613e  addu  $v0, $t0, $v0     ; id = type - 0x2ABC80C9
c0006142  sltiu $v1, $v0, 0xb     ; only 11 ids valid
c0006146  beqz  $v1, 0x11a
c000614a  lui   $v1, 0xc003
c000614e  addiu $v1, $v1, 0x344c  ; jump table base 0xc003344c
c0006152  lwxs  $v0, $v0($v1)
c0006156  jrc   $v0
c0006158  lw    $v0, -0x1540($gp)  ; case: global flag
c000615c  andi16 $v0, $v0, 2
c000615e  bne   $v0, $zero, 0x242
c0006162  lw    $a2, 0x68($sp)
c0006164  lw    $v0, 0x68($sp)
c0006166  lw    $a2, 0x60($sp)
c0006168  movep $a1, $a2, $s1, $s4
c000616a  move  $a3, $s0
c000616c  jal   0x6028
c0006170  sw    $v0, 0x10($sp)
c0006174  move  $v0, $zero
c0006176  lwm32 $s0,$s1,$s2,$s3,$s4,$ra,0x38($sp)
c000617a  jraddiusp 0x50
c000617c  lw    $v0, 0x18($s3)     ; case: context field
c0006180  lw    $a3, 0x68($sp)
c0006182  movep $a1, $a2, $s2, $s1
c0006184  move  $a2, $s0
c0006186  ext   $v0, $v0, 2, 1
c000618a  jal   0x11090          ; TA kick handler FUN_c0011090
c000618e  sw    $v0, 0x10($sp)
```

Findings:

1. The command type is word 0 of the CCB entry.
2. Command ids are biased by `0xD5437F37` (i.e. `type - 0x2ABC80C9`) and
   range-checked to 11 entries.
3. Dispatch is a jump table at `0xc003344c` (`lwxs` + `jrc`).
4. One case (`c000617c`) calls the already-analysed TA kick handler
   `FUN_c0011090` - this is the proven GEOM dispatch.
5. Another case (`c0006158`) tests a global flag bit 2 and calls
   `FUN_c0006028`.

## Evidence classification

- Statically proven: dispatcher address, command-word source, bias,
  11-entry bounds, jump-table base, TA kick call target.
- Not yet recovered: the 11 jump-table targets and which case is FRAG/3D;
  the ISP/USC/PDS launch gate; runtime branch outcomes.
