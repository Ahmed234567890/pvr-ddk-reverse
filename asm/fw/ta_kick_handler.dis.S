c0011090: beqzc      $a1, 0x3c2
c0011094: addiusp    -0x68
c0011096: lw16       $v0, 0x18($a1)
c0011098: swm32      $s0, $s1, $s2, $s3, $s4, $s5, $s6, $fp, $ra, 0x40($sp)
c001109c: lw         $s7, 0x88($a1)
c00110a0: lui        $s0, 0xc1ff
c00110a4: ori        $s0, $s0, 0xfffc
c00110a8: and        $s3, $v0, $s0
c00110ac: movz       $s3, $zero, $v0
c00110b0: beqz       $s7, 0x3c8
c00110b4: and        $s0, $s7, $s0
c00110b8: move       $s7, $s0
c00110ba: lw16       $v1, 0x10($a2)
c00110bc: move       $s2, $a0
c00110be: lw         $v0, 0x48($a2)
c00110c2: lw16       $a0, 0x14($a2)
c00110c4: sw         $v1, 0xc($s2)
c00110c8: lui        $v1, 0xc1ff
c00110cc: ori        $v1, $v1, 0xfffc
c00110d0: sw         $a3, 0x34($sp)
c00110d2: move       $fp, $a2
c00110d4: move       $s1, $a1
c00110d6: sw         $v0, 0x10($s2)
c00110da: beqz       $a0, 0x37c
c00110de: and        $s5, $a0, $v1
c00110e2: beqz       $s5, 0x374
c00110e6: andi       $a0, $v0, 0x100
c00110ea: bne        $a0, $zero, 0x392
c00110ee: andi16     $v0, $v0, 1
c00110f0: lw         $s4, 0x1c($a1)
c00110f4: bnez16     $v0, 0x5a
c00110f6: andi       $s4, $s4, 1
c00110fa: sw         $zero, 0x30($sp)
c00110fc: addiu      $s6, $zero, 1
c0011100: lw         $v0, -0xdbc($gp)
c0011104: andi16     $v0, $v0, 1
c0011106: bnezc      $v0, 0x38c
c001110a: lw         $v0, -0x1544($gp)
c001110e: andi       $v0, $v0, 0x800
c0011112: bnezc      $v0, 0x38c
c0011116: move       $a0, $s0
c0011118: li16       $a1, 2
c001111a: jals       0x50b0
c001111e: move       $a2, $zero
c0011120: beqz16     $v0, 0x26
c0011122: move       $a0, $s2
c0011124: lw16       $v0, 8($s0)
c0011126: sw         $zero, 0x10($sp)
c0011128: move       $a1, $s5
c001112a: move       $a2, $s6
c001112c: move       $a3, $zero
c001112e: jal        0x12d7c
c0011132: sw         $v0, 0x38($sp)
c0011136: li16       $a0, 1
c0011138: beq        $v0, $a0, 0x2a
c001113c: move       $a0, $s0
c001113e: beqz16     $v0, 0x54
c0011140: li16       $a0, 3
c0011142: beq        $v0, $a0, 0x1c
c0011146: move       $a0, $s0
c0011148: move       $v0, $zero
c001114a: lwm32      $s0, $s1, $s2, $s3, $s4, $s5, $s6, $fp, $ra, 0x40($sp)
c001114e: jraddiusp  0x68
c0011150: sltiu      $v0, $s4, 1
c0011154: sw         $v0, 0x30($sp)
c0011156: addiu      $s6, $zero, 2
c001115a: li16       $v0, 1
c001115c: b16        -0x5e
c001115e: movn       $s6, $v0, $s4
c0011162: sw         $v0, 0x4c($s5)
c0011166: li16       $a1, 2
c0011168: jal        0x5344
c001116c: sw         $v0, 0x30($sp)
c0011170: lw         $v0, 0x30($sp)
c0011172: lw16       $a0, 0x1c($s1)
c0011174: addiu      $a1, $zero, -2
c0011178: and16      $a1, $a0
c001117a: lw         $a0, -0x1540($gp)
c001117e: sw16       $a1, 0x1c($s1)
c0011180: andi       $a0, $a0, 0x400
c0011184: bne        $a0, $zero, 0x332
c0011188: sb         $zero, 0x44($s2)
c001118c: li16       $v0, 1
c001118e: lwm32      $s0, $s1, $s2, $s3, $s4, $s5, $s6, $fp, $ra, 0x40($sp)
c0011192: jraddiusp  0x68
c0011194: lw         $s6, 0x44($s5)
c0011198: lw         $a0, -0x1540($gp)
c001119c: lui        $v0, 0xc1ff
c00111a0: ori        $v0, $v0, 0xfffc
c00111a4: and        $v0, $s6, $v0
c00111a8: movz       $v0, $zero, $s6
c00111ac: andi16     $a0, $a0, 0x80
c00111ae: bne        $a0, $zero, 0x3da
c00111b2: move       $s6, $v0
c00111b4: lw         $v1, 0x38($sp)
c00111b6: lw         $a0, 0x60($s5)
c00111ba: lw         $a1, 0x64($s5)
c00111be: lui        $v0, 0xcf80
c00111c2: addiu      $s7, $v1, 1
c00111c6: lw         $v1, 0x30($sp)
c00111c8: sw         $a0, 0x248($v0)
c00111cc: sw         $a1, 0x24c($v0)
c00111d0: beqz       $v1, 0x39c
c00111d4: li16       $a0, 1
c00111d6: lbu        $v0, ($s6)
c00111da: bne        $v0, $zero, 0x40c
c00111de: lw         $v0, -0x1540($gp)
c00111e2: li16       $v0, 1
c00111e4: sb         $v0, ($s6)
c00111e8: li16       $a0, 1
c00111ea: lui        $v0, 0xcf80
c00111ee: sw         $a0, 0x258($v0)
c00111f2: move       $a1, $zero
c00111f4: addiu      $a0, $zero, 0x258
c00111f8: jals       0x8860
c00111fc: li16       $a2, 1
c00111fe: beqz       $v0, -0xb8
c0011202: move       $v0, $zero
c0011204: jal        0x12074
c0011208: lw         $a0, -0x107c($gp)
c001120c: lw         $v0, -0x1544($gp)
c0011210: andi16     $v0, $v0, 8
c0011212: bnezc      $v0, 0x5fc
c0011216: lw         $a0, 0x30($fp)
c001121a: lui        $v0, 0xcf80
c001121e: sw         $a0, 0xc88($v0)
c0011222: lw         $a0, 4($s6)
c0011226: sw         $a0, 0xc98($v0)
c001122a: lw         $a0, 0x28($s6)
c001122e: bnezc      $a0, 0x46c
c0011232: lwp        $a0, 8($s6)
c0011236: lui        $v0, 0xcf80
c001123a: sw         $a0, 0xc80($v0)
c001123e: sw         $a1, 0xc84($v0)
c0011242: lw         $a0, 0x34($fp)
c0011246: lui        $v0, 0xcf80
c001124a: sw         $a0, 0xc28($v0)
c001124e: lw         $a0, 0xa0($s5)
c0011252: lw         $a1, 0xa4($s5)
c0011256: lw         $a2, 0x28($s6)
c001125a: sw         $a0, 0xc38($v0)
c001125e: sw         $a1, 0xc3c($v0)
c0011262: lwp        $a0, 0x90($s5)
c0011266: sw         $a0, 0xc40($v0)
c001126a: sw         $a1, 0xc44($v0)
c001126e: sw         $a2, 0xc00($v0)
c0011272: lui        $a1, 0xffff
c0011276: addiu      $a1, $a1, 0xff
c001127a: lw         $a0, 0x2c($s6)
c001127e: sw         $a0, 0xc08($v0)
c0011282: lw         $a0, 0x30($s6)
c0011286: sw         $a0, 0xc10($v0)
c001128a: lw         $a0, 0x20($s6)
c001128e: sw         $a0, 0xc18($v0)
c0011292: lw         $a0, 0x24($s6)
c0011296: sw         $a0, 0xc20($v0)
c001129a: lbu        $a0, 0x44($fp)
c001129e: sb         $a0, 0x4098($v0)
c00112a2: lw         $a2, 0x600($v0)
c00112a6: lw         $a0, 0x40($fp)
c00112aa: lwp        $t2, 0x28($fp)
c00112ae: and16      $a1, $a2
c00112b0: andi       $a0, $a0, 0xff00
c00112b4: or16       $a0, $a1
c00112b6: sw         $a0, 0x600($v0)
c00112ba: sw         $t2, 0x17a0($v0)
c00112be: sw         $t3, 0x17a4($v0)
c00112c2: lw         $a1, 0x38($fp)
c00112c6: lw         $a0, 0x1780($v0)
c00112ca: andi16     $a0, $a0, 0x10
c00112cc: or16       $a0, $a1
c00112ce: sw         $a0, 0x1780($v0)
c00112d2: lwp        $a0, 0xa8($s5)
c00112d6: or         $a2, $a0, $a1
c00112da: bne        $a2, $zero, 0x376
c00112de: lw         $v1, 0x30($sp)
c00112e0: xori       $a0, $v1, 1
c00112e4: bne        $a0, $zero, 0x53a
c00112e8: sw         $a0, 0x78($s5)
c00112ec: li16       $a0, 1
c00112ee: sw         $a0, 0xce0($v0)
c00112f2: sw         $zero, 0xd20($v0)
c00112f6: lui        $v0, 0xcf80
c00112fa: movep      $a1, $a2, $zero, $zero
c00112fc: sw         $a0, 0xcb0($v0)
c0011300: li16       $a0, 1
c0011302: sw         $a1, 0xcb4($v0)
c0011306: sw         $a0, 0xcb8($v0)
c001130a: lw         $a0, 0x78($s5)
c001130e: sw         $a0, 0xd20($v0)
c0011312: sw         $zero, 0x70($s5)
c0011316: sw         $zero, 0x74($s5)
c001131a: lw         $v0, -0x1540($gp)
c001131e: andi16     $v0, $v0, 0x80
c0011320: bne        $v0, $zero, 0x318
c0011324: lw         $a3, 0x30($sp)
c0011326: lw         $v0, 0x30($sp)
c0011328: beqz16     $v0, 0x2e
c001132a: lui        $v0, 0xcf80
c001132e: li16       $a0, 1
c0011330: sw         $a0, 0xc68($v0)
c0011334: lw         $v0, 0x48($s5)
c0011338: ori        $a1, $v0, 0x40
c001133c: andi16     $v0, $v0, 8
c001133e: bne        $v0, $zero, 0x4ac
c0011342: sw         $a1, 0x48($s5)
c0011346: addiu      $a0, $zero, 0xc68
c001134a: move       $a1, $zero
c001134c: jals       0x8860
c0011350: li16       $a2, 1
c0011352: beqz       $v0, -0x20c
c0011356: move       $v0, $zero
c0011358: bne        $s4, $zero, 0x450
c001135c: lui        $v0, 0xcf80
c0011360: lwp        $a0, 0x20($fp)
c0011364: sw         $a0, 0x408($v0)
c0011368: sw         $a1, 0x40c($v0)
c001136c: lwp        $a0, 8($s3)
c0011370: sw         $a0, 0x418($v0)
c0011374: sw         $a1, 0x41c($v0)
c0011378: lw         $v0, -0x1540($gp)
c001137c: andi16     $v0, $v0, 0x40
c001137e: bne        $v0, $zero, 0x414
c0011382: lw         $v0, -0x107c($gp)
c0011386: lw         $v0, 0x48($fp)
c001138a: ext        $v0, $v0, 0x14, 1
c001138e: beqz16     $v0, 0x12
c0011390: lw         $v0, -0x1544($gp)
c0011394: li16       $a0, 1
c0011396: lui        $v0, 0xcf80
c001139a: sw         $a0, 0xcf0($v0)
c001139e: lw         $v0, -0x1544($gp)
c00113a2: andi16     $a0, $v0, 8
c00113a4: bne        $a0, $zero, 0x3dc
c00113a8: move       $a0, $s0
c00113aa: lw         $a0, 0x48($fp)
c00113ae: andi16     $a0, $a0, 2
c00113b0: beqz       $a0, 0xfe
c00113b4: addiu      $a1, $zero, -5
c00113b8: lw         $a0, 0x48($s5)
c00113bc: ori        $a0, $a0, 4
c00113c0: andi16     $v0, $v0, 0x10
c00113c2: bnez16     $v0, 0x16
c00113c4: sw         $a0, 0x48($s5)
c00113c8: lui        $a0, 0xcf80
c00113cc: lw16       $v0, ($a0)
c00113ce: addiu      $a1, $zero, -0x301
c00113d2: and16      $v0, $a1
c00113d4: ori        $v0, $v0, 0x100
c00113d8: sw16       $v0, ($a0)
c00113da: lw         $v0, -0x1540($gp)
c00113de: andi16     $v0, $v0, 2
c00113e0: bne        $v0, $zero, 0x35e
c00113e4: lw         $v1, 0x30($sp)
c00113e6: lw         $v0, -0x153c($gp)
c00113ea: andi       $a0, $v0, 0x100
c00113ee: bne        $a0, $zero, 0x322
c00113f2: lui        $a1, 0xcf80
c00113f6: ext        $v0, $v0, 0x12, 1
c00113fa: bne        $v0, $zero, 0x2be
c00113fe: lw         $v0, -0xf94($gp)
c0011402: lui        $v0, 0xcf80
c0011406: li16       $v1, 1
c0011408: sw         $v1, 0x400($v0)
c001140c: lw         $v0, 0x48($fp)
c0011410: ext        $v0, $v0, 0x14, 1
c0011414: bne        $v0, $zero, 0xc4
c0011418: lui        $a0, 0xcf80
c001141c: lw         $v0, 0x160($a0)
c0011420: lw         $v1, 0x164($a0)
c0011424: xor        $a1, $v0, $v1
c0011428: bgez       $a1, 0xc
c001142c: andi16     $v1, $v1, 0xffff
c001142e: lw         $v0, 0x160($a0)
c0011432: lw         $v1, 0x164($a0)
c0011436: andi16     $v1, $v1, 0xffff
c0011438: swp        $v0, 0x30($s2)
c001143c: li16       $a0, 1
c001143e: lui        $v1, 0xcf80
c0011442: sb         $a0, 0x2c($s2)
c0011446: move       $v0, $zero
c0011448: sb         $a0, -0xef4($gp)
c001144c: sw         $zero, 0xb00($v1)
c0011450: lwm32      $s0, $s1, $s2, $s3, $s4, $s5, $s6, $fp, $ra, 0x40($sp)
c0011454: jraddiusp  0x68
c0011456: jr16       $ra
