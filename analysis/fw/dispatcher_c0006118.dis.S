c0006118: lw         $v0, -0x1540($gp)
c000611c: addiusp    -0x50
c000611e: swm32      $s0, $s1, $s2, $s3, $s4, $ra, 0x38($sp)
c0006122: move       $s2, $a0
c0006124: andi16     $v0, $v0, 4
c0006126: move       $s3, $a1
c0006128: move       $s1, $a2
c000612a: move       $s4, $a3
c000612c: bne        $v0, $zero, 0x186
c0006130: lw         $s0, 0x64($sp)
c0006132: lw         $t0, ($s0)
c0006136: lui        $v0, 0xd543
c000613a: addiu      $v0, $v0, 0x7f37
c000613e: addu       $v0, $t0, $v0
c0006142: sltiu      $v1, $v0, 0xb
c0006146: beqz       $v1, 0x11a
c000614a: lui        $v1, 0xc003
c000614e: addiu      $v1, $v1, 0x344c
c0006152: lwxs       $v0, $v0($v1)
c0006156: jrc        $v0
c0006158: lw         $v0, -0x1540($gp)
c000615c: andi16     $v0, $v0, 2
c000615e: bne        $v0, $zero, 0x242
c0006162: lw         $a2, 0x68($sp)
c0006164: lw         $v0, 0x68($sp)
c0006166: lw         $a2, 0x60($sp)
c0006168: movep      $a1, $a2, $s1, $s4
c000616a: move       $a3, $s0
c000616c: jal        0x6028
c0006170: sw         $v0, 0x10($sp)
c0006174: move       $v0, $zero
c0006176: lwm32      $s0, $s1, $s2, $s3, $s4, $ra, 0x38($sp)
c000617a: jraddiusp  0x50
c000617c: lw         $v0, 0x18($s3)
c0006180: lw         $a3, 0x68($sp)
c0006182: movep      $a1, $a2, $s2, $s1
c0006184: move       $a2, $s0
c0006186: ext        $v0, $v0, 2, 1
c000618a: jal        0x11090
c000618e: sw         $v0, 0x10($sp)
c0006192: move       $v1, $v0
c0006194: bnez16     $v1, -0x32
c0006196: li16       $v0, 1
c0006198: lwm32      $s0, $s1, $s2, $s3, $s4, $ra, 0x38($sp)
c000619c: jraddiusp  0x50
c000619e: lw         $v0, 0x18($s3)
c00061a2: lw         $a3, 0x68($sp)
c00061a4: movep      $a1, $a2, $s2, $s1
c00061a6: move       $a2, $s0
c00061a8: andi16     $v0, $v0, 1
c00061aa: jal        0xf744
c00061ae: sw         $v0, 0x10($sp)
c00061b2: li16       $v0, 1
c00061b4: lwm32      $s0, $s1, $s2, $s3, $s4, $ra, 0x38($sp)
c00061b8: jraddiusp  0x50
c00061ba: lw         $a3, 0x68($sp)
c00061bc: sw         $zero, 0x10($sp)
c00061be: movep      $a1, $a2, $s2, $s1
c00061c0: jals       0xe5a8
c00061c4: move       $a2, $s0
c00061c6: b16        -0x34
c00061c8: move       $v1, $v0
c00061ca: lw         $a3, 0x68($sp)
c00061cc: movep      $a1, $a2, $s2, $s1
c00061ce: jals       0x14404
c00061d2: move       $a2, $s0
c00061d4: b16        -0x22
c00061d6: li16       $v0, 1
c00061d8: lui        $a0, 0xcf80
c00061dc: lw         $v0, 0x160($a0)
c00061e0: lw         $v1, 0x164($a0)
c00061e4: xor        $a1, $v0, $v1
c00061e8: bgez       $a1, 0xa
c00061ec: nop        
c00061ee: lw         $v0, 0x160($a0)
c00061f2: lw         $v1, 0x164($a0)
c00061f6: lw16       $a0, 0x10($s0)
c00061f8: andi16     $v1, $v1, 0xffff
c00061fa: swp        $v0, 0x30($sp)
c00061fe: lui        $v0, 0xc1ff
