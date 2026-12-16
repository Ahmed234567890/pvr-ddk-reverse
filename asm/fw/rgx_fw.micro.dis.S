
# --- .bootandnmitext @ 0xbfc00000 ---
bfc00000: .word 9f03fc02
bfc00004: ehb        
bfc00008: .word 8c03fc00
bfc0000c: ext        $gp, $gp, 0x13, 1
bfc00010: beqz       $gp, 0x8e
bfc00014: nop        
bfc00016: .word a403fc12
bfc0001a: lui        $sp, 0xbfc0
bfc0001e: ori        $sp, $sp, 0x19fc
bfc00022: addi       $sp, $sp, -0x48
bfc00026: sw         $t0, ($sp)
bfc00028: sw         $t1, 4($sp)
bfc0002a: sw         $t2, 8($sp)
bfc0002c: sw         $t3, 0xc($sp)
bfc0002e: sw         $t4, 0x10($sp)
bfc00030: sw         $t5, 0x14($sp)
bfc00032: sw         $t6, 0x18($sp)
bfc00034: sw         $t7, 0x1c($sp)
bfc00036: sw         $t8, 0x20($sp)
bfc00038: sw         $t9, 0x24($sp)
bfc0003a: sw         $v0, 0x28($sp)
bfc0003c: sw         $v1, 0x2c($sp)
bfc0003e: sw         $a0, 0x30($sp)
bfc00040: sw         $a1, 0x34($sp)
bfc00042: sw         $a2, 0x38($sp)
bfc00044: sw         $a3, 0x3c($sp)
bfc00046: .word 2c01fc00
bfc0004a: sw         $t1, 0x40($sp)
bfc0004c: sw         $ra, 0x44($sp)
bfc0004e: lui        $t1, 0xbfc0
bfc00052: addiu      $t1, $t1, 0x4b5
bfc00056: jalr       $t1
bfc00058: nop        
bfc0005c: lw         $ra, 0x44($sp)
bfc0005e: lw         $t1, 0x40($sp)
bfc00060: ins        $t1, $zero, 0x13, 1
bfc00064: ins        $t1, $zero, 0x15, 1
bfc00068: ins        $t1, $zero, 0x16, 1
bfc0006c: .word 2c01fc02
bfc00070: ehb        
bfc00074: lw         $a3, 0x3c($sp)
bfc00076: lw         $a2, 0x38($sp)
bfc00078: lw         $a1, 0x34($sp)
bfc0007a: lw         $a0, 0x30($sp)
bfc0007c: lw         $v1, 0x2c($sp)
bfc0007e: lw         $v0, 0x28($sp)
bfc00080: lw         $t9, 0x24($sp)
bfc00082: lw         $t8, 0x20($sp)
bfc00084: lw         $t7, 0x1c($sp)
bfc00086: lw         $t6, 0x18($sp)
bfc00088: lw         $t5, 0x14($sp)
bfc0008a: lw         $t4, 0x10($sp)
bfc0008c: lw         $t3, 0xc($sp)
bfc0008e: lw         $t2, 8($sp)
bfc00090: lw         $t1, 4($sp)
bfc00092: lw         $t0, ($sp)
bfc00094: .word a403fc10
bfc00098: .word 9f03fc00
bfc0009c: eret       
bfc000a0: nop        
bfc000a2: move       $at, $zero
bfc000a4: move       $t1, $zero
bfc000a6: move       $t2, $zero
bfc000a8: move       $t3, $zero
bfc000aa: move       $t4, $zero
bfc000ac: move       $t5, $zero
bfc000ae: move       $t6, $zero
bfc000b0: move       $t7, $zero
bfc000b2: move       $t8, $zero
bfc000b4: move       $t9, $zero
bfc000b6: move       $s0, $zero
bfc000b8: move       $s1, $zero
bfc000ba: move       $s2, $zero
bfc000bc: move       $s3, $zero
bfc000be: move       $s4, $zero
bfc000c0: move       $s5, $zero
bfc000c2: move       $s6, $zero
bfc000c4: move       $s7, $zero
bfc000c6: move       $fp, $zero
bfc000c8: move       $ra, $zero
bfc000ca: lui        $sp, 0xbfc0
bfc000ce: ori        $sp, $sp, 0x19fc
bfc000d2: jal        0x7c00660
bfc000d6: nop        
bfc000da: lui        $sp, 0xcf60
bfc000de: addi       $sp, $sp, 0x1000
bfc000e2: addi       $sp, $sp, -8
bfc000e6: lui        $gp, 0xc003
bfc000ea: addiu      $gp, $gp, 0x3a04
bfc000ee: move       $a0, $zero
bfc000f0: move       $a1, $zero
bfc000f2: move       $a2, $zero
bfc000f4: move       $a3, $zero
bfc000f6: lui        $t0, 0xc001
bfc000fa: addiu      $t0, $t0, 0x5ea5
bfc000fe: sync       0
bfc00102: .word 08003c1f
bfc00106: nop        
bfc0010a: nop        
bfc0010e: nop        
bfc00112: nop        
bfc00116: nop        
bfc0011a: nop        
bfc0011e: nop        
bfc00122: nop        
bfc00126: nop        
bfc0012a: nop        
bfc0012e: nop        
bfc00132: nop        
bfc00136: nop        
bfc0013a: nop        
bfc0013e: nop        
bfc00142: nop        
bfc00146: nop        
bfc0014a: nop        
bfc0014e: nop        
bfc00152: nop        
bfc00156: nop        
bfc0015a: nop        
bfc0015e: nop        
bfc00162: nop        
bfc00166: nop        
bfc0016a: nop        
bfc0016e: nop        
bfc00172: nop        
bfc00176: nop        
bfc0017a: nop        
bfc0017e: nop        
bfc00182: nop        
bfc00186: nop        
bfc0018a: nop        
bfc0018e: nop        
bfc00192: nop        
bfc00196: nop        
bfc0019a: nop        
bfc0019e: nop        
bfc001a2: nop        
bfc001a6: nop        
bfc001aa: nop        
bfc001ae: nop        
bfc001b2: nop        
bfc001b6: nop        
bfc001ba: nop        
bfc001be: nop        
bfc001c2: nop        
bfc001c6: nop        
bfc001ca: nop        
bfc001ce: nop        
bfc001d2: nop        
bfc001d6: nop        
bfc001da: nop        
bfc001de: nop        
bfc001e2: nop        
bfc001e6: nop        
bfc001ea: nop        
bfc001ee: nop        
bfc001f2: nop        
bfc001f6: nop        
bfc001fa: nop        
bfc001fe: nop        
bfc00202: nop        
bfc00206: nop        
bfc0020a: nop        
bfc0020e: nop        
bfc00212: nop        
bfc00216: nop        
bfc0021a: nop        
bfc0021e: nop        
bfc00222: nop        
bfc00226: nop        
bfc0022a: nop        
bfc0022e: nop        
bfc00232: nop        
bfc00236: nop        
bfc0023a: nop        
bfc0023e: nop        
bfc00242: nop        
bfc00246: nop        
bfc0024a: nop        
bfc0024e: nop        
bfc00252: nop        
bfc00256: nop        
bfc0025a: nop        
bfc0025e: nop        
bfc00262: nop        
bfc00266: nop        
bfc0026a: nop        
bfc0026e: nop        
bfc00272: nop        
bfc00276: nop        
bfc0027a: nop        
bfc0027e: nop        
bfc00282: nop        
bfc00286: nop        
bfc0028a: nop        
bfc0028e: nop        
bfc00292: nop        
bfc00296: nop        
bfc0029a: nop        
bfc0029e: nop        
bfc002a2: nop        
bfc002a6: nop        
bfc002aa: nop        
bfc002ae: nop        
bfc002b2: nop        
bfc002b6: nop        
bfc002ba: nop        
bfc002be: nop        
bfc002c2: nop        
bfc002c6: nop        
bfc002ca: nop        
bfc002ce: nop        
bfc002d2: nop        
bfc002d6: nop        
bfc002da: nop        
bfc002de: nop        
bfc002e2: nop        
bfc002e6: nop        
bfc002ea: nop        
bfc002ee: nop        
bfc002f2: nop        
bfc002f6: nop        
bfc002fa: nop        
bfc002fe: nop        
bfc00302: nop        
bfc00306: nop        
bfc0030a: nop        
bfc0030e: nop        
bfc00312: nop        
bfc00316: nop        
bfc0031a: nop        
bfc0031e: nop        
bfc00322: nop        
bfc00326: nop        
bfc0032a: nop        
bfc0032e: nop        
bfc00332: nop        
bfc00336: nop        
bfc0033a: nop        
bfc0033e: nop        
bfc00342: nop        
bfc00346: nop        
bfc0034a: nop        
bfc0034e: nop        
bfc00352: nop        
bfc00356: nop        
bfc0035a: nop        
bfc0035e: nop        
bfc00362: nop        
bfc00366: nop        
bfc0036a: nop        
bfc0036e: nop        
bfc00372: nop        
bfc00376: nop        
bfc0037a: nop        
bfc0037e: nop        
bfc00382: .word 7c470000
bfc00386: slti       $k1, $gp, -0x3005
bfc0038a: nop        
bfc0038c: nop        
bfc00390: nop        
bfc00394: nop        
bfc00398: nop        
bfc0039c: nop        
bfc003a0: nop        
bfc003a4: nop        
bfc003a8: nop        
bfc003ac: nop        
bfc003b0: nop        
bfc003b4: nop        
bfc003b8: nop        
bfc003bc: nop        
bfc003c0: nop        
bfc003c4: nop        
bfc003c8: nop        
bfc003cc: nop        
bfc003d0: nop        
bfc003d4: nop        
bfc003d8: nop        
bfc003dc: nop        
bfc003e0: nop        
bfc003e4: nop        
bfc003e8: nop        
bfc003ec: nop        
bfc003f0: nop        
bfc003f4: nop        
bfc003f8: nop        
bfc003fc: nop        
bfc00400: nop        
bfc00404: nop        
bfc00408: nop        
bfc0040c: nop        
bfc00410: nop        
bfc00414: nop        
bfc00418: nop        
bfc0041c: nop        
bfc00420: nop        
bfc00424: nop        
bfc00428: nop        
bfc0042c: nop        
bfc00430: nop        
bfc00434: nop        
bfc00438: nop        
bfc0043c: nop        
bfc00440: nop        
bfc00444: nop        
bfc00448: nop        
bfc0044c: nop        
bfc00450: nop        
bfc00454: nop        
bfc00458: nop        
bfc0045c: nop        
bfc00460: nop        
bfc00464: nop        
bfc00468: nop        
bfc0046c: nop        
bfc00470: nop        
bfc00474: nop        
bfc00478: nop        
bfc0047c: nop        
bfc00480: di         $zero
bfc00484: wait       
bfc00488: b16        -0xa
bfc0048a: nop        
bfc0048c: sll16      $a1, $a1, 1
bfc0048e: lui        $v0, 0xcf80
bfc00492: ori        $a1, $a1, 1
bfc00496: sw         $a1, 0x880($v0)
bfc0049a: lw         $v1, 0x88c($v0)
bfc0049e: lw         $v0, 0x888($v0)
bfc004a2: ext        $a1, $v0, 7, 4
bfc004a6: srl        $a2, $v0, 0xc
bfc004aa: srl16      $v0, $v1, 4
bfc004ac: sw16       $a2, ($a0)
bfc004ae: sw16       $v0, 4($a0)
bfc004b0: jr16       $ra
bfc004b2: sw16       $a1, 8($a0)
bfc004b4: addiusp    -0x48
bfc004b6: swm32      $s0, $s1, $s2, $s3, $s4, $s5, $s6, $fp, $ra, 0x20($sp)
bfc004ba: .word aa02fc00
bfc004be: .word 8202fc00
bfc004c2: .word 6302fc00
bfc004c6: .word 4002fc00
bfc004ca: .word 4500fc00
bfc004ce: sw         $v0, 0x18($sp)
bfc004d0: lui        $v0, 0xcf80
bfc004d4: lw         $s6, 0x880($v0)
bfc004d8: b16        8
bfc004da: addiu      $v0, $zero, 0x2711
bfc004de: beqzc      $v0, 0x110
bfc004e2: lui        $s0, 0xbfc0
bfc004e6: lw         $v1, 0x1100($s0)
bfc004ea: beqz16     $v1, -0xe
bfc004ec: addiur2    $v0, $v0, -1
bfc004ee: .word 7e00fc00
bfc004f2: addiu      $v0, $s0, 0x1104
bfc004f6: sw16       $v1, 4($v0)
bfc004f8: .word 6c00fc00
bfc004fc: sw16       $v1, 8($v0)
bfc004fe: .word 6d00fc00
bfc00502: sw16       $v1, 0xc($v0)
bfc00504: .word 6800fc00
bfc00508: sw16       $v1, 0x10($v0)
bfc0050a: .word 6e00fc00
bfc0050e: sw16       $v1, 0x14($v0)
bfc00510: .word 6400fc10
bfc00514: sw16       $v1, 0x18($v0)
bfc00516: .word 7700fc00
bfc0051a: sw16       $v1, 0x1c($v0)
bfc0051c: .word 7800fc00
bfc00520: sw16       $v1, 0x20($v0)
bfc00522: .word 6800fc08
bfc00526: sw16       $v1, 0x24($v0)
bfc00528: lui        $s7, 0x9fc0
bfc0052c: addiu      $s0, $s0, 0x1130
bfc00530: move       $s1, $zero
bfc00532: addiu      $s7, $s7, 0x271b
bfc00536: addiu      $fp, $zero, 0x10
bfc0053a: sw         $s1, 0x10($sp)
bfc0053c: addiur2    $a0, $s0, 4
bfc0053e: addiur2    $a1, $s0, 8
bfc00540: addiur2    $a2, $s0, 0xc
bfc00542: move       $a3, $s0
bfc00544: jalrs16    $s7
bfc00546: addiur2    $s1, $s1, 1
bfc00548: bne        $s1, $fp, -0x12
bfc0054c: addiur2    $s0, $s0, 0x10
bfc0054e: lui        $v0, 0xbfc0
bfc00552: addiu      $v0, $v0, 0x1230
bfc00556: move       $v1, $zero
bfc00558: addiu      $t1, $zero, 0x20
bfc0055c: sll16      $a0, $v1, 1
bfc0055e: lui        $a2, 0xcf80
bfc00562: ori        $a0, $a0, 1
bfc00566: sw         $a0, 0x880($a2)
bfc0056a: addiur2    $v0, $v0, 0xc
bfc0056c: addiur2    $v1, $v1, 1
bfc0056e: lw         $a0, 0x888($a2)
bfc00572: lw         $a1, 0x88c($a2)
bfc00576: ext        $a3, $a0, 7, 4
bfc0057a: srl        $t0, $a0, 0xc
bfc0057e: srl16      $a0, $a1, 4
bfc00580: sw         $t0, -0xc($v0)
bfc00584: sw         $a0, -8($v0)
bfc00588: bne        $v1, $t1, -0x30
bfc0058c: sw         $a3, -4($v0)
bfc00590: lw         $v0, 0x868($a2)
bfc00594: lw         $v1, 0x86c($a2)
bfc00598: lui        $v0, 0xbfc0
bfc0059c: sw         $zero, 0x112c($v0)
bfc005a0: andi16     $v1, $v1, 1
bfc005a2: bnez16     $v1, 0x54
bfc005a4: addiu      $v0, $v0, 0x1104
bfc005a8: lui        $v0, 0xcf80
bfc005ac: sw         $s6, 0x880($v0)
bfc005b0: .word aa02fc02
bfc005b4: ehb        
bfc005b8: .word 8202fc02
bfc005bc: ehb        
bfc005c0: .word 6302fc02
bfc005c4: ehb        
bfc005c8: .word 4002fc02
bfc005cc: ehb        
bfc005d0: lw         $v1, 0x18($sp)
bfc005d2: .word 6500fc02
bfc005d6: ehb        
bfc005da: lui        $v1, 0xbfc0
bfc005de: li16       $a0, 1
bfc005e0: sw         $a0, 0x1800($v1)
bfc005e4: ehb        
bfc005e8: sync       0
bfc005ec: lw         $v1, 0x1800($v1)
bfc005f0: lw16       $v0, 0x20($v0)
bfc005f2: lwm32      $s0, $s1, $s2, $s3, $s4, $s5, $s6, $fp, $ra, 0x20($sp)
bfc005f6: jraddiusp  0x48
bfc005f8: lw         $a0, 0x868($a2)
bfc005fc: lw         $a1, 0x86c($a2)
bfc00600: lw         $v1, 0x870($a2)
bfc00604: sw16       $a0, 0x28($v0)
bfc00606: ori        $v0, $v1, 1
bfc0060a: sw         $v0, 0x870($a2)
bfc0060e: b16        -0x64
bfc00610: lui        $v0, 0xcf80
bfc00614: lui        $v1, 0x9fc0
bfc00618: addiu      $v1, $v1, 0x2779
bfc0061c: addiu      $v0, $zero, -0x10
bfc00620: addiu      $a0, $v1, 0x4f
bfc00624: and16      $a0, $v0
bfc00626: and16      $v0, $v1
bfc00628: beq        $a0, $v0, 0xe
bfc0062c: nop        
bfc0062e: cache      8, ($v0)
bfc00632: addiur2    $v0, $v0, 0x10
bfc00634: bne        $a0, $v0, -0xa
bfc00638: nop        
bfc0063a: addiu      $v0, $zero, -0x10
bfc0063e: addiu      $a0, $v1, 0x44f
bfc00642: addiu      $v1, $v1, 0x400
bfc00646: and16      $a0, $v0
bfc00648: and16      $v0, $v1
bfc0064a: beq        $a0, $v0, 0xe
bfc0064e: nop        
bfc00650: cache      8, ($v0)
bfc00654: addiur2    $v0, $v0, 0x10
bfc00656: bne        $a0, $v0, -0xa
bfc0065a: nop        
bfc0065c: jrc        $ra
bfc0065e: nop        
bfc00660: addiusp    -0x18
bfc00662: addiu      $v0, $zero, 0x1c00
bfc00666: sw         $ra, 0x14($sp)
bfc00668: .word 4c00fc02
bfc0066c: ehb        
bfc00670: .word 0d00fc02
bfc00674: ehb        
bfc00678: .word 0900fc02
bfc0067c: ehb        
bfc00680: li16       $v0, -1
bfc00682: .word 4b00fc02
bfc00686: ehb        
bfc0068a: .word 5000fc00
bfc0068e: addiu      $v1, $zero, -8
bfc00692: and16      $v0, $v1
bfc00694: ori        $v0, $v0, 3
bfc00698: .word 5000fc02
bfc0069c: ehb        
bfc006a0: lui        $v0, 0x9fc0
bfc006a4: addiu      $v0, $v0, 0x2000
bfc006a8: .word 4f00fc0a
bfc006ac: ehb        
bfc006b0: .word 6d00fc00
bfc006b4: lui        $v0, 0x80
bfc006b8: or16       $v0, $v1
bfc006ba: .word 4d00fc02
bfc006be: ehb        
bfc006c2: .word 4c00fc08
bfc006c6: addiu      $v1, $zero, -0x3e1
bfc006ca: and16      $v0, $v1
bfc006cc: ori        $v0, $v0, 0x100
bfc006d0: .word 4c00fc0a
bfc006d4: ehb        
bfc006d8: .word 1c00fc02
bfc006dc: ehb        
bfc006e0: jals       0x7c00614
bfc006e4: nop        
bfc006e6: lui        $v0, 0x9fc0
bfc006ea: addiu      $v0, $v0, 0x2779
bfc006ee: jalrs16    $v0
bfc006f0: nop        
bfc006f2: lw         $ra, 0x14($sp)
bfc006f4: lui        $t9, 0x9fc0
bfc006f8: addiu      $t9, $t9, 0x2935
bfc006fc: jr16       $t9
bfc006fe: addiusp    0x18

# --- .exctext @ 0x9fc02000 ---
9fc02000: swp        $v0, -8($sp)
9fc02004: move       $k0, $s0
9fc02006: move       $k1, $s1
9fc02008: sync       0
9fc0200c: .word 2a02fc00
9fc02010: ext        $s1, $s1, 0xa, 0x12
9fc02014: lui        $s0, 0xcf00
9fc02018: addu16     $s0, $s0, $s1
9fc0201a: .word 2102fc00
9fc0201e: .word 2002fc02
9fc02022: ehb        
9fc02026: lui        $v0, 0xcf80
9fc0202a: ori        $v0, $v0, 0x878
9fc0202e: .word 6a00fc00
9fc02032: ins        $v1, $s1, 1, 6
9fc02036: addiur2    $v1, $v1, 1
9fc02038: sw16       $v1, ($v0)
9fc0203a: lw16       $s1, ($s0)
9fc0203c: ext        $s1, $s1, 6, 0x18
9fc02040: sll16      $s1, $s1, 4
9fc02042: sw16       $s1, 4($v0)
9fc02044: addiu      $v1, $v1, 0x1020
9fc02048: sw16       $v1, ($v0)
9fc0204a: lw16       $s1, 4($s0)
9fc0204c: ext        $s1, $s1, 6, 0x18
9fc02050: sll16      $s1, $s1, 4
9fc02052: sw16       $s1, 4($v0)
9fc02054: lw16       $s1, 4($v0)
9fc02056: .word 4a00fc00
9fc0205a: srl        $v0, $v0, 0xc
9fc0205e: lw16       $s1, ($s0)
9fc02060: ins        $s1, $v0, 6, 0x18
9fc02064: .word 2202fc02
9fc02068: addiur2    $v0, $v0, 1
9fc0206a: lw16       $s1, 4($s0)
9fc0206c: ins        $s1, $v0, 6, 0x18
9fc02070: .word 2302fc02
9fc02074: tlbwi      
9fc02078: move       $s0, $k0
9fc0207a: move       $s1, $k1
9fc0207c: lwp        $v0, -8($sp)
9fc02080: eret       
9fc02084: nop        
9fc02088: nop        
9fc0208c: nop        
9fc02090: nop        
9fc02094: nop        
9fc02098: nop        
9fc0209c: nop        
9fc020a0: nop        
9fc020a4: nop        
9fc020a8: nop        
9fc020ac: nop        
9fc020b0: nop        
9fc020b4: nop        
9fc020b8: nop        
9fc020bc: nop        
9fc020c0: nop        
9fc020c4: nop        
9fc020c8: nop        
9fc020cc: nop        
9fc020d0: nop        
9fc020d4: nop        
9fc020d8: nop        
9fc020dc: nop        
9fc020e0: nop        
9fc020e4: nop        
9fc020e8: nop        
9fc020ec: nop        
9fc020f0: nop        
9fc020f4: nop        
9fc020f8: nop        
9fc020fc: nop        
9fc02100: nop        
9fc02104: nop        
9fc02108: nop        
9fc0210c: nop        
9fc02110: nop        
9fc02114: nop        
9fc02118: nop        
9fc0211c: nop        
9fc02120: nop        
9fc02124: nop        
9fc02128: nop        
9fc0212c: nop        
9fc02130: nop        
9fc02134: nop        
9fc02138: nop        
9fc0213c: nop        
9fc02140: nop        
9fc02144: nop        
9fc02148: nop        
9fc0214c: nop        
9fc02150: nop        
9fc02154: nop        
9fc02158: nop        
9fc0215c: nop        
9fc02160: nop        
9fc02164: nop        
9fc02168: nop        
9fc0216c: nop        
9fc02170: nop        
9fc02174: nop        
9fc02178: nop        
9fc0217c: nop        
9fc02180: lui        $k0, 0xbfc0
9fc02184: ori        $k0, $k0, 0x1000
9fc02188: addi       $k0, $k0, 0x104
9fc0218c: addiu      $k1, $zero, 1
9fc02190: sw         $k1, ($k0)
9fc02194: .word 4d03fc00
9fc02198: ext        $k0, $k0, 2, 5
9fc0219c: addiu      $k1, $zero, 1
9fc021a0: beq        $k0, $k1, 0x22
9fc021a4: addiu      $k1, $zero, 2
9fc021a8: beq        $k0, $k1, 0x1a
9fc021ac: addiu      $k1, $zero, 3
9fc021b0: beq        $k0, $k1, 0x12
9fc021b4: nop        
9fc021b6: b16        2
9fc021b8: nop        
9fc021ba: di         $zero
9fc021be: wait       
9fc021c2: b16        -0xa
9fc021c4: nop        
9fc021c6: .word 8603fc00
9fc021ca: .word 8003fc02
9fc021ce: ehb        
9fc021d2: tlbr       
9fc021d6: .word 4a03fc00
9fc021da: srl        $k0, $k0, 0xd
9fc021de: .word 6803fc00
9fc021e2: srl        $k1, $k1, 0xd
9fc021e6: beq        $k0, $k1, 0xe
9fc021ea: addiu      $k0, $zero, 0xf
9fc021ee: beq        $gp, $k0, -0x38
9fc021f2: nop        
9fc021f4: b16        -0x2c
9fc021f6: addius5    $gp, 1
9fc021f8: lui        $k0, 0xbfc0
9fc021fc: ori        $k0, $k0, 0x1810
9fc02200: .word 6803fc00
9fc02204: sw         $k1, 4($k0)
9fc02208: .word 6d03fc00
9fc0220c: ext        $k1, $k1, 2, 5
9fc02210: sw         $k1, 0x10($k0)
9fc02214: lui        $gp, 0xcf80
9fc02218: .word 4003fc00
9fc0221c: sll        $k0, $k0, 1
9fc02220: ori        $k0, $k0, 1
9fc02224: sw         $k0, 0x880($gp)
9fc02228: lw         $k0, 0x88c($gp)
9fc0222c: srl        $k0, $k0, 4
9fc02230: .word 6203fc00
9fc02234: ins        $k1, $k0, 6, 0x18
9fc02238: lui        $k0, 0xbfc0
9fc0223c: ori        $k0, $k0, 0x1810
9fc02240: sw         $k1, 8($k0)
9fc02244: .word 4d03fc00
9fc02248: ext        $k0, $k0, 2, 5
9fc0224c: addiu      $k1, $zero, 1
9fc02250: bne        $k0, $k1, 0x14
9fc02254: nop        
9fc02256: .word 6203fc00
9fc0225a: ext        $k1, $k1, 2, 1
9fc0225e: bne        $k1, $zero, 0x50
9fc02262: nop        
9fc02264: b16        0x10
9fc02266: nop        
9fc02268: .word 6203fc00
9fc0226c: ext        $k1, $k1, 1, 1
9fc02270: bne        $k1, $zero, 0x3e
9fc02274: nop        
9fc02276: .word 6a03fc00
9fc0227a: srl        $k1, $k1, 6
9fc0227e: ori        $k1, $k1, 0x3f
9fc02282: .word 6203fc02
9fc02286: .word 6a03fc00
9fc0228a: .word 4003fc00
9fc0228e: sll        $k0, $k0, 1
9fc02292: or         $k1, $k1, $k0
9fc02296: ori        $k1, $k1, 1
9fc0229a: sw         $k1, 0x878($gp)
9fc0229e: lui        $k0, 0xbfc0
9fc022a2: ori        $k0, $k0, 0x1810
9fc022a6: lw         $k1, ($k0)
9fc022aa: sw         $k1, 0x87c($gp)
9fc022ae: lw         $k1, 0x87c($gp)
9fc022b2: .word 4003fc00
9fc022b6: addiu      $k0, $k0, 0x10
9fc022ba: sll        $k0, $k0, 1
9fc022be: ori        $k0, $k0, 1
9fc022c2: sw         $k0, 0x880($gp)
9fc022c6: lw         $k0, 0x88c($gp)
9fc022ca: srl        $k0, $k0, 4
9fc022ce: .word 6303fc00
9fc022d2: ins        $k1, $k0, 6, 0x18
9fc022d6: lui        $k0, 0xbfc0
9fc022da: ori        $k0, $k0, 0x1810
9fc022de: sw         $k1, 0xc($k0)
9fc022e2: .word 4d03fc00
9fc022e6: ext        $k0, $k0, 2, 5
9fc022ea: addiu      $k1, $zero, 1
9fc022ee: bne        $k0, $k1, 0x14
9fc022f2: nop        
9fc022f4: .word 6303fc00
9fc022f8: ext        $k1, $k1, 2, 1
9fc022fc: bne        $k1, $zero, 0x5c
9fc02300: nop        
9fc02302: b16        0x10
9fc02304: nop        
9fc02306: .word 6303fc00
9fc0230a: ext        $k1, $k1, 1, 1
9fc0230e: bne        $k1, $zero, 0x4a
9fc02312: nop        
9fc02314: .word 6a03fc00
9fc02318: addiu      $k1, $k1, 0x1000
9fc0231c: srl        $k1, $k1, 6
9fc02320: ori        $k1, $k1, 0x3f
9fc02324: .word 6303fc02
9fc02328: .word 6a03fc00
9fc0232c: addiu      $k1, $k1, 0x1000
9fc02330: .word 4003fc00
9fc02334: addiu      $k0, $k0, 0x10
9fc02338: sll        $k0, $k0, 1
9fc0233c: or         $k1, $k1, $k0
9fc02340: ori        $k1, $k1, 1
9fc02344: sw         $k1, 0x878($gp)
9fc02348: lui        $k0, 0xbfc0
9fc0234c: ori        $k0, $k0, 0x1810
9fc02350: lw         $k1, ($k0)
9fc02354: sw         $k1, 0x87c($gp)
9fc02358: lw         $k1, 0x87c($gp)
9fc0235c: ehb        
9fc02360: tlbwi      
9fc02364: lui        $gp, 0xc003
9fc02368: addiu      $gp, $gp, 0x3a04
9fc0236c: lui        $k0, 0xcf80
9fc02370: addiu      $k0, $k0, 0x130
9fc02374: lw         $k1, ($k0)
9fc02378: ori        $k1, $k1, 0x200
9fc0237c: sw         $k1, ($k0)
9fc02380: lui        $k0, 0xbfc0
9fc02384: ori        $k0, $k0, 0x1000
9fc02388: addi       $k0, $k0, 0x104
9fc0238c: addiu      $k1, $zero, 0
9fc02390: sw         $k1, ($k0)
9fc02394: eret       
9fc02398: nop        
9fc0239c: nop        
9fc023a0: nop        
9fc023a4: nop        
9fc023a8: nop        
9fc023ac: nop        
9fc023b0: nop        
9fc023b4: nop        
9fc023b8: nop        
9fc023bc: nop        
9fc023c0: nop        
9fc023c4: nop        
9fc023c8: nop        
9fc023cc: nop        
9fc023d0: nop        
9fc023d4: nop        
9fc023d8: nop        
9fc023dc: nop        
9fc023e0: nop        
9fc023e4: nop        
9fc023e8: nop        
9fc023ec: nop        
9fc023f0: nop        
9fc023f4: nop        
9fc023f8: nop        
9fc023fc: nop        
9fc02400: addiu      $k1, $sp, -0x20
9fc02404: ori        $k1, $k1, 7
9fc02408: xori       $k1, $k1, 7
9fc0240c: sw         $sp, 0x14($k1)
9fc02410: .word 2c01fc00
9fc02414: sw         $t1, 0x18($k1)
9fc02418: .word 4e01fc00
9fc0241c: sw         $t2, 0x1c($k1)
9fc02420: move       $sp, $k1
9fc02422: addiu      $t2, $zero, -4
9fc02426: and        $t1, $t1, $t2
9fc0242a: .word 2c01fc02
9fc0242e: ehb        
9fc02432: lui        $k0, 0x9fc0
9fc02436: addiu      $k0, $k0, 0x2ce5
9fc0243a: jalr       $k0
9fc0243c: nop        
9fc02440: .word 4b01fc00
9fc02444: .word 4b01fc02
9fc02448: move       $k1, $sp
9fc0244a: lw         $t2, 0x18($k1)
9fc0244e: .word 4c01fc02
9fc02452: ehb        
9fc02456: lw         $t2, 0x1c($k1)
9fc0245a: .word 4e01fc02
9fc0245e: ehb        
9fc02462: lw         $sp, 0x14($k1)
9fc02466: eret       
9fc0246a: nop        
9fc0246e: nop        
9fc02472: nop        
9fc02476: nop        
9fc0247a: nop        
9fc0247e: nop        
9fc02482: nop        
9fc02486: nop        
9fc0248a: nop        
9fc0248e: nop        
9fc02492: nop        
9fc02496: nop        
9fc0249a: nop        
9fc0249e: nop        
9fc024a2: nop        
9fc024a6: nop        
9fc024aa: nop        
9fc024ae: nop        
9fc024b2: nop        
9fc024b6: nop        
9fc024ba: nop        
9fc024be: nop        
9fc024c2: nop        
9fc024c6: nop        
9fc024ca: nop        
9fc024ce: nop        
9fc024d2: nop        
9fc024d6: nop        
9fc024da: nop        
9fc024de: nop        
9fc024e2: nop        
9fc024e6: nop        
9fc024ea: nop        
9fc024ee: nop        
9fc024f2: nop        
9fc024f6: nop        
9fc024fa: nop        
9fc024fe: .word 00007d33
9fc02502: lw         $ra, 0x537b($zero)
9fc02506: .word 07007b73
9fc0250a: .word 0700bbfb
9fc0250e: ext        $zero, $s4, 4, 1
9fc02512: .word fc003bf9
9fc02516: .word 18004e01
9fc0251a: .word fc005bf9
9fc0251e: .word 1c00bb0f
9fc02522: addiu      $t2, $zero, -0xc04
9fc02526: and        $t1, $t1, $t2
9fc0252a: .word 2c01fc02
9fc0252e: ehb        
9fc02532: lui        $k0, 0xc000
9fc02536: addiu      $k0, $k0, 0x70c1
9fc0253a: jalr       $k0
9fc0253c: ei         $zero
9fc02540: di         $zero
9fc02544: ehb        
9fc02548: move       $k1, $sp
9fc0254a: lw         $t2, 0x18($k1)
9fc0254e: .word 4c01fc02
9fc02552: ehb        
9fc02556: lw         $t2, 0x1c($k1)
9fc0255a: .word 4e01fc02
9fc0255e: ehb        
9fc02562: lw         $sp, 0x14($k1)
9fc02566: eret       
9fc0256a: nop        
9fc0256e: nop        
9fc02572: nop        
9fc02576: nop        
9fc0257a: nop        
9fc0257e: nop        
9fc02582: nop        
9fc02586: nop        
9fc0258a: nop        
9fc0258e: nop        
9fc02592: nop        
9fc02596: nop        
9fc0259a: nop        
9fc0259e: nop        
9fc025a2: nop        
9fc025a6: nop        
9fc025aa: nop        
9fc025ae: nop        
9fc025b2: nop        
9fc025b6: nop        
9fc025ba: nop        
9fc025be: nop        
9fc025c2: nop        
9fc025c6: nop        
9fc025ca: nop        
9fc025ce: nop        
9fc025d2: nop        
9fc025d6: nop        
9fc025da: nop        
9fc025de: nop        
9fc025e2: nop        
9fc025e6: nop        
9fc025ea: nop        
9fc025ee: nop        
9fc025f2: nop        
9fc025f6: nop        
9fc025fa: nop        
9fc025fe: .word 00007d33
9fc02602: lw         $k0, 0x537b($t4)
9fc02606: .word 07007b73
9fc0260a: .word 07003bf8
9fc0260e: .word 14005bf8
9fc02612: .word 18007bf8
9fc02616: .word 1c009bf8
9fc0261a: .word 2000bbf8
9fc0261e: .word 2400dbf8
9fc02622: .word 2800fbf8
9fc02626: .word 2c001bf9
9fc0262a: .word 30003bf9
9fc0262e: .word 34005bf9
9fc02632: .word 38007bf9
9fc02636: .word 3c009bf9
9fc0263a: .word 4000bbf9
9fc0263e: .word 4400dbf9
9fc02642: .word 4800fbf9
9fc02646: .word 4c001bfb
9fc0264a: .word 50003bfb
9fc0264e: .word 54003b23
9fc02652: andi       $v0, $t8, 0xfbbb
9fc02656: .word 80009bfb
9fc0265a: ext        $a0, $a0, 4, 1
9fc0265e: .word fc003bf9
9fc02662: .word 88004e01
9fc02666: .word fc005bf9
9fc0266a: .word 8c00bb0f
9fc0266e: addiu      $t2, $zero, -4
9fc02672: and        $t1, $t1, $t2
9fc02676: .word 2c01fc02
9fc0267a: ehb        
9fc0267e: lui        $k0, 0xc000
9fc02682: addiu      $k0, $k0, 0x73ad
9fc02686: jalr       $k0
9fc02688: nop        
9fc0268c: move       $k1, $sp
9fc0268e: lw         $t2, 0x88($k1)
9fc02692: .word 4c01fc02
9fc02696: ehb        
9fc0269a: lw         $t2, 0x8c($k1)
9fc0269e: .word 4e01fc02
9fc026a2: ehb        
9fc026a6: lw         $at, 0x14($k1)
9fc026aa: lw         $v0, 0x18($k1)
9fc026ae: lw         $v1, 0x1c($k1)
9fc026b2: lw         $a0, 0x20($k1)
9fc026b6: lw         $a1, 0x24($k1)
9fc026ba: lw         $a2, 0x28($k1)
9fc026be: lw         $a3, 0x2c($k1)
9fc026c2: lw         $t0, 0x30($k1)
9fc026c6: lw         $t1, 0x34($k1)
9fc026ca: lw         $t2, 0x38($k1)
9fc026ce: lw         $t3, 0x3c($k1)
9fc026d2: lw         $t4, 0x40($k1)
9fc026d6: lw         $t5, 0x44($k1)
9fc026da: lw         $t6, 0x48($k1)
9fc026de: lw         $t7, 0x4c($k1)
9fc026e2: lw         $t8, 0x50($k1)
9fc026e6: lw         $t9, 0x54($k1)
9fc026ea: lwm32      $s0, $s1, $s2, $s3, $s4, $s5, $s6, $fp, $ra, 0x58($k1)
9fc026ee: lw         $sp, 0x80($k1)
9fc026f2: lw         $gp, 0x84($k1)
9fc026f6: eret       
9fc026fa: .word 8a00fc02
9fc026fe: .word a200fc02
9fc02702: .word c300fc02
9fc02706: .word e000fc02
9fc0270a: ehb        
9fc0270e: tlbwi      
9fc02712: .word 1f003c1f
9fc02716: nop        
9fc0271a: lw         $t3, 0x10($sp)
9fc0271c: .word 6001fc02
9fc02720: ehb        
9fc02724: tlbr       
9fc02728: .word 0a01fc00
9fc0272c: sw         $t0, ($a0)
9fc02730: .word 2201fc00
9fc02734: sw         $t1, ($a1)
9fc02738: .word 4301fc00
9fc0273c: sw         $t2, ($a2)
9fc02740: .word 6501fc00
9fc02744: sw         $t3, ($a3)
9fc02748: jr16       $ra
9fc0274a: nop        
9fc0274c: addiusp    -0x18
9fc0274e: sw         $v0, ($sp)
9fc02750: sw         $v1, 4($sp)
9fc02752: sw         $t9, 8($sp)
9fc02754: sw         $a0, 0xc($sp)
9fc02756: sw         $a1, 0x10($sp)
9fc02758: sw         $a2, 0x14($sp)
9fc0275a: move       $a2, $a1
9fc0275c: move       $a1, $a0
9fc0275e: li16       $a0, 1
9fc02760: addiu      $t9, $zero, 5
9fc02764: sdbbp16    1
9fc02766: lw         $v0, ($sp)
9fc02768: lw         $v1, 4($sp)
9fc0276a: lw         $t9, 8($sp)
9fc0276c: lw         $a0, 0xc($sp)
9fc0276e: lw         $a1, 0x10($sp)
9fc02770: lw         $a2, 0x14($sp)
9fc02772: addiusp    0x18
9fc02774: jr16       $ra
9fc02776: nop        
9fc02778: lui        $v0, 0x8000
9fc0277c: addiu      $v1, $v0, 0x800
9fc02780: cache      8, ($v0)
9fc02784: addiur2    $v0, $v0, 0x10
9fc02786: bne        $v0, $v1, -0xa
9fc0278a: nop        
9fc0278c: lui        $v0, 0x8000
9fc02790: addiu      $v1, $v0, 0x800
9fc02794: cache      9, ($v0)
9fc02798: addiur2    $v0, $v0, 0x10
9fc0279a: bne        $v0, $v1, -0xa
9fc0279e: nop        
9fc027a0: jrc        $ra
9fc027a2: nop        
9fc027a4: li16       $v1, 0x12
9fc027a6: beq        $a0, $v1, 0x1a
9fc027aa: addiu      $v0, $zero, 0x180
9fc027ae: li16       $v1, 0x10
9fc027b0: beq        $a0, $v1, 0x10
9fc027b4: addiu      $v0, $zero, 0x100
9fc027b8: xori       $a0, $a0, 0xe
9fc027bc: addiu      $v0, $zero, 0x80
9fc027c0: movn       $v0, $zero, $a0
9fc027c4: jrc        $ra
9fc027c6: nop        
9fc027c8: lw         $t2, 0x1c($sp)
9fc027ca: lw         $t4, 0x20($sp)
9fc027cc: lw         $t3, 0x10($sp)
9fc027ce: lw         $t1, 0x14($sp)
9fc027d0: sll        $v1, $t2, 1
9fc027d4: srl        $v0, $t4, 7
9fc027d8: addiur2    $v1, $v1, -1
9fc027da: and        $t0, $t3, $t1
9fc027de: addiur2    $v0, $v0, 1
9fc027e0: addius5    $t0, 1
9fc027e2: sll16      $v0, $v0, 1
9fc027e4: and        $t5, $v1, $a1
9fc027e8: addiu      $v1, $zero, 0x400
9fc027ec: lw         $t6, 0x18($sp)
9fc027ee: sltu       $t0, $zero, $t0
9fc027f2: beqz       $t5, 6
9fc027f6: sllv       $v0, $v1, $v0
9fc027fa: break16    0
9fc027fc: addiur2    $v0, $v0, -1
9fc027fe: and16      $v0, $a2
9fc02800: beqz       $v0, 0x8c
9fc02804: lui        $v1, 0x3fff
9fc02808: srl16      $v0, $a1, 6
9fc0280a: ori        $v1, $v1, 0xffc0
9fc0280e: and16      $v1, $v0
9fc02810: or         $v1, $v1, $t6
9fc02814: bne        $t0, $zero, 0x8c
9fc02818: move       $v0, $zero
9fc0281a: .word aa00fc02
9fc0281e: ehb        
9fc02822: .word 6200fc02
9fc02826: ehb        
9fc0282a: .word 4300fc02
9fc0282e: ehb        
9fc02832: .word 8000fc02
9fc02836: ehb        
9fc0283a: tlbwi      
9fc0283e: sll16      $v0, $a0, 1
9fc02840: ori        $v0, $v0, 1
9fc02844: or16       $v0, $a1
9fc02846: sll        $a3, $a3, 0x18
9fc0284a: srl16      $a2, $a2, 0
9fc0284c: lui        $v1, 0xcf80
9fc02850: or         $v0, $v0, $t4
9fc02854: or16       $a2, $a3
9fc02856: addiur2    $a0, $a0, 0x10
9fc02858: sw         $v0, 0x878($v1)
9fc0285c: sll16      $a0, $a0, 1
9fc0285e: sw         $a2, 0x87c($v1)
9fc02862: beqz       $t0, 0x1c
9fc02866: move       $v0, $zero
9fc02868: ori        $a0, $a0, 1
9fc0286c: or         $v0, $a0, $t4
9fc02870: sll        $t1, $t1, 0x18
9fc02874: addu       $a0, $t2, $a1
9fc02878: srl        $t3, $t3, 8
9fc0287c: or16       $a0, $v0
9fc0287e: or         $v0, $t1, $t3
9fc02882: lui        $v1, 0xcf80
9fc02886: sw         $a0, 0x878($v1)
9fc0288a: sw         $v0, 0x87c($v1)
9fc0288e: jrc        $ra
9fc02890: beqzc      $t0, 0x2a
9fc02894: lui        $v1, 0x3fff
9fc02898: srl16      $v0, $a1, 6
9fc0289a: ori        $v1, $v1, 0xffc0
9fc0289e: and16      $v1, $v0
9fc028a0: or         $v1, $v1, $t6
9fc028a4: addu       $v0, $t2, $a1
9fc028a8: srl        $t5, $v0, 6
9fc028ac: lui        $v0, 0x3fff
9fc028b0: ori        $v0, $v0, 0xffc0
9fc028b4: and        $v0, $t5, $v0
9fc028b8: b16        -0xa0
9fc028ba: or         $v0, $v0, $t6
9fc028be: lui        $v1, 0x3fff
9fc028c2: srl16      $v0, $a1, 6
9fc028c4: ori        $v1, $v1, 0xffc0
9fc028c8: and16      $v1, $v0
9fc028ca: or         $v1, $v1, $t6
9fc028ce: b16        -0xb6
9fc028d0: move       $v0, $zero
9fc028d2: nop        
9fc028d4: lui        $t9, 0x9fc0
9fc028d8: li16       $v0, 0x1f
9fc028da: addiu      $t9, $t9, 0x27c9
9fc028de: jr16       $t9
9fc028e0: sw         $v0, 0x18($sp)
9fc028e2: nop        
9fc028e4: lui        $v1, 0xcf00
9fc028e8: lw         $v0, 0xcc($v1)
9fc028ec: lui        $a3, 0x3fff
9fc028f0: ori        $a3, $a3, 0xffc0
9fc028f4: addiusp    -0x30
9fc028f6: and16      $v0, $a3
9fc028f8: lw         $v1, 0xc8($v1)
9fc028fc: srl        $a1, $v0, 0x1a
9fc02900: sll16      $v0, $v0, 6
9fc02902: sw         $v0, 0x10($sp)
9fc02904: li16       $v0, 0x1f
9fc02906: sw         $v0, 0x18($sp)
9fc02908: addiu      $v0, $zero, 0x1000
9fc0290c: sw         $ra, 0x2c($sp)
9fc0290e: sw         $a1, 0x14($sp)
9fc02910: sw         $v0, 0x1c($sp)
9fc02912: sw         $zero, 0x20($sp)
9fc02914: and16      $a3, $v1
9fc02916: lui        $a1, 0xc003
9fc0291a: lui        $v0, 0x9fc0
9fc0291e: sll16      $a2, $a3, 6
9fc02920: addiu      $a1, $a1, 0x2000
9fc02924: addiu      $v0, $v0, 0x27c9
9fc02928: jalr       $v0
9fc0292a: srl        $a3, $a3, 0x1a
9fc0292e: lw         $ra, 0x2c($sp)
9fc02930: jraddiusp  0x30
9fc02932: nop        
9fc02934: addiusp    -0x70
9fc02936: addiu      $v0, $zero, 0x1800
9fc0293a: swm32      $s0, $s1, $s2, $s3, $s4, $s5, $s6, $ra, 0x50($sp)
9fc0293e: .word 4500fc02
9fc02942: ehb        
9fc02946: lui        $v1, 1
9fc0294a: ori        $v0, $v1, 0xf800
9fc0294e: .word 4500fc02
9fc02952: ehb        
9fc02956: lui        $v0, 0x4000
9fc0295a: lui        $s0, 0x9fc0
9fc0295e: addiu      $v0, $v0, 0x17
9fc02962: lw         $a2, 0x1008($s0)
9fc02966: lw         $a3, 0x100c($s0)
9fc0296a: swp        $v0, 0x18($sp)
9fc0296e: addiu      $v0, $zero, 0x100
9fc02972: sw         $v0, 0x20($sp)
9fc02974: addiu      $s2, $zero, -1
9fc02978: addiu      $s3, $zero, -1
9fc0297c: lui        $s1, 0x9fc0
9fc02980: move       $a0, $zero
9fc02982: swp        $s2, 0x10($sp)
9fc02986: addiu      $s1, $s1, 0x27c9
9fc0298a: jalr       $s1
9fc0298c: lui        $a1, 0xcf80
9fc02990: lw         $a2, 0x1030($s0)
9fc02994: addiu      $a0, $zero, -2
9fc02998: lw         $v0, 0x1034($s0)
9fc0299c: li16       $s0, 1
9fc0299e: and16      $a0, $a2
9fc029a0: beq        $a2, $a0, 0x174
9fc029a4: sllv       $s0, $s0, $a0
9fc029a8: sltiu      $v1, $v0, 3
9fc029ac: bnezc      $v1, 0x14c
9fc029b0: break16    0
9fc029b2: addiu      $t0, $zero, -1
9fc029b6: addiu      $t1, $zero, -1
9fc029ba: swp        $t0, 0x30($sp)
9fc029be: swp        $t0, 0x38($sp)
9fc029c2: swp        $t0, 0x40($sp)
9fc029c6: beq        $a0, $a2, 0x162
9fc029ca: sltiu      $v1, $v0, 5
9fc029ce: sll16      $v0, $v0, 1
9fc029d0: sltiu      $a1, $v0, 5
9fc029d4: li16       $v1, 4
9fc029d6: movz       $v0, $v1, $a1
9fc029da: beqz16     $v0, 0x44
9fc029dc: move       $s6, $zero
9fc029de: lui        $a1, 0x9fc0
9fc029e2: lw         $t0, 0x1010($a1)
9fc029e6: lw         $a3, 0x1014($a1)
9fc029ea: sltiu      $v0, $v0, 3
9fc029ee: addu       $a2, $s0, $t0
9fc029f2: sltu       $v1, $a2, $s0
9fc029f6: addu16     $v1, $v1, $a3
9fc029f8: sw         $t0, 0x28($sp)
9fc029fa: sw         $a3, 0x2c($sp)
9fc029fc: sw         $a2, 0x30($sp)
9fc029fe: bne        $v0, $zero, 0x16c
9fc02a02: sw         $v1, 0x34($sp)
9fc02a04: lw         $v1, 0x1018($a1)
9fc02a08: lw         $a2, 0x101c($a1)
9fc02a0c: addiu      $s6, $zero, 4
9fc02a10: addu16     $a1, $v1, $s0
9fc02a12: sltu       $v0, $a1, $v1
9fc02a16: addu16     $v0, $v0, $a2
9fc02a18: sw         $v1, 0x38($sp)
9fc02a1a: sw         $a2, 0x3c($sp)
9fc02a1c: sw         $a1, 0x40($sp)
9fc02a1e: sw         $v0, 0x44($sp)
9fc02a20: srl        $v1, $s0, 0xa
9fc02a24: sll        $v1, $v1, 0xb
9fc02a28: addiu      $v1, $v1, -0x800
9fc02a2c: .word 6500fc02
9fc02a30: ehb        
9fc02a34: lwp        $a2, 0x28($sp)
9fc02a38: lui        $a1, 0x9fc0
9fc02a3c: addiu      $a1, $a1, 0x27a5
9fc02a40: lwp        $s2, 0x30($sp)
9fc02a44: swp        $a2, 0x48($sp)
9fc02a48: jalr       $a1
9fc02a4a: addiu      $s5, $zero, 0x1f
9fc02a4e: sw         $s5, 0x18($sp)
9fc02a50: sw         $s0, 0x1c($sp)
9fc02a52: sw         $v0, 0x20($sp)
9fc02a54: lwp        $a2, 0x48($sp)
9fc02a58: swp        $s2, 0x10($sp)
9fc02a5c: lui        $s2, 0x9fc0
9fc02a60: li16       $a0, 1
9fc02a62: lui        $a1, 0xcf00
9fc02a66: addiu      $s2, $s2, 0x28d5
9fc02a6a: jalrs16    $s2
9fc02a6c: move       $s4, $v0
9fc02a6e: sltiu      $v1, $s6, 3
9fc02a72: beqz       $v1, 0xfe
9fc02a76: lui        $a1, 0x6780
9fc02a7a: addiu      $s2, $zero, 4
9fc02a7e: addiu      $s3, $zero, 3
9fc02a82: li16       $a0, 2
9fc02a84: addiu      $s0, $zero, 0x1800
9fc02a88: .word 0502fc02
9fc02a8c: ehb        
9fc02a90: lui        $v0, 0x9fc0
9fc02a94: lw         $a2, 0x1000($v0)
9fc02a98: lw         $a3, 0x1004($v0)
9fc02a9c: li16       $v1, -1
9fc02a9e: li16       $v0, -1
9fc02aa0: swp        $v0, 0x10($sp)
9fc02aa4: li16       $v0, 0x1f
9fc02aa6: sw         $v0, 0x18($sp)
9fc02aa8: addiu      $v0, $zero, 0x1000
9fc02aac: sw         $v0, 0x1c($sp)
9fc02aae: sw         $zero, 0x20($sp)
9fc02ab0: jalr       $s1
9fc02ab2: lui        $a1, 0xcf60
9fc02ab6: .word 0502fc02
9fc02aba: ehb        
9fc02abe: sw         $zero, 0x10($sp)
9fc02ac0: lui        $a1, 0xc003
9fc02ac4: lui        $v0, 0x9fc0
9fc02ac8: move       $a0, $s3
9fc02aca: addiu      $a1, $a1, 0x2000
9fc02ace: li16       $a2, 0x1f
9fc02ad0: addiu      $v0, $v0, 0x28e5
9fc02ad4: jalr       $v0
9fc02ad6: addiu      $a3, $zero, 0x1000
9fc02ada: .word 4602fc02
9fc02ade: ehb        
9fc02ae2: .word 0502fc02
9fc02ae6: ehb        
9fc02aea: lui        $t9, 0x9fc0
9fc02aee: lwm32      $s0, $s1, $s2, $s3, $s4, $s5, $s6, $ra, 0x50($sp)
9fc02af2: move       $a0, $zero
9fc02af4: addiu      $t9, $t9, 0x2c31
9fc02af8: jr16       $t9
9fc02afa: addiusp    0x70
9fc02afc: addiu      $v1, $a0, -0xc
9fc02b00: sltiu      $v1, $v1, 7
9fc02b04: beqzc      $v1, -0x158
9fc02b08: swp        $s2, 0x30($sp)
9fc02b0c: swp        $s2, 0x38($sp)
9fc02b10: swp        $s2, 0x40($sp)
9fc02b14: b16        -0x146
9fc02b16: sll16      $v0, $v0, 1
9fc02b18: sltiu      $v1, $v0, 5
9fc02b1c: beqz       $v1, -0x170
9fc02b20: addiu      $a1, $a2, -0xc
9fc02b24: sltiu      $a1, $a1, 7
9fc02b28: beqzc      $a1, -0x17c
9fc02b2c: lui        $a1, 0x9fc0
9fc02b30: lw         $a2, 0x1010($a1)
9fc02b34: lw         $a3, 0x1014($a1)
9fc02b38: addiu      $s6, $zero, 4
9fc02b3c: movn       $s6, $v0, $v1
9fc02b40: swp        $a2, 0x28($sp)
9fc02b44: lw         $v0, 0x1018($a1)
9fc02b48: lw         $v1, 0x101c($a1)
9fc02b4c: swp        $v0, 0x30($sp)
9fc02b50: lw         $v0, 0x1020($a1)
9fc02b54: lw         $v1, 0x1024($a1)
9fc02b58: swp        $v0, 0x38($sp)
9fc02b5c: lw         $v0, 0x1028($a1)
9fc02b60: lw         $v1, 0x102c($a1)
9fc02b64: swp        $v0, 0x40($sp)
9fc02b68: b16        -0x146
9fc02b6a: srl        $v1, $s0, 0xa
9fc02b6e: b16        -0x150
9fc02b70: addiu      $s6, $zero, 2
9fc02b74: lwp        $v0, 0x40($sp)
9fc02b78: sw         $s5, 0x18($sp)
9fc02b7a: sw         $s0, 0x1c($sp)
9fc02b7c: sw         $s4, 0x20($sp)
9fc02b7e: lwp        $a2, 0x38($sp)
9fc02b82: addu16     $a1, $s0, $a1
9fc02b84: li16       $a0, 2
9fc02b86: swp        $v0, 0x10($sp)
9fc02b8a: jalrs16    $s2
9fc02b8c: sll16      $a1, $a1, 1
9fc02b8e: addiu      $s3, $zero, 4
9fc02b92: addiu      $s2, $zero, 5
9fc02b96: b16        -0x114
9fc02b98: li16       $a0, 3
9fc02b9a: nop        
9fc02b9c: addiusp    -0x30
9fc02b9e: swm32      $s0, $s1, $s2, $s3, $s4, $s5, $ra, 0x14($sp)
9fc02ba2: .word 6c02fc00
9fc02ba6: addiu      $v0, $zero, -2
9fc02baa: and        $v0, $s3, $v0
9fc02bae: .word 4c00fc02
9fc02bb2: ehb        
9fc02bb6: .word 0602fc00
9fc02bba: sltiu      $v0, $s0, 0x10
9fc02bbe: beqz16     $v0, 0x46
9fc02bc0: lui        $s1, 7
9fc02bc4: ori        $s1, $s1, 0x8000
9fc02bc8: addu16     $s1, $s0, $s1
9fc02bca: lui        $s4, 0x9fc0
9fc02bce: sll        $s1, $s1, 0xd
9fc02bd2: addiu      $s4, $s4, 0x26fb
9fc02bd6: lui        $s2, 0xcf80
9fc02bda: addiu      $s5, $zero, 0x10
9fc02bde: movep      $a1, $a2, $s1, $s0
9fc02be0: movep      $a1, $a2, $zero, $zero
9fc02be2: jalrs16    $s4
9fc02be4: nop        
9fc02be6: addiur2    $v0, $s0, 0x10
9fc02be8: sll16      $a0, $s0, 1
9fc02bea: sll16      $v0, $v0, 1
9fc02bec: addiur2    $s0, $s0, 1
9fc02bee: sw         $a0, 0x878($s2)
9fc02bf2: addiu      $s1, $s1, 0x2000
9fc02bf6: sw         $zero, 0x87c($s2)
9fc02bfa: sw         $v0, 0x878($s2)
9fc02bfe: bne        $s0, $s5, -0x24
9fc02c02: sw         $zero, 0x87c($s2)
9fc02c06: lui        $v0, 0xcf80
9fc02c0a: lw         $v0, 0x87c($v0)
9fc02c0e: .word 4c00fc00
9fc02c12: addiu      $v1, $zero, -2
9fc02c16: and16      $v0, $v1
9fc02c18: andi       $s3, $s3, 1
9fc02c1c: or         $s3, $v0, $s3
9fc02c20: .word 6c02fc02
9fc02c24: ehb        
9fc02c28: lwm32      $s0, $s1, $s2, $s3, $s4, $s5, $ra, 0x14($sp)
9fc02c2c: jraddiusp  0x30
9fc02c2e: nop        
9fc02c30: addiusp    -0x30
9fc02c32: swm32      $s0, $s1, $s2, $s3, $s4, $s5, $s6, $ra, 0x10($sp)
9fc02c36: andi       $s2, $a0, 0xff
9fc02c3a: .word 6c02fc00
9fc02c3e: addiu      $v0, $zero, -2
9fc02c42: and        $v0, $s3, $v0
9fc02c46: .word 4c00fc02
9fc02c4a: ehb        
9fc02c4e: .word 0602fc00
9fc02c52: sltiu      $v0, $s0, 0x10
9fc02c56: beqz16     $v0, 0x4e
9fc02c58: lui        $v0, 0xcf80
9fc02c5c: lui        $s1, 7
9fc02c60: ori        $s1, $s1, 0x8000
9fc02c64: addu16     $s1, $s0, $s1
9fc02c66: lui        $s5, 0x9fc0
9fc02c6a: sll        $s1, $s1, 0xd
9fc02c6e: addiu      $s5, $s5, 0x26fb
9fc02c72: lui        $s4, 0xcf80
9fc02c76: addiu      $s6, $zero, 0x10
9fc02c7a: movep      $a1, $a2, $s1, $s0
9fc02c7c: movep      $a1, $a2, $zero, $zero
9fc02c7e: jalrs16    $s5
9fc02c80: nop        
9fc02c82: addiur2    $v0, $s0, 0x10
9fc02c84: sll16      $a0, $s0, 1
9fc02c86: sll16      $v0, $v0, 1
9fc02c88: addiur2    $s0, $s0, 1
9fc02c8a: sw         $a0, 0x878($s4)
9fc02c8e: addiu      $s1, $s1, 0x2000
9fc02c92: sw         $zero, 0x87c($s4)
9fc02c96: sw         $v0, 0x878($s4)
9fc02c9a: sw         $zero, 0x87c($s4)
9fc02c9e: bne        $s0, $s6, -0x28
9fc02ca2: lui        $v0, 0xcf80
9fc02ca6: lw         $v0, 0x87c($v0)
9fc02caa: .word 4c00fc00
9fc02cae: addiu      $v1, $zero, -2
9fc02cb2: and16      $v0, $v1
9fc02cb4: andi       $s3, $s3, 1
9fc02cb8: or         $s3, $v0, $s3
9fc02cbc: .word 6c02fc02
9fc02cc0: ehb        
9fc02cc4: lui        $v0, 0x8000
9fc02cc8: beqz       $s2, 0x10
9fc02ccc: addiu      $v1, $v0, 0x800
9fc02cd0: cache      1, ($v0)
9fc02cd4: addiur2    $v0, $v0, 0x10
9fc02cd6: bne        $v0, $v1, -0xa
9fc02cda: nop        
9fc02cdc: lwm32      $s0, $s1, $s2, $s3, $s4, $s5, $s6, $ra, 0x10($sp)
9fc02ce0: jraddiusp  0x30
9fc02ce2: nop        
9fc02ce4: li16       $v0, 1
9fc02ce6: sb         $v0, -0xefc($gp)
9fc02cea: lui        $v0, 0xcf80
9fc02cee: sw         $zero, 0xb00($v0)
9fc02cf2: jrc        $ra

# --- .text @ 0xc0000000 ---
c0000000: addiur2    $a2, $a2, -1
c0000002: and        $v0, $a2, $a0
c0000006: jr16       $ra
c0000008: sltiu      $v0, $v0, 1
c000000c: bnez16     $a0, 4
c000000e: li16       $v0, -1
c0000010: jrc        $ra
c0000012: clz        $a0, $a0
c0000016: li16       $v0, 0x1f
c0000018: jr16       $ra
c000001a: subu16     $v0, $v0, $a0
c000001c: addiusp    -0x58
c000001e: lbu        $v0, 0x6c($sp)
c0000022: swm32      $s0, $s1, $s2, $s3, $s4, $s5, $s6, $fp, $ra, 0x30($sp)
c0000026: lw         $s1, 0x68($sp)
c0000028: move       $s4, $a2
c000002a: sw         $v0, 0x20($sp)
c000002c: andi       $v0, $a2, 0xfff
c0000030: move       $s0, $a0
c0000032: move       $s2, $a1
c0000034: sw         $a3, 0x10($sp)
c0000036: beqz       $s1, 0x2f4
c000003a: sw         $v0, 0x24($sp)
c000003c: lui        $v0, 0x3f
c0000040: ori        $v0, $v0, 0xa001
c0000044: sltu       $v0, $s1, $v0
c0000048: beqz       $v0, 0x438
c000004c: lui        $a0, 0xc003
c0000050: lw         $v0, 0x24($sp)
c0000052: addiu      $s5, $v0, 0xfff
c0000056: addu       $s5, $s5, $s1
c000005a: srl        $s5, $s5, 0xc
c000005e: beqz       $s5, 0x1ba
c0000062: srl16      $s0, $s0, 6
c0000064: sll        $v0, $s2, 0x1a
c0000068: lui        $s1, 0x3fff
c000006c: or16       $v0, $s0
c000006e: ori        $s1, $s1, 0xffc0
c0000072: and16      $v0, $s1
c0000074: ori        $v0, $v0, 0x17
c0000078: sw         $v0, 0x18($sp)
c000007a: lui        $v0, 0x306f
c000007e: addiu      $v0, $v0, 0x4000
c0000082: lui        $v1, 0x1f
c0000086: sw         $v0, 0x1c($sp)
c0000088: lui        $v0, 0x33c0
c000008c: ori        $v1, $v1, 0xf000
c0000090: addiu      $v0, $v0, 0x1bd0
c0000094: sw         $v1, 0x14($sp)
c0000096: sw         $v0, 0x2c($sp)
c0000098: lui        $s0, 0xcf00
c000009c: lui        $s6, 0x1837
c00000a0: addiu      $s7, $s0, 0x6f58
c00000a4: ori        $s6, $s6, 0xa400
c00000a8: addiu      $s3, $zero, 0xa
c00000ac: addiu      $s0, $s0, 0x6f40
c00000b0: lw         $v0, 0x14($sp)
c00000b2: addiu      $s2, $zero, 0x200
c00000b6: ext        $v1, $s4, 0x15, 9
c00000ba: and        $a0, $s4, $v0
c00000be: srl        $a1, $a0, 0xc
c00000c2: subu       $v0, $s2, $a1
c00000c6: sltu       $s2, $s5, $v0
c00000ca: movn       $v0, $s5, $s2
c00000ce: move       $s2, $v0
c00000d0: lw         $v0, 0x18($sp)
c00000d2: sw16       $v0, ($s0)
c00000d4: lbu        $a2, 0x10($sp)
c00000d8: srl        $v0, $s4, 0x1e
c00000dc: addiu      $t0, $zero, 0x11
c00000e0: sll16      $a2, $a2, 2
c00000e2: or16       $v0, $a2
c00000e4: lw         $a2, 0x1c($sp)
c00000e6: addu16     $v0, $v0, $a2
c00000e8: sll16      $v0, $v0, 2
c00000ea: lw16       $a2, ($v0)
c00000ec: addiu      $v0, $zero, -0x10
c00000f0: and16      $v0, $a2
c00000f2: srl        $a3, $v0, 0x18
c00000f6: sll16      $v0, $v0, 0
c00000f8: sll        $a3, $a3, 0x1a
c00000fc: srl16      $v0, $v0, 6
c00000fe: andi16     $a2, $a2, 1
c0000100: or16       $v0, $a3
c0000102: li16       $a3, 0x13
c0000104: movz       $a3, $t0, $a2
c0000108: and16      $v0, $s1
c000010a: or16       $v0, $a3
c000010c: sw         $v0, -0x10($s7)
c0000110: beqz       $a2, 0x32e
c0000114: addu       $v0, $v1, $s6
c0000118: sll16      $v0, $v0, 3
c000011a: lw16       $v1, ($v0)
c000011c: lbu16      $a3, 4($v0)
c000011e: addiu      $t0, $zero, 4
c0000122: addiu      $v0, $zero, -0x20
c0000126: andi       $t1, $v1, 0xe
c000012a: andi16     $a2, $v1, 1
c000012c: bne        $t1, $t0, 0x1da
c0000130: and16      $v0, $v1
c0000132: andi       $v1, $v1, 0xfe0
c0000136: srl16      $v1, $v1, 3
c0000138: srl        $a1, $a0, 0x10
c000013c: addu16     $a1, $v1, $a1
c000013e: lui        $t8, 1
c0000142: ori        $v1, $zero, 0xffff
c0000146: move       $t1, $zero
c0000148: sll        $a0, $a3, 0x1a
c000014c: srl16      $v0, $v0, 6
c000014e: or16       $v0, $a0
c0000150: li16       $a3, 0x13
c0000152: li16       $a0, 0x11
c0000154: movn       $a0, $a3, $a2
c0000158: and16      $v0, $s1
c000015a: or16       $v0, $a0
c000015c: sw         $v0, ($s7)
c0000160: beqz       $a2, 0x2e2
c0000164: lw         $v0, 0x20($sp)
c0000166: and        $v1, $s4, $v1
c000016a: andi       $v1, $v1, 0xf000
c000016e: move       $a0, $zero
c0000170: bne        $v0, $zero, 0xda
c0000174: addiu      $t0, $s6, 0x800
c0000178: addiu      $v0, $zero, 0x1000
c000017c: beq        $t8, $v0, 0x23e
c0000180: addiu      $t5, $zero, -0x1000
c0000184: sll        $a3, $s3, 2
c0000188: addu       $s3, $s3, $s2
c000018c: sll        $t3, $s3, 2
c0000190: addiu      $t4, $zero, 2
c0000194: addu       $v0, $a1, $t0
c0000198: sll16      $v0, $v0, 3
c000019a: lwp        $t6, ($v0)
c000019e: addiu      $a2, $v1, 0x1000
c00001a2: sltu       $t2, $a2, $v1
c00001a6: addu       $v1, $t6, $v1
c00001aa: sltu       $v0, $v1, $t6
c00001ae: addu       $t7, $t7, $a0
c00001b2: addu       $t7, $v0, $t7
c00001b6: and        $v1, $v1, $t5
c00001ba: andi       $v0, $t6, 1
c00001be: sll        $t7, $t7, 0x1a
c00001c2: srl16      $v1, $v1, 6
c00001c4: move       $t6, $t4
c00001c6: movz       $t6, $zero, $v0
c00001ca: or         $v1, $t7, $v1
c00001ce: ori        $v0, $t6, 0x11
c00001d2: and16      $v1, $s1
c00001d4: or16       $v0, $v1
c00001d6: addu       $t6, $a3, $s0
c00001da: addu       $t2, $t2, $a0
c00001de: sw         $v0, ($t6)
c00001e2: beq        $t1, $t2, 0x5c
c00001e6: addiur2    $v0, $a1, 1
c00001e8: move       $v1, $zero
c00001ea: move       $a0, $zero
c00001ec: beq        $t1, $t2, 0x3e
c00001f0: addiur2    $a3, $a3, 4
c00001f2: bne        $a3, $t3, -0x62
c00001f6: move       $a1, $v0
c00001f8: sll        $v0, $s2, 0xc
c00001fc: addu       $v0, $s4, $v0
c0000200: sltu       $v1, $v0, $s4
c0000204: move       $s4, $v0
c0000206: lw         $v0, 0x10($sp)
c0000208: subu       $s5, $s5, $s2
c000020c: addiu      $s7, $s7, 8
c0000210: addiu      $s6, $s6, 0x400
c0000214: addu16     $v0, $v1, $v0
c0000216: bne        $s5, $zero, -0x16a
c000021a: sw         $v0, 0x10($sp)
c000021c: lw         $v1, 0x24($sp)
c000021e: lui        $v0, 0xc1bd
c0000222: ori        $v0, $v0, 0xa000
c0000226: lwm32      $s0, $s1, $s2, $s3, $s4, $s5, $s6, $fp, $ra, 0x30($sp)
c000022a: addu16     $v0, $v1, $v0
c000022c: jraddiusp  0x58
c000022e: sltu       $a2, $a2, $t8
c0000232: beqzc      $a2, -0x44
c0000236: bne        $a3, $t3, -0xa6
c000023a: nop        
c000023c: b16        -0x42
c000023e: sll        $v0, $s2, 0xc
c0000242: sltu       $v1, $a2, $t8
c0000246: beqz16     $v1, -0x60
c0000248: move       $v1, $a2
c000024a: b16        -0x60
c000024c: move       $a0, $t1
c000024e: addiu      $v0, $zero, 0x1000
c0000252: beq        $t8, $v0, 0xe2
c0000256: sll        $t2, $s3, 2
c000025a: sw         $s2, 0x28($sp)
c000025c: move       $t4, $s2
c000025e: addiu      $fp, $zero, -0x1000
c0000262: addiu      $t9, $zero, 2
c0000266: addu       $a2, $a1, $t0
c000026a: sll16      $a2, $a2, 3
c000026c: lw16       $v0, ($a2)
c000026e: addiu      $a3, $v1, 0x1000
c0000272: sltu       $t5, $a3, $v1
c0000276: move       $s2, $t9
c0000278: addu16     $v1, $v0, $v1
c000027a: sltu       $t6, $v1, $v0
c000027e: andi       $t7, $v0, 2
c0000282: and        $v1, $v1, $fp
c0000286: andi16     $v0, $v0, 1
c0000288: addu       $t3, $t2, $s0
c000028c: srl16      $v1, $v1, 6
c000028e: lw16       $a2, 4($a2)
c0000290: bne        $t7, $zero, 0x82
c0000294: movz       $s2, $zero, $v0
c0000298: addu16     $a2, $a2, $a0
c000029a: addu       $t6, $t6, $a2
c000029e: sll        $t6, $t6, 0x1a
c00002a2: or         $v1, $t6, $v1
c00002a6: and16      $v1, $s1
c00002a8: ori        $v1, $v1, 0x15
c00002ac: or         $v0, $v1, $s2
c00002b0: addu       $a0, $t5, $a0
c00002b4: sw         $v0, ($t3)
c00002b8: move       $v1, $a3
c00002ba: sltu       $v0, $a3, $t8
c00002be: addius5    $t4, -1
c00002c0: bne        $t1, $a0, 0x36
c00002c4: addius5    $s3, 1
c00002c6: beqzc      $v0, 0x30
c00002ca: bne        $t4, $zero, -0x68
c00002ce: addius5    $t2, 4
c00002d0: lw         $s2, 0x28($sp)
c00002d2: addiu      $s7, $s7, 8
c00002d6: addiu      $s6, $s6, 0x400
c00002da: sll        $v0, $s2, 0xc
c00002de: addu       $v0, $s4, $v0
c00002e2: sltu       $v1, $v0, $s4
c00002e6: move       $s4, $v0
c00002e8: lw         $v0, 0x10($sp)
c00002ea: subu       $s5, $s5, $s2
c00002ee: addu16     $v0, $v1, $v0
c00002f0: bne        $s5, $zero, -0x244
c00002f4: sw         $v0, 0x10($sp)
c00002f6: b16        -0xda
c00002f8: lw         $v1, 0x24($sp)
c00002fa: addiur2    $a1, $a1, 1
c00002fc: move       $v1, $zero
c00002fe: move       $a0, $zero
c0000300: bne        $t4, $zero, -0x9e
c0000304: addius5    $t2, 4
c0000306: b16        -0x36
c0000308: lw         $s2, 0x28($sp)
c000030a: addiu      $v1, $zero, 0xfff
c000030e: addiu      $t8, $zero, 0x1000
c0000312: b16        -0x1cc
c0000314: move       $t1, $zero
c0000316: lui        $v0, 0xcf00
c000031a: sll        $s3, $s3, 2
c000031e: addu       $s3, $v0, $s3
c0000322: sw         $zero, 0x6f40($s3)
c0000326: move       $v0, $zero
c0000328: lwm32      $s0, $s1, $s2, $s3, $s4, $s5, $s6, $fp, $ra, 0x30($sp)
c000032c: jraddiusp  0x58
c000032e: lui        $s1, 0x3f
c0000332: b16        -0x2e4
c0000334: ori        $s1, $s1, 0xa000
c0000338: addu       $a1, $t0, $a1
c000033c: sll16      $a1, $a1, 3
c000033e: sll        $a3, $s3, 2
c0000342: move       $a2, $s2
c0000344: addiu      $t2, $zero, -0x1000
c0000348: addiu      $t1, $zero, 2
c000034c: lw16       $a0, ($a1)
c000034e: lw         $t4, 4($a1)
c0000352: addu       $t3, $a3, $s0
c0000356: addiur2    $a2, $a2, -1
c0000358: addu16     $v0, $a0, $v1
c000035a: sltu       $t0, $v0, $a0
c000035e: addu       $t0, $t0, $t4
c0000362: and        $v0, $v0, $t2
c0000366: sll        $t0, $t0, 0x1a
c000036a: srl16      $v0, $v0, 6
c000036c: or         $v0, $t0, $v0
c0000370: and16      $v0, $s1
c0000372: andi       $t0, $a0, 2
c0000376: move       $t4, $t1
c0000378: andi16     $a0, $a0, 1
c000037a: ori        $v0, $v0, 0x15
c000037e: movz       $t4, $zero, $a0
c0000382: bne        $t0, $zero, -0x70
c0000386: or         $v0, $t4, $v0
c000038a: sw         $v0, ($t3)
c000038e: addius5    $s3, 1
c0000390: addiur2    $a1, $a1, 8
c0000392: bnez16     $a2, -0x48
c0000394: addiur2    $a3, $a3, 4
c0000396: sll        $v0, $s2, 0xc
c000039a: addu       $v0, $s4, $v0
c000039e: sltu       $v1, $v0, $s4
c00003a2: move       $s4, $v0
c00003a4: lw         $v0, 0x10($sp)
c00003a6: subu       $s5, $s5, $s2
c00003aa: addiu      $s7, $s7, 8
c00003ae: addiu      $s6, $s6, 0x400
c00003b2: addu16     $v0, $v1, $v0
c00003b4: bne        $s5, $zero, -0x308
c00003b8: sw         $v0, 0x10($sp)
c00003ba: b16        -0x19e
c00003bc: lw         $v1, 0x24($sp)
c00003be: addu       $t1, $s2, $t0
c00003c2: addu       $a2, $t0, $a1
c00003c6: addu       $a1, $t1, $a1
c00003ca: sll16      $a2, $a2, 3
c00003cc: sll        $a3, $s3, 2
c00003d0: sll        $t1, $a1, 3
c00003d4: addiu      $t3, $zero, -0x1000
c00003d8: addiu      $t2, $zero, 2
c00003dc: lw16       $a0, ($a2)
c00003de: lw         $t4, 4($a2)
c00003e2: addu16     $a1, $a3, $s0
c00003e4: addiur2    $a2, $a2, 8
c00003e6: addu16     $v0, $a0, $v1
c00003e8: sltu       $t0, $v0, $a0
c00003ec: addu       $t0, $t0, $t4
c00003f0: and        $v0, $v0, $t3
c00003f4: sll        $t0, $t0, 0x1a
c00003f8: srl16      $v0, $v0, 6
c00003fa: andi16     $a0, $a0, 1
c00003fc: or         $v0, $t0, $v0
c0000400: move       $t0, $t2
c0000402: movz       $t0, $zero, $a0
c0000406: ori        $a0, $t0, 0x11
c000040a: and16      $v0, $s1
c000040c: or16       $v0, $a0
c000040e: sw16       $v0, ($a1)
c0000410: bne        $a2, $t1, -0x38
c0000414: addiur2    $a3, $a3, 4
c0000416: sll        $v0, $s2, 0xc
c000041a: addu       $v0, $s4, $v0
c000041e: sltu       $v1, $v0, $s4
c0000422: move       $s4, $v0
c0000424: lw         $v0, 0x10($sp)
c0000426: subu       $s5, $s5, $s2
c000042a: addu       $s3, $s3, $s2
c000042e: addiu      $s7, $s7, 8
c0000432: addu16     $v0, $v1, $v0
c0000434: sw         $v0, 0x10($sp)
c0000436: bne        $s5, $zero, -0x38a
c000043a: addiu      $s6, $s6, 0x400
c000043e: b16        -0x222
c0000440: lw         $v1, 0x24($sp)
c0000442: sw         $zero, ($s7)
c0000446: lw         $v0, 0x2c($sp)
c0000448: move       $a1, $zero
c000044a: sll        $a2, $s2, 2
c000044e: subu       $s5, $s5, $s2
c0000452: addu       $a0, $s3, $v0
c0000456: jals       0x15db4
c000045a: sll16      $a0, $a0, 2
c000045c: sll        $v0, $s2, 0xc
c0000460: addu       $v0, $s4, $v0
c0000464: sltu       $v1, $v0, $s4
c0000468: move       $s4, $v0
c000046a: lw         $v0, 0x10($sp)
c000046c: addu       $s3, $s3, $s2
c0000470: addiu      $s7, $s7, 8
c0000474: addiu      $s6, $s6, 0x400
c0000478: addu16     $v0, $v1, $v0
c000047a: bne        $s5, $zero, -0x3ce
c000047e: sw         $v0, 0x10($sp)
c0000480: b16        -0x264
c0000482: lw         $v1, 0x24($sp)
c0000484: lui        $a2, 0xc003
c0000488: addiu      $a0, $a0, 0x3bb0
c000048c: addiu      $a1, $zero, 0xde
c0000490: jal        0x7d74
c0000494: addiu      $a2, $a2, 0x3bd4
c0000498: b          -0x44a
c000049c: lw         $v0, 0x24($sp)
c000049e: nop        
c00004a0: lui        $v0, 0xbfc0
c00004a4: lw         $a1, 0x1820($v0)
c00004a8: addiusp    -0x18
c00004aa: li16       $v1, 1
c00004ac: addiu      $v0, $v0, 0x1810
c00004b0: swm16      $s0, $ra, 0x10($sp)
c00004b2: beq        $a1, $v1, 0x22
c00004b6: move       $s0, $a0
c00004b8: addiu      $a2, $s0, 0xfff
c00004bc: srl        $a2, $a2, 0xc
c00004c0: addiu      $a2, $a2, 0xa
c00004c4: lui        $a0, 0xcf00
c00004c8: lwm16      $s0, $ra, 0x10($sp)
c00004ca: addiu      $a0, $a0, 0x6f40
c00004ce: move       $a1, $zero
c00004d0: sll16      $a2, $a2, 2
c00004d2: j          0x15db4
c00004d6: addiusp    0x18
c00004d8: lw         $v1, -0x1540($gp)
c00004dc: andi       $v1, $v1, 0x400
c00004e0: beqz16     $v1, -0x2a
c00004e2: lui        $a0, 0x7001
c00004e6: lw16       $a1, 4($v0)
c00004e8: jal        0x1e90
c00004ec: ori        $a0, $a0, 0xb061
c00004f0: b16        -0x36
c00004f2: addiu      $a2, $s0, 0xfff
c00004f6: nop        
c00004f8: addiusp    -0x20
c00004fa: swm16      $s0, $s1, $s2, $ra, 0x10($sp)
c00004fc: lui        $s1, 0x9fc0
c0000500: move       $s0, $a0
c0000502: move       $s2, $a1
c0000504: addiu      $s1, $s1, 0x2b9d
c0000508: jalrs16    $s1
c000050a: move       $a0, $zero
c000050c: sll        $s2, $s2, 0x1a
c0000510: srl16      $a0, $s0, 6
c0000512: lui        $v0, 0x3fff
c0000516: or         $a0, $s2, $a0
c000051a: ori        $v0, $v0, 0xffc0
c000051e: and16      $a0, $v0
c0000520: lui        $s0, 0xcf00
c0000524: ori        $a0, $a0, 0x17
c0000528: sw         $a0, 0x6f40($s0)
c000052c: lui        $a1, 0xc1bd
c0000530: addiu      $a0, $a1, 0xfe0
c0000534: li16       $a2, 0x20
c0000536: jal        0x15d74
c000053a: addiu      $a1, $a1, 0x20
c000053e: sw         $zero, 0x6f40($s0)
c0000542: move       $t9, $s1
c0000544: move       $a0, $zero
c0000546: lwm16      $s0, $s1, $s2, $ra, 0x10($sp)
c0000548: jr16       $t9
c000054a: addiusp    0x20
c000054c: lw         $v0, -0x1540($gp)
c0000550: addiusp    -0x28
c0000552: andi16     $v0, $v0, 1
c0000554: beqz16     $v0, 0xa
c0000556: sw         $ra, 0x24($sp)
c0000558: break16    0
c000055a: break16    0
c000055c: b16        -6
c000055e: nop        
c0000560: move       $a3, $a0
c0000562: lui        $a0, 0xc003
c0000566: move       $v0, $a2
c0000568: move       $v1, $a1
c000056a: addiu      $a0, $a0, 0x3c04
c000056e: addiur1sp  $a1, 0x10
c0000570: li16       $a2, 0xc
c0000572: sw         $a3, 0x10($sp)
c0000574: sw         $v1, 0x14($sp)
c0000576: jal        0x2a78
c000057a: sw         $v0, 0x18($sp)
c000057e: b16        -0x28
c0000580: nop        
c0000582: nop        
c0000584: addiusp    -0x140
c0000586: addiu      $v0, $gp, -0x19cc
c000058a: addiur1sp  $v1, 0xbc
c000058c: swm32      $s0, $s1, $s2, $s3, $s4, $s5, $ra, 0x124($sp)
c0000590: move       $s1, $a0
c0000592: addiu      $a0, $gp, -0x196c
c0000596: lw         $t0, ($v0)
c000059a: lw16       $a3, 4($v0)
c000059c: lw16       $a2, 8($v0)
c000059e: lw16       $a1, 0xc($v0)
c00005a0: addiur2    $v0, $v0, 0x10
c00005a2: sw         $t0, ($v1)
c00005a6: sw16       $a3, 4($v1)
c00005a8: sw16       $a2, 8($v1)
c00005aa: sw16       $a1, 0xc($v1)
c00005ac: bne        $v0, $a0, -0x1a
c00005b0: addiur2    $v1, $v1, 0x10
c00005b2: lw16       $a1, ($v0)
c00005b4: addiur1sp  $a0, 0x10
c00005b6: addiu      $v0, $gp, -0x1968
c00005ba: sw16       $a1, ($v1)
c00005bc: addiu      $v1, $gp, -0x18c8
c00005c0: lw         $t0, ($v0)
c00005c4: lw16       $a3, 4($v0)
c00005c6: lw16       $a2, 8($v0)
c00005c8: lw16       $a1, 0xc($v0)
c00005ca: addiur2    $v0, $v0, 0x10
c00005cc: sw         $t0, ($a0)
c00005d0: sw16       $a3, 4($a0)
c00005d2: sw16       $a2, 8($a0)
c00005d4: sw16       $a1, 0xc($a0)
c00005d6: bne        $v0, $v1, -0x1a
c00005da: addiur2    $a0, $a0, 0x10
c00005dc: lw16       $a2, ($v0)
c00005de: lw16       $a1, 4($v0)
c00005e0: lw16       $v0, 8($v0)
c00005e2: lw16       $v1, ($s1)
c00005e4: sw16       $a2, ($a0)
c00005e6: sw16       $a1, 4($a0)
c00005e8: sw16       $v0, 8($a0)
c00005ea: li16       $v0, 0x19
c00005ec: beq        $v1, $v0, 0x20
c00005f0: lui        $s4, 0xc003
c00005f4: lui        $a0, 0xc003
c00005f8: lui        $a2, 0xc003
c00005fc: addiu      $a0, $a0, 0x3c24
c0000600: addiu      $a1, $zero, 0x2c6
c0000604: jal        0x7d74
c0000608: addiu      $a2, $a2, 0x3c3c
c000060c: lui        $s4, 0xc003
c0000610: lui        $s3, 0xc003
c0000614: move       $s0, $zero
c0000616: move       $s2, $zero
c0000618: addiu      $s4, $s4, 0x3c24
c000061c: addiu      $s3, $s3, 0x3c60
c0000620: lui        $s5, 0x7003
c0000624: addiur1sp  $v0, 0xbc
c0000626: addu16     $v1, $v0, $s0
c0000628: addu16     $v0, $s1, $s0
c000062a: lw16       $a2, ($v1)
c000062c: lw16       $a3, 4($v0)
c000062e: beq        $a2, $a3, 0x1a
c0000632: addiur2    $s0, $s0, 4
c0000634: lw         $v0, -0x1540($gp)
c0000638: andi16     $v0, $v0, 2
c000063a: bne        $v0, $zero, 0x86
c000063e: move       $a1, $s2
c0000640: move       $a0, $s4
c0000642: addiu      $a1, $zero, 0x2d2
c0000646: jals       0x7d74
c000064a: move       $a2, $s3
c000064c: li16       $v0, 0x64
c000064e: bne        $s0, $v0, -0x2e
c0000652: addius5    $s2, 1
c0000654: lw         $v0, 0x68($s1)
c0000658: bnez16     $v0, 0x76
c000065a: lui        $a0, 0xc003
c000065e: li16       $v0, 0x2b
c0000660: sw         $v0, 0x68($s1)
c0000664: addiur1sp  $v1, 0x10
c0000666: addiu      $v0, $s1, 0x6c
c000066a: addiu      $t0, $sp, 0xb0
c000066e: lw16       $a3, ($v1)
c0000670: lw16       $a2, 4($v1)
c0000672: lw16       $a1, 8($v1)
c0000674: lw16       $a0, 0xc($v1)
c0000676: swl        $a3, 3($v0)
c000067a: addiur2    $v1, $v1, 0x10
c000067c: swr        $a3, ($v0)
c0000680: swl        $a2, 7($v0)
c0000684: swr        $a2, 4($v0)
c0000688: swl        $a1, 0xb($v0)
c000068c: swr        $a1, 8($v0)
c0000690: swl        $a0, 0xf($v0)
c0000694: swr        $a0, 0xc($v0)
c0000698: bne        $v1, $t0, -0x2e
c000069c: addiur2    $v0, $v0, 0x10
c000069e: lw16       $a1, ($v1)
c00006a0: lw16       $a0, 4($v1)
c00006a2: lw16       $v1, 8($v1)
c00006a4: swl        $a1, 3($v0)
c00006a8: swr        $a1, ($v0)
c00006ac: swl        $a0, 7($v0)
c00006b0: swr        $a0, 4($v0)
c00006b4: swl        $v1, 0xb($v0)
c00006b8: swr        $v1, 8($v0)
c00006bc: lwm32      $s0, $s1, $s2, $s3, $s4, $s5, $ra, 0x124($sp)
c00006c0: jr16       $ra
c00006c2: addiusp    0x140
c00006c4: jal        0x22b0
c00006c8: addiu      $a0, $s5, 0x101e
c00006cc: b16        -0x8c
c00006ce: move       $a0, $s4
c00006d0: lui        $a2, 0xc003
c00006d4: addiu      $a0, $a0, 0x3c24
c00006d8: addiu      $a1, $zero, 0x2eb
c00006dc: jal        0x7d74
c00006e0: addiu      $a2, $a2, 0x3c68
c00006e4: b16        -0x86
c00006e6: li16       $v0, 0x2b
c00006e8: addiusp    -0x28
c00006ea: sll16      $v0, $a0, 2
c00006ec: sll16      $v1, $a0, 5
c00006ee: addu16     $v0, $v0, $v1
c00006f0: swm16      $s0, $s1, $s2, $ra, 0x18($sp)
c00006f2: addiu      $s0, $gp, -0x1544
c00006f6: addu16     $v0, $s0, $v0
c00006f8: lui        $t9, 0xbfc0
c00006fc: addiu      $t3, $zero, 1
c0000700: sw         $zero, 0x500($v0)
c0000704: sw         $t3, 0x1800($t9)
c0000708: ehb        
c000070c: sync       0
c0000710: sll16      $v0, $a0, 0
c0000712: addu16     $v1, $v1, $v0
c0000714: addu16     $v0, $s0, $v1
c0000716: lw         $t9, 0x1800($t9)
c000071a: addiu      $s2, $v0, 0x48
c000071e: addiu      $s1, $v0, 0x5c
c0000722: addiu      $t1, $v0, 0xa8
c0000726: addiu      $t2, $v0, 0xbc
c000072a: addiu      $t0, $v0, 0xc8
c000072e: addiu      $a3, $v0, 0xdc
c0000732: addiu      $a2, $v0, 0xe8
c0000736: addiu      $a1, $v0, 0xfc
c000073a: addiu      $t8, $v0, 0x3c
c000073e: addiu      $t7, $v0, 0x68
c0000742: addiu      $t6, $v0, 0x7c
c0000746: addiu      $t5, $v0, 0x88
c000074a: addiu      $t4, $v0, 0x9c
c000074e: lui        $t9, 0xcf80
c0000752: lw         $t9, 0x20($t9)
c0000756: sw         $s2, 0x48($v0)
c000075a: sw         $s2, 0x4c($v0)
c000075e: sw         $s1, 0x5c($v0)
c0000762: sw         $s1, 0x60($v0)
c0000766: sw         $t1, 0xa8($v0)
c000076a: sw         $t1, 0xac($v0)
c000076e: sw         $t2, 0xbc($v0)
c0000772: sw         $t2, 0xc0($v0)
c0000776: sw         $t0, 0xc8($v0)
c000077a: sw         $t0, 0xcc($v0)
c000077e: sw         $a3, 0xdc($v0)
c0000782: sw         $a3, 0xe0($v0)
c0000786: sw         $a2, 0xe8($v0)
c000078a: sw         $a2, 0xec($v0)
c000078e: sw         $a1, 0xfc($v0)
c0000792: sw         $t8, 0x3c($v0)
c0000796: sw         $t8, 0x40($v0)
c000079a: sb         $zero, 0x44($v0)
c000079e: sw         $t7, 0x68($v0)
c00007a2: sw         $t7, 0x6c($v0)
c00007a6: sb         $zero, 0x64($v0)
c00007aa: sw         $t6, 0x7c($v0)
c00007ae: sw         $t6, 0x80($v0)
c00007b2: sw         $t5, 0x88($v0)
c00007b6: sw         $t5, 0x8c($v0)
c00007ba: sb         $zero, 0x84($v0)
c00007be: sw         $t4, 0x9c($v0)
c00007c2: sw         $t4, 0xa0($v0)
c00007c6: sb         $zero, 0xa4($v0)
c00007ca: sb         $zero, 0xc4($v0)
c00007ce: sb         $zero, 0xe4($v0)
c00007d2: sw         $a1, 0x100($v0)
c00007d6: lw         $a2, -0x1518($gp)
c00007da: addiu      $s1, $a0, 0xa
c00007de: sll16      $a1, $s1, 2
c00007e0: addiu      $v1, $v0, 0x148
c00007e4: addu16     $a2, $a2, $a1
c00007e6: addiu      $t2, $v0, 0x108
c00007ea: addiu      $t1, $v0, 0x11c
c00007ee: addiu      $t0, $v0, 0x128
c00007f2: addiu      $a3, $v0, 0x13c
c00007f6: sw         $v1, 0x148($v0)
c00007fa: sw         $v1, 0x14c($v0)
c00007fe: sw         $t2, 0x108($v0)
c0000802: sw         $t2, 0x10c($v0)
c0000806: sb         $zero, 0x104($v0)
c000080a: sw         $t1, 0x11c($v0)
c000080e: sw         $t1, 0x120($v0)
c0000812: sw         $t0, 0x128($v0)
c0000816: sw         $t0, 0x12c($v0)
c000081a: sb         $zero, 0x124($v0)
c000081e: sw         $a3, 0x13c($v0)
c0000822: sw         $a3, 0x140($v0)
c0000826: sb         $zero, 0x144($v0)
c000082a: addiu      $s2, $a0, 0x1a0
c000082e: sb16       $zero, 4($a2)
c0000830: sb16       $zero, 5($a2)
c0000832: sb16       $zero, 6($a2)
c0000834: sb16       $zero, 7($a2)
c0000836: sll        $v0, $s2, 2
c000083a: addu16     $v0, $s0, $v0
c000083c: lw16       $a2, 0x24($v0)
c000083e: ins        $a2, $t3, 3, 1
c0000842: sw16       $a2, 0x24($v0)
c0000844: lw         $v1, -0x1518($gp)
c0000848: lw         $v0, -0x1540($gp)
c000084c: addu16     $a1, $v1, $a1
c000084e: andi16     $v0, $v0, 2
c0000850: bnez16     $v0, 0x36
c0000852: sw16       $a2, 4($a1)
c0000854: sll        $v0, $s2, 2
c0000858: addu16     $v0, $s0, $v0
c000085a: lw16       $a0, 0x24($v0)
c000085c: sll16      $s1, $s1, 2
c000085e: addu16     $v1, $v1, $s1
c0000860: lui        $a1, 0xbfc0
c0000864: ins        $a0, $zero, 0, 3
c0000868: sw16       $a0, 0x24($v0)
c000086a: li16       $v0, 1
c000086c: sw16       $a0, 4($v1)
c000086e: sw         $v0, 0x1800($a1)
c0000872: ehb        
c0000876: sync       0
c000087a: lw         $v0, 0x1800($a1)
c000087e: lui        $v0, 0xcf80
c0000882: lw16       $v0, 0x20($v0)
c0000884: lwm16      $s0, $s1, $s2, $ra, 0x18($sp)
c0000886: jraddiusp  0x28
c0000888: sw         $t3, 0x10($sp)
c000088a: move       $a1, $a0
c000088c: lui        $a0, 0x7004
c0000890: addiu      $a0, $a0, 0x10a6
c0000894: li16       $a2, 2
c0000896: jals       0x24d8
c000089a: move       $a3, $zero
c000089c: sll        $v0, $s2, 2
c00008a0: addu16     $v0, $s0, $v0
c00008a2: lw16       $a0, 0x24($v0)
c00008a4: lw         $v1, -0x1518($gp)
c00008a8: sll16      $s1, $s1, 2
c00008aa: lui        $a1, 0xbfc0
c00008ae: ins        $a0, $zero, 0, 3
c00008b2: addu16     $v1, $v1, $s1
c00008b4: sw16       $a0, 0x24($v0)
c00008b6: li16       $v0, 1
c00008b8: sw16       $a0, 4($v1)
c00008ba: sw         $v0, 0x1800($a1)
c00008be: ehb        
c00008c2: sync       0
c00008c6: lw         $v0, 0x1800($a1)
c00008ca: lui        $v0, 0xcf80
c00008ce: lw16       $v0, 0x20($v0)
c00008d0: lwm16      $s0, $s1, $s2, $ra, 0x18($sp)
c00008d2: jraddiusp  0x28
c00008d4: addiusp    -0xb8
c00008d6: swm32      $s0, $s1, $s2, $s3, $s4, $s5, $s6, $fp, $ra, 0x90($sp)
c00008da: move       $s0, $a0
c00008dc: lw         $a0, 0x13c($a0)
c00008e0: lui        $v1, 0xc1ff
c00008e4: ori        $v1, $v1, 0xfffc
c00008e8: addiu      $v0, $gp, -0x18bc
c00008ec: and16      $v1, $a0
c00008ee: movz       $v1, $zero, $a0
c00008f2: move       $a0, $v1
c00008f4: sw         $v1, -0x103c($gp)
c00008f8: addiu      $a1, $gp, -0x189c
c00008fc: addiur1sp  $v1, 0x60
c00008fe: lw         $t1, ($v0)
c0000902: lw         $t0, 4($v0)
c0000906: lw16       $a3, 8($v0)
c0000908: lw16       $a2, 0xc($v0)
c000090a: addiur2    $v0, $v0, 0x10
c000090c: sw         $t1, ($v1)
c0000910: sw         $t0, 4($v1)
c0000914: sw16       $a3, 8($v1)
c0000916: sw16       $a2, 0xc($v1)
c0000918: bne        $v0, $a1, -0x1e
c000091c: addiur2    $v1, $v1, 0x10
c000091e: lw         $t0, ($v0)
c0000922: lui        $v0, 0xc003
c0000926: lw         $a3, 0x32e8($v0)
c000092a: lui        $v0, 0xc003
c000092e: lw         $a2, 0x32b0($v0)
c0000932: lui        $v0, 0xc003
c0000936: lw         $a1, 0x3240($v0)
c000093a: lui        $v0, 0xc003
c000093e: lw         $v0, 0x3170($v0)
c0000942: sw         $t0, ($v1)
c0000946: sw         $a3, 0x40($sp)
c0000948: sw         $a2, 0x44($sp)
c000094a: sw         $zero, 0x50($sp)
c000094c: sw         $zero, 0x54($sp)
c000094e: sw         $zero, 0x58($sp)
c0000950: sw         $zero, 0x5c($sp)
c0000952: sw         $a1, 0x48($sp)
c0000954: sw         $v0, 0x4c($sp)
c0000956: addiur1sp  $v1, 0x18
c0000958: addiu      $v0, $gp, -0x1898
c000095c: addiu      $a1, $gp, -0x1878
c0000960: lw         $t1, ($v0)
c0000964: lw         $t0, 4($v0)
c0000968: lw16       $a3, 8($v0)
c000096a: lw16       $a2, 0xc($v0)
c000096c: addiur2    $v0, $v0, 0x10
c000096e: sw         $t1, ($v1)
c0000972: sw         $t0, 4($v1)
c0000976: sw16       $a3, 8($v1)
c0000978: sw16       $a2, 0xc($v1)
c000097a: bne        $v0, $a1, -0x1e
c000097e: addiur2    $v1, $v1, 0x10
c0000980: lw16       $v0, ($v0)
c0000982: lw         $a1, 0x140($s0)
c0000986: sw16       $v0, ($v1)
c0000988: lui        $v0, 0xc1ff
c000098c: ori        $v0, $v0, 0xfffc
c0000990: beqz       $a1, 0x714
c0000994: and16      $v0, $a1
c0000996: move       $a1, $v0
c0000998: lw         $s2, 0x144($s0)
c000099c: lui        $s1, 0xc1ff
c00009a0: ori        $s1, $s1, 0xfffc
c00009a4: sw         $v0, -0x151c($gp)
c00009a8: beqz       $s2, 0x6f6
c00009ac: and        $s1, $s2, $s1
c00009b0: move       $s2, $s1
c00009b2: lw         $v1, 0x40($a0)
c00009b6: lui        $v0, 0xc1ff
c00009ba: ori        $v0, $v0, 0xfffc
c00009be: sw         $s1, -0x1518($gp)
c00009c2: and16      $v0, $v1
c00009c4: movz       $v0, $zero, $v1
c00009c8: beqz       $a1, 0x458
c00009cc: sw         $v0, -0x1510($gp)
c00009d0: beqz       $s2, 0x470
c00009d4: lui        $a0, 0xc003
c00009d8: lw         $v0, -0x151c($gp)
c00009dc: lw         $t3, 0xc($s1)
c00009e0: lw         $a2, 0x150($s0)
c00009e4: lw         $t2, 0x10($s1)
c00009e8: lw16       $a3, ($v0)
c00009ea: lwp        $v0, 0x58($s0)
c00009ee: lw         $t1, 0x18($s1)
c00009f2: lwp        $a0, 0x50($s0)
c00009f6: sw         $v0, -0x1354($gp)
c00009fa: lw         $v0, 0x64($sp)
c00009fc: lui        $s2, 0xc1ff
c0000a00: ori        $s2, $s2, 0xfffc
c0000a04: and        $t4, $a2, $s2
c0000a08: sw         $v0, -0x1380($gp)
c0000a0c: lw         $v0, 0x1c($sp)
c0000a0e: addiu      $t0, $zero, 0x7d
c0000a12: movz       $t4, $zero, $a2
c0000a16: addiu      $s3, $zero, 1
c0000a1a: sw         $v0, -0x1378($gp)
c0000a1e: lw         $v0, 0x40($sp)
c0000a20: addiu      $s4, $zero, 2
c0000a24: sw         $t1, -0x152c($gp)
c0000a28: addiu      $t1, $zero, -1
c0000a2c: sw         $t3, -0x1534($gp)
c0000a30: sw         $t4, -0xeec($gp)
c0000a34: sw         $t0, -0x1384($gp)
c0000a38: sw         $t2, -0x1530($gp)
c0000a3c: sw         $t1, -0x1524($gp)
c0000a40: sw         $a3, -0x1540($gp)
c0000a44: sw         $a0, -0x13a4($gp)
c0000a48: sw         $a1, -0x13a0($gp)
c0000a4c: sw         $v1, -0x1350($gp)
c0000a50: sw         $v0, -0x137c($gp)
c0000a54: sw         $s3, -0x139c($gp)
c0000a58: sw         $s4, -0x134c($gp)
c0000a5c: sw         $zero, -0x13e8($gp)
c0000a60: sw         $zero, -0x13ec($gp)
c0000a64: sw         $zero, -0x13b0($gp)
c0000a68: sw         $zero, -0x1398($gp)
c0000a6c: sw         $zero, -0x1360($gp)
c0000a70: lwp        $a2, 0x60($s0)
c0000a74: lwp        $a0, 0x68($s0)
c0000a78: lwp        $v0, 0x70($s0)
c0000a7c: sw         $a2, -0x1304($gp)
c0000a80: sw         $a0, -0x12b4($gp)
c0000a84: lw         $a2, 0x68($sp)
c0000a86: lw         $a0, 0x6c($sp)
c0000a88: sw         $v0, -0x1264($gp)
c0000a8c: lw         $v0, 0x70($sp)
c0000a8e: sw         $a2, -0x1330($gp)
c0000a92: sw         $a0, -0x12e0($gp)
c0000a96: lw         $a2, 0x20($sp)
c0000a98: lw         $a0, 0x24($sp)
c0000a9a: addiu      $s5, $zero, 4
c0000a9e: addiu      $s6, $zero, 3
c0000aa2: sw         $a2, -0x1328($gp)
c0000aa6: sw         $a0, -0x12d8($gp)
c0000aaa: lw         $a2, 0x44($sp)
c0000aac: lw         $a0, 0x48($sp)
c0000aae: sw         $t0, -0x1334($gp)
c0000ab2: sw         $t0, -0x12e4($gp)
c0000ab6: sw         $a3, -0x1300($gp)
c0000aba: sw         $a2, -0x132c($gp)
c0000abe: sw         $a1, -0x12b0($gp)
c0000ac2: sw         $a0, -0x12dc($gp)
c0000ac6: sw         $v1, -0x1260($gp)
c0000aca: sb         $zero, -0x1370($gp)
c0000ace: sw         $zero, -0x1348($gp)
c0000ad2: sw         $zero, -0x1310($gp)
c0000ad6: sw         $s6, -0x12fc($gp)
c0000ada: sw         $s5, -0x12ac($gp)
c0000ade: sw         $v0, -0x1290($gp)
c0000ae2: lw         $v0, 0x28($sp)
c0000ae4: lwp        $a2, 0x78($s0)
c0000ae8: lwp        $a0, 0x80($s0)
c0000aec: addiu      $t2, $zero, 5
c0000af0: sw         $v0, -0x1288($gp)
c0000af4: lw         $v0, 0x4c($sp)
c0000af6: addiu      $t1, $zero, 6
c0000afa: sw         $t2, 0x8c($sp)
c0000afe: sw         $t1, 0x88($sp)
c0000b02: sw         $v0, -0x128c($gp)
c0000b06: lwp        $v0, 0x88($s0)
c0000b0a: sw         $a2, -0x1214($gp)
c0000b0e: lw         $a2, 0x74($sp)
c0000b10: sw         $a0, -0x11c4($gp)
c0000b14: lw         $a0, 0x78($sp)
c0000b16: sw         $t0, -0x1294($gp)
c0000b1a: sw         $a2, -0x1240($gp)
c0000b1e: lw         $a2, 0x2c($sp)
c0000b20: sw         $a3, -0x1210($gp)
c0000b24: sw         $t0, -0x1244($gp)
c0000b28: sw         $a1, -0x11c0($gp)
c0000b2c: sw         $a2, -0x1238($gp)
c0000b30: lw         $a2, 0x50($sp)
c0000b32: sw         $t2, -0x125c($gp)
c0000b36: sw         $t1, -0x120c($gp)
c0000b3a: sb         $zero, -0x1320($gp)
c0000b3e: sw         $a2, -0x123c($gp)
c0000b42: sw         $zero, -0x12f8($gp)
c0000b46: sw         $zero, -0x12c0($gp)
c0000b4a: sb         $zero, -0x12d0($gp)
c0000b4e: sw         $zero, -0x12a8($gp)
c0000b52: sw         $zero, -0x1270($gp)
c0000b56: sw         $a0, -0x11f0($gp)
c0000b5a: lw         $a0, 0x30($sp)
c0000b5c: lw         $s1, -0xed8($gp)
c0000b60: sw         $v0, -0x1174($gp)
c0000b64: sw         $v1, -0x1170($gp)
c0000b68: sw         $a0, -0x11e8($gp)
c0000b6c: lw         $a0, 0x54($sp)
c0000b6e: andi16     $s1, $s1, 2
c0000b70: lwp        $v0, 0x90($s0)
c0000b74: addiu      $fp, $zero, 7
c0000b78: sw         $a0, -0x11ec($gp)
c0000b7c: move       $a0, $s5
c0000b7e: movz       $a0, $zero, $s1
c0000b82: move       $s1, $a0
c0000b84: lw         $a0, 0x7c($sp)
c0000b86: sw         $v0, -0x1124($gp)
c0000b8a: lw         $v0, 0x80($sp)
c0000b8e: addiu      $s7, $zero, 8
c0000b92: sw         $a0, -0x11a0($gp)
c0000b96: lw         $a0, 0x34($sp)
c0000b98: sw         $v0, -0x1150($gp)
c0000b9c: lw         $v0, 0x38($sp)
c0000b9e: sw         $t0, -0x11f4($gp)
c0000ba2: sw         $a0, -0x1198($gp)
c0000ba6: lw         $a0, 0x58($sp)
c0000ba8: sw         $t0, -0x11a4($gp)
c0000bac: sw         $v1, -0x1120($gp)
c0000bb0: sw         $fp, -0x11bc($gp)
c0000bb4: sw         $a0, -0x119c($gp)
c0000bb8: sb         $zero, -0x1280($gp)
c0000bbc: sw         $zero, -0x1258($gp)
c0000bc0: sw         $zero, -0x1220($gp)
c0000bc4: sb         $zero, -0x1230($gp)
c0000bc8: sw         $zero, -0x1208($gp)
c0000bcc: sw         $zero, -0x11d0($gp)
c0000bd0: sb         $zero, -0x11e0($gp)
c0000bd4: sw         $zero, -0x11b8($gp)
c0000bd8: sw         $zero, -0x1180($gp)
c0000bdc: sw         $s7, -0x116c($gp)
c0000be0: sw         $v0, -0x1148($gp)
c0000be4: lw         $v0, 0x5c($sp)
c0000be6: sw         $t0, -0x1154($gp)
c0000bea: sb         $zero, -0x1190($gp)
c0000bee: sw         $zero, -0x1168($gp)
c0000bf2: sw         $v0, -0x114c($gp)
c0000bf6: sw         $zero, -0x1130($gp)
c0000bfa: jal        0x8c30
c0000bfe: sb         $zero, -0x1140($gp)
c0000c02: move       $a0, $zero
c0000c04: jal        0x8480
c0000c08: sw         $zero, -0x1100($gp)
c0000c0c: lw         $t2, 0x8c($sp)
c0000c10: lw         $t1, 0x88($sp)
c0000c14: addiur2    $v1, $v0, 4
c0000c16: move       $a0, $zero
c0000c18: sw         $t2, -0x146c($gp)
c0000c1c: sw         $t1, -0x144c($gp)
c0000c20: sw         $v1, -0xe8c($gp)
c0000c24: sw         $v0, -0xe90($gp)
c0000c28: sw         $s1, -0x14f4($gp)
c0000c2c: sw         $s3, -0x14ec($gp)
c0000c30: sw         $s1, -0x14d4($gp)
c0000c34: sw         $s4, -0x14cc($gp)
c0000c38: sw         $s1, -0x14b4($gp)
c0000c3c: sw         $s6, -0x14ac($gp)
c0000c40: sw         $s1, -0x1494($gp)
c0000c44: sw         $s5, -0x148c($gp)
c0000c48: sw         $s1, -0x1474($gp)
c0000c4c: sw         $s1, -0x1454($gp)
c0000c50: sw         $s1, -0x1434($gp)
c0000c54: sw         $fp, -0x142c($gp)
c0000c58: sw         $s1, -0x1414($gp)
c0000c5c: sw         $s7, -0x140c($gp)
c0000c60: sw         $s1, -0x13f4($gp)
c0000c64: sw         $zero, -0x14f0($gp)
c0000c68: sw         $zero, -0x150c($gp)
c0000c6c: sw         $zero, -0x14d0($gp)
c0000c70: sw         $zero, -0x14b0($gp)
c0000c74: sw         $zero, -0x1490($gp)
c0000c78: sw         $zero, -0x1470($gp)
c0000c7c: sw         $zero, -0x1450($gp)
c0000c80: sw         $zero, -0x1430($gp)
c0000c84: sw         $zero, -0x1410($gp)
c0000c88: jal        0x6e8
c0000c8c: sw         $zero, -0x13f0($gp)
c0000c90: move       $a0, $zero
c0000c92: sw         $zero, -0x1118($gp)
c0000c96: sw         $zero, -0x111c($gp)
c0000c9a: sw         $zero, -0x110c($gp)
c0000c9e: jal        0x8370
c0000ca2: sw         $zero, -0x1110($gp)
c0000ca6: lw         $v1, -0xea0($gp)
c0000caa: lw         $a0, -0x1518($gp)
c0000cae: lw         $v0, -0x1520($gp)
c0000cb2: sw         $zero, -0xedc($gp)
c0000cb6: ins        $v1, $s3, 3, 1
c0000cba: lui        $a1, 0xc003
c0000cbe: sw         $v1, -0xea0($gp)
c0000cc2: ori        $v0, $v0, 1
c0000cc6: sw16       $v1, 0x2c($a0)
c0000cc8: lui        $v1, 0xffff
c0000ccc: sw         $v0, 0xde8($a0)
c0000cd0: addiu      $a0, $v1, 0x3fff
c0000cd4: lw         $v1, -0x1544($gp)
c0000cd8: lw         $a1, 0x3060($a1)
c0000cdc: sw         $v0, -0x1520($gp)
c0000ce0: lui        $v0, 0xc003
c0000ce4: addiu      $v0, $v0, 0x3064
c0000ce8: sw         $v0, -0xbfc($gp)
c0000cec: lui        $v0, 0xc003
c0000cf0: and16      $v1, $a0
c0000cf2: addiu      $v0, $v0, 0x2e60
c0000cf6: sw         $v1, -0x1544($gp)
c0000cfa: sw         $v0, -0xbf8($gp)
c0000cfe: sw         $a1, -0xbf4($gp)
c0000d02: sb         $s3, -0xea4($gp)
c0000d06: sw         $zero, -0xc04($gp)
c0000d0a: sw         $zero, -0xc00($gp)
c0000d0e: jal        0xa96c
c0000d12: sw         $zero, -0xec0($gp)
c0000d16: addiu      $a0, $gp, -0x10c4
c0000d1a: move       $a1, $zero
c0000d1c: li16       $a2, 0x40
c0000d1e: sw         $s3, -0x1078($gp)
c0000d22: sb         $zero, -0xef4($gp)
c0000d26: sw         $zero, -0x1084($gp)
c0000d2a: sw         $zero, -0x1080($gp)
c0000d2e: sw         $zero, -0x107c($gp)
c0000d32: sw         $zero, -0x1074($gp)
c0000d36: sw         $zero, -0x1070($gp)
c0000d3a: sw         $zero, -0x106c($gp)
c0000d3e: sw         $zero, -0x1068($gp)
c0000d42: jal        0x15db4
c0000d46: sb         $zero, -0xee8($gp)
c0000d4a: lw         $v0, 0x148($s0)
c0000d4e: lw         $v1, -0xed8($gp)
c0000d52: sw         $zero, -0x10c4($gp)
c0000d56: sw         $s0, -0x1040($gp)
c0000d5a: and        $s2, $v0, $s2
c0000d5e: movz       $s2, $zero, $v0
c0000d62: andi16     $v1, $v1, 0x10
c0000d64: sw         $zero, -0xdb8($gp)
c0000d68: sw         $s2, -0xda8($gp)
c0000d6c: sw         $zero, -0xc3c($gp)
c0000d70: beqz16     $v1, 0xc
c0000d72: sw         $zero, -0xdc4($gp)
c0000d76: lui        $v0, 1
c0000d7a: sw         $v0, -0xdc4($gp)
c0000d7e: li16       $v0, 1
c0000d80: sw         $v0, -0xdb0($gp)
c0000d84: sw         $zero, -0xc28($gp)
c0000d88: jal        0x541c
c0000d8c: sw         $zero, -0xc24($gp)
c0000d90: lw         $a1, -0xed8($gp)
c0000d94: andi16     $v0, $a1, 4
c0000d96: bne        $v0, $zero, 0xc6
c0000d9a: lw16       $v1, 0x30($s0)
c0000d9c: lw16       $v0, 0x34($s0)
c0000d9e: or         $a0, $v1, $v0
c0000da2: bnezc      $a0, 0x6a
c0000da6: andi       $v0, $a1, 0x100
c0000daa: beqz16     $v0, 0x14
c0000dac: ext        $v0, $a1, 0x13, 1
c0000db0: lw         $v0, -0x1544($gp)
c0000db4: ori        $v0, $v0, 0x10
c0000db8: sw         $v0, -0x1544($gp)
c0000dbc: ext        $v0, $a1, 0x13, 1
c0000dc0: beqz16     $v0, 0x14
c0000dc2: lw         $v0, -0x1540($gp)
c0000dc6: lw         $v0, -0x1544($gp)
c0000dca: ori        $v0, $v0, 0x200
c0000dce: sw         $v0, -0x1544($gp)
c0000dd2: lw         $v0, -0x1540($gp)
c0000dd6: sw         $zero, -0xed0($gp)
c0000dda: sw         $zero, -0xecc($gp)
c0000dde: sw         $zero, -0xe9c($gp)
c0000de2: andi16     $v0, $v0, 2
c0000de4: bne        $v0, $zero, 0x2a6
c0000de8: sw         $zero, -0xe98($gp)
c0000dec: jals       0x848c
c0000df0: move       $a0, $zero
c0000df2: lw16       $a0, 0x24($v0)
c0000df4: jals       0x8360
c0000df8: move       $s0, $v0
c0000dfa: bnezc      $v0, 0x7a
c0000dfe: lw         $v0, -0x1540($gp)
c0000e02: andi16     $v0, $v0, 2
c0000e04: bnezc      $v0, 0x2a6
c0000e08: lwm32      $s0, $s1, $s2, $s3, $s4, $s5, $s6, $fp, $ra, 0x90($sp)
c0000e0c: jr16       $ra
c0000e0e: addiusp    0xb8
c0000e10: sw         $v1, -0x153c($gp)
c0000e14: sw         $v0, -0x1538($gp)
c0000e18: jals       0x3900
c0000e1c: nop        
c0000e1e: b16        -0x7a
c0000e20: lw         $a1, -0xed8($gp)
c0000e24: lui        $a0, 0xc003
c0000e28: lui        $a2, 0xc003
c0000e2c: addiu      $a0, $a0, 0x3c24
c0000e30: addiu      $a1, $zero, 0x403
c0000e34: jal        0x7d74
c0000e38: addiu      $a2, $a2, 0x3c8c
c0000e3c: bne        $s2, $zero, -0x468
c0000e40: lui        $a0, 0xc003
c0000e44: lui        $a2, 0xc003
c0000e48: addiu      $a0, $a0, 0x3c24
c0000e4c: addiu      $a1, $zero, 0x404
c0000e50: jal        0x7d74
c0000e54: addiu      $a2, $a2, 0x3ca8
c0000e58: b          -0x480
c0000e5c: lw         $v0, -0x151c($gp)
c0000e60: lw16       $v0, 0x34($s0)
c0000e62: or         $a0, $v1, $v0
c0000e66: bnezc      $a0, -0x5a
c0000e6a: li16       $v0, -1
c0000e6c: li16       $v1, -1
c0000e6e: sw         $v0, -0x153c($gp)
c0000e72: b16        -0x5c
c0000e74: sw         $v1, -0x1538($gp)
c0000e78: jals       0x8360
c0000e7c: lw16       $a0, 0x1c($s0)
c0000e7e: beqz       $v0, -0x84
c0000e82: addiu      $s2, $zero, 0x14
c0000e86: lw16       $v0, 0x24($s0)
c0000e88: lui        $v1, 0xc1ff
c0000e8c: ori        $v1, $v1, 0xfffc
c0000e90: lw16       $a3, 0x1c($s0)
c0000e92: and        $a2, $v0, $v1
c0000e96: movz       $a2, $zero, $v0
c0000e9a: lw16       $s1, ($a2)
c0000e9c: and16      $v1, $a3
c0000e9e: movz       $v1, $zero, $a3
c0000ea2: addiu      $t5, $zero, 4
c0000ea6: lw         $a3, -0xed8($gp)
c0000eaa: andi16     $a1, $s1, 2
c0000eac: andi16     $a0, $s1, 0x20
c0000eae: addiu      $t7, $zero, 0x1c
c0000eb2: addiu      $t6, $zero, 0xc
c0000eb6: move       $s5, $t5
c0000eb8: li16       $v0, 0x10
c0000eba: addiu      $t1, $zero, 0x18
c0000ebe: addiu      $t0, $zero, 8
c0000ec2: move       $t2, $s2
c0000ec4: move       $s4, $t7
c0000ec6: move       $s3, $t6
c0000ec8: movz       $s5, $zero, $a1
c0000ecc: movz       $t5, $zero, $a0
c0000ed0: andi       $t4, $s1, 4
c0000ed4: movz       $t2, $v0, $a1
c0000ed8: movz       $s4, $t1, $a1
c0000edc: movz       $s3, $t0, $a1
c0000ee0: andi       $t3, $s1, 0x40
c0000ee4: movn       $t0, $t6, $a0
c0000ee8: movn       $v0, $s2, $a0
c0000eec: movn       $t1, $t7, $a0
c0000ef0: move       $a1, $s5
c0000ef2: move       $a0, $t5
c0000ef4: movn       $t2, $s4, $t4
c0000ef8: movn       $a1, $s3, $t4
c0000efc: movn       $v0, $t1, $t3
c0000f00: movn       $a0, $t0, $t3
c0000f04: andi       $t4, $s1, 8
c0000f08: andi       $t0, $s1, 0x80
c0000f0c: andi16     $a3, $a3, 8
c0000f0e: sw         $v1, -0xec4($gp)
c0000f12: movn       $a0, $v0, $t0
c0000f16: sw         $a2, -0x1514($gp)
c0000f1a: movn       $a1, $t2, $t4
c0000f1e: addiu      $v1, $gp, -0x14f4
c0000f22: bne        $a3, $zero, 0x1a0
c0000f26: move       $v0, $zero
c0000f28: addiu      $t5, $zero, 1
c0000f2c: addiu      $t6, $zero, -2
c0000f30: addiu      $t4, $zero, -0x21
c0000f34: b16        0xe
c0000f36: addiu      $t1, $zero, 9
c0000f3a: addiur2    $v0, $v0, 1
c0000f3c: beq        $v0, $t1, 0x34
c0000f40: addiu      $v1, $v1, 0x20
c0000f44: lw         $a3, -0x18($v1)
c0000f48: bne        $v0, $a3, -0x12
c0000f4c: sllv       $t0, $t5, $v0
c0000f50: and        $a3, $t0, $a1
c0000f54: beq        $t0, $a3, 0x1d0
c0000f58: nop        
c0000f5a: lw16       $a3, ($v1)
c0000f5c: and        $a3, $a3, $t6
c0000f60: and        $t2, $t0, $a0
c0000f64: and        $t3, $a3, $t4
c0000f68: beq        $t0, $t2, 0x1ca
c0000f6c: sw16       $a3, ($v1)
c0000f6e: b16        -0x36
c0000f70: sw         $t3, ($v1)
c0000f74: lw         $v1, 0x238($a2)
c0000f78: lui        $v0, 0xc1ff
c0000f7c: ori        $v0, $v0, 0xfffc
c0000f80: and16      $v0, $v1
c0000f82: movz       $v0, $zero, $v1
c0000f86: lw         $v1, -0x1540($gp)
c0000f8a: andi16     $v1, $v1, 2
c0000f8c: bne        $v1, $zero, 0x1b6
c0000f90: sw         $v0, -0xdc0($gp)
c0000f94: lw         $v0, -0xea0($gp)
c0000f98: li16       $v1, 2
c0000f9a: ins        $v0, $v1, 0, 3
c0000f9e: lw         $v1, -0x1518($gp)
c0000fa2: sw         $v0, -0xea0($gp)
c0000fa6: sw16       $v0, 0x2c($v1)
c0000fa8: li16       $v0, 1
c0000faa: sw         $v0, -0x1104($gp)
c0000fae: lui        $a1, 0xc003
c0000fb2: addiu      $a3, $s0, 0x28
c0000fb6: addiu      $a1, $a1, 0x3c88
c0000fba: li16       $a2, 0x38
c0000fbc: move       $v1, $zero
c0000fbe: sll16      $a0, $v1, 1
c0000fc0: sll16      $v1, $v1, 3
c0000fc2: addu16     $v1, $a0, $v1
c0000fc4: addiur2    $a1, $a1, 1
c0000fc6: addu16     $v1, $v1, $a2
c0000fc8: lbu16      $a2, ($a1)
c0000fca: addiu      $a0, $a2, -0x30
c0000fce: sltiu      $a0, $a0, 0xa
c0000fd2: bnez16     $a0, -0x16
c0000fd4: addiu      $v1, $v1, -0x30
c0000fd8: lui        $v0, 0x16
c0000fdc: or16       $v1, $v0
c0000fde: lui        $v0, 0x68
c0000fe2: addiu      $v0, $v0, 0xda
c0000fe6: swp        $v0, 0x40($s0)
c0000fea: lui        $v0, 0xcf80
c0000fee: lw16       $v1, 0x24($v0)
c0000ff0: lw16       $a0, 0x20($v0)
c0000ff2: lui        $v0, 1
c0000ff6: addiu      $v0, $v0, 0x12
c0000ffa: sw         $v0, 0x4c($s0)
c0000ffe: lui        $v0, 0x5f
c0001002: ori        $v0, $v0, 0xa40b
c0001006: sw         $v0, 0x50($s0)
c000100a: lui        $v0, 0x8000
c000100e: addiur2    $v0, $v0, 0x10
c0001010: sw         $v0, 0x54($s0)
c0001014: sw16       $a0, 0x30($s0)
c0001016: sw16       $v1, 0x34($s0)
c0001018: .word 9000fc00
c000101c: ext        $a0, $a0, 0xa, 3
c0001020: addiu      $v1, $zero, -0x10
c0001024: addiu      $v0, $a3, 0x4f
c0001028: and16      $v0, $v1
c000102a: sw         $a0, 0x48($s0)
c000102e: and16      $v1, $a3
c0001030: li16       $a0, 1
c0001032: beq        $v0, $v1, 0x10
c0001036: sb         $a0, 0x58($s0)
c000103a: cache      0x15, ($v1)
c000103e: addiur2    $v1, $v1, 0x10
c0001040: bne        $v0, $v1, -0xa
c0001044: nop        
c0001046: lui        $a1, 0xbfc0
c000104a: li16       $a0, 1
c000104c: sw         $a0, 0x1800($a1)
c0001050: ehb        
c0001054: sync       0
c0001058: addiu      $a2, $zero, -0x10
c000105c: addiu      $v1, $s0, 0x60
c0001060: addiu      $v0, $s0, 0x70
c0001064: lw         $a1, 0x1800($a1)
c0001068: and16      $v0, $a2
c000106a: lui        $a1, 0xcf80
c000106e: and16      $v1, $a2
c0001070: lw16       $a1, 0x20($a1)
c0001072: beq        $v0, $v1, -0x26e
c0001076: sb         $a0, 0x60($s0)
c000107a: cache      0x15, ($v1)
c000107e: addiur2    $v1, $v1, 0x10
c0001080: bne        $v0, $v1, -0xa
c0001084: nop        
c0001086: lwm32      $s0, $s1, $s2, $s3, $s4, $s5, $s6, $fp, $ra, 0x90($sp)
c000108a: jr16       $ra
c000108c: addiusp    0xb8
c000108e: lw         $a2, -0xed4($gp)
c0001092: lui        $a0, 0x7002
c0001096: jal        0x2088
c000109a: addiu      $a0, $a0, 0x10b0
c000109e: b16        -0x2b4
c00010a0: nop        
c00010a2: b          -0x6f4
c00010a6: move       $s1, $zero
c00010a8: b          -0x714
c00010ac: move       $v0, $zero
c00010ae: sw         $zero, 0x10($sp)
c00010b0: lui        $a0, 0x7004
c00010b4: addiu      $a0, $a0, 0x10a6
c00010b8: move       $a1, $zero
c00010ba: li16       $a2, 2
c00010bc: jals       0x24d8
c00010c0: li16       $a3, 2
c00010c2: b16        -0x2bc
c00010c4: nop        
c00010c6: addiu      $s3, $zero, -2
c00010ca: addiu      $s2, $zero, -0x12
c00010ce: addiu      $t5, $zero, 1
c00010d2: addiu      $t7, $zero, 0x11
c00010d6: addiu      $t4, $zero, -0x21
c00010da: b16        0xe
c00010dc: addiu      $t1, $zero, 9
c00010e0: addiur2    $v0, $v0, 1
c00010e2: beq        $v0, $t1, -0x172
c00010e6: addiu      $v1, $v1, 0x20
c00010ea: lw         $a3, -0x18($v1)
c00010ee: bne        $v0, $a3, -0x12
c00010f2: sllv       $t2, $t5, $v0
c00010f6: xori       $a3, $v0, 4
c00010fa: move       $t0, $s2
c00010fc: move       $t3, $t7
c00010fe: and        $t6, $t2, $a1
c0001102: movn       $t0, $s3, $a3
c0001106: movn       $t3, $t5, $a3
c000110a: beq        $t2, $t6, 0x22
c000110e: lw16       $a3, ($v1)
c0001110: and        $a3, $t0, $a3
c0001114: and        $t0, $t2, $a0
c0001118: and        $t3, $a3, $t4
c000111c: beq        $t2, $t0, 0x1e
c0001120: sw16       $a3, ($v1)
c0001122: b16        -0x44
c0001124: sw         $t3, ($v1)
c0001128: lw16       $a3, ($v1)
c000112a: b16        -0x1cc
c000112c: ori        $a3, $a3, 1
c0001130: b16        -0x1e
c0001132: or         $a3, $t3, $a3
c0001136: ori        $a3, $a3, 0x20
c000113a: b16        -0x202
c000113c: sw16       $a3, ($v1)
c000113e: ori        $a3, $a3, 0x20
c0001142: b16        -0x64
c0001144: sw16       $a3, ($v1)
c0001146: addiu      $s2, $zero, 1
c000114a: sw         $s2, 0x10($sp)
c000114c: lui        $a0, 0x7004
c0001150: addiu      $a0, $a0, 0x10a6
c0001154: move       $a1, $zero
c0001156: li16       $a2, 2
c0001158: jals       0x24d8
c000115c: li16       $a3, 2
c000115e: lw         $v1, -0xea0($gp)
c0001162: li16       $v0, 2
c0001164: lw         $a0, -0x1518($gp)
c0001168: ins        $v1, $v0, 0, 3
c000116c: lw         $v0, -0x1540($gp)
c0001170: sw         $v1, -0xea0($gp)
c0001174: sw16       $v1, 0x2c($a0)
c0001176: andi16     $v0, $v0, 2
c0001178: beqz       $v0, -0x1ce
c000117c: sw         $s2, -0x1104($gp)
c0001180: lui        $a0, 0x7002
c0001184: movep      $a1, $a2, $zero, $s1
c0001186: jal        0x2088
c000118a: addiu      $a0, $a0, 0x1092
c000118e: b16        -0x1de
c0001190: lui        $a1, 0xc003
c0001194: lw         $v0, -0x1540($gp)
c0001198: lw         $a2, -0x1544($gp)
c000119c: addiusp    -0x28
c000119e: swm16      $s0, $s1, $ra, 0x1c($sp)
c00011a0: andi16     $v0, $v0, 2
c00011a2: move       $s0, $a0
c00011a4: bne        $v0, $zero, 0x306
c00011a8: andi16     $s1, $a2, 1
c00011aa: lw         $v0, 0x154($s0)
c00011ae: lui        $a0, 0xc1ff
c00011b2: ori        $a0, $a0, 0xfffc
c00011b6: sw         $s0, -0x1040($gp)
c00011ba: beqz16     $v0, 6
c00011bc: and16      $a0, $v0
c00011be: bnezc      $a0, 0x2b4
c00011c2: bne        $s1, $zero, 0x2c2
c00011c6: lw         $v0, -0x1540($gp)
c00011ca: jals       0x8d4
c00011ce: move       $a0, $s0
c00011d0: lw         $v0, -0x1544($gp)
c00011d4: ori        $v0, $v0, 1
c00011d8: sw         $v0, -0x1544($gp)
c00011dc: lw         $v0, -0x1538($gp)
c00011e0: andi16     $v0, $v0, 8
c00011e2: bne        $v0, $zero, 0x2bc
c00011e6: li16       $a0, 1
c00011e8: lw         $v0, -0x151c($gp)
c00011ec: lw         $s1, -0x103c($gp)
c00011f0: lw16       $v0, ($v0)
c00011f2: jal        0x7ad0
c00011f6: sw         $v0, -0x1540($gp)
c00011fa: jals       0x8578
c00011fe: lw16       $a0, 0xc($s1)
c0001200: lbu16      $v0, 8($s1)
c0001202: beqz       $v0, 0x24c
c0001206: lw         $v0, -0x1540($gp)
c000120a: lw16       $a1, ($s1)
c000120c: andi       $v0, $v0, 0x200
c0001210: bne        $v0, $zero, 0x24e
c0001214: sw         $a1, -0xdb4($gp)
c0001218: lw         $a0, -0xda8($gp)
c000121c: lw         $t4, 0x10($s1)
c0001220: lw         $t5, -0xdb0($gp)
c0001224: addiu      $v1, $gp, -0xd3c
c0001228: addiu      $v0, $a0, 0x2810
c000122c: lwl        $a1, 0x17($v0)
c0001230: lwl        $t2, 3($v0)
c0001234: lwl        $t1, 7($v0)
c0001238: lwl        $t0, 0xb($v0)
c000123c: lwl        $a3, 0xf($v0)
c0001240: lwl        $a2, 0x13($v0)
c0001244: lwr        $a1, 0x14($v0)
c0001248: lwr        $t1, 4($v0)
c000124c: lwr        $a3, 0xc($v0)
c0001250: lwr        $a2, 0x10($v0)
c0001254: lwr        $t2, ($v0)
c0001258: lwr        $t0, 8($v0)
c000125c: sltu       $t3, $t4, $t5
c0001260: move       $v0, $a1
c0001262: move       $a1, $t4
c0001264: movz       $a1, $t5, $t3
c0001268: sw         $t1, -0xd98($gp)
c000126c: sw         $a3, -0xd90($gp)
c0001270: sw         $a2, -0xd8c($gp)
c0001274: sw         $a1, -0xdac($gp)
c0001278: sw         $t2, -0xd9c($gp)
c000127c: sw         $t0, -0xd94($gp)
c0001280: sw         $v0, -0xd88($gp)
c0001284: lw         $a2, 0x2808($a0)
c0001288: lw         $a3, 0x280c($a0)
c000128c: addiu      $v0, $a0, 0x2a68
c0001290: addiu      $t1, $a0, 0x2b38
c0001294: sw         $a2, -0xda4($gp)
c0001298: sw         $a3, -0xda0($gp)
c000129c: lwl        $t0, 3($v0)
c00012a0: lwl        $a3, 7($v0)
c00012a4: lwl        $a2, 0xb($v0)
c00012a8: lwl        $a1, 0xf($v0)
c00012ac: lwr        $t0, ($v0)
c00012b0: lwr        $a3, 4($v0)
c00012b4: lwr        $a2, 8($v0)
c00012b8: lwr        $a1, 0xc($v0)
c00012bc: addiur2    $v0, $v0, 0x10
c00012be: sw         $t0, ($v1)
c00012c2: sw16       $a3, 4($v1)
c00012c4: sw16       $a2, 8($v1)
c00012c6: sw16       $a1, 0xc($v1)
c00012c8: bne        $v0, $t1, -0x30
c00012cc: addiur2    $v1, $v1, 0x10
c00012ce: lwl        $t0, 3($v0)
c00012d2: lwl        $a3, 7($v0)
c00012d6: addiu      $a1, $a0, 0x2828
c00012da: addiu      $a2, $gp, -0xd84
c00012de: lwr        $t0, ($v0)
c00012e2: lwr        $a3, 4($v0)
c00012e6: addiu      $a0, $a0, 0x2868
c00012ea: sw         $t0, ($v1)
c00012ee: sw16       $a3, 4($v1)
c00012f0: lwl        $t0, 3($a1)
c00012f4: lwl        $a3, 7($a1)
c00012f8: lwl        $v1, 0xb($a1)
c00012fc: lwl        $v0, 0xf($a1)
c0001300: lwr        $t0, ($a1)
c0001304: lwr        $a3, 4($a1)
c0001308: lwr        $v1, 8($a1)
c000130c: lwr        $v0, 0xc($a1)
c0001310: addiur2    $a1, $a1, 0x10
c0001312: sw         $t0, ($a2)
c0001316: sw16       $a3, 4($a2)
c0001318: sw16       $v1, 8($a2)
c000131a: sw16       $v0, 0xc($a2)
c000131c: bne        $a1, $a0, -0x30
c0001320: addiur2    $a2, $a2, 0x10
c0001322: lwl        $a3, 3($a1)
c0001326: lwl        $a0, 7($a1)
c000132a: lw         $v1, -0x1520($gp)
c000132e: lw         $t0, -0x1518($gp)
c0001332: lwr        $a3, ($a1)
c0001336: lwr        $a0, 4($a1)
c000133a: lw         $v0, -0x103c($gp)
c000133e: addiu      $a1, $zero, -0xc1
c0001342: and16      $v1, $a1
c0001344: li16       $s1, 1
c0001346: sw16       $a3, ($a2)
c0001348: sw16       $a0, 4($a2)
c000134a: sw         $v1, 0xde8($t0)
c000134e: sw         $s1, -0xdbc($gp)
c0001352: sw         $s1, 8($t0)
c0001356: sw         $v1, -0x1520($gp)
c000135a: addiu      $v0, $v0, 0x20
c000135e: lwl        $v1, 3($v0)
c0001362: lwr        $v1, ($v0)
c0001366: jal        0x154c
c000136a: sw         $v1, -0x1108($gp)
c000136e: jals       0x14ee8
c0001372: nop        
c0001374: lui        $v0, 0xcf80
c0001378: ori        $v1, $zero, 0x9200
c000137c: sw         $v1, 0xb58($v0)
c0001380: addiu      $v1, $zero, 0xa0
c0001384: sw         $v1, 0xb68($v0)
c0001388: li16       $v1, 8
c000138a: sw         $v1, 0xb70($v0)
c000138e: li16       $v1, 4
c0001390: sw         $v1, 0xb78($v0)
c0001394: ori        $v1, $zero, 0xffff
c0001398: sw         $zero, 0x128($v0)
c000139c: sw         $v1, 0xb40($v0)
c00013a0: sw         $s1, 0xb30($v0)
c00013a4: lui        $v0, 0x8000
c00013a8: addiu      $v1, $v0, 0x800
c00013ac: cache      1, ($v0)
c00013b0: addiur2    $v0, $v0, 0x10
c00013b2: bne        $v0, $v1, -0xa
c00013b6: nop        
c00013b8: lui        $v0, 0xcf80
c00013bc: lw         $a0, 0x160($v0)
c00013c0: lw         $a1, 0x164($v0)
c00013c4: xor        $v1, $a0, $a1
c00013c8: bgez       $v1, 0xa
c00013cc: nop        
c00013ce: lw         $a0, 0x160($v0)
c00013d2: lw         $a1, 0x164($v0)
c00013d6: addiu      $v0, $zero, -0x10
c00013da: addiu      $v1, $s0, 0x22f
c00013de: and16      $v1, $v0
c00013e0: and16      $v0, $s0
c00013e2: beq        $v1, $v0, 0x10
c00013e6: sw         $a0, 0x168($s0)
c00013ea: cache      0x15, ($v0)
c00013ee: addiur2    $v0, $v0, 0x10
c00013f0: bne        $v1, $v0, -0xa
c00013f4: nop        
c00013f6: lui        $a1, 0xbfc0
c00013fa: li16       $a0, 1
c00013fc: sw         $a0, 0x1800($a1)
c0001400: ehb        
c0001404: sync       0
c0001408: addiu      $a2, $zero, -0x10
c000140c: addiu      $v0, $s0, 0x160
c0001410: addiu      $v1, $s0, 0x170
c0001414: lw         $a1, 0x1800($a1)
c0001418: and16      $v1, $a2
c000141a: lui        $a1, 0xcf80
c000141e: and16      $v0, $a2
c0001420: lw16       $a1, 0x20($a1)
c0001422: beq        $v1, $v0, 0x10
c0001426: sb         $a0, 0x160($s0)
c000142a: cache      0x15, ($v0)
c000142e: addiur2    $v0, $v0, 0x10
c0001430: bne        $v1, $v0, -0xa
c0001434: nop        
c0001436: lw         $v0, -0x1540($gp)
c000143a: andi16     $v0, $v0, 2
c000143c: bne        $v0, $zero, 0xa2
c0001440: lui        $a0, 0x7001
c0001444: jals       0x82d0
c0001448: nop        
c000144a: bnezc      $v0, 0x74
c000144e: lwm16      $s0, $s1, $ra, 0x1c($sp)
c0001450: jraddiusp  0x28
c0001452: lw         $a1, 0x15c($s0)
c0001456: andi       $v0, $v0, 0x200
c000145a: beqz       $v0, -0x246
c000145e: sw         $a1, -0xdb4($gp)
c0001462: lw16       $a2, 0xc($s1)
c0001464: lui        $a0, 0x7002
c0001468: jal        0x2088
c000146c: ori        $a0, $a0, 0xa017
c0001470: b16        -0x256
c0001472: lw         $a0, -0xda8($gp)
c0001476: jals       0x584
c000147a: nop        
c000147c: beqz       $s1, -0x2b6
c0001480: sw         $zero, 0x154($s0)
c0001484: lw         $v0, -0x1540($gp)
c0001488: andi16     $v0, $v0, 2
c000148a: bnez16     $v0, 0x66
c000148c: lw         $v0, -0xea0($gp)
c0001490: li16       $v1, 2
c0001492: ins        $v0, $v1, 0, 3
c0001496: lw         $v1, -0x1518($gp)
c000149a: sw         $v0, -0xea0($gp)
c000149e: b16        -0x2c4
c00014a0: sw16       $v0, 0x2c($v1)
c00014a2: jals       0x4248
c00014a6: move       $a1, $zero
c00014a8: b16        -0x2be
c00014aa: lw         $v0, -0x151c($gp)
c00014ae: lui        $a0, 0x7002
c00014b2: addiu      $a0, $a0, 0x10dd
c00014b6: jals       0x2088
c00014ba: move       $a1, $s1
c00014bc: b16        -0x310
c00014be: lw         $v0, 0x154($s0)
c00014c2: li16       $v0, 0x1c
c00014c4: sw         $v0, -0xe44($gp)
c00014c8: lw         $v0, -0x1540($gp)
c00014cc: andi16     $v0, $v0, 4
c00014ce: bnez16     $v0, 0x6e
c00014d0: lui        $a0, 0x7001
c00014d4: li16       $v1, 0x20
c00014d6: lui        $v0, 0xcf80
c00014da: sw         $v1, 0xb00($v0)
c00014de: lwm16      $s0, $s1, $ra, 0x1c($sp)
c00014e0: jraddiusp  0x28
c00014e2: lw         $a1, 0x164($s0)
c00014e6: jal        0x1e90
c00014ea: addiu      $a0, $a0, 0x105b
c00014ee: b16        -0xac
c00014f0: nop        
c00014f2: li16       $v0, 1
c00014f4: sw         $v0, 0x10($sp)
c00014f6: lui        $a0, 0x7004
c00014fa: addiu      $a0, $a0, 0x10a6
c00014fe: move       $a1, $zero
c0001500: li16       $a2, 2
c0001502: jals       0x24d8
c0001506: move       $a3, $zero
c0001508: lw         $v1, -0xea0($gp)
c000150c: li16       $v0, 2
c000150e: lw         $a0, -0x1518($gp)
c0001512: ins        $v1, $v0, 0, 3
c0001516: lw         $v0, -0x1540($gp)
c000151a: sw         $v1, -0xea0($gp)
c000151e: andi16     $v0, $v0, 2
c0001520: beqz       $v0, -0x348
c0001524: sw16       $v1, 0x2c($a0)
c0001526: lw         $a2, -0x1544($gp)
c000152a: lui        $a0, 0x7002
c000152e: addiu      $a0, $a0, 0x10dd
c0001532: jals       0x2088
c0001536: li16       $a1, 1
c0001538: b16        -0x35a
c000153a: lw         $v0, -0x1538($gp)
c000153e: addiu      $a0, $a0, 0x7006
c0001542: jals       0x1e90
c0001546: move       $a1, $zero
c0001548: b16        -0x74
c000154a: li16       $v1, 0x20
c000154c: lui        $a0, 0x4000
c0001550: lui        $v0, 0xcf80
c0001554: lw         $v1, -0x1040($gp)
c0001558: ori        $a0, $a0, 2
c000155c: addiu      $a1, $zero, 0x1404
c0001560: sw         $a0, 0x1600($v0)
c0001564: sw         $a1, 0x1604($v0)
c0001568: lwp        $a0, ($v1)
c000156c: sw         $a0, 0x13e0($v0)
c0001570: sw         $a1, 0x13e4($v0)
c0001574: lw         $v0, -0x1540($gp)
c0001578: andi16     $v0, $v0, 2
c000157a: bnez16     $v0, 6
c000157c: lui        $a0, 0x7000
c0001580: jrc        $ra
c0001582: j          0x1c98
c0001586: addiu      $a0, $a0, 0x1044
c000158a: nop        
c000158c: lui        $a0, 0xe39f
c0001590: lui        $a1, 0xffef
c0001594: lui        $v0, 0xcf80
c0001598: ori        $a0, $a0, 0xfc3d
c000159c: ori        $a1, $a1, 0xfff8
c00015a0: sw         $a0, 0x100($v0)
c00015a4: sw         $a1, 0x104($v0)
c00015a8: lw         $v0, 0x100($v0)
c00015ac: jrc        $ra
c00015ae: nop        
c00015b0: lui        $a0, 0x39f
c00015b4: lui        $a1, 0xffef
c00015b8: lui        $v0, 0xcf80
c00015bc: ori        $a0, $a0, 0xfc3d
c00015c0: ori        $a1, $a1, 0xfe00
c00015c4: sw         $a0, 0x100($v0)
c00015c8: sw         $a1, 0x104($v0)
c00015cc: movep      $a1, $a2, $zero, $zero
c00015ce: lw         $v1, 0x100($v0)
c00015d2: sw         $a0, 0x100($v0)
c00015d6: sw         $a1, 0x104($v0)
c00015da: lw         $v0, 0x100($v0)
c00015de: jrc        $ra
c00015e0: lw         $v0, -0x1544($gp)
c00015e4: addiusp    -0x18
c00015e6: swm16      $s0, $ra, 0x10($sp)
c00015e8: andi16     $v0, $v0, 0x10
c00015ea: bne        $v0, $zero, 0x232
c00015ee: move       $s0, $a0
c00015f0: jal        0x9a34
c00015f4: lw         $a0, -0xdac($gp)
c00015f8: jals       0x3360
c00015fc: li16       $a0, 0x1c
c00015fe: beqz       $v0, 0x256
c0001602: lui        $a0, 0xc003
c0001606: lui        $v0, 0xcf80
c000160a: lw         $a1, 0x3828($v0)
c000160e: lwp        $a2, 8($s0)
c0001612: lui        $a0, 0x100
c0001616: li16       $v1, 1
c0001618: or16       $a0, $a1
c000161a: sw         $a0, 0x3828($v0)
c000161e: sw         $v1, 0x6000($v0)
c0001622: sw         $zero, 0x6000($v0)
c0001626: sw         $a2, 0x610($v0)
c000162a: sw         $a3, 0x614($v0)
c000162e: lwp        $a0, 0x10($s0)
c0001632: sw         $a0, 0x4028($v0)
c0001636: sw         $a1, 0x402c($v0)
c000163a: addiu      $a0, $zero, 0x4068
c000163e: move       $a1, $zero
c0001640: lwp        $a2, 0x10($s0)
c0001644: sw         $a2, 0x4010($v0)
c0001648: sw         $a3, 0x4014($v0)
c000164c: li16       $a3, 1
c000164e: li16       $a2, 1
c0001650: lwp        $t0, 0x10($s0)
c0001654: sb         $a3, -0xe94($gp)
c0001658: lw         $a3, -0xe9c($gp)
c000165c: sw         $zero, -0xee4($gp)
c0001660: sw         $t0, 0x4008($v0)
c0001664: lui        $t0, 0x2793
c0001668: sw         $t1, 0x400c($v0)
c000166c: ori        $t0, $t0, 0x9300
c0001670: move       $t1, $zero
c0001672: sw         $t0, 0x600($v0)
c0001676: sw         $t1, 0x604($v0)
c000167a: sw         $a3, 0x4050($v0)
c000167e: lw         $a3, -0xe98($gp)
c0001682: sw         $a3, 0x6d8($v0)
c0001686: li16       $a3, 0x19
c0001688: sw         $a3, 0x720($v0)
c000168c: li16       $a3, 9
c000168e: sw         $a3, 0x640($v0)
c0001692: li16       $a3, 0xb
c0001694: sw         $a3, 0x698($v0)
c0001698: li16       $a3, 0x1b
c000169a: sw         $v1, 0x630($v0)
c000169e: sw         $a3, 0x658($v0)
c00016a2: li16       $a3, 0x1d
c00016a4: sw         $a3, 0x6c0($v0)
c00016a8: sw         $v1, 0x648($v0)
c00016ac: sw         $v1, 0x608($v0)
c00016b0: sw         $v1, 0x4068($v0)
c00016b4: jals       0x8860
c00016b8: nop        
c00016ba: beqz       $v0, 0x1b4
c00016be: lui        $v0, 0xcf80
c00016c2: li16       $v1, 1
c00016c4: sw         $v1, 0x660($v0)
c00016c8: sw         $v1, 0x670($v0)
c00016cc: sw         $v1, 0xcd8($v0)
c00016d0: addiu      $a0, $zero, 0xcd8
c00016d4: move       $a1, $zero
c00016d6: jals       0x8860
c00016da: li16       $a2, 1
c00016dc: beqz       $v0, 0x1d0
c00016e0: lui        $a0, 0xc003
c00016e4: lui        $v0, 0xcf80
c00016e8: li16       $a0, 1
c00016ea: li16       $v1, 7
c00016ec: sw         $a0, 0x700($v0)
c00016f0: sw         $v1, 0x358($v0)
c00016f4: sw         $a0, 0x20f8($v0)
c00016f8: sw         $zero, 0x2010($v0)
c00016fc: sw         $zero, 0x2100($v0)
c0001700: sw         $v1, 0x13f8($v0)
c0001704: lw         $v0, -0x153c($gp)
c0001708: lui        $a0, 0x3ff
c000170c: ori        $a0, $a0, 0xff80
c0001710: lw         $v1, -0x1544($gp)
c0001714: and16      $a0, $v0
c0001716: lw         $v0, -0x1538($gp)
c000171a: ori        $v1, $v1, 0x800
c000171e: andi       $v0, $v0, 0x700
c0001722: or16       $v0, $a0
c0001724: bne        $v0, $zero, 0x1a2
c0001728: sw         $v1, -0x1544($gp)
c000172c: lw         $v0, 0x138($s0)
c0001730: andi16     $v1, $v0, 4
c0001732: bnez16     $v1, 0xa
c0001734: li16       $v1, 8
c0001736: andi16     $v0, $v0, 8
c0001738: li16       $v1, 4
c000173a: movz       $v1, $zero, $v0
c000173e: lui        $v0, 0xcf80
c0001742: sw         $v1, 0x17b8($v0)
c0001746: li16       $v1, 0x21
c0001748: sw         $v1, 0x1780($v0)
c000174c: lui        $a2, 0x3089
c0001750: lui        $a3, 0x3089
c0001754: lw         $v1, 0x7610($v0)
c0001758: ori        $a2, $a2, 0x705f
c000175c: ori        $a3, $a3, 0x705f
c0001760: addiu      $a1, $v0, 0x7610
c0001764: ori        $v1, $v1, 0x8000
c0001768: sw         $v1, 0x7610($v0)
c000176c: li16       $v1, 4
c000176e: sw         $v1, 0x2a0($v0)
c0001772: sw         $a2, 0xc90($v0)
c0001776: sw         $a3, 0xc94($v0)
c000177a: lui        $a2, 0x9000
c000177e: move       $a3, $zero
c0001780: lw         $v1, 0x2ef4($a1)
c0001784: lui        $v1, 0x100
c0001788: sw         $v1, 0x2ef4($a1)
c000178c: addiu      $v1, $zero, 0x80
c0001790: sw         $v1, 0x1500($v0)
c0001794: addiu      $a0, $zero, 0x88
c0001798: sw         $a2, 0x1710($v0)
c000179c: li16       $v1, 1
c000179e: sw         $a3, 0x1714($v0)
c00017a2: movep      $a1, $a2, $zero, $zero
c00017a4: sw         $a2, 0x15a0($v0)
c00017a8: addiu      $a1, $zero, 0x80
c00017ac: sw         $a3, 0x15a4($v0)
c00017b0: sw         $a2, 0x15a8($v0)
c00017b4: sw         $a3, 0x15ac($v0)
c00017b8: sw         $a2, 0x15b0($v0)
c00017bc: sw         $a3, 0x15b4($v0)
c00017c0: sw         $a2, 0x15b8($v0)
c00017c4: sw         $a3, 0x15bc($v0)
c00017c8: sw         $a2, 0x15c0($v0)
c00017cc: sw         $a3, 0x15c4($v0)
c00017d0: sw         $a2, 0x15c8($v0)
c00017d4: sw         $a3, 0x15cc($v0)
c00017d8: sw         $a2, 0x15d0($v0)
c00017dc: sw         $a3, 0x15d4($v0)
c00017e0: sw         $a2, 0x15d8($v0)
c00017e4: sw         $a3, 0x15dc($v0)
c00017e8: sw         $a0, 0xc78($v0)
c00017ec: sw         $v1, 0x708($v0)
c00017f0: sw         $a0, 0xfa0($v0)
c00017f4: move       $a0, $zero
c00017f6: sw         $zero, 0x6b0($v0)
c00017fa: sw         $zero, 0x470($v0)
c00017fe: sw         $a0, 0x240($v0)
c0001802: sw         $a1, 0x244($v0)
c0001806: li16       $a0, 0x20
c0001808: li16       $a1, 0x20
c000180a: sw         $a0, 0x1788($v0)
c000180e: sw         $a1, 0x178c($v0)
c0001812: lw         $v0, -0x1540($gp)
c0001816: andi16     $v0, $v0, 2
c0001818: bnezc      $v0, 0xc4
c000181c: lwm16      $s0, $ra, 0x10($sp)
c000181e: jraddiusp  0x18
c0001820: lui        $a0, 0x1515
c0001824: lui        $a1, 0x5555
c0001828: lui        $v0, 0xcf80
c000182c: ori        $a0, $a0, 0x5555
c0001830: ori        $a1, $a1, 0x5500
c0001834: sw16       $a0, ($v0)
c0001836: ori        $v1, $v0, 0xd200
c000183a: sw16       $a1, 4($v0)
c000183c: addiu      $v0, $zero, 0x511
c0001840: sw16       $v0, ($v1)
c0001842: jal        0x9a34
c0001846: lw         $a0, -0xdac($gp)
c000184a: jals       0x3360
c000184e: li16       $a0, 0x1c
c0001850: bne        $v0, $zero, -0x24e
c0001854: lui        $a0, 0xc003
c0001858: lui        $a2, 0xc003
c000185c: addiu      $a0, $a0, 0x3cb4
c0001860: addiu      $a1, $zero, 0x159
c0001864: jal        0x7d74
c0001868: addiu      $a2, $a2, 0x3cd4
c000186c: b16        -0x264
c000186e: lui        $v0, 0xcf80
c0001872: lui        $a0, 0xc003
c0001876: lui        $a2, 0xc003
c000187a: addiu      $a0, $a0, 0x3cb4
c000187e: addiu      $a1, $zero, 0x277
c0001882: jal        0x7d74
c0001886: addiu      $a2, $a2, 0x3cd4
c000188a: lui        $v0, 0xcf80
c000188e: li16       $v1, 1
c0001890: sw         $v1, 0x660($v0)
c0001894: sw         $v1, 0x670($v0)
c0001898: sw         $v1, 0xcd8($v0)
c000189c: addiu      $a0, $zero, 0xcd8
c00018a0: move       $a1, $zero
c00018a2: jals       0x8860
c00018a6: li16       $a2, 1
c00018a8: bne        $v0, $zero, -0x1c8
c00018ac: lui        $a0, 0xc003
c00018b0: lui        $a2, 0xc003
c00018b4: addiu      $a0, $a0, 0x3cb4
c00018b8: addiu      $a1, $zero, 0x289
c00018bc: jal        0x7d74
c00018c0: addiu      $a2, $a2, 0x3cd4
c00018c4: b16        -0x1de
c00018c6: lui        $v0, 0xcf80
c00018ca: jals       0x4868
c00018ce: nop        
c00018d0: lw         $v0, 0x138($s0)
c00018d4: andi16     $v1, $v0, 4
c00018d6: beqz       $v1, -0x1a2
c00018da: andi16     $v0, $v0, 8
c00018dc: b16        -0x1a0
c00018de: li16       $v1, 8
c00018e0: lw         $a1, -0xdac($gp)
c00018e4: lui        $a0, 0x7001
c00018e8: lwm16      $s0, $ra, 0x10($sp)
c00018ea: addiu      $a0, $a0, 0x1045
c00018ee: j          0x1e90
c00018f2: addiusp    0x18
c00018f4: lw         $v0, -0x1540($gp)
c00018f8: addiusp    -0x18
c00018fa: andi16     $v0, $v0, 2
c00018fc: bne        $v0, $zero, 0xd2
c0001900: sw         $ra, 0x14($sp)
c0001902: lw         $v0, -0xdbc($gp)
c0001906: addiu      $v1, $zero, -8
c000190a: and16      $v0, $v1
c000190c: ori        $v0, $v0, 1
c0001910: jal        0x14f28
c0001914: sw         $v0, -0xdbc($gp)
c0001918: lui        $v0, 0x8000
c000191c: addiu      $v1, $v0, 0x800
c0001920: cache      1, ($v0)
c0001924: addiur2    $v0, $v0, 0x10
c0001926: bne        $v0, $v1, -0xa
c000192a: nop        
c000192c: lui        $v0, 0xbfc0
c0001930: li16       $v1, 1
c0001932: sw         $v1, 0x1800($v0)
c0001936: ehb        
c000193a: sync       0
c000193e: move       $a0, $zero
c0001940: lw         $v0, 0x1800($v0)
c0001944: lui        $v0, 0xcf80
c0001948: lw16       $v0, 0x20($v0)
c000194a: jals       0x32fc
c000194e: nop        
c0001950: jals       0x3360
c0001954: li16       $a0, 4
c0001956: jals       0x549c
c000195a: nop        
c000195c: lw         $v0, -0x1040($gp)
c0001960: lw         $a0, 0x164($v0)
c0001964: addiur2    $v1, $a0, 1
c0001966: beqz16     $v1, 0x7c
c0001968: sw         $v1, 0x164($v0)
c000196c: addiu      $a0, $zero, -0x10
c0001970: addiu      $v1, $v0, 0x22f
c0001974: and16      $v1, $a0
c0001976: and16      $v0, $a0
c0001978: beq        $v1, $v0, 0xe
c000197c: nop        
c000197e: cache      0x15, ($v0)
c0001982: addiur2    $v0, $v0, 0x10
c0001984: bne        $v1, $v0, -0xa
c0001988: nop        
c000198a: lui        $v0, 0xbfc0
c000198e: li16       $v1, 1
c0001990: sw         $v1, 0x1800($v0)
c0001994: ehb        
c0001998: sync       0
c000199c: lw         $a0, -0x1040($gp)
c00019a0: addiu      $a1, $zero, -0x10
c00019a4: lw         $v0, 0x1800($v0)
c00019a8: addiu      $v1, $a0, 0x170
c00019ac: addiu      $v0, $a0, 0x160
c00019b0: and16      $v1, $a1
c00019b2: and16      $v0, $a1
c00019b4: lui        $a1, 0xcf80
c00019b8: lw16       $a1, 0x20($a1)
c00019ba: beq        $v1, $v0, 0x10
c00019be: sb         $zero, 0x160($a0)
c00019c2: cache      0x15, ($v0)
c00019c6: addiur2    $v0, $v0, 0x10
c00019c8: bne        $v1, $v0, -0xa
c00019cc: nop        
c00019ce: lw         $ra, 0x14($sp)
c00019d0: jraddiusp  0x18
c00019d2: lui        $a0, 0x7000
c00019d6: jal        0x1c98
c00019da: addiu      $a0, $a0, 0x1090
c00019de: b16        -0xda
c00019e0: lw         $v0, -0xdbc($gp)
c00019e4: addius5    $a0, 2
c00019e6: b16        -0x7c
c00019e8: sw         $a0, 0x164($v0)
c00019ec: lw         $v0, -0x1540($gp)
c00019f0: addiusp    -0x18
c00019f2: andi16     $v0, $v0, 2
c00019f4: bnez16     $v0, 0xa
c00019f6: sw         $ra, 0x14($sp)
c00019f8: lw         $ra, 0x14($sp)
c00019fa: j          0x140f8
c00019fe: addiusp    0x18
c0001a00: lui        $a0, 0x7000
c0001a04: jal        0x1c98
c0001a08: addiu      $a0, $a0, 0x1091
c0001a0c: lw         $ra, 0x14($sp)
c0001a0e: j          0x140f8
c0001a12: addiusp    0x18
c0001a14: lw16       $a3, ($a1)
c0001a16: .word 8c01fc00
c0001a1a: addiu      $v0, $zero, -2
c0001a1e: and        $v0, $t4, $v0
c0001a22: .word 4c00fc02
c0001a26: ehb        
c0001a2a: lui        $v0, 0xcf80
c0001a2e: lw         $t6, 0x160($v0)
c0001a32: lw         $t7, 0x164($v0)
c0001a36: xor        $v1, $t6, $t7
c0001a3a: bgez       $v1, 0x10
c0001a3e: lw         $t0, -0x1540($gp)
c0001a42: lw         $t6, 0x160($v0)
c0001a46: lw         $t7, 0x164($v0)
c0001a4a: lui        $v0, 0xcf80
c0001a4e: lw         $a2, 0x130($v0)
c0001a52: lw         $v0, 0x1290($v0)
c0001a56: andi16     $v0, $v0, 1
c0001a58: bne        $v0, $zero, 0x1be
c0001a5c: ext        $a2, $a2, 9, 1
c0001a60: andi       $t0, $t0, 1
c0001a64: beqz       $t0, 0xd6
c0001a68: move       $v0, $zero
c0001a6a: lw         $t3, -0x151c($gp)
c0001a6e: lw         $t5, 0x10($t3)
c0001a72: lw         $t8, 0x1b8($t3)
c0001a76: beqz       $t5, 0xc4
c0001a7a: lw         $t0, 8($t3)
c0001a7e: sll        $v1, $t0, 2
c0001a82: addu       $t2, $t5, $v1
c0001a86: addiu      $t1, $t0, 1
c0001a8a: beq        $t1, $t8, 0xca
c0001a8e: sw         $a3, ($t2)
c0001a92: sll        $a2, $a2, 0x10
c0001a96: addiur2    $v1, $v1, 4
c0001a98: andi       $t1, $t7, 0xffff
c0001a9c: or         $t1, $a2, $t1
c0001aa0: addu       $v1, $t5, $v1
c0001aa4: addius5    $t0, 2
c0001aa6: move       $a2, $t6
c0001aa8: beq        $t8, $t0, 0xf8
c0001aac: sw         $t1, ($v1)
c0001ab0: sll        $t1, $t0, 2
c0001ab4: addiu      $v1, $t0, 1
c0001ab8: addu       $t0, $t5, $t1
c0001abc: ext        $a3, $a3, 0x10, 4
c0001ac0: beq        $t8, $v1, 0x120
c0001ac4: sw         $a2, ($t0)
c0001ac8: beqzc      $a3, 0x62
c0001acc: addiu      $t0, $zero, 1
c0001ad0: lui        $t6, 0xbfc0
c0001ad4: addiu      $t9, $zero, 1
c0001ad8: b16        0xa
c0001ada: lui        $t7, 0xcf80
c0001ade: addiur2    $a3, $a3, -1
c0001ae0: beqzc      $a3, 0x4a
c0001ae4: sll16      $a2, $v1, 2
c0001ae6: sltu       $t2, $t0, $a0
c0001aea: addu       $a2, $t5, $a2
c0001aee: addiur2    $v1, $v1, 1
c0001af0: beqz       $t2, 8
c0001af4: move       $t1, $zero
c0001af6: lwxs       $t1, $t0($a1)
c0001afa: addius5    $t0, 1
c0001afc: bne        $v1, $t8, -0x22
c0001b00: sw         $t1, ($a2)
c0001b04: sw         $zero, 8($t3)
c0001b08: sw         $t9, 0x1800($t6)
c0001b0c: ehb        
c0001b10: sync       0
c0001b14: lw         $v0, 0xc($t3)
c0001b18: addiur2    $a3, $a3, -1
c0001b1a: lw         $v1, 0x1800($t6)
c0001b1e: lw         $v1, 0x20($t7)
c0001b22: addiur2    $v0, $v0, 1
c0001b24: sw         $v0, 0xc($t3)
c0001b28: move       $v1, $zero
c0001b2a: bnez16     $a3, -0x48
c0001b2c: li16       $v0, 1
c0001b2e: beqzc      $v0, 8
c0001b32: li16       $v0, 1
c0001b34: sb         $v0, -0xea4($gp)
c0001b38: li16       $v0, 1
c0001b3a: sw         $v1, 8($t3)
c0001b3e: .word 8c00fc00
c0001b42: addiu      $v1, $zero, -2
c0001b46: and16      $a0, $v1
c0001b48: andi       $v1, $t4, 1
c0001b4c: or16       $v1, $a0
c0001b4e: .word 6c00fc02
c0001b52: ehb        
c0001b56: jrc        $ra
c0001b58: lui        $v1, 0xbfc0
c0001b5c: li16       $v0, 1
c0001b5e: sw         $zero, 8($t3)
c0001b62: sw         $v0, 0x1800($v1)
c0001b66: ehb        
c0001b6a: sync       0
c0001b6e: lw         $v0, 0xc($t3)
c0001b72: lw         $v1, 0x1800($v1)
c0001b76: lui        $v1, 0xcf80
c0001b7a: lw16       $v1, 0x20($v1)
c0001b7c: sll        $a2, $a2, 0x10
c0001b80: move       $v1, $zero
c0001b82: andi       $t1, $t7, 0xffff
c0001b86: addiur2    $v0, $v0, 1
c0001b88: or         $t1, $a2, $t1
c0001b8c: addu       $v1, $t5, $v1
c0001b90: addiu      $t0, $zero, 1
c0001b94: sw         $v0, 0xc($t3)
c0001b98: move       $a2, $t6
c0001b9a: li16       $v0, 1
c0001b9c: bne        $t8, $t0, -0xf0
c0001ba0: sw         $t1, ($v1)
c0001ba4: lui        $v1, 0xbfc0
c0001ba8: li16       $v0, 1
c0001baa: sw         $zero, 8($t3)
c0001bae: sw         $v0, 0x1800($v1)
c0001bb2: ehb        
c0001bb6: sync       0
c0001bba: lw         $v0, 0xc($t3)
c0001bbe: lw         $v1, 0x1800($v1)
c0001bc2: move       $t1, $zero
c0001bc4: lui        $v1, 0xcf80
c0001bc8: lw16       $v1, 0x20($v1)
c0001bca: addiur2    $v0, $v0, 1
c0001bcc: addu       $t0, $t5, $t1
c0001bd0: li16       $v1, 1
c0001bd2: sw         $v0, 0xc($t3)
c0001bd6: ext        $a3, $a3, 0x10, 4
c0001bda: li16       $v0, 1
c0001bdc: bne        $t8, $v1, -0x118
c0001be0: sw         $a2, ($t0)
c0001be4: lui        $v0, 0xbfc0
c0001be8: li16       $v1, 1
c0001bea: sw         $zero, 8($t3)
c0001bee: sw         $v1, 0x1800($v0)
c0001bf2: ehb        
c0001bf6: sync       0
c0001bfa: lw         $a2, 0xc($t3)
c0001bfe: lw         $v0, 0x1800($v0)
c0001c02: lui        $v0, 0xcf80
c0001c06: lw16       $v0, 0x20($v0)
c0001c08: addiur2    $a2, $a2, 1
c0001c0a: move       $v1, $zero
c0001c0c: li16       $v0, 1
c0001c0e: bne        $a3, $zero, -0x146
c0001c12: sw         $a2, 0xc($t3)
c0001c16: b16        -0xe4
c0001c18: li16       $v0, 1
c0001c1a: ori        $a2, $a2, 2
c0001c1e: b16        -0x1c0
c0001c20: andi16     $a2, $a2, 0xffff
c0001c22: nop        
c0001c24: lw         $v0, -0x151c($gp)
c0001c28: lw         $v1, -0x1540($gp)
c0001c2c: addiusp    -0x28
c0001c2e: swm16      $s0, $ra, -0x20($sp)
c0001c30: lw16       $v0, ($v0)
c0001c32: beq        $v1, $v0, 0xc
c0001c36: nop        
c0001c38: sw         $v0, -0x1540($gp)
c0001c3c: li16       $v0, 1
c0001c3e: sb         $v0, -0xea4($gp)
c0001c42: lui        $v0, 0x9fc0
c0001c46: addiu      $v0, $v0, 0x2c31
c0001c4a: jalrs16    $v0
c0001c4c: li16       $a0, 1
c0001c4e: lw         $v0, -0x1540($gp)
c0001c52: andi16     $v0, $v0, 2
c0001c54: bnez16     $v0, 8
c0001c56: lw         $v0, -0x1040($gp)
c0001c5a: lwm16      $s0, $ra, -0x20($sp)
c0001c5c: jraddiusp  0x28
c0001c5e: lui        $s0, 0x7001
c0001c62: addiu      $v1, $s0, 0x105b
c0001c66: li16       $a0, 2
c0001c68: lw         $v0, 0x164($v0)
c0001c6c: addiur1sp  $a1, 0x18
c0001c6e: sw         $v1, 0x18($sp)
c0001c70: jal        0x1a14
c0001c74: sw         $v0, 0x1c($sp)
c0001c78: beqz16     $v0, -0x20
c0001c7a: lw         $v0, -0x1040($gp)
c0001c7e: addiu      $s0, $s0, 0x105c
c0001c82: li16       $a0, 2
c0001c84: addiur1sp  $a1, 0x10
c0001c86: lw         $v0, 0x164($v0)
c0001c8a: sw         $s0, 0x10($sp)
c0001c8c: jal        0x1a14
c0001c90: sw         $v0, 0x14($sp)
c0001c94: b16        -0x3c
c0001c96: nop        
c0001c98: addiusp    -0x20
c0001c9a: sw         $ra, 0x1c($sp)
c0001c9c: .word 0c01fc00
c0001ca0: addiu      $v0, $zero, -2
c0001ca4: and        $v0, $t0, $v0
c0001ca8: .word 4c00fc02
c0001cac: ehb        
c0001cb0: lui        $v1, 0xcf80
c0001cb4: lw         $t2, 0x160($v1)
c0001cb8: lw         $t3, 0x164($v1)
c0001cbc: xor        $a1, $t2, $t3
c0001cc0: bgez       $a1, 0x10
c0001cc4: lw         $v0, -0x1540($gp)
c0001cc8: lw         $t2, 0x160($v1)
c0001ccc: lw         $t3, 0x164($v1)
c0001cd0: lui        $v1, 0xcf80
c0001cd4: lw         $t1, 0x130($v1)
c0001cd8: lw         $v1, 0x1290($v1)
c0001cdc: andi16     $v1, $v1, 1
c0001cde: bne        $v1, $zero, 0x1a2
c0001ce2: ext        $t1, $t1, 9, 1
c0001ce6: andi16     $v0, $v0, 1
c0001ce8: beqz       $v0, 0xaa
c0001cec: move       $t4, $zero
c0001cee: lw         $a1, -0x151c($gp)
c0001cf2: lw16       $a2, 0x10($a1)
c0001cf4: lw         $a3, 0x1b8($a1)
c0001cf8: beqz       $a2, 0x9a
c0001cfc: lw16       $v0, 8($a1)
c0001cfe: sll16      $v1, $v0, 2
c0001d00: addu       $t6, $a2, $v1
c0001d04: addiu      $t5, $v0, 1
c0001d08: beq        $a3, $t5, 0xca
c0001d0c: sw         $a0, ($t6)
c0001d10: addiur2    $v1, $v1, 4
c0001d12: sll        $t1, $t1, 0x10
c0001d16: andi       $t3, $t3, 0xffff
c0001d1a: or         $t1, $t1, $t3
c0001d1e: addu16     $v1, $a2, $v1
c0001d20: addius5    $v0, 2
c0001d22: beq        $v0, $a3, 0xf2
c0001d26: sw         $t1, ($v1)
c0001d2a: sll16      $v1, $v0, 2
c0001d2c: addu16     $v1, $a2, $v1
c0001d2e: addiur2    $v0, $v0, 1
c0001d30: ext        $a0, $a0, 0x10, 4
c0001d34: beq        $a3, $v0, 0x11a
c0001d38: sw         $t2, ($v1)
c0001d3c: beqzc      $a0, 0x46
c0001d40: lui        $t1, 0xbfc0
c0001d44: addiu      $t3, $zero, 1
c0001d48: b16        0xa
c0001d4a: lui        $t2, 0xcf80
c0001d4e: addiur2    $a0, $a0, -1
c0001d50: beqzc      $a0, 0x32
c0001d54: sll16      $v1, $v0, 2
c0001d56: addu16     $v1, $a2, $v1
c0001d58: addiur2    $v0, $v0, 1
c0001d5a: bne        $a3, $v0, -0x10
c0001d5e: sw16       $zero, ($v1)
c0001d60: sw16       $zero, 8($a1)
c0001d62: sw         $t3, 0x1800($t1)
c0001d66: ehb        
c0001d6a: sync       0
c0001d6e: lw16       $v1, 0xc($a1)
c0001d70: addiur2    $a0, $a0, -1
c0001d72: lw         $v0, 0x1800($t1)
c0001d76: addiu      $t4, $zero, 1
c0001d7a: addiur2    $v1, $v1, 1
c0001d7c: lw         $v0, 0x20($t2)
c0001d80: move       $v0, $zero
c0001d82: bnez16     $a0, -0x30
c0001d84: sw16       $v1, 0xc($a1)
c0001d86: beqz       $t4, 0xa
c0001d8a: li16       $v1, 1
c0001d8c: sb         $v1, -0xea4($gp)
c0001d90: addiu      $t4, $zero, 1
c0001d94: sw16       $v0, 8($a1)
c0001d96: .word 4c00fc00
c0001d9a: addiu      $v1, $zero, -2
c0001d9e: and16      $v0, $v1
c0001da0: andi       $t0, $t0, 1
c0001da4: or         $t0, $v0, $t0
c0001da8: .word 0c01fc02
c0001dac: ehb        
c0001db0: beqz       $t4, 0x20
c0001db4: lw         $ra, 0x1c($sp)
c0001db6: lw         $v0, -0x1040($gp)
c0001dba: li16       $a0, 2
c0001dbc: lw         $v1, 0x164($v0)
c0001dc0: lui        $v0, 0x7001
c0001dc4: addiu      $v0, $v0, 0x105c
c0001dc8: swp        $v0, 0x10($sp)
c0001dcc: jals       0x1a14
c0001dd0: addiur1sp  $a1, 0x10
c0001dd2: lw         $ra, 0x1c($sp)
c0001dd4: jraddiusp  0x20
c0001dd6: lui        $v1, 0xbfc0
c0001dda: li16       $v0, 1
c0001ddc: sw16       $zero, 8($a1)
c0001dde: sw         $v0, 0x1800($v1)
c0001de2: ehb        
c0001de6: sync       0
c0001dea: lw16       $v0, 0xc($a1)
c0001dec: lw         $v1, 0x1800($v1)
c0001df0: lui        $v1, 0xcf80
c0001df4: lw16       $v1, 0x20($v1)
c0001df6: addiur2    $v0, $v0, 1
c0001df8: move       $v1, $zero
c0001dfa: sll        $t1, $t1, 0x10
c0001dfe: andi       $t3, $t3, 0xffff
c0001e02: sw16       $v0, 0xc($a1)
c0001e04: or         $t1, $t1, $t3
c0001e08: addu16     $v1, $a2, $v1
c0001e0a: li16       $v0, 1
c0001e0c: addiu      $t4, $zero, 1
c0001e10: bne        $v0, $a3, -0xea
c0001e14: sw         $t1, ($v1)
c0001e18: lui        $v1, 0xbfc0
c0001e1c: li16       $v0, 1
c0001e1e: sw16       $zero, 8($a1)
c0001e20: sw         $v0, 0x1800($v1)
c0001e24: ehb        
c0001e28: sync       0
c0001e2c: lw16       $v0, 0xc($a1)
c0001e2e: lw         $v1, 0x1800($v1)
c0001e32: lui        $v1, 0xcf80
c0001e36: lw16       $v1, 0x20($v1)
c0001e38: addiur2    $v0, $v0, 1
c0001e3a: move       $v1, $zero
c0001e3c: sw16       $v0, 0xc($a1)
c0001e3e: addu16     $v1, $a2, $v1
c0001e40: li16       $v0, 1
c0001e42: addiu      $t4, $zero, 1
c0001e46: ext        $a0, $a0, 0x10, 4
c0001e4a: bne        $a3, $v0, -0x112
c0001e4e: sw         $t2, ($v1)
c0001e52: lui        $v0, 0xbfc0
c0001e56: li16       $v1, 1
c0001e58: sw16       $zero, 8($a1)
c0001e5a: sw         $v1, 0x1800($v0)
c0001e5e: ehb        
c0001e62: sync       0
c0001e66: lw16       $v1, 0xc($a1)
c0001e68: lw         $v0, 0x1800($v0)
c0001e6c: lui        $v0, 0xcf80
c0001e70: lw16       $v0, 0x20($v0)
c0001e72: addiur2    $v1, $v1, 1
c0001e74: addiu      $t4, $zero, 1
c0001e78: move       $v0, $zero
c0001e7a: bne        $a0, $zero, -0x13e
c0001e7e: sw16       $v1, 0xc($a1)
c0001e80: b16        -0xf6
c0001e82: li16       $v1, 1
c0001e84: ori        $t1, $t1, 2
c0001e88: b16        -0x1a4
c0001e8a: andi       $t1, $t1, 0xffff
c0001e8e: nop        
c0001e90: addiusp    -0x20
c0001e92: sw         $ra, 0x1c($sp)
c0001e94: .word 2c01fc00
c0001e98: addiu      $v0, $zero, -2
c0001e9c: and        $v0, $t1, $v0
c0001ea0: .word 4c00fc02
c0001ea4: ehb        
c0001ea8: lui        $v1, 0xcf80
c0001eac: lw         $t2, 0x160($v1)
c0001eb0: lw         $t3, 0x164($v1)
c0001eb4: xor        $a2, $t2, $t3
c0001eb8: bgez       $a2, 0x10
c0001ebc: lw         $v0, -0x1540($gp)
c0001ec0: lw         $t2, 0x160($v1)
c0001ec4: lw         $t3, 0x164($v1)
c0001ec8: lui        $v1, 0xcf80
c0001ecc: lw         $t5, 0x130($v1)
c0001ed0: lw         $v1, 0x1290($v1)
c0001ed4: andi16     $v1, $v1, 1
c0001ed6: bne        $v1, $zero, 0x1a4
c0001eda: ext        $t5, $t5, 9, 1
c0001ede: andi16     $v0, $v0, 1
c0001ee0: beqz       $v0, 0xac
c0001ee4: move       $t4, $zero
c0001ee6: lw         $a2, -0x151c($gp)
c0001eea: lw16       $a3, 0x10($a2)
c0001eec: lw         $t0, 0x1b8($a2)
c0001ef0: beqz       $a3, 0x9c
c0001ef4: lw16       $v0, 8($a2)
c0001ef6: sll16      $v1, $v0, 2
c0001ef8: addu       $t7, $a3, $v1
c0001efc: addiu      $t6, $v0, 1
c0001f00: beq        $t0, $t6, 0xcc
c0001f04: sw         $a0, ($t7)
c0001f08: addiur2    $v1, $v1, 4
c0001f0a: sll        $t5, $t5, 0x10
c0001f0e: andi       $t3, $t3, 0xffff
c0001f12: or         $t5, $t5, $t3
c0001f16: addu16     $v1, $a3, $v1
c0001f18: addius5    $v0, 2
c0001f1a: beq        $t0, $v0, 0xf4
c0001f1e: sw         $t5, ($v1)
c0001f22: sll16      $v1, $v0, 2
c0001f24: addu16     $v1, $a3, $v1
c0001f26: addiur2    $v0, $v0, 1
c0001f28: ext        $a0, $a0, 0x10, 4
c0001f2c: beq        $t0, $v0, 0x11c
c0001f30: sw         $t2, ($v1)
c0001f34: beqzc      $a0, 0x48
c0001f38: lui        $t2, 0xbfc0
c0001f3c: addiu      $t5, $zero, 1
c0001f40: b16        0xa
c0001f42: lui        $t3, 0xcf80
c0001f46: addiur2    $a0, $a0, -1
c0001f48: beqz16     $a0, 0x36
c0001f4a: move       $a1, $zero
c0001f4c: sll16      $v1, $v0, 2
c0001f4e: addu16     $v1, $a3, $v1
c0001f50: addiur2    $v0, $v0, 1
c0001f52: bne        $t0, $v0, -0x10
c0001f56: sw16       $a1, ($v1)
c0001f58: sw16       $zero, 8($a2)
c0001f5a: sw         $t5, 0x1800($t2)
c0001f5e: ehb        
c0001f62: sync       0
c0001f66: lw16       $v1, 0xc($a2)
c0001f68: addiur2    $a0, $a0, -1
c0001f6a: lw         $v0, 0x1800($t2)
c0001f6e: addiu      $t4, $zero, 1
c0001f72: addiur2    $v1, $v1, 1
c0001f74: lw         $v0, 0x20($t3)
c0001f78: move       $a1, $zero
c0001f7a: move       $v0, $zero
c0001f7c: bnez16     $a0, -0x32
c0001f7e: sw16       $v1, 0xc($a2)
c0001f80: beqz       $t4, 0xa
c0001f84: li16       $v1, 1
c0001f86: sb         $v1, -0xea4($gp)
c0001f8a: addiu      $t4, $zero, 1
c0001f8e: sw16       $v0, 8($a2)
c0001f90: .word 4c00fc00
c0001f94: addiu      $v1, $zero, -2
c0001f98: and16      $v0, $v1
c0001f9a: andi       $t1, $t1, 1
c0001f9e: or         $t1, $v0, $t1
c0001fa2: .word 2c01fc02
c0001fa6: ehb        
c0001faa: beqz       $t4, 0x20
c0001fae: lw         $ra, 0x1c($sp)
c0001fb0: lw         $v0, -0x1040($gp)
c0001fb4: li16       $a0, 2
c0001fb6: lw         $v1, 0x164($v0)
c0001fba: lui        $v0, 0x7001
c0001fbe: addiu      $v0, $v0, 0x105c
c0001fc2: swp        $v0, 0x10($sp)
c0001fc6: jals       0x1a14
c0001fca: addiur1sp  $a1, 0x10
c0001fcc: lw         $ra, 0x1c($sp)
c0001fce: jraddiusp  0x20
c0001fd0: lui        $v1, 0xbfc0
c0001fd4: li16       $v0, 1
c0001fd6: sw16       $zero, 8($a2)
c0001fd8: sw         $v0, 0x1800($v1)
c0001fdc: ehb        
c0001fe0: sync       0
c0001fe4: lw16       $v0, 0xc($a2)
c0001fe6: lw         $v1, 0x1800($v1)
c0001fea: lui        $v1, 0xcf80
c0001fee: lw16       $v1, 0x20($v1)
c0001ff0: addiur2    $v0, $v0, 1
c0001ff2: move       $v1, $zero
c0001ff4: sll        $t5, $t5, 0x10
c0001ff8: andi       $t3, $t3, 0xffff
c0001ffc: sw16       $v0, 0xc($a2)
c0001ffe: or         $t5, $t5, $t3
c0002002: addu16     $v1, $a3, $v1
c0002004: li16       $v0, 1
c0002006: addiu      $t4, $zero, 1
c000200a: bne        $t0, $v0, -0xec
c000200e: sw         $t5, ($v1)
c0002012: lui        $v1, 0xbfc0
c0002016: li16       $v0, 1
c0002018: sw16       $zero, 8($a2)
c000201a: sw         $v0, 0x1800($v1)
c000201e: ehb        
c0002022: sync       0
c0002026: lw16       $v0, 0xc($a2)
c0002028: lw         $v1, 0x1800($v1)
c000202c: lui        $v1, 0xcf80
c0002030: lw16       $v1, 0x20($v1)
c0002032: addiur2    $v0, $v0, 1
c0002034: move       $v1, $zero
c0002036: sw16       $v0, 0xc($a2)
c0002038: addu16     $v1, $a3, $v1
c000203a: li16       $v0, 1
c000203c: addiu      $t4, $zero, 1
c0002040: ext        $a0, $a0, 0x10, 4
c0002044: bne        $t0, $v0, -0x114
c0002048: sw         $t2, ($v1)
c000204c: lui        $v0, 0xbfc0
c0002050: li16       $v1, 1
c0002052: sw16       $zero, 8($a2)
c0002054: sw         $v1, 0x1800($v0)
c0002058: ehb        
c000205c: sync       0
c0002060: lw16       $v1, 0xc($a2)
c0002062: lw         $v0, 0x1800($v0)
c0002066: lui        $v0, 0xcf80
c000206a: lw16       $v0, 0x20($v0)
c000206c: addiur2    $v1, $v1, 1
c000206e: addiu      $t4, $zero, 1
c0002072: move       $v0, $zero
c0002074: bne        $a0, $zero, -0x140
c0002078: sw16       $v1, 0xc($a2)
c000207a: b16        -0xf6
c000207c: li16       $v1, 1
c000207e: ori        $t5, $t5, 2
c0002082: b16        -0x1a6
c0002084: andi       $t5, $t5, 0xffff
c0002088: addiusp    -0x30
c000208a: sw         $ra, 0x2c($sp)
c000208c: swp        $a0, 0x10($sp)
c0002090: sw         $a2, 0x18($sp)
c0002092: .word 6c01fc00
c0002096: addiu      $v0, $zero, -2
c000209a: and        $v0, $t3, $v0
c000209e: .word 4c00fc02
c00020a2: ehb        
c00020a6: lui        $v1, 0xcf80
c00020aa: lw         $a2, 0x160($v1)
c00020ae: lw         $a3, 0x164($v1)
c00020b2: xor        $a1, $a2, $a3
c00020b6: bgez       $a1, 0x10
c00020ba: lw         $v0, -0x1540($gp)
c00020be: lw         $a2, 0x160($v1)
c00020c2: lw         $a3, 0x164($v1)
c00020c6: lui        $v1, 0xcf80
c00020ca: lw         $a1, 0x130($v1)
c00020ce: lw         $v1, 0x1290($v1)
c00020d2: andi16     $v1, $v1, 1
c00020d4: bne        $v1, $zero, 0x1ce
c00020d8: ext        $a1, $a1, 9, 1
c00020dc: andi16     $v0, $v0, 1
c00020de: beqz       $v0, 0xc8
c00020e2: move       $t4, $zero
c00020e4: lw         $t0, -0x151c($gp)
c00020e8: lw         $t1, 0x10($t0)
c00020ec: lw         $t2, 0x1b8($t0)
c00020f0: beqz       $t1, 0xb6
c00020f4: lw         $v0, 8($t0)
c00020f8: sll16      $v1, $v0, 2
c00020fa: addu       $t6, $t1, $v1
c00020fe: addiu      $t5, $v0, 1
c0002102: beq        $t2, $t5, 0xe4
c0002106: sw         $a0, ($t6)
c000210a: addiur2    $v1, $v1, 4
c000210c: sll        $a1, $a1, 0x10
c0002110: andi16     $a3, $a3, 0xffff
c0002112: or16       $a1, $a3
c0002114: addu       $v1, $t1, $v1
c0002118: addius5    $v0, 2
c000211a: beq        $t2, $v0, 0x110
c000211e: sw16       $a1, ($v1)
c0002120: sll16      $v1, $v0, 2
c0002122: addu       $v1, $t1, $v1
c0002126: addiur2    $v0, $v0, 1
c0002128: ext        $a0, $a0, 0x10, 4
c000212c: beq        $t2, $v0, 0x13e
c0002130: sw16       $a2, ($v1)
c0002132: beqzc      $a0, 0x62
c0002136: li16       $a2, 1
c0002138: addiu      $t6, $sp, 0x10
c000213c: lui        $t5, 0xbfc0
c0002140: addiu      $t8, $zero, 1
c0002144: b16        0xa
c0002146: lui        $t7, 0xcf80
c000214a: addiur2    $a0, $a0, -1
c000214c: beqzc      $a0, 0x48
c0002150: sll16      $v1, $v0, 2
c0002152: sltiu      $a1, $a2, 3
c0002156: addu       $v1, $t1, $v1
c000215a: addiur2    $v0, $v0, 1
c000215c: beqz16     $a1, 8
c000215e: move       $a3, $zero
c0002160: lwxs       $a3, $a2($t6)
c0002164: addiur2    $a2, $a2, 1
c0002166: bne        $t2, $v0, -0x20
c000216a: sw16       $a3, ($v1)
c000216c: sw         $zero, 8($t0)
c0002170: sw         $t8, 0x1800($t5)
c0002174: ehb        
c0002178: sync       0
c000217c: lw         $v1, 0xc($t0)
c0002180: addiur2    $a0, $a0, -1
c0002182: lw         $v0, 0x1800($t5)
c0002186: addiu      $t4, $zero, 1
c000218a: addiur2    $v1, $v1, 1
c000218c: lw         $v0, 0x20($t7)
c0002190: move       $v0, $zero
c0002192: bnez16     $a0, -0x44
c0002194: sw         $v1, 0xc($t0)
c0002198: beqz       $t4, 0xa
c000219c: li16       $v1, 1
c000219e: sb         $v1, -0xea4($gp)
c00021a2: addiu      $t4, $zero, 1
c00021a6: sw         $v0, 8($t0)
c00021aa: .word 4c00fc00
c00021ae: addiu      $v1, $zero, -2
c00021b2: and16      $v0, $v1
c00021b4: andi       $t3, $t3, 1
c00021b8: or         $t3, $v0, $t3
c00021bc: .word 6c01fc02
c00021c0: ehb        
c00021c4: beqz       $t4, 0x20
c00021c8: lw         $ra, 0x2c($sp)
c00021ca: lw         $v0, -0x1040($gp)
c00021ce: li16       $a0, 2
c00021d0: lw         $v1, 0x164($v0)
c00021d4: lui        $v0, 0x7001
c00021d8: addiu      $v0, $v0, 0x105c
c00021dc: swp        $v0, 0x1c($sp)
c00021e0: jals       0x1a14
c00021e4: addiur1sp  $a1, 0x1c
c00021e6: lw         $ra, 0x2c($sp)
c00021e8: jraddiusp  0x30
c00021ea: lui        $v1, 0xbfc0
c00021ee: li16       $v0, 1
c00021f0: sw         $zero, 8($t0)
c00021f4: sw         $v0, 0x1800($v1)
c00021f8: ehb        
c00021fc: sync       0
c0002200: lw         $v0, 0xc($t0)
c0002204: lw         $v1, 0x1800($v1)
c0002208: lui        $v1, 0xcf80
c000220c: lw16       $v1, 0x20($v1)
c000220e: addiur2    $v0, $v0, 1
c0002210: move       $v1, $zero
c0002212: sll        $a1, $a1, 0x10
c0002216: andi16     $a3, $a3, 0xffff
c0002218: sw         $v0, 0xc($t0)
c000221c: or16       $a1, $a3
c000221e: addu       $v1, $t1, $v1
c0002222: li16       $v0, 1
c0002224: addiu      $t4, $zero, 1
c0002228: bne        $t2, $v0, -0x10c
c000222c: sw16       $a1, ($v1)
c000222e: lui        $v1, 0xbfc0
c0002232: li16       $v0, 1
c0002234: sw         $zero, 8($t0)
c0002238: sw         $v0, 0x1800($v1)
c000223c: ehb        
c0002240: sync       0
c0002244: lw         $v0, 0xc($t0)
c0002248: lw         $v1, 0x1800($v1)
c000224c: lui        $v1, 0xcf80
c0002250: lw16       $v1, 0x20($v1)
c0002252: addiur2    $v0, $v0, 1
c0002254: move       $v1, $zero
c0002256: sw         $v0, 0xc($t0)
c000225a: addu       $v1, $t1, $v1
c000225e: li16       $v0, 1
c0002260: addiu      $t4, $zero, 1
c0002264: ext        $a0, $a0, 0x10, 4
c0002268: bne        $t2, $v0, -0x13a
c000226c: sw16       $a2, ($v1)
c000226e: lui        $v0, 0xbfc0
c0002272: li16       $v1, 1
c0002274: sw         $zero, 8($t0)
c0002278: sw         $v1, 0x1800($v0)
c000227c: ehb        
c0002280: sync       0
c0002284: lw         $v1, 0xc($t0)
c0002288: lw         $v0, 0x1800($v0)
c000228c: lui        $v0, 0xcf80
c0002290: lw16       $v0, 0x20($v0)
c0002292: addiur2    $v1, $v1, 1
c0002294: addiu      $t4, $zero, 1
c0002298: move       $v0, $zero
c000229a: bne        $a0, $zero, -0x168
c000229e: sw         $v1, 0xc($t0)
c00022a2: b16        -0x106
c00022a4: li16       $v1, 1
c00022a6: ori        $a1, $a1, 2
c00022aa: b16        -0x1d0
c00022ac: andi16     $a1, $a1, 0xffff
c00022ae: nop        
c00022b0: addiusp    -0x30
c00022b2: sw         $ra, 0x2c($sp)
c00022b4: swp        $a0, 0x10($sp)
c00022b8: swp        $a2, 0x18($sp)
c00022bc: .word 6c01fc00
c00022c0: addiu      $v0, $zero, -2
c00022c4: and        $v0, $t3, $v0
c00022c8: .word 4c00fc02
c00022cc: ehb        
c00022d0: lui        $v1, 0xcf80
c00022d4: lw         $a2, 0x160($v1)
c00022d8: lw         $a3, 0x164($v1)
c00022dc: xor        $a1, $a2, $a3
c00022e0: bgez       $a1, 0x10
c00022e4: lw         $v0, -0x1540($gp)
c00022e8: lw         $a2, 0x160($v1)
c00022ec: lw         $a3, 0x164($v1)
c00022f0: lui        $v1, 0xcf80
c00022f4: lw         $a1, 0x130($v1)
c00022f8: lw         $v1, 0x1290($v1)
c00022fc: andi16     $v1, $v1, 1
c00022fe: bne        $v1, $zero, 0x1ce
c0002302: ext        $a1, $a1, 9, 1
c0002306: andi16     $v0, $v0, 1
c0002308: beqz       $v0, 0xc8
c000230c: move       $t4, $zero
c000230e: lw         $t0, -0x151c($gp)
c0002312: lw         $t1, 0x10($t0)
c0002316: lw         $t2, 0x1b8($t0)
c000231a: beqz       $t1, 0xb6
c000231e: lw         $v0, 8($t0)
c0002322: sll16      $v1, $v0, 2
c0002324: addu       $t6, $t1, $v1
c0002328: addiu      $t5, $v0, 1
c000232c: beq        $t2, $t5, 0xe4
c0002330: sw         $a0, ($t6)
c0002334: addiur2    $v1, $v1, 4
c0002336: sll        $a1, $a1, 0x10
c000233a: andi16     $a3, $a3, 0xffff
c000233c: or16       $a1, $a3
c000233e: addu       $v1, $t1, $v1
c0002342: addius5    $v0, 2
c0002344: beq        $t2, $v0, 0x110
c0002348: sw16       $a1, ($v1)
c000234a: sll16      $v1, $v0, 2
c000234c: addu       $v1, $t1, $v1
c0002350: addiur2    $v0, $v0, 1
c0002352: ext        $a0, $a0, 0x10, 4
c0002356: beq        $t2, $v0, 0x13e
c000235a: sw16       $a2, ($v1)
c000235c: beqzc      $a0, 0x62
c0002360: li16       $a2, 1
c0002362: addiu      $t6, $sp, 0x10
c0002366: lui        $t5, 0xbfc0
c000236a: addiu      $t8, $zero, 1
c000236e: b16        0xa
c0002370: lui        $t7, 0xcf80
c0002374: addiur2    $a0, $a0, -1
c0002376: beqzc      $a0, 0x48
c000237a: sll16      $v1, $v0, 2
c000237c: sltiu      $a1, $a2, 4
c0002380: addu       $v1, $t1, $v1
c0002384: addiur2    $v0, $v0, 1
c0002386: beqz16     $a1, 8
c0002388: move       $a3, $zero
c000238a: lwxs       $a3, $a2($t6)
c000238e: addiur2    $a2, $a2, 1
c0002390: bne        $t2, $v0, -0x20
c0002394: sw16       $a3, ($v1)
c0002396: sw         $zero, 8($t0)
c000239a: sw         $t8, 0x1800($t5)
c000239e: ehb        
c00023a2: sync       0
c00023a6: lw         $v1, 0xc($t0)
c00023aa: addiur2    $a0, $a0, -1
c00023ac: lw         $v0, 0x1800($t5)
c00023b0: addiu      $t4, $zero, 1
c00023b4: addiur2    $v1, $v1, 1
c00023b6: lw         $v0, 0x20($t7)
c00023ba: move       $v0, $zero
c00023bc: bnez16     $a0, -0x44
c00023be: sw         $v1, 0xc($t0)
c00023c2: beqz       $t4, 0xa
c00023c6: li16       $v1, 1
c00023c8: sb         $v1, -0xea4($gp)
c00023cc: addiu      $t4, $zero, 1
c00023d0: sw         $v0, 8($t0)
c00023d4: .word 4c00fc00
c00023d8: addiu      $v1, $zero, -2
c00023dc: and16      $v0, $v1
c00023de: andi       $t3, $t3, 1
c00023e2: or         $t3, $v0, $t3
c00023e6: .word 6c01fc02
c00023ea: ehb        
c00023ee: beqz       $t4, 0x20
c00023f2: lw         $ra, 0x2c($sp)
c00023f4: lw         $v0, -0x1040($gp)
c00023f8: li16       $a0, 2
c00023fa: lw         $v1, 0x164($v0)
c00023fe: lui        $v0, 0x7001
c0002402: addiu      $v0, $v0, 0x105c
c0002406: swp        $v0, 0x20($sp)
c000240a: jals       0x1a14
c000240e: addiur1sp  $a1, 0x20
c0002410: lw         $ra, 0x2c($sp)
c0002412: jraddiusp  0x30
c0002414: lui        $v1, 0xbfc0
c0002418: li16       $v0, 1
c000241a: sw         $zero, 8($t0)
c000241e: sw         $v0, 0x1800($v1)
c0002422: ehb        
c0002426: sync       0
c000242a: lw         $v0, 0xc($t0)
c000242e: lw         $v1, 0x1800($v1)
c0002432: lui        $v1, 0xcf80
c0002436: lw16       $v1, 0x20($v1)
c0002438: addiur2    $v0, $v0, 1
c000243a: move       $v1, $zero
c000243c: sll        $a1, $a1, 0x10
c0002440: andi16     $a3, $a3, 0xffff
c0002442: sw         $v0, 0xc($t0)
c0002446: or16       $a1, $a3
c0002448: addu       $v1, $t1, $v1
c000244c: li16       $v0, 1
c000244e: addiu      $t4, $zero, 1
c0002452: bne        $t2, $v0, -0x10c
c0002456: sw16       $a1, ($v1)
c0002458: lui        $v1, 0xbfc0
c000245c: li16       $v0, 1
c000245e: sw         $zero, 8($t0)
c0002462: sw         $v0, 0x1800($v1)
c0002466: ehb        
c000246a: sync       0
c000246e: lw         $v0, 0xc($t0)
c0002472: lw         $v1, 0x1800($v1)
c0002476: lui        $v1, 0xcf80
c000247a: lw16       $v1, 0x20($v1)
c000247c: addiur2    $v0, $v0, 1
c000247e: move       $v1, $zero
c0002480: sw         $v0, 0xc($t0)
c0002484: addu       $v1, $t1, $v1
c0002488: li16       $v0, 1
c000248a: addiu      $t4, $zero, 1
c000248e: ext        $a0, $a0, 0x10, 4
c0002492: bne        $t2, $v0, -0x13a
c0002496: sw16       $a2, ($v1)
c0002498: lui        $v0, 0xbfc0
c000249c: li16       $v1, 1
c000249e: sw         $zero, 8($t0)
c00024a2: sw         $v1, 0x1800($v0)
c00024a6: ehb        
c00024aa: sync       0
c00024ae: lw         $v1, 0xc($t0)
c00024b2: lw         $v0, 0x1800($v0)
c00024b6: lui        $v0, 0xcf80
c00024ba: lw16       $v0, 0x20($v0)
c00024bc: addiur2    $v1, $v1, 1
c00024be: addiu      $t4, $zero, 1
c00024c2: move       $v0, $zero
c00024c4: bne        $a0, $zero, -0x168
c00024c8: sw         $v1, 0xc($t0)
c00024cc: b16        -0x106
c00024ce: li16       $v1, 1
c00024d0: ori        $a1, $a1, 2
c00024d4: b16        -0x1d0
c00024d6: andi16     $a1, $a1, 0xffff
c00024d8: addiusp    -0x38
c00024da: lw         $v0, 0x48($sp)
c00024dc: sw         $ra, 0x34($sp)
c00024de: swp        $a0, 0x10($sp)
c00024e2: swp        $a2, 0x18($sp)
c00024e6: sw         $v0, 0x20($sp)
c00024e8: .word 6c01fc00
c00024ec: addiu      $v0, $zero, -2
c00024f0: and        $v0, $t3, $v0
c00024f4: .word 4c00fc02
c00024f8: ehb        
c00024fc: lui        $v1, 0xcf80
c0002500: lw         $a2, 0x160($v1)
c0002504: lw         $a3, 0x164($v1)
c0002508: xor        $a1, $a2, $a3
c000250c: bgez       $a1, 0x10
c0002510: lw         $v0, -0x1540($gp)
c0002514: lw         $a2, 0x160($v1)
c0002518: lw         $a3, 0x164($v1)
c000251c: lui        $v1, 0xcf80
c0002520: lw         $a1, 0x130($v1)
c0002524: lw         $v1, 0x1290($v1)
c0002528: andi16     $v1, $v1, 1
c000252a: bne        $v1, $zero, 0x1ce
c000252e: ext        $a1, $a1, 9, 1
c0002532: andi16     $v0, $v0, 1
c0002534: beqz       $v0, 0xc8
c0002538: move       $t4, $zero
c000253a: lw         $t0, -0x151c($gp)
c000253e: lw         $t1, 0x10($t0)
c0002542: lw         $t2, 0x1b8($t0)
c0002546: beqz       $t1, 0xb6
c000254a: lw         $v0, 8($t0)
c000254e: sll16      $v1, $v0, 2
c0002550: addu       $t6, $t1, $v1
c0002554: addiu      $t5, $v0, 1
c0002558: beq        $t2, $t5, 0xe4
c000255c: sw         $a0, ($t6)
c0002560: addiur2    $v1, $v1, 4
c0002562: sll        $a1, $a1, 0x10
c0002566: andi16     $a3, $a3, 0xffff
c0002568: or16       $a1, $a3
c000256a: addu       $v1, $t1, $v1
c000256e: addius5    $v0, 2
c0002570: beq        $t2, $v0, 0x110
c0002574: sw16       $a1, ($v1)
c0002576: sll16      $v1, $v0, 2
c0002578: addu       $v1, $t1, $v1
c000257c: addiur2    $v0, $v0, 1
c000257e: ext        $a0, $a0, 0x10, 4
c0002582: beq        $t2, $v0, 0x13e
c0002586: sw16       $a2, ($v1)
c0002588: beqzc      $a0, 0x62
c000258c: li16       $a2, 1
c000258e: addiu      $t6, $sp, 0x10
c0002592: lui        $t5, 0xbfc0
c0002596: addiu      $t8, $zero, 1
c000259a: b16        0xa
c000259c: lui        $t7, 0xcf80
c00025a0: addiur2    $a0, $a0, -1
c00025a2: beqzc      $a0, 0x48
c00025a6: sll16      $v1, $v0, 2
c00025a8: sltiu      $a1, $a2, 5
c00025ac: addu       $v1, $t1, $v1
c00025b0: addiur2    $v0, $v0, 1
c00025b2: beqz16     $a1, 8
c00025b4: move       $a3, $zero
c00025b6: lwxs       $a3, $a2($t6)
c00025ba: addiur2    $a2, $a2, 1
c00025bc: bne        $t2, $v0, -0x20
c00025c0: sw16       $a3, ($v1)
c00025c2: sw         $zero, 8($t0)
c00025c6: sw         $t8, 0x1800($t5)
c00025ca: ehb        
c00025ce: sync       0
c00025d2: lw         $v1, 0xc($t0)
c00025d6: addiur2    $a0, $a0, -1
c00025d8: lw         $v0, 0x1800($t5)
c00025dc: addiu      $t4, $zero, 1
c00025e0: addiur2    $v1, $v1, 1
c00025e2: lw         $v0, 0x20($t7)
c00025e6: move       $v0, $zero
c00025e8: bnez16     $a0, -0x44
c00025ea: sw         $v1, 0xc($t0)
c00025ee: beqz       $t4, 0xa
c00025f2: li16       $v1, 1
c00025f4: sb         $v1, -0xea4($gp)
c00025f8: addiu      $t4, $zero, 1
c00025fc: sw         $v0, 8($t0)
c0002600: .word 4c00fc00
c0002604: addiu      $v1, $zero, -2
c0002608: and16      $v0, $v1
c000260a: andi       $t3, $t3, 1
c000260e: or         $t3, $v0, $t3
c0002612: .word 6c01fc02
c0002616: ehb        
c000261a: beqz       $t4, 0x20
c000261e: lw         $ra, 0x34($sp)
c0002620: lw         $v0, -0x1040($gp)
c0002624: li16       $a0, 2
c0002626: lw         $v1, 0x164($v0)
c000262a: lui        $v0, 0x7001
c000262e: addiu      $v0, $v0, 0x105c
c0002632: swp        $v0, 0x24($sp)
c0002636: jals       0x1a14
c000263a: addiur1sp  $a1, 0x24
c000263c: lw         $ra, 0x34($sp)
c000263e: jraddiusp  0x38
c0002640: lui        $v1, 0xbfc0
c0002644: li16       $v0, 1
c0002646: sw         $zero, 8($t0)
c000264a: sw         $v0, 0x1800($v1)
c000264e: ehb        
c0002652: sync       0
c0002656: lw         $v0, 0xc($t0)
c000265a: lw         $v1, 0x1800($v1)
c000265e: lui        $v1, 0xcf80
c0002662: lw16       $v1, 0x20($v1)
c0002664: addiur2    $v0, $v0, 1
c0002666: move       $v1, $zero
c0002668: sll        $a1, $a1, 0x10
c000266c: andi16     $a3, $a3, 0xffff
c000266e: sw         $v0, 0xc($t0)
c0002672: or16       $a1, $a3
c0002674: addu       $v1, $t1, $v1
c0002678: li16       $v0, 1
c000267a: addiu      $t4, $zero, 1
c000267e: bne        $t2, $v0, -0x10c
c0002682: sw16       $a1, ($v1)
c0002684: lui        $v1, 0xbfc0
c0002688: li16       $v0, 1
c000268a: sw         $zero, 8($t0)
c000268e: sw         $v0, 0x1800($v1)
c0002692: ehb        
c0002696: sync       0
c000269a: lw         $v0, 0xc($t0)
c000269e: lw         $v1, 0x1800($v1)
c00026a2: lui        $v1, 0xcf80
c00026a6: lw16       $v1, 0x20($v1)
c00026a8: addiur2    $v0, $v0, 1
c00026aa: move       $v1, $zero
c00026ac: sw         $v0, 0xc($t0)
c00026b0: addu       $v1, $t1, $v1
c00026b4: li16       $v0, 1
c00026b6: addiu      $t4, $zero, 1
c00026ba: ext        $a0, $a0, 0x10, 4
c00026be: bne        $t2, $v0, -0x13a
c00026c2: sw16       $a2, ($v1)
c00026c4: lui        $v0, 0xbfc0
c00026c8: li16       $v1, 1
c00026ca: sw         $zero, 8($t0)
c00026ce: sw         $v1, 0x1800($v0)
c00026d2: ehb        
c00026d6: sync       0
c00026da: lw         $v1, 0xc($t0)
c00026de: lw         $v0, 0x1800($v0)
c00026e2: lui        $v0, 0xcf80
c00026e6: lw16       $v0, 0x20($v0)
c00026e8: addiur2    $v1, $v1, 1
c00026ea: addiu      $t4, $zero, 1
c00026ee: move       $v0, $zero
c00026f0: bne        $a0, $zero, -0x168
c00026f4: sw         $v1, 0xc($t0)
c00026f8: b16        -0x106
c00026fa: li16       $v1, 1
c00026fc: ori        $a1, $a1, 2
c0002700: b16        -0x1d0
c0002702: andi16     $a1, $a1, 0xffff
c0002704: addiusp    -0x38
c0002706: lw         $v0, 0x48($sp)
c0002708: swp        $a0, 0x10($sp)
c000270c: li16       $a0, 6
c000270e: addiur1sp  $a1, 0x10
c0002710: sw         $v0, 0x20($sp)
c0002712: lw         $v0, 0x4c($sp)
c0002714: sw         $ra, 0x34($sp)
c0002716: swp        $a2, 0x18($sp)
c000271a: jal        0x1a14
c000271e: sw         $v0, 0x24($sp)
c0002722: beqz16     $v0, 0x20
c0002724: lw         $ra, 0x34($sp)
c0002726: lw         $v0, -0x1040($gp)
c000272a: li16       $a0, 2
c000272c: lw         $v1, 0x164($v0)
c0002730: lui        $v0, 0x7001
c0002734: addiu      $v0, $v0, 0x105c
c0002738: swp        $v0, 0x28($sp)
c000273c: jals       0x1a14
c0002740: addiur1sp  $a1, 0x28
c0002742: lw         $ra, 0x34($sp)
c0002744: jraddiusp  0x38
c0002746: nop        
c0002748: addiusp    -0x40
c000274a: lw         $v0, 0x50($sp)
c000274c: swp        $a0, 0x10($sp)
c0002750: li16       $a0, 7
c0002752: addiur1sp  $a1, 0x10
c0002754: sw         $v0, 0x20($sp)
c0002756: lw         $v0, 0x54($sp)
c0002758: sw         $ra, 0x3c($sp)
c000275a: swp        $a2, 0x18($sp)
c000275e: sw         $v0, 0x24($sp)
c0002760: lw         $v0, 0x58($sp)
c0002762: jal        0x1a14
c0002766: sw         $v0, 0x28($sp)
c000276a: beqz16     $v0, 0x20
c000276c: lw         $ra, 0x3c($sp)
c000276e: lw         $v0, -0x1040($gp)
c0002772: li16       $a0, 2
c0002774: lw         $v1, 0x164($v0)
c0002778: lui        $v0, 0x7001
c000277c: addiu      $v0, $v0, 0x105c
c0002780: swp        $v0, 0x2c($sp)
c0002784: jals       0x1a14
c0002788: addiur1sp  $a1, 0x2c
c000278a: lw         $ra, 0x3c($sp)
c000278c: jraddiusp  0x40
c000278e: nop        
c0002790: addiusp    -0x40
c0002792: lw         $v0, 0x50($sp)
c0002794: swp        $a0, 0x10($sp)
c0002798: li16       $a0, 8
c000279a: addiur1sp  $a1, 0x10
c000279c: sw         $v0, 0x20($sp)
c000279e: lw         $v0, 0x54($sp)
c00027a0: sw         $ra, 0x3c($sp)
c00027a2: swp        $a2, 0x18($sp)
c00027a6: sw         $v0, 0x24($sp)
c00027a8: lw         $v0, 0x58($sp)
c00027aa: sw         $v0, 0x28($sp)
c00027ac: lw         $v0, 0x5c($sp)
c00027ae: jal        0x1a14
c00027b2: sw         $v0, 0x2c($sp)
c00027b6: beqz16     $v0, 0x20
c00027b8: lw         $ra, 0x3c($sp)
c00027ba: lw         $v0, -0x1040($gp)
c00027be: li16       $a0, 2
c00027c0: lw         $v1, 0x164($v0)
c00027c4: lui        $v0, 0x7001
c00027c8: addiu      $v0, $v0, 0x105c
c00027cc: swp        $v0, 0x30($sp)
c00027d0: jals       0x1a14
c00027d4: addiur1sp  $a1, 0x30
c00027d6: lw         $ra, 0x3c($sp)
c00027d8: jraddiusp  0x40
c00027da: nop        
c00027dc: addiusp    -0x48
c00027de: lw         $v0, 0x58($sp)
c00027e0: swp        $a0, 0x10($sp)
c00027e4: li16       $a0, 9
c00027e6: addiur1sp  $a1, 0x10
c00027e8: sw         $v0, 0x20($sp)
c00027ea: lw         $v0, 0x5c($sp)
c00027ec: sw         $ra, 0x44($sp)
c00027ee: swp        $a2, 0x18($sp)
c00027f2: sw         $v0, 0x24($sp)
c00027f4: lw         $v0, 0x60($sp)
c00027f6: sw         $v0, 0x28($sp)
c00027f8: lw         $v0, 0x64($sp)
c00027fa: sw         $v0, 0x2c($sp)
c00027fc: lw         $v0, 0x68($sp)
c00027fe: jal        0x1a14
c0002802: sw         $v0, 0x30($sp)
c0002806: beqz16     $v0, 0x20
c0002808: lw         $ra, 0x44($sp)
c000280a: lw         $v0, -0x1040($gp)
c000280e: li16       $a0, 2
c0002810: lw         $v1, 0x164($v0)
c0002814: lui        $v0, 0x7001
c0002818: addiu      $v0, $v0, 0x105c
c000281c: swp        $v0, 0x34($sp)
c0002820: jals       0x1a14
c0002824: addiur1sp  $a1, 0x34
c0002826: lw         $ra, 0x44($sp)
c0002828: jraddiusp  0x48
c000282a: nop        
c000282c: addiusp    -0x48
c000282e: lw         $v0, 0x58($sp)
c0002830: swp        $a0, 0x10($sp)
c0002834: li16       $a0, 0xa
c0002836: addiur1sp  $a1, 0x10
c0002838: sw         $v0, 0x20($sp)
c000283a: lw         $v0, 0x5c($sp)
c000283c: sw         $ra, 0x44($sp)
c000283e: swp        $a2, 0x18($sp)
c0002842: sw         $v0, 0x24($sp)
c0002844: lw         $v0, 0x60($sp)
c0002846: sw         $v0, 0x28($sp)
c0002848: lw         $v0, 0x64($sp)
c000284a: sw         $v0, 0x2c($sp)
c000284c: lw         $v0, 0x68($sp)
c000284e: sw         $v0, 0x30($sp)
c0002850: lw         $v0, 0x6c($sp)
c0002852: jal        0x1a14
c0002856: sw         $v0, 0x34($sp)
c000285a: beqz16     $v0, 0x20
c000285c: lw         $ra, 0x44($sp)
c000285e: lw         $v0, -0x1040($gp)
c0002862: li16       $a0, 2
c0002864: lw         $v1, 0x164($v0)
c0002868: lui        $v0, 0x7001
c000286c: addiu      $v0, $v0, 0x105c
c0002870: swp        $v0, 0x38($sp)
c0002874: jals       0x1a14
c0002878: addiur1sp  $a1, 0x38
c000287a: lw         $ra, 0x44($sp)
c000287c: jraddiusp  0x48
c000287e: nop        
c0002880: addiusp    -0x50
c0002882: lw         $v0, 0x60($sp)
c0002884: swp        $a0, 0x10($sp)
c0002888: li16       $a0, 0xb
c000288a: addiur1sp  $a1, 0x10
c000288c: sw         $v0, 0x20($sp)
c000288e: lw         $v0, 0x64($sp)
c0002890: sw         $ra, 0x4c($sp)
c0002892: swp        $a2, 0x18($sp)
c0002896: sw         $v0, 0x24($sp)
c0002898: lw         $v0, 0x68($sp)
c000289a: sw         $v0, 0x28($sp)
c000289c: lw         $v0, 0x6c($sp)
c000289e: sw         $v0, 0x2c($sp)
c00028a0: lw         $v0, 0x70($sp)
c00028a2: sw         $v0, 0x30($sp)
c00028a4: lw         $v0, 0x74($sp)
c00028a6: sw         $v0, 0x34($sp)
c00028a8: lw         $v0, 0x78($sp)
c00028aa: jal        0x1a14
c00028ae: sw         $v0, 0x38($sp)
c00028b2: beqz16     $v0, 0x20
c00028b4: lw         $ra, 0x4c($sp)
c00028b6: lw         $v0, -0x1040($gp)
c00028ba: li16       $a0, 2
c00028bc: lw         $v1, 0x164($v0)
c00028c0: lui        $v0, 0x7001
c00028c4: addiu      $v0, $v0, 0x105c
c00028c8: swp        $v0, 0x3c($sp)
c00028cc: jals       0x1a14
c00028d0: addiur1sp  $a1, 0x3c
c00028d2: lw         $ra, 0x4c($sp)
c00028d4: jraddiusp  0x50
c00028d6: nop        
c00028d8: addiusp    -0x50
c00028da: lw         $v0, 0x60($sp)
c00028dc: swp        $a0, 0x10($sp)
c00028e0: li16       $a0, 0xc
c00028e2: addiur1sp  $a1, 0x10
c00028e4: sw         $v0, 0x20($sp)
c00028e6: lw         $v0, 0x64($sp)
c00028e8: sw         $ra, 0x4c($sp)
c00028ea: swp        $a2, 0x18($sp)
c00028ee: sw         $v0, 0x24($sp)
c00028f0: lw         $v0, 0x68($sp)
c00028f2: sw         $v0, 0x28($sp)
c00028f4: lw         $v0, 0x6c($sp)
c00028f6: sw         $v0, 0x2c($sp)
c00028f8: lw         $v0, 0x70($sp)
c00028fa: sw         $v0, 0x30($sp)
c00028fc: lw         $v0, 0x74($sp)
c00028fe: sw         $v0, 0x34($sp)
c0002900: lw         $v0, 0x78($sp)
c0002902: sw         $v0, 0x38($sp)
c0002904: lw         $v0, 0x7c($sp)
c0002906: jal        0x1a14
c000290a: sw         $v0, 0x3c($sp)
c000290e: beqz16     $v0, 0x20
c0002910: lw         $ra, 0x4c($sp)
c0002912: lw         $v0, -0x1040($gp)
c0002916: li16       $a0, 2
c0002918: lw         $v1, 0x164($v0)
c000291c: lui        $v0, 0x7001
c0002920: addiu      $v0, $v0, 0x105c
c0002924: swp        $v0, 0x40($sp)
c0002928: jals       0x1a14
c000292c: addiur1sp  $a1, 0x40
c000292e: lw         $ra, 0x4c($sp)
c0002930: jraddiusp  0x50
c0002932: nop        
c0002934: addiusp    -0x58
c0002936: lw         $v0, 0x68($sp)
c0002938: swp        $a0, 0x10($sp)
c000293c: li16       $a0, 0xd
c000293e: addiur1sp  $a1, 0x10
c0002940: sw         $v0, 0x20($sp)
c0002942: lw         $v0, 0x6c($sp)
c0002944: sw         $ra, 0x54($sp)
c0002946: swp        $a2, 0x18($sp)
c000294a: sw         $v0, 0x24($sp)
c000294c: lw         $v0, 0x70($sp)
c000294e: sw         $v0, 0x28($sp)
c0002950: lw         $v0, 0x74($sp)
c0002952: sw         $v0, 0x2c($sp)
c0002954: lw         $v0, 0x78($sp)
c0002956: sw         $v0, 0x30($sp)
c0002958: lw         $v0, 0x7c($sp)
c000295a: sw         $v0, 0x34($sp)
c000295c: lw         $v0, 0x80($sp)
c0002960: sw         $v0, 0x38($sp)
c0002962: lw         $v0, 0x84($sp)
c0002966: sw         $v0, 0x3c($sp)
c0002968: lw         $v0, 0x88($sp)
c000296c: jal        0x1a14
c0002970: sw         $v0, 0x40($sp)
c0002974: beqz16     $v0, 0x20
c0002976: lw         $ra, 0x54($sp)
c0002978: lw         $v0, -0x1040($gp)
c000297c: li16       $a0, 2
c000297e: lw         $v1, 0x164($v0)
c0002982: lui        $v0, 0x7001
c0002986: addiu      $v0, $v0, 0x105c
c000298a: swp        $v0, 0x44($sp)
c000298e: jals       0x1a14
c0002992: addiur1sp  $a1, 0x44
c0002994: lw         $ra, 0x54($sp)
c0002996: jraddiusp  0x58
c0002998: addiusp    -0x58
c000299a: lw         $v0, 0x68($sp)
c000299c: swp        $a0, 0x10($sp)
c00029a0: li16       $a0, 0xe
c00029a2: addiur1sp  $a1, 0x10
c00029a4: sw         $v0, 0x20($sp)
c00029a6: lw         $v0, 0x6c($sp)
c00029a8: sw         $ra, 0x54($sp)
c00029aa: swp        $a2, 0x18($sp)
c00029ae: sw         $v0, 0x24($sp)
c00029b0: lw         $v0, 0x70($sp)
c00029b2: sw         $v0, 0x28($sp)
c00029b4: lw         $v0, 0x74($sp)
c00029b6: sw         $v0, 0x2c($sp)
c00029b8: lw         $v0, 0x78($sp)
c00029ba: sw         $v0, 0x30($sp)
c00029bc: lw         $v0, 0x7c($sp)
c00029be: sw         $v0, 0x34($sp)
c00029c0: lw         $v0, 0x80($sp)
c00029c4: sw         $v0, 0x38($sp)
c00029c6: lw         $v0, 0x84($sp)
c00029ca: sw         $v0, 0x3c($sp)
c00029cc: lw         $v0, 0x88($sp)
c00029d0: sw         $v0, 0x40($sp)
c00029d2: lw         $v0, 0x8c($sp)
c00029d6: jal        0x1a14
c00029da: sw         $v0, 0x44($sp)
c00029de: beqz16     $v0, 0x20
c00029e0: lw         $ra, 0x54($sp)
c00029e2: lw         $v0, -0x1040($gp)
c00029e6: li16       $a0, 2
c00029e8: lw         $v1, 0x164($v0)
c00029ec: lui        $v0, 0x7001
c00029f0: addiu      $v0, $v0, 0x105c
c00029f4: swp        $v0, 0x48($sp)
c00029f8: jals       0x1a14
c00029fc: addiur1sp  $a1, 0x48
c00029fe: lw         $ra, 0x54($sp)
c0002a00: jraddiusp  0x58
c0002a02: nop        
c0002a04: addiusp    -0x60
c0002a06: lw         $v0, 0x70($sp)
c0002a08: swp        $a0, 0x10($sp)
c0002a0c: li16       $a0, 0xf
c0002a0e: addiur1sp  $a1, 0x10
c0002a10: sw         $v0, 0x20($sp)
c0002a12: lw         $v0, 0x74($sp)
c0002a14: sw         $ra, 0x5c($sp)
c0002a16: swp        $a2, 0x18($sp)
c0002a1a: sw         $v0, 0x24($sp)
c0002a1c: lw         $v0, 0x78($sp)
c0002a1e: sw         $v0, 0x28($sp)
c0002a20: lw         $v0, 0x7c($sp)
c0002a22: sw         $v0, 0x2c($sp)
c0002a24: lw         $v0, 0x80($sp)
c0002a28: sw         $v0, 0x30($sp)
c0002a2a: lw         $v0, 0x84($sp)
c0002a2e: sw         $v0, 0x34($sp)
c0002a30: lw         $v0, 0x88($sp)
c0002a34: sw         $v0, 0x38($sp)
c0002a36: lw         $v0, 0x8c($sp)
c0002a3a: sw         $v0, 0x3c($sp)
c0002a3c: lw         $v0, 0x90($sp)
c0002a40: sw         $v0, 0x40($sp)
c0002a42: lw         $v0, 0x94($sp)
c0002a46: sw         $v0, 0x44($sp)
c0002a48: lw         $v0, 0x98($sp)
c0002a4c: jal        0x1a14
c0002a50: sw         $v0, 0x48($sp)
c0002a54: beqz16     $v0, 0x20
c0002a56: lw         $ra, 0x5c($sp)
c0002a58: lw         $v0, -0x1040($gp)
c0002a5c: li16       $a0, 2
c0002a5e: lw         $v1, 0x164($v0)
c0002a62: lui        $v0, 0x7001
c0002a66: addiu      $v0, $v0, 0x105c
c0002a6a: swp        $v0, 0x4c($sp)
c0002a6e: jals       0x1a14
c0002a72: addiur1sp  $a1, 0x4c
c0002a74: lw         $ra, 0x5c($sp)
c0002a76: jraddiusp  0x60
c0002a78: lui        $v0, 0xc003
c0002a7c: lhu        $v0, 0x3308($v0)
c0002a80: addiusp    -0x178
c0002a82: swm32      $s0, $s1, $s2, $s3, $s4, $s5, $s6, $fp, $ra, 0x150($sp)
c0002a86: swp        $a1, 0x17c($sp)
c0002a8a: move       $fp, $a0
c0002a8c: move       $a1, $zero
c0002a8e: addiu      $a0, $sp, 0x12
c0002a92: addiu      $a2, $zero, 0xfe
c0002a96: lui        $s2, 0xc003
c0002a9a: jal        0x15db4
c0002a9e: sh         $v0, 0x10($sp)
c0002aa2: addiu      $v0, $s2, 0x3ce4
c0002aa6: sw         $v0, 0x148($sp)
c0002aaa: move       $s6, $fp
c0002aac: move       $s0, $zero
c0002aae: move       $s1, $zero
c0002ab0: move       $v1, $zero
c0002ab2: move       $s4, $zero
c0002ab4: addiu      $s5, $zero, 0x25
c0002ab8: addiu      $s3, $v0, 0x20
c0002abc: b16        0x10
c0002abe: addiu      $s7, $sp, 0x134
c0002ac2: addiur2    $s0, $s0, 1
c0002ac4: sltiu      $v0, $s0, 0x100
c0002ac8: beqz       $v0, 0x1a2
c0002acc: addiur2    $v1, $v1, 1
c0002ace: addu       $v0, $fp, $s0
c0002ad2: lbu16      $v0, ($v0)
c0002ad4: beqzc      $v0, 0x196
c0002ad8: bne        $v0, $s5, -0x1a
c0002adc: nop        
c0002ade: bne        $v1, $zero, 0x1c2
c0002ae2: addiur1sp  $v0, 0x10
c0002ae4: lw         $a0, 0x180($sp)
c0002ae8: addiur2    $v0, $v1, 1
c0002aea: addu       $s6, $s6, $v0
c0002aee: sltu       $a0, $s4, $a0
c0002af2: beqz       $a0, 0x178
c0002af6: addiur2    $s0, $s0, 1
c0002af8: lbu        $v1, ($s6)
c0002afc: move       $t2, $zero
c0002afe: addiu      $v0, $v1, -0x58
c0002b02: sltiu      $v0, $v0, 0x21
c0002b06: bnez16     $v0, 0x58
c0002b08: move       $t3, $zero
c0002b0a: sltiu      $v0, $s0, 0x100
c0002b0e: beqz16     $v0, 0x5a
c0002b10: lw         $v0, 0x17c($sp)
c0002b14: li16       $a1, 0x30
c0002b16: b16        0x22
c0002b18: addiu      $a2, $zero, 0x100
c0002b1c: addius5    $s6, 1
c0002b1e: lbu        $v1, ($s6)
c0002b22: movn       $t2, $a0, $v0
c0002b26: addiu      $v0, $v1, -0x58
c0002b2a: sltiu      $v0, $v0, 0x21
c0002b2e: bnez16     $v0, 0x30
c0002b30: addiur2    $s0, $s0, 1
c0002b32: beq        $s0, $a2, 0x34
c0002b36: lw         $v0, 0x17c($sp)
c0002b3a: addiu      $v0, $v1, -0x31
c0002b3e: sltiu      $v0, $v0, 9
c0002b42: bne        $v1, $a1, -0x2a
c0002b46: addiu      $a0, $v1, -0x30
c0002b4a: addius5    $s6, 1
c0002b4c: lbu        $v1, ($s6)
c0002b50: addiu      $t3, $zero, 1
c0002b54: addiu      $v0, $v1, -0x58
c0002b58: sltiu      $v0, $v0, 0x21
c0002b5c: beqz16     $v0, -0x2c
c0002b5e: addiur2    $s0, $s0, 1
c0002b60: li16       $v0, 0x73
c0002b62: beq        $v1, $v0, 0x176
c0002b66: lw         $v0, 0x17c($sp)
c0002b6a: lwxs       $a3, $s4($v0)
c0002b6e: li16       $v0, 0x64
c0002b70: beq        $v1, $v0, 0x15a
c0002b74: li16       $v0, 0x75
c0002b76: beq        $v1, $v0, 0x15c
c0002b7a: addiu      $t7, $zero, 1
c0002b7e: xori       $v1, $v1, 0x58
c0002b82: sltiu      $v1, $v1, 1
c0002b86: li16       $a0, 0x10
c0002b88: lw         $v0, 0x148($sp)
c0002b8c: addiu      $a2, $sp, 0x110
c0002b90: lw         $t6, ($v0)
c0002b94: lw         $t5, 4($v0)
c0002b98: lw         $t4, 8($v0)
c0002b9c: lw16       $a1, 0xc($v0)
c0002b9e: addiur2    $v0, $v0, 0x10
c0002ba0: sw         $t6, ($a2)
c0002ba4: sw         $t5, 4($a2)
c0002ba8: sw         $t4, 8($a2)
c0002bac: sw16       $a1, 0xc($a2)
c0002bae: bne        $v0, $s3, -0x22
c0002bb2: addiur2    $a2, $a2, 0x10
c0002bb4: lbu        $v0, ($s3)
c0002bb8: li16       $a1, 0x30
c0002bba: bne        $t3, $zero, 8
c0002bbe: sb16       $v0, ($a2)
c0002bc0: li16       $a1, 0x20
c0002bc2: movz       $a1, $zero, $t2
c0002bc6: bltz       $a3, 0xf0
c0002bca: li16       $v0, 0x10
c0002bcc: movz       $v0, $zero, $v1
c0002bd0: move       $v1, $v0
c0002bd2: move       $t3, $zero
c0002bd4: addiur1sp  $v0, 0x10
c0002bd6: move       $a2, $s7
c0002bd8: addu16     $v1, $v0, $v1
c0002bda: divu       $zero, $a3, $a0
c0002bde: teq        $a0, $zero, 7
c0002be2: addiur2    $a2, $a2, 1
c0002be4: mfhi       $v0
c0002be6: addu16     $v0, $v1, $v0
c0002be8: lbu        $v0, 0x100($v0)
c0002bec: mflo       $a3
c0002bee: bnez16     $a3, -0x16
c0002bf0: sb         $v0, -1($a2)
c0002bf4: beqz       $t3, 8
c0002bf8: move       $v1, $a2
c0002bfa: li16       $v0, 0x2d
c0002bfc: sb16       $v0, ($a2)
c0002bfe: addiur2    $v1, $a2, 1
c0002c00: beqz       $t2, 0x1e
c0002c04: addiur2    $v0, $v1, -1
c0002c06: subu       $v0, $s7, $v1
c0002c0a: addu       $s2, $v0, $t2
c0002c0e: blez       $s2, 0x10
c0002c12: addiur2    $v0, $v1, -1
c0002c14: movep      $a1, $a2, $v1, $s2
c0002c16: jals       0x15db4
c0002c1a: nop        
c0002c1c: addu       $v1, $v0, $s2
c0002c20: addiur2    $v0, $v1, -1
c0002c22: sltu       $a0, $s7, $v0
c0002c26: sb16       $zero, ($v1)
c0002c28: beqz16     $a0, 0x18
c0002c2a: move       $v1, $s7
c0002c2c: lbu16      $a0, ($v0)
c0002c2e: lbu16      $a1, ($v1)
c0002c30: addiur2    $v0, $v0, -1
c0002c32: addiur2    $v1, $v1, 1
c0002c34: sb16       $a1, 1($v0)
c0002c36: sb         $a0, -1($v1)
c0002c3a: sltu       $a0, $v1, $v0
c0002c3e: bnezc      $a0, -0x16
c0002c42: jals       0x15e94
c0002c46: move       $a0, $s7
c0002c48: move       $a1, $s7
c0002c4a: move       $s2, $v0
c0002c4c: addiur1sp  $v0, 0x10
c0002c4e: addu16     $a0, $v0, $s1
c0002c50: jals       0x15a18
c0002c54: move       $a2, $s2
c0002c56: addu       $s1, $s1, $s2
c0002c5a: addius5    $s6, 1
c0002c5c: addiur2    $s0, $s0, 1
c0002c5e: addius5    $s4, 1
c0002c60: move       $v1, $zero
c0002c62: sltiu      $v0, $s0, 0x100
c0002c66: bne        $v0, $zero, -0x198
c0002c6a: addu       $v0, $fp, $s0
c0002c6e: addiur1sp  $v0, 0x10
c0002c70: addu16     $s1, $v0, $s1
c0002c72: move       $a1, $s6
c0002c74: move       $a2, $v1
c0002c76: move       $a0, $s1
c0002c78: jal        0x15a18
c0002c7c: sw         $v1, 0x148($sp)
c0002c80: lw         $v1, 0x148($sp)
c0002c84: addiur1sp  $a0, 0x10
c0002c86: addu16     $s1, $s1, $v1
c0002c88: jals       0x15e94
c0002c8c: sb16       $zero, ($s1)
c0002c8e: move       $a1, $v0
c0002c90: lui        $v0, 0x9fc0
c0002c94: addiu      $v0, $v0, 0x274d
c0002c98: jalrs16    $v0
c0002c9a: addiur1sp  $a0, 0x10
c0002c9c: lwm32      $s0, $s1, $s2, $s3, $s4, $s5, $s6, $fp, $ra, 0x150($sp)
c0002ca0: jr16       $ra
c0002ca2: addiusp    0x178
c0002ca4: addu16     $a0, $v0, $s1
c0002ca6: move       $a2, $v1
c0002ca8: move       $a1, $s6
c0002caa: jal        0x15a18
c0002cae: sw         $v1, 0x14c($sp)
c0002cb2: lw         $v1, 0x14c($sp)
c0002cb6: b16        -0x1d4
c0002cb8: addu16     $s1, $s1, $v1
c0002cba: bnezc      $t7, -0xf2
c0002cbe: movz       $v0, $zero, $v1
c0002cc2: move       $v1, $v0
c0002cc4: subu       $a3, $zero, $a3
c0002cc8: b16        -0xf6
c0002cca: addiu      $t3, $zero, 1
c0002cce: move       $v1, $zero
c0002cd0: move       $t7, $zero
c0002cd2: b16        -0x14c
c0002cd4: li16       $a0, 0xa
c0002cd6: move       $v1, $zero
c0002cd8: b16        -0x152
c0002cda: li16       $a0, 0xa
c0002cdc: addius5    $s6, 1
c0002cde: addiur2    $s0, $s0, 1
c0002ce0: lwxs       $s2, $s4($v0)
c0002ce4: addius5    $s4, 1
c0002ce6: jals       0x15e94
c0002cea: move       $a0, $s2
c0002cec: addiur1sp  $v1, 0x10
c0002cee: movep      $a1, $a2, $s2, $v0
c0002cf0: jals       0x15a18
c0002cf4: addu16     $a0, $v1, $s1
c0002cf6: jals       0x15e94
c0002cfa: move       $a0, $s2
c0002cfc: move       $v1, $zero
c0002cfe: b16        -0x9e
c0002d00: addu16     $s1, $s1, $v0
c0002d02: nop        
c0002d04: lui        $v0, 0xcf80
c0002d08: sw         $a0, 0x3818($v0)
c0002d0c: addiu      $a1, $zero, 0x3820
c0002d10: li16       $a0, 1
c0002d12: move       $a2, $zero
c0002d14: j          0x889c
c0002d18: li16       $a3, 4
c0002d1a: nop        
c0002d1c: beqz       $a0, 0x148
c0002d20: li16       $v0, 1
c0002d22: lw16       $v1, 0x3c($a0)
c0002d24: addiusp    -0x20
c0002d26: swm16      $s0, $s1, $s2, $ra, 0x10($sp)
c0002d28: lui        $s1, 0xcf80
c0002d2c: sw         $v0, 0x4000($s1)
c0002d30: sw         $v0, 0x688($s1)
c0002d34: move       $s2, $a0
c0002d36: sltiu      $v0, $v1, 9
c0002d3a: li16       $s0, 8
c0002d3c: li16       $a0, 1
c0002d3e: addiu      $a1, $zero, 0x688
c0002d42: move       $a2, $zero
c0002d44: li16       $a3, 1
c0002d46: jal        0x889c
c0002d4a: movn       $s0, $v1, $v0
c0002d4e: beqz       $v0, 0xe0
c0002d52: li16       $v0, 3
c0002d54: beq        $s0, $v0, 0xe0
c0002d58: li16       $v1, 4
c0002d5a: beq        $s0, $v1, 0x24
c0002d5e: li16       $v1, 2
c0002d60: beq        $s0, $v1, 0xfe
c0002d64: nop        
c0002d66: bne        $s0, $v0, 0x34
c0002d6a: lui        $v0, 1
c0002d6e: lui        $v0, 3
c0002d72: ori        $v0, $v0, 0x8001
c0002d76: lui        $v1, 0xcf80
c0002d7a: sw         $v0, 0x1608($v1)
c0002d7e: b16        0x2a
c0002d80: li16       $a0, 1
c0002d82: addiu      $v0, $zero, 0x4898
c0002d86: sw         $v0, 0x1608($s1)
c0002d8a: addiu      $a0, $zero, 0x1608
c0002d8e: move       $a1, $zero
c0002d90: jals       0x8860
c0002d94: li16       $a2, 0x18
c0002d96: beqz       $v0, 0x98
c0002d9a: lui        $v0, 1
c0002d9e: addiur2    $v0, $v0, 1
c0002da0: lui        $v1, 0xcf80
c0002da4: sw         $v0, 0x1608($v1)
c0002da8: li16       $a0, 1
c0002daa: addiu      $a1, $zero, 0x1608
c0002dae: move       $a2, $zero
c0002db0: jals       0x889c
c0002db4: li16       $a3, 1
c0002db6: beqz16     $v0, 0x7a
c0002db8: lui        $s0, 0xcf80
c0002dbc: lw         $v0, 0x3c($s2)
c0002dc0: move       $a0, $zero
c0002dc2: addiu      $a1, $zero, 0x80
c0002dc6: sw         $a0, 0x1740($s0)
c0002dca: sw         $a1, 0x1744($s0)
c0002dce: beqz16     $v0, 0x4c
c0002dd0: li16       $v0, 7
c0002dd2: li16       $v0, 0x27
c0002dd4: sw         $v0, 0x1720($s0)
c0002dd8: li16       $a0, 1
c0002dda: addiu      $a1, $zero, 0x1728
c0002dde: move       $a2, $zero
c0002de0: jals       0x889c
c0002de4: li16       $a3, 1
c0002de6: beqz16     $v0, 0x4a
c0002de8: lui        $v0, 0xbfc0
c0002dec: li16       $v1, 1
c0002dee: sw         $v1, 0x1800($v0)
c0002df2: ehb        
c0002df6: sync       0
c0002dfa: lw         $v0, 0x1800($v0)
c0002dfe: lw16       $v0, 0x20($s0)
c0002e00: li16       $v1, 2
c0002e02: lui        $v0, 0xcf80
c0002e06: sw         $v1, 0x3818($v0)
c0002e0a: lwm16      $s0, $s1, $s2, $ra, 0x10($sp)
c0002e0c: li16       $a0, 1
c0002e0e: addiu      $a1, $zero, 0x3820
c0002e12: move       $a2, $zero
c0002e14: li16       $a3, 4
c0002e16: j          0x889c
c0002e1a: addiusp    0x20
c0002e1c: sw         $v0, 0x1720($s0)
c0002e20: li16       $a0, 1
c0002e22: addiu      $a1, $zero, 0x1728
c0002e26: move       $a2, $zero
c0002e28: jals       0x889c
c0002e2c: li16       $a3, 1
c0002e2e: bnez16     $v0, -0x2e
c0002e30: li16       $v1, 2
c0002e32: move       $v0, $zero
c0002e34: lwm16      $s0, $s1, $s2, $ra, 0x10($sp)
c0002e36: jraddiusp  0x20
c0002e38: addiu      $v0, $zero, 0x5c38
c0002e3c: sw         $v0, 0x1608($s1)
c0002e40: addiu      $a0, $zero, 0x1608
c0002e44: move       $a1, $zero
c0002e46: jals       0x8860
c0002e4a: li16       $a2, 0x18
c0002e4c: beqz16     $v0, -0x1c
c0002e4e: lui        $v0, 3
c0002e52: ori        $v0, $v0, 0x8001
c0002e56: lui        $v1, 0xcf80
c0002e5a: sw         $v0, 0x1608($v1)
c0002e5e: b16        -0xb6
c0002e60: li16       $a0, 1
c0002e62: b16        -0xde
c0002e64: addiu      $v0, $zero, 0x4858
c0002e68: li16       $v1, 2
c0002e6a: lui        $v0, 0xcf80
c0002e6e: sw         $v1, 0x3818($v0)
c0002e72: li16       $a0, 1
c0002e74: addiu      $a1, $zero, 0x3820
c0002e78: move       $a2, $zero
c0002e7a: j          0x889c
c0002e7e: li16       $a3, 4
c0002e80: beqz       $a0, 0x14c
c0002e84: li16       $v0, 1
c0002e86: lw16       $v1, 0x3c($a0)
c0002e88: addiusp    -0x28
c0002e8a: swm16      $s0, $s1, $s2, $s3, $ra, 0x14($sp)
c0002e8c: lui        $s1, 0xcf80
c0002e90: addiu      $s3, $zero, 2
c0002e94: sw         $v0, 0x4000($s1)
c0002e98: sw         $s3, 0x688($s1)
c0002e9c: move       $s2, $a0
c0002e9e: sltiu      $v0, $v1, 9
c0002ea2: li16       $s0, 8
c0002ea4: li16       $a0, 1
c0002ea6: addiu      $a1, $zero, 0x688
c0002eaa: move       $a2, $zero
c0002eac: li16       $a3, 2
c0002eae: jal        0x889c
c0002eb2: movn       $s0, $v1, $v0
c0002eb6: beqz       $v0, 0xe0
c0002eba: li16       $v0, 3
c0002ebc: beq        $s0, $v0, 0xe0
c0002ec0: li16       $v1, 4
c0002ec2: beq        $s0, $v1, 0x24
c0002ec6: nop        
c0002ec8: beq        $s0, $s3, 0xfe
c0002ecc: nop        
c0002ece: bne        $s0, $v0, 0x34
c0002ed2: lui        $v0, 1
c0002ed6: lui        $v0, 3
c0002eda: ori        $v0, $v0, 0x8001
c0002ede: lui        $v1, 0xcf80
c0002ee2: sw         $v0, 0x1608($v1)
c0002ee6: b16        0x2a
c0002ee8: li16       $a0, 1
c0002eea: addiu      $v0, $zero, 0x4898
c0002eee: sw         $v0, 0x1608($s1)
c0002ef2: addiu      $a0, $zero, 0x1608
c0002ef6: move       $a1, $zero
c0002ef8: jals       0x8860
c0002efc: li16       $a2, 0x18
c0002efe: beqz       $v0, 0x98
c0002f02: lui        $v0, 1
c0002f06: addiur2    $v0, $v0, 1
c0002f08: lui        $v1, 0xcf80
c0002f0c: sw         $v0, 0x1608($v1)
c0002f10: li16       $a0, 1
c0002f12: addiu      $a1, $zero, 0x1608
c0002f16: move       $a2, $zero
c0002f18: jals       0x889c
c0002f1c: li16       $a3, 1
c0002f1e: beqz16     $v0, 0x7a
c0002f20: lui        $s0, 0xcf80
c0002f24: lw         $v0, 0x3c($s2)
c0002f28: move       $a0, $zero
c0002f2a: addiu      $a1, $zero, 0x180
c0002f2e: sw         $a0, 0x1740($s0)
c0002f32: sw         $a1, 0x1744($s0)
c0002f36: beqz16     $v0, 0x4c
c0002f38: li16       $v0, 0xb
c0002f3a: li16       $v0, 0x2b
c0002f3c: sw         $v0, 0x1720($s0)
c0002f40: li16       $a0, 1
c0002f42: addiu      $a1, $zero, 0x1728
c0002f46: move       $a2, $zero
c0002f48: jals       0x889c
c0002f4c: li16       $a3, 1
c0002f4e: beqz16     $v0, 0x4a
c0002f50: lui        $v0, 0xbfc0
c0002f54: li16       $v1, 1
c0002f56: sw         $v1, 0x1800($v0)
c0002f5a: ehb        
c0002f5e: sync       0
c0002f62: lw         $v0, 0x1800($v0)
c0002f66: lw16       $v0, 0x20($s0)
c0002f68: li16       $v1, 4
c0002f6a: lui        $v0, 0xcf80
c0002f6e: sw         $v1, 0x3818($v0)
c0002f72: lwm16      $s0, $s1, $s2, $s3, $ra, 0x14($sp)
c0002f74: li16       $a0, 1
c0002f76: addiu      $a1, $zero, 0x3820
c0002f7a: move       $a2, $zero
c0002f7c: li16       $a3, 4
c0002f7e: j          0x889c
c0002f82: addiusp    0x28
c0002f84: sw         $v0, 0x1720($s0)
c0002f88: li16       $a0, 1
c0002f8a: addiu      $a1, $zero, 0x1728
c0002f8e: move       $a2, $zero
c0002f90: jals       0x889c
c0002f94: li16       $a3, 1
c0002f96: bnez16     $v0, -0x2e
c0002f98: li16       $v1, 4
c0002f9a: move       $v0, $zero
c0002f9c: lwm16      $s0, $s1, $s2, $s3, $ra, 0x14($sp)
c0002f9e: jraddiusp  0x28
c0002fa0: addiu      $v0, $zero, 0x5c38
c0002fa4: sw         $v0, 0x1608($s1)
c0002fa8: addiu      $a0, $zero, 0x1608
c0002fac: move       $a1, $zero
c0002fae: jals       0x8860
c0002fb2: li16       $a2, 0x18
c0002fb4: beqz16     $v0, -0x1c
c0002fb6: lui        $v0, 3
c0002fba: ori        $v0, $v0, 0x8001
c0002fbe: lui        $v1, 0xcf80
c0002fc2: sw         $v0, 0x1608($v1)
c0002fc6: b16        -0xb6
c0002fc8: li16       $a0, 1
c0002fca: b16        -0xde
c0002fcc: addiu      $v0, $zero, 0x4858
c0002fd0: li16       $v1, 4
c0002fd2: lui        $v0, 0xcf80
c0002fd6: sw         $v1, 0x3818($v0)
c0002fda: li16       $a0, 1
c0002fdc: addiu      $a1, $zero, 0x3820
c0002fe0: move       $a2, $zero
c0002fe2: j          0x889c
c0002fe6: li16       $a3, 4
c0002fe8: beqz       $a0, 0x14c
c0002fec: li16       $v0, 1
c0002fee: lw16       $v1, 0x3c($a0)
c0002ff0: addiusp    -0x28
c0002ff2: swm16      $s0, $s1, $s2, $s3, $ra, 0x14($sp)
c0002ff4: lui        $s1, 0xcf80
c0002ff8: addiu      $s3, $zero, 4
c0002ffc: sw         $v0, 0x4000($s1)
c0003000: sw         $s3, 0x688($s1)
c0003004: move       $s2, $a0
c0003006: sltiu      $v0, $v1, 9
c000300a: li16       $s0, 8
c000300c: li16       $a0, 1
c000300e: addiu      $a1, $zero, 0x688
c0003012: move       $a2, $zero
c0003014: li16       $a3, 4
c0003016: jal        0x889c
c000301a: movn       $s0, $v1, $v0
c000301e: beqz       $v0, 0xe0
c0003022: li16       $v0, 3
c0003024: beq        $s0, $v0, 0xe0
c0003028: nop        
c000302a: beq        $s0, $s3, 0x24
c000302e: li16       $v1, 2
c0003030: beq        $s0, $v1, 0xfe
c0003034: nop        
c0003036: bne        $s0, $v0, 0x34
c000303a: lui        $v0, 1
c000303e: lui        $v0, 3
c0003042: ori        $v0, $v0, 0x8001
c0003046: lui        $v1, 0xcf80
c000304a: sw         $v0, 0x1608($v1)
c000304e: b16        0x2a
c0003050: li16       $a0, 1
c0003052: addiu      $v0, $zero, 0x4898
c0003056: sw         $v0, 0x1608($s1)
c000305a: addiu      $a0, $zero, 0x1608
c000305e: move       $a1, $zero
c0003060: jals       0x8860
c0003064: li16       $a2, 0x18
c0003066: beqz       $v0, 0x98
c000306a: lui        $v0, 1
c000306e: addiur2    $v0, $v0, 1
c0003070: lui        $v1, 0xcf80
c0003074: sw         $v0, 0x1608($v1)
c0003078: li16       $a0, 1
c000307a: addiu      $a1, $zero, 0x1608
c000307e: move       $a2, $zero
c0003080: jals       0x889c
c0003084: li16       $a3, 1
c0003086: beqz16     $v0, 0x7a
c0003088: lui        $s0, 0xcf80
c000308c: lw         $v0, 0x3c($s2)
c0003090: move       $a0, $zero
c0003092: addiu      $a1, $zero, 0x280
c0003096: sw         $a0, 0x1740($s0)
c000309a: sw         $a1, 0x1744($s0)
c000309e: beqz16     $v0, 0x4c
c00030a0: li16       $v0, 0x13
c00030a2: li16       $v0, 0x33
c00030a4: sw         $v0, 0x1720($s0)
c00030a8: li16       $a0, 1
c00030aa: addiu      $a1, $zero, 0x1728
c00030ae: move       $a2, $zero
c00030b0: jals       0x889c
c00030b4: li16       $a3, 1
c00030b6: beqz16     $v0, 0x4a
c00030b8: lui        $v0, 0xbfc0
c00030bc: li16       $v1, 1
c00030be: sw         $v1, 0x1800($v0)
c00030c2: ehb        
c00030c6: sync       0
c00030ca: lw         $v0, 0x1800($v0)
c00030ce: lw16       $v0, 0x20($s0)
c00030d0: li16       $v1, 8
c00030d2: lui        $v0, 0xcf80
c00030d6: sw         $v1, 0x3818($v0)
c00030da: lwm16      $s0, $s1, $s2, $s3, $ra, 0x14($sp)
c00030dc: li16       $a0, 1
c00030de: addiu      $a1, $zero, 0x3820
c00030e2: move       $a2, $zero
c00030e4: li16       $a3, 4
c00030e6: j          0x889c
c00030ea: addiusp    0x28
c00030ec: sw         $v0, 0x1720($s0)
c00030f0: li16       $a0, 1
c00030f2: addiu      $a1, $zero, 0x1728
c00030f6: move       $a2, $zero
c00030f8: jals       0x889c
c00030fc: li16       $a3, 1
c00030fe: bnez16     $v0, -0x2e
c0003100: li16       $v1, 8
c0003102: move       $v0, $zero
c0003104: lwm16      $s0, $s1, $s2, $s3, $ra, 0x14($sp)
c0003106: jraddiusp  0x28
c0003108: addiu      $v0, $zero, 0x5c38
c000310c: sw         $v0, 0x1608($s1)
c0003110: addiu      $a0, $zero, 0x1608
c0003114: move       $a1, $zero
c0003116: jals       0x8860
c000311a: li16       $a2, 0x18
c000311c: beqz16     $v0, -0x1c
c000311e: lui        $v0, 3
c0003122: ori        $v0, $v0, 0x8001
c0003126: lui        $v1, 0xcf80
c000312a: sw         $v0, 0x1608($v1)
c000312e: b16        -0xb6
c0003130: li16       $a0, 1
c0003132: b16        -0xde
c0003134: addiu      $v0, $zero, 0x4858
c0003138: li16       $v1, 8
c000313a: lui        $v0, 0xcf80
c000313e: sw         $v1, 0x3818($v0)
c0003142: li16       $a0, 1
c0003144: addiu      $a1, $zero, 0x3820
c0003148: move       $a2, $zero
c000314a: j          0x889c
c000314e: li16       $a3, 4
c0003150: addiusp    -0x18
c0003152: li16       $v0, 3
c0003154: swm16      $s0, $ra, 0x10($sp)
c0003156: beq        $a0, $v0, 0xe2
c000315a: li16       $v0, 4
c000315c: beq        $a0, $v0, 0x74
c0003160: li16       $v0, 2
c0003162: beq        $a0, $v0, 8
c0003166: nop        
c0003168: move       $v0, $zero
c000316a: lwm16      $s0, $ra, 0x10($sp)
c000316c: jraddiusp  0x18
c000316e: beqz16     $a1, 0x48
c0003170: lui        $s0, 0xcf80
c0003174: lw16       $v0, 0x3c($a1)
c0003176: move       $a0, $zero
c0003178: addiu      $a1, $zero, 0x80
c000317c: sw         $a0, 0x1740($s0)
c0003180: sw         $a1, 0x1744($s0)
c0003184: beqz       $v0, 0x156
c0003188: li16       $v0, 6
c000318a: li16       $v0, 0x26
c000318c: sw         $v0, 0x1720($s0)
c0003190: li16       $a0, 1
c0003192: addiu      $a1, $zero, 0x1728
c0003196: move       $a2, $zero
c0003198: jals       0x889c
c000319c: li16       $a3, 1
c000319e: beqz16     $v0, -0x38
c00031a0: lui        $v0, 0xbfc0
c00031a4: li16       $v1, 1
c00031a6: sw         $v1, 0x1800($v0)
c00031aa: ehb        
c00031ae: sync       0
c00031b2: lw         $v0, 0x1800($v0)
c00031b6: lw16       $v0, 0x20($s0)
c00031b8: li16       $v1, 2
c00031ba: lui        $v0, 0xcf80
c00031be: sw         $v1, 0x3810($v0)
c00031c2: lwm16      $s0, $ra, 0x10($sp)
c00031c4: li16       $a0, 1
c00031c6: addiu      $a1, $zero, 0x3820
c00031ca: move       $a2, $zero
c00031cc: li16       $a3, 1
c00031ce: j          0x889c
c00031d2: addiusp    0x18
c00031d4: beqz16     $a1, 0x4a
c00031d6: lui        $s0, 0xcf80
c00031da: lw16       $v0, 0x3c($a1)
c00031dc: move       $a0, $zero
c00031de: addiu      $a1, $zero, 0x280
c00031e2: sw         $a0, 0x1740($s0)
c00031e6: sw         $a1, 0x1744($s0)
c00031ea: beqz       $v0, 0xd2
c00031ee: li16       $v0, 0x12
c00031f0: li16       $v0, 0x32
c00031f2: sw         $v0, 0x1720($s0)
c00031f6: li16       $a0, 1
c00031f8: addiu      $a1, $zero, 0x1728
c00031fc: move       $a2, $zero
c00031fe: jals       0x889c
c0003202: li16       $a3, 1
c0003204: beqz       $v0, -0xa0
c0003208: lui        $v0, 0xbfc0
c000320c: li16       $v1, 1
c000320e: sw         $v1, 0x1800($v0)
c0003212: ehb        
c0003216: sync       0
c000321a: lw         $v0, 0x1800($v0)
c000321e: lw16       $v0, 0x20($s0)
c0003220: li16       $v1, 8
c0003222: lui        $v0, 0xcf80
c0003226: sw         $v1, 0x3810($v0)
c000322a: lwm16      $s0, $ra, 0x10($sp)
c000322c: li16       $a0, 1
c000322e: addiu      $a1, $zero, 0x3820
c0003232: move       $a2, $zero
c0003234: li16       $a3, 1
c0003236: j          0x889c
c000323a: addiusp    0x18
c000323c: beqz16     $a1, 0x48
c000323e: lui        $s0, 0xcf80
c0003242: lw16       $v0, 0x3c($a1)
c0003244: move       $a0, $zero
c0003246: addiu      $a1, $zero, 0x180
c000324a: sw         $a0, 0x1740($s0)
c000324e: sw         $a1, 0x1744($s0)
c0003252: beqz16     $v0, 0x4e
c0003254: li16       $v0, 0xa
c0003256: li16       $v0, 0x2a
c0003258: sw         $v0, 0x1720($s0)
c000325c: li16       $a0, 1
c000325e: addiu      $a1, $zero, 0x1728
c0003262: move       $a2, $zero
c0003264: jals       0x889c
c0003268: li16       $a3, 1
c000326a: beqz       $v0, -0x106
c000326e: lui        $v0, 0xbfc0
c0003272: li16       $v1, 1
c0003274: sw         $v1, 0x1800($v0)
c0003278: ehb        
c000327c: sync       0
c0003280: lw         $v0, 0x1800($v0)
c0003284: lw16       $v0, 0x20($s0)
c0003286: li16       $v1, 4
c0003288: lui        $v0, 0xcf80
c000328c: sw         $v1, 0x3810($v0)
c0003290: lwm16      $s0, $ra, 0x10($sp)
c0003292: li16       $a0, 1
c0003294: addiu      $a1, $zero, 0x3820
c0003298: move       $a2, $zero
c000329a: li16       $a3, 1
c000329c: j          0x889c
c00032a0: addiusp    0x18
c00032a2: sw         $v0, 0x1720($s0)
c00032a6: li16       $a0, 1
c00032a8: addiu      $a1, $zero, 0x1728
c00032ac: move       $a2, $zero
c00032ae: jals       0x889c
c00032b2: li16       $a3, 1
c00032b4: beqz       $v0, -0x150
c00032b8: li16       $v1, 4
c00032ba: b16        -0x30
c00032bc: lui        $v0, 0xcf80
c00032c0: sw         $v0, 0x1720($s0)
c00032c4: li16       $a0, 1
c00032c6: addiu      $a1, $zero, 0x1728
c00032ca: move       $a2, $zero
c00032cc: jals       0x889c
c00032d0: li16       $a3, 1
c00032d2: beqz       $v0, -0x16e
c00032d6: li16       $v1, 8
c00032d8: b16        -0xb4
c00032da: lui        $v0, 0xcf80
c00032de: sw         $v0, 0x1720($s0)
c00032e2: li16       $a0, 1
c00032e4: addiu      $a1, $zero, 0x1728
c00032e8: move       $a2, $zero
c00032ea: jals       0x889c
c00032ee: li16       $a3, 1
c00032f0: bne        $v0, $zero, -0x13a
c00032f4: li16       $v1, 2
c00032f6: b16        -0x18e
c00032f8: move       $v0, $zero
c00032fa: nop        
c00032fc: addiusp    -0x18
c00032fe: sw         $ra, 0x14($sp)
c0003300: lui        $v0, 0x9fc0
c0003304: addiu      $v0, $v0, 0x2c31
c0003308: jalrs16    $v0
c000330a: li16       $a0, 1
c000330c: lw         $ra, 0x14($sp)
c000330e: li16       $v0, 1
c0003310: jraddiusp  0x18
c0003312: nop        
c0003314: jr16       $ra
c0003316: li16       $v0, 1
c0003318: lui        $v0, 0x8000
c000331c: addiu      $v1, $v0, 0x800
c0003320: cache      1, ($v0)
c0003324: addiur2    $v0, $v0, 0x10
c0003326: bne        $v0, $v1, -0xa
c000332a: nop        
c000332c: addiusp    -0x18
c000332e: lui        $v0, 0xbfc0
c0003332: li16       $v1, 1
c0003334: sw         $ra, 0x14($sp)
c0003336: sw         $v1, 0x1800($v0)
c000333a: ehb        
c000333e: sync       0
c0003342: lw         $v0, 0x1800($v0)
c0003346: lui        $v0, 0xcf80
c000334a: lw16       $v0, 0x20($v0)
c000334c: lui        $v0, 0x9fc0
c0003350: addiu      $v0, $v0, 0x2c31
c0003354: jalrs16    $v0
c0003356: li16       $a0, 1
c0003358: lw         $ra, 0x14($sp)
c000335a: li16       $v0, 1
c000335c: jraddiusp  0x18
c000335e: nop        
c0003360: addiusp    -0x20
c0003362: li16       $v0, 0x10
c0003364: swm16      $s0, $s1, $ra, 0x14($sp)
c0003366: lui        $s1, 0xcf80
c000336a: sw         $v0, 0x3818($s1)
c000336e: move       $s0, $a0
c0003370: addiu      $a1, $zero, 0x3820
c0003374: li16       $a0, 1
c0003376: move       $a2, $zero
c0003378: jals       0x889c
c000337c: li16       $a3, 4
c000337e: beqz16     $v0, 0x3a
c0003380: andi16     $a3, $s0, 7
c0003382: sw         $a3, 0x12a0($s1)
c0003386: li16       $a0, 1
c0003388: addiu      $a1, $zero, 0x12a0
c000338c: jals       0x889c
c0003390: move       $a2, $zero
c0003392: beqz16     $v0, 0x26
c0003394: andi16     $s0, $s0, 0x10
c0003396: beqz16     $s0, 0x24
c0003398: lw         $v1, -0xdbc($gp)
c000339c: andi16     $v1, $v1, 2
c000339e: beqzc      $v1, 0x1a
c00033a2: li16       $v0, 1
c00033a4: sw         $v0, 0x1348($s1)
c00033a8: li16       $a0, 1
c00033aa: lwm16      $s0, $s1, $ra, 0x14($sp)
c00033ac: addiu      $a1, $zero, 0x1348
c00033b0: move       $a2, $zero
c00033b2: li16       $a3, 1
c00033b4: j          0x889c
c00033b8: addiusp    0x20
c00033ba: move       $v0, $zero
c00033bc: lwm16      $s0, $s1, $ra, 0x14($sp)
c00033be: jraddiusp  0x20
c00033c0: addiusp    -0x18
c00033c2: li16       $v0, 0x10
c00033c4: swm16      $s0, $ra, 0x10($sp)
c00033c6: lui        $s0, 0xcf80
c00033ca: sw         $v0, 0x3818($s0)
c00033ce: li16       $a0, 1
c00033d0: addiu      $a1, $zero, 0x3820
c00033d4: move       $a2, $zero
c00033d6: jals       0x889c
c00033da: li16       $a3, 4
c00033dc: beqz16     $v0, 0x38
c00033de: li16       $v0, 4
c00033e0: sw         $v0, 0x12a0($s0)
c00033e4: li16       $a0, 1
c00033e6: addiu      $a1, $zero, 0x12a0
c00033ea: move       $a2, $zero
c00033ec: jals       0x889c
c00033f0: li16       $a3, 4
c00033f2: beqz16     $v0, 0x22
c00033f4: lw         $v1, -0xdbc($gp)
c00033f8: andi16     $v1, $v1, 2
c00033fa: beqzc      $v1, 0x1a
c00033fe: li16       $v0, 1
c0003400: sw         $v0, 0x1348($s0)
c0003404: li16       $a0, 1
c0003406: lwm16      $s0, $ra, 0x10($sp)
c0003408: addiu      $a1, $zero, 0x1348
c000340c: move       $a2, $zero
c000340e: li16       $a3, 1
c0003410: j          0x889c
c0003414: addiusp    0x18
c0003416: move       $v0, $zero
c0003418: lwm16      $s0, $ra, 0x10($sp)
c000341a: jraddiusp  0x18
c000341c: addiusp    -0x18
c000341e: li16       $v0, 0x10
c0003420: swm16      $s0, $ra, 0x10($sp)
c0003422: lui        $s0, 0xcf80
c0003426: sw         $v0, 0x3818($s0)
c000342a: li16       $a0, 1
c000342c: addiu      $a1, $zero, 0x3820
c0003430: move       $a2, $zero
c0003432: jals       0x889c
c0003436: li16       $a3, 4
c0003438: beqz16     $v0, 0x38
c000343a: li16       $v0, 4
c000343c: sw         $v0, 0x12a0($s0)
c0003440: li16       $a0, 1
c0003442: addiu      $a1, $zero, 0x12a0
c0003446: move       $a2, $zero
c0003448: jals       0x889c
c000344c: li16       $a3, 4
c000344e: beqz16     $v0, 0x22
c0003450: lw         $v1, -0xdbc($gp)
c0003454: andi16     $v1, $v1, 2
c0003456: beqzc      $v1, 0x1a
c000345a: li16       $v0, 1
c000345c: sw         $v0, 0x1348($s0)
c0003460: li16       $a0, 1
c0003462: lwm16      $s0, $ra, 0x10($sp)
c0003464: addiu      $a1, $zero, 0x1348
c0003468: move       $a2, $zero
c000346a: li16       $a3, 1
c000346c: j          0x889c
c0003470: addiusp    0x18
c0003472: move       $v0, $zero
c0003474: lwm16      $s0, $ra, 0x10($sp)
c0003476: jraddiusp  0x18
c0003478: addiusp    -0x18
c000347a: li16       $v0, 0x10
c000347c: swm16      $s0, $ra, 0x10($sp)
c000347e: lui        $s0, 0xcf80
c0003482: sw         $v0, 0x3818($s0)
c0003486: li16       $a0, 1
c0003488: addiu      $a1, $zero, 0x3820
c000348c: move       $a2, $zero
c000348e: jals       0x889c
c0003492: li16       $a3, 4
c0003494: beqz16     $v0, 0x38
c0003496: li16       $v0, 4
c0003498: sw         $v0, 0x12a0($s0)
c000349c: li16       $a0, 1
c000349e: addiu      $a1, $zero, 0x12a0
c00034a2: move       $a2, $zero
c00034a4: jals       0x889c
c00034a8: li16       $a3, 4
c00034aa: beqz16     $v0, 0x22
c00034ac: lw         $v1, -0xdbc($gp)
c00034b0: andi16     $v1, $v1, 2
c00034b2: beqzc      $v1, 0x1a
c00034b6: li16       $v0, 1
c00034b8: sw         $v0, 0x1348($s0)
c00034bc: li16       $a0, 1
c00034be: lwm16      $s0, $ra, 0x10($sp)
c00034c0: addiu      $a1, $zero, 0x1348
c00034c4: move       $a2, $zero
c00034c6: li16       $a3, 1
c00034c8: j          0x889c
c00034cc: addiusp    0x18
c00034ce: move       $v0, $zero
c00034d0: lwm16      $s0, $ra, 0x10($sp)
c00034d2: jraddiusp  0x18
c00034d4: addiusp    -0x28
c00034d6: li16       $v0, 0x10
c00034d8: swm16      $s0, $s1, $ra, 0x1c($sp)
c00034da: lui        $s1, 0xcf80
c00034de: lw16       $s0, ($a0)
c00034e0: sw         $v0, 0x3818($s1)
c00034e4: li16       $a0, 1
c00034e6: addiu      $a1, $zero, 0x3820
c00034ea: move       $a2, $zero
c00034ec: jals       0x889c
c00034f0: li16       $a3, 4
c00034f2: beqz16     $v0, 0x68
c00034f4: andi16     $a3, $s0, 7
c00034f6: sw         $a3, 0x12a0($s1)
c00034fa: li16       $a0, 1
c00034fc: addiu      $a1, $zero, 0x12a0
c0003500: jals       0x889c
c0003504: move       $a2, $zero
c0003506: beqz16     $v0, 0x54
c0003508: andi16     $s0, $s0, 0x10
c000350a: beqz16     $s0, 0x20
c000350c: lw         $v1, -0xdbc($gp)
c0003510: andi16     $v1, $v1, 2
c0003512: beqz16     $v1, 0x1c
c0003514: lui        $v1, 0xbfc0
c0003518: li16       $v0, 1
c000351a: sw         $v0, 0x1348($s1)
c000351e: li16       $a0, 1
c0003520: addiu      $a1, $zero, 0x1348
c0003524: move       $a2, $zero
c0003526: jals       0x889c
c000352a: li16       $a3, 1
c000352c: lui        $v1, 0xbfc0
c0003530: li16       $a0, 1
c0003532: sw         $v0, 0x10($sp)
c0003534: sw         $a0, 0x1800($v1)
c0003538: ehb        
c000353c: sync       0
c0003540: lw         $v1, 0x1800($v1)
c0003544: lui        $v1, 0xcf80
c0003548: lw16       $v1, 0x20($v1)
c000354a: lui        $v1, 0x9fc0
c000354e: addiu      $v1, $v1, 0x2c31
c0003552: jalrs16    $v1
c0003554: nop        
c0003556: lw         $v0, 0x10($sp)
c0003558: lwm16      $s0, $s1, $ra, 0x1c($sp)
c000355a: jraddiusp  0x28
c000355c: move       $v0, $zero
c000355e: lui        $v1, 0xbfc0
c0003562: li16       $a0, 1
c0003564: sw         $v0, 0x10($sp)
c0003566: sw         $a0, 0x1800($v1)
c000356a: ehb        
c000356e: sync       0
c0003572: lw         $v1, 0x1800($v1)
c0003576: lui        $v1, 0xcf80
c000357a: lw16       $v1, 0x20($v1)
c000357c: lui        $v1, 0x9fc0
c0003580: addiu      $v1, $v1, 0x2c31
c0003584: jalrs16    $v1
c0003586: nop        
c0003588: lw         $v0, 0x10($sp)
c000358a: lwm16      $s0, $s1, $ra, 0x1c($sp)
c000358c: jraddiusp  0x28
c000358e: nop        
c0003590: lbu16      $v0, 5($a0)
c0003592: addiusp    -0x18
c0003594: bnez16     $v0, 0x18
c0003596: sw         $ra, 0x14($sp)
c0003598: lbu16      $v0, 4($a0)
c000359a: beqz16     $v0, 0xc
c000359c: lui        $v0, 0x9fc0
c00035a0: addiu      $v0, $v0, 0x2c31
c00035a4: jalrs16    $v0
c00035a6: li16       $a0, 1
c00035a8: lw         $ra, 0x14($sp)
c00035aa: li16       $v0, 1
c00035ac: jraddiusp  0x18
c00035ae: lw16       $v0, ($a0)
c00035b0: lui        $v1, 0xc1ff
c00035b4: ori        $v1, $v1, 0xfffc
c00035b8: beqz16     $v0, 0x36
c00035ba: and16      $v1, $v0
c00035bc: sll        $v0, $a1, 0x19
c00035c0: addu16     $v0, $v0, $v1
c00035c2: beqzc      $v0, 0x2a
c00035c6: lw16       $a0, 0x3c($v0)
c00035c8: li16       $a1, 8
c00035ca: sltiu      $v1, $a0, 9
c00035ce: movz       $a0, $a1, $v1
c00035d2: sll16      $v1, $a0, 4
c00035d4: sll16      $a1, $a0, 6
c00035d6: addu16     $a1, $v1, $a1
c00035d8: addiu      $v1, $gp, -0x1544
c00035dc: addu16     $v1, $v1, $a1
c00035de: lw         $v1, 0x15c($v1)
c00035e2: bne        $v0, $v1, -0x3c
c00035e6: lw         $ra, 0x14($sp)
c00035e8: move       $a1, $v0
c00035ea: j          0x3150
c00035ee: addiusp    0x18
c00035f0: lw         $v0, -0x1540($gp)
c00035f4: andi16     $v0, $v0, 2
c00035f6: beqzc      $v0, -0x52
c00035fa: lui        $a0, 0x7002
c00035fe: addiu      $a0, $a0, 0x10ae
c0003602: jals       0x2088
c0003606: move       $a2, $zero
c0003608: b16        -0x60
c000360a: lw         $ra, 0x14($sp)
c000360c: sltiu      $v0, $a0, 0x70
c0003610: beqz       $v0, 0x82
c0003614: lw         $a3, -0xeec($gp)
c0003618: lui        $v0, 0xc003
c000361c: addiu      $v0, $v0, 0x3670
c0003620: lwxs       $v0, $a0($v0)
c0003624: jrc        $v0
c0003626: move       $v0, $a0
c0003628: addius5    $v0, 3
c000362a: sll16      $v0, $v0, 6
c000362c: addu16     $v0, $a3, $v0
c000362e: beqzc      $v0, 0xfa
c0003632: beqzc      $a1, 0x62
c0003636: li16       $a0, 1
c0003638: sw16       $a0, 4($v0)
c000363a: lw16       $v1, 8($a2)
c000363c: beqz16     $v1, 8
c000363e: lui        $v0, 0xcf80
c0003642: or16       $v0, $v1
c0003644: sw16       $a0, ($v0)
c0003646: addiu      $v0, $a3, 0xc4
c000364a: addiu      $a2, $a3, 0x1004
c000364e: move       $v1, $zero
c0003650: lw16       $a1, ($v0)
c0003652: addiur2    $a0, $v1, 1
c0003654: addiu      $v0, $v0, 0x40
c0003658: bne        $v0, $a2, -0xc
c000365c: movn       $v1, $a0, $a1
c0003660: j          0x3318
c0003664: sw         $v1, 0xbc($a3)
c0003668: andi16     $v0, $a0, 0xf
c000366a: b16        -0x44
c000366c: addius5    $v0, 5
c000366e: andi16     $v0, $a0, 0xf
c0003670: b16        -0x4a
c0003672: addiu      $v0, $v0, 0xd
c0003676: andi16     $v0, $a0, 0xf
c0003678: b16        -0x52
c000367a: addiu      $v0, $v0, 0x1d
c000367e: andi16     $v0, $a0, 0xf
c0003680: b16        -0x5a
c0003682: addiu      $v0, $v0, 0x25
c0003686: andi16     $v0, $a0, 0xf
c0003688: b16        -0x62
c000368a: addiu      $v0, $v0, 0x29
c000368e: andi16     $v0, $a0, 0xf
c0003690: b16        -0x6a
c0003692: addiu      $v0, $v0, 0x2d
c0003696: jrc        $ra
c0003698: sw16       $zero, 4($v0)
c000369a: lw16       $v1, 8($a2)
c000369c: beqz16     $v1, 8
c000369e: lui        $v0, 0xcf80
c00036a2: or16       $v0, $v1
c00036a4: sw16       $zero, ($v0)
c00036a6: andi16     $a0, $a0, 0x8000
c00036a8: bnez16     $a0, -0x60
c00036aa: addiu      $v0, $a3, 0xc4
c00036ae: lbu        $v0, 0x14($a2)
c00036b2: beqz16     $v0, -0x6e
c00036b4: lui        $a1, 0xcf80
c00036b8: move       $v1, $zero
c00036ba: ori        $t0, $zero, 0x8480
c00036be: addiu      $t1, $zero, 0x7610
c00036c2: addiu      $t2, $zero, 3
c00036c6: b16        0x28
c00036c8: ori        $t3, $a1, 0x84a0
c00036cc: or         $a0, $v0, $a1
c00036d0: move       $t4, $zero
c00036d2: move       $t5, $zero
c00036d4: sw         $t4, ($a0)
c00036d8: sw         $t5, 4($a0)
c00036dc: beq        $v0, $t1, 0x3a
c00036e0: nop        
c00036e2: lbu        $v0, 0x14($a2)
c00036e6: addiur2    $v1, $v1, 1
c00036e8: sltu       $v0, $v1, $v0
c00036ec: beqzc      $v0, -0xaa
c00036f0: lbu        $v0, 0x17($a2)
c00036f4: lw16       $a0, 0xc($a2)
c00036f6: sllv       $v0, $v1, $v0
c00036fa: bne        $a0, $t0, -0x32
c00036fe: addu16     $v0, $v0, $a0
c0003700: bne        $v1, $t2, -0x34
c0003704: or         $a0, $v0, $a1
c0003708: move       $t4, $zero
c000370a: move       $t5, $zero
c000370c: sw         $t4, ($t3)
c0003710: sw         $t5, 4($t3)
c0003714: b16        -0x30
c0003716: lbu        $v0, 0x14($a2)
c000371a: lw         $v0, 0x7610($a1)
c000371e: ori        $v0, $v0, 0x8000
c0003722: sw         $v0, 0x7610($a1)
c0003726: b16        -0x42
c0003728: lbu        $v0, 0x14($a2)
c000372c: jrc        $ra
c000372e: nop        
c0003730: lw         $t2, -0x1524($gp)
c0003734: lw         $t1, -0x1530($gp)
c0003738: lw         $t0, -0x152c($gp)
c000373c: lw         $v0, -0x1518($gp)
c0003740: addiu      $v1, $t2, 1
c0003744: sltu       $t3, $t1, $t0
c0003748: lw16       $a3, 0x10($v0)
c000374a: sw         $v1, -0x1524($gp)
c000374e: lw         $t4, 0xc($v0)
c0003752: lw         $v1, -0x1534($gp)
c0003756: beqz       $t3, 0x90
c000375a: lw16       $v0, 0x18($v0)
c000375c: sltu       $t3, $v1, $t0
c0003760: beqz       $t3, 0x86
c0003764: sltu       $a3, $a3, $v0
c0003768: beqz       $a3, 0x7e
c000376c: sltu       $a3, $t4, $v0
c0003770: beqzc      $a3, 0x76
c0003774: bne        $t0, $v0, 0x72
c0003778: addu       $a3, $t0, $v1
c000377c: sltu       $t3, $t1, $v1
c0003780: subu       $a3, $a3, $t1
c0003784: subu       $v0, $v1, $t1
c0003788: movn       $a3, $v0, $t3
c000378c: addiur2    $a1, $a1, 0x18
c000378e: sltu       $a3, $a1, $a3
c0003792: beqz16     $a3, 0x5a
c0003794: sltu       $v0, $t1, $t4
c0003798: lw         $v0, -0x1510($gp)
c000379c: addu       $v0, $v0, $t1
c00037a0: beqz16     $v0, 0x6c
c00037a2: sw         $v1, -0x1534($gp)
c00037a6: lui        $a1, 0xcf80
c00037aa: lw         $t0, 0x160($a1)
c00037ae: lw         $t1, 0x164($a1)
c00037b2: lui        $v1, 0x4857
c00037b6: andi       $a0, $a0, 0x7fff
c00037ba: addiu      $v1, $v1, 0x5042
c00037be: xor        $a3, $t0, $t1
c00037c2: sw16       $v1, ($v0)
c00037c4: sw16       $a2, 4($v0)
c00037c6: sw16       $a0, 8($v0)
c00037c8: bgez       $a3, 0xc
c00037cc: sw         $t2, 0xc($v0)
c00037d0: lw         $t0, 0x160($a1)
c00037d4: lw         $t1, 0x164($a1)
c00037d8: andi       $v1, $t1, 0xffff
c00037dc: sw         $t0, 0x10($v0)
c00037e0: sw16       $v1, 0x14($v0)
c00037e2: jr16       $ra
c00037e4: addiur2    $v0, $v0, 0x18
c00037e6: sw         $t4, -0x1534($gp)
c00037ea: jr16       $ra
c00037ec: move       $v0, $zero
c00037ee: bnezc      $v0, 0x16
c00037f2: addu       $t0, $t4, $t0
c00037f6: subu       $t0, $t0, $t1
c00037fa: sltu       $a1, $a1, $t0
c00037fe: beqz16     $a1, -0x1a
c0003800: move       $v1, $t4
c0003802: b16        -0x68
c0003804: lw         $v0, -0x1510($gp)
c0003808: b16        -0x10
c000380a: subu       $t0, $t4, $t1
c000380e: jrc        $ra
c0003810: lw         $t3, -0x1524($gp)
c0003814: lw         $t2, -0x1530($gp)
c0003818: lw         $t1, -0x152c($gp)
c000381c: lw         $v0, -0x1518($gp)
c0003820: addiu      $v1, $t3, 1
c0003824: sltu       $t4, $t2, $t1
c0003828: lw         $t0, 0x10($v0)
c000382c: sw         $v1, -0x1524($gp)
c0003830: lw         $t5, 0xc($v0)
c0003834: lw         $v1, -0x1534($gp)
c0003838: beqz       $t4, 0x9e
c000383c: lw16       $v0, 0x18($v0)
c000383e: sltu       $t4, $v1, $t1
c0003842: beqz       $t4, 0x94
c0003846: sltu       $t0, $t0, $v0
c000384a: beqz       $t0, 0x8c
c000384e: sltu       $t0, $t5, $v0
c0003852: beqzc      $t0, 0x84
c0003856: bne        $t1, $v0, 0x80
c000385a: addu       $t0, $t1, $v1
c000385e: sltu       $t4, $t2, $v1
c0003862: subu       $t0, $t0, $t2
c0003866: subu       $v0, $v1, $t2
c000386a: movn       $t0, $v0, $t4
c000386e: addiur2    $a1, $a1, 0x18
c0003870: sltu       $t0, $a1, $t0
c0003874: beqz       $t0, 0x66
c0003878: sltu       $v0, $t2, $t5
c000387c: lw         $v0, -0x1510($gp)
c0003880: addu       $v0, $v0, $t2
c0003884: beqz16     $v0, 0x78
c0003886: sw         $v1, -0x1534($gp)
c000388a: lui        $a1, 0xcf80
c000388e: lw         $t0, 0x160($a1)
c0003892: lw         $t1, 0x164($a1)
c0003896: sll        $v1, $a3, 0x18
c000389a: lui        $a3, 0x700
c000389e: andi       $a0, $a0, 0x7fff
c00038a2: and16      $a3, $v1
c00038a4: lui        $v1, 0x4857
c00038a8: or16       $a3, $a0
c00038aa: addiu      $v1, $v1, 0x5042
c00038ae: xor        $a0, $t0, $t1
c00038b2: sw16       $v1, ($v0)
c00038b4: swp        $a2, 4($v0)
c00038b8: bgez       $a0, 0xc
c00038bc: sw         $t3, 0xc($v0)
c00038c0: lw         $t0, 0x160($a1)
c00038c4: lw         $t1, 0x164($a1)
c00038c8: andi       $v1, $t1, 0xffff
c00038cc: sw         $t0, 0x10($v0)
c00038d0: sw16       $v1, 0x14($v0)
c00038d2: jr16       $ra
c00038d4: addiur2    $v0, $v0, 0x18
c00038d6: sw         $t5, -0x1534($gp)
c00038da: jr16       $ra
c00038dc: move       $v0, $zero
c00038de: bnezc      $v0, 0x16
c00038e2: addu       $t1, $t5, $t1
c00038e6: subu       $t1, $t1, $t2
c00038ea: sltu       $a1, $a1, $t1
c00038ee: beqz16     $a1, -0x1a
c00038f0: move       $v1, $t5
c00038f2: b16        -0x74
c00038f4: lw         $v0, -0x1510($gp)
c00038f8: b16        -0x10
c00038fa: subu       $t1, $t5, $t2
c00038fe: jrc        $ra
c0003900: lw         $v0, -0x1510($gp)
c0003904: addiusp    -0x18
c0003906: swm16      $s0, $ra, 0x10($sp)
c0003908: beqzc      $v0, 0xb0
c000390c: .word 0c02fc00
c0003910: addiu      $v0, $zero, -2
c0003914: and16      $v0, $s0
c0003916: .word 4c00fc02
c000391a: ehb        
c000391e: li16       $a0, 0x39
c0003920: addiu      $a1, $zero, 0xc0
c0003924: jal        0x3730
c0003928: addiu      $a2, $zero, 0xc0
c000392c: beqz16     $v0, 0x78
c000392e: li16       $v1, 6
c0003930: lw         $a1, -0x1040($gp)
c0003934: sw16       $v1, ($v0)
c0003936: addiur2    $a0, $v0, 4
c0003938: addiu      $v1, $a1, 0x17c
c000393c: addiu      $a1, $a1, 0x21c
c0003940: lw         $t1, ($v1)
c0003944: lw         $t0, 4($v1)
c0003948: lw16       $a3, 8($v1)
c000394a: lw16       $a2, 0xc($v1)
c000394c: addiur2    $v1, $v1, 0x10
c000394e: sw         $t1, ($a0)
c0003952: sw         $t0, 4($a0)
c0003956: sw16       $a3, 8($a0)
c0003958: sw16       $a2, 0xc($a0)
c000395a: bne        $v1, $a1, -0x1e
c000395e: addiur2    $a0, $a0, 0x10
c0003960: lw16       $v1, 0x1c($v0)
c0003962: lui        $a1, 0xbfc0
c0003966: li16       $a3, 1
c0003968: li16       $a0, 1
c000396a: ori        $v1, $v1, 0x1000
c000396e: sh         $a0, 0x22($v0)
c0003972: sw16       $v1, 0x1c($v0)
c0003974: sw         $a3, 0x1800($a1)
c0003978: ehb        
c000397c: sync       0
c0003980: lw         $v0, 0x1800($a1)
c0003984: lw         $v0, -0x1530($gp)
c0003988: lw         $a0, -0x152c($gp)
c000398c: lui        $a2, 0xcf80
c0003990: lw16       $v1, 0x20($a2)
c0003992: addiu      $v0, $v0, 0xc0
c0003996: sltu       $a0, $v0, $a0
c000399a: beqz16     $a0, 0x24
c000399c: lw         $v1, -0x1518($gp)
c00039a0: sw16       $v0, 0x10($v1)
c00039a2: sw         $v0, -0x1530($gp)
c00039a6: .word 4c00fc00
c00039aa: addiu      $v1, $zero, -2
c00039ae: and16      $v0, $v1
c00039b0: andi16     $s0, $s0, 1
c00039b2: or16       $s0, $v0
c00039b4: .word 0c02fc02
c00039b8: ehb        
c00039bc: lwm16      $s0, $ra, 0x10($sp)
c00039be: jraddiusp  0x18
c00039c0: sw16       $v0, 0x14($v1)
c00039c2: sw         $a3, 0x1800($a1)
c00039c6: ehb        
c00039ca: sync       0
c00039ce: lw         $v0, 0x1800($a1)
c00039d2: lw16       $v0, 0x20($a2)
c00039d4: move       $v0, $zero
c00039d6: sw16       $v0, 0x10($v1)
c00039d8: b16        -0x34
c00039da: sw         $v0, -0x1530($gp)
c00039de: nop        
c00039e0: addiusp    -0x20
c00039e2: move       $a3, $a2
c00039e4: swm16      $s0, $s1, $ra, 0x14($sp)
c00039e6: move       $s1, $a1
c00039e8: .word 0c02fc00
c00039ec: addiu      $v0, $zero, -2
c00039f0: and16      $v0, $s0
c00039f2: .word 4c00fc02
c00039f6: ehb        
c00039fa: li16       $a1, 0x18
c00039fc: jals       0x3810
c0003a00: li16       $a2, 0x30
c0003a02: beqz16     $v0, 0x5e
c0003a04: lui        $v1, 0xc003
c0003a08: addiu      $v1, $v1, 0x2368
c0003a0c: lwxs       $s1, $s1($v1)
c0003a10: sw16       $zero, 4($v0)
c0003a12: sw16       $s1, ($v0)
c0003a14: lw         $v1, -0xda8($gp)
c0003a18: lbu        $v1, 0x2800($v1)
c0003a1c: sw16       $v1, 0x10($v0)
c0003a1e: .word 7900fc08
c0003a22: sw16       $v1, 8($v0)
c0003a24: .word 7900fc18
c0003a28: lui        $a0, 0xbfc0
c0003a2c: li16       $a3, 1
c0003a2e: sw16       $v1, 0xc($v0)
c0003a30: sw         $a3, 0x1800($a0)
c0003a34: ehb        
c0003a38: sync       0
c0003a3c: lw         $v0, 0x1800($a0)
c0003a40: lw         $v0, -0x1530($gp)
c0003a44: lw         $v1, -0x152c($gp)
c0003a48: lui        $a2, 0xcf80
c0003a4c: lw16       $a1, 0x20($a2)
c0003a4e: addiu      $v0, $v0, 0x30
c0003a52: sltu       $v1, $v0, $v1
c0003a56: beqz16     $v1, 0x24
c0003a58: lw         $a1, -0x1518($gp)
c0003a5c: sw16       $v0, 0x10($a1)
c0003a5e: sw         $v0, -0x1530($gp)
c0003a62: .word 4c00fc00
c0003a66: addiu      $v1, $zero, -2
c0003a6a: and16      $v0, $v1
c0003a6c: andi16     $s0, $s0, 1
c0003a6e: or16       $s0, $v0
c0003a70: .word 0c02fc02
c0003a74: ehb        
c0003a78: lwm16      $s0, $s1, $ra, 0x14($sp)
c0003a7a: jraddiusp  0x20
c0003a7c: sw16       $v0, 0x14($a1)
c0003a7e: sw         $a3, 0x1800($a0)
c0003a82: ehb        
c0003a86: sync       0
c0003a8a: lw         $v0, 0x1800($a0)
c0003a8e: lw16       $v0, 0x20($a2)
c0003a90: b16        -0x36
c0003a92: move       $v0, $zero
c0003a94: addiusp    -0x28
c0003a96: swm16      $s0, $s1, $s2, $s3, $ra, 0x14($sp)
c0003a98: move       $s3, $a0
c0003a9a: move       $s2, $a1
c0003a9c: move       $s0, $a2
c0003a9e: li16       $a0, 0x39
c0003aa0: li16       $a1, 0x28
c0003aa2: li16       $a2, 0x28
c0003aa4: jals       0x3730
c0003aa8: move       $s1, $a3
c0003aaa: beqz16     $v0, 0x50
c0003aac: lui        $v1, 0xc003
c0003ab0: addiu      $v1, $v1, 0x2368
c0003ab4: lwxs       $s0, $s0($v1)
c0003ab8: lui        $a2, 0xbfc0
c0003abc: li16       $a3, 1
c0003abe: sw         $s3, ($v0)
c0003ac2: swp        $s1, 8($v0)
c0003ac6: sw         $s0, 4($v0)
c0003aca: sw         $a3, 0x1800($a2)
c0003ace: ehb        
c0003ad2: sync       0
c0003ad6: lw         $v0, 0x1800($a2)
c0003ada: lw         $v0, -0x1530($gp)
c0003ade: lw         $v1, -0x152c($gp)
c0003ae2: lui        $a1, 0xcf80
c0003ae6: lw16       $a0, 0x20($a1)
c0003ae8: addiu      $v0, $v0, 0x28
c0003aec: sltu       $v1, $v0, $v1
c0003af0: beqz16     $v1, 0xe
c0003af2: lw         $a0, -0x1518($gp)
c0003af6: sw16       $v0, 0x10($a0)
c0003af8: sw         $v0, -0x1530($gp)
c0003afc: lwm16      $s0, $s1, $s2, $s3, $ra, 0x14($sp)
c0003afe: jraddiusp  0x28
c0003b00: sw16       $v0, 0x14($a0)
c0003b02: sw         $a3, 0x1800($a2)
c0003b06: ehb        
c0003b0a: sync       0
c0003b0e: lw         $v0, 0x1800($a2)
c0003b12: lw16       $v0, 0x20($a1)
c0003b14: b16        -0x20
c0003b16: move       $v0, $zero
c0003b18: addiusp    -0x60
c0003b1a: lw         $t0, -0x1530($gp)
c0003b1e: lw         $v1, -0x152c($gp)
c0003b22: swm32      $s0, $s1, $s2, $s3, $s4, $s5, $s6, $fp, $ra, 0x38($sp)
c0003b26: lw         $s4, -0x1524($gp)
c0003b2a: lw         $t1, -0x1518($gp)
c0003b2e: sltu       $t3, $t0, $v1
c0003b32: addiu      $v0, $s4, 1
c0003b36: lw         $t2, 0x10($t1)
c0003b3a: sw         $v0, -0x1524($gp)
c0003b3e: lw         $t4, 0xc($t1)
c0003b42: lw         $v0, -0x1534($gp)
c0003b46: beqz       $t3, 0x134
c0003b4a: lw         $t1, 0x18($t1)
c0003b4e: sltu       $t3, $v0, $v1
c0003b52: beqz       $t3, 0x128
c0003b56: sltu       $t2, $t2, $t1
c0003b5a: beqz       $t2, 0x120
c0003b5e: sltu       $t2, $t4, $t1
c0003b62: beqzc      $t2, 0x118
c0003b66: bne        $v1, $t1, 0x114
c0003b6a: addu       $t1, $v1, $v0
c0003b6e: sltu       $t2, $t0, $v0
c0003b72: subu       $t3, $v0, $t0
c0003b76: subu       $t1, $t1, $t0
c0003b7a: movn       $t1, $t3, $t2
c0003b7e: sltiu      $t1, $t1, 0xc01
c0003b82: bnezc      $t1, 0x3fa
c0003b86: lw         $s1, -0x1510($gp)
c0003b8a: addu       $s1, $s1, $t0
c0003b8e: beqz       $s1, 0xec
c0003b92: sw         $v0, -0x1534($gp)
c0003b96: lw         $v0, 0x78($sp)
c0003b98: lw         $s6, -0xeec($gp)
c0003b9c: swp        $a1, 0x18($s1)
c0003ba0: sw16       $a3, 0x20($s1)
c0003ba2: sw16       $v0, 0x24($s1)
c0003ba4: lw         $v0, 0x7c($sp)
c0003ba6: sw         $zero, 0x44($s1)
c0003baa: addiu      $s5, $s1, 0x50
c0003bae: move       $s2, $a0
c0003bb0: sw16       $v0, 0x28($s1)
c0003bb2: lw         $v0, 0x70($sp)
c0003bb4: move       $s0, $s5
c0003bb6: sw16       $v0, 0x2c($s1)
c0003bb8: lw         $v0, 0x74($sp)
c0003bba: sw16       $v0, 0x30($s1)
c0003bbc: lw         $v0, 0x80($sp)
c0003bc0: sw16       $v0, 0x3c($s1)
c0003bc2: lw         $v0, 0x84($sp)
c0003bc6: sw         $v0, 0x40($s1)
c0003bca: lw         $v0, -0xda8($gp)
c0003bce: lbu        $v0, 0x2800($v0)
c0003bd2: sw16       $v0, 0x34($s1)
c0003bd4: lw         $v0, 0xbc($s6)
c0003bd8: bne        $v0, $zero, 0xc0
c0003bdc: move       $s3, $zero
c0003bde: lw         $v0, 4($s6)
c0003be2: bne        $v0, $zero, 0x252
c0003be6: lw         $v0, -0x106c($gp)
c0003bea: sll        $s3, $s3, 0x10
c0003bee: ori        $s3, $s3, 0x38
c0003bf2: sw         $s3, 0x38($s1)
c0003bf6: subu       $v0, $s0, $s5
c0003bfa: lui        $a0, 0xcf80
c0003bfe: sra        $v0, $v0, 2
c0003c02: lw         $a2, 0x160($a0)
c0003c06: sll16      $v0, $v0, 2
c0003c08: lw         $a3, 0x164($a0)
c0003c0c: addiu      $s0, $v0, 0x3f
c0003c10: addiu      $v0, $zero, -8
c0003c14: and16      $v0, $s0
c0003c16: addiur2    $v0, $v0, 0x18
c0003c18: lui        $v1, 0x4857
c0003c1c: andi16     $v0, $v0, 0xffff
c0003c1e: andi       $s2, $s2, 0x7fff
c0003c22: addiu      $v1, $v1, 0x5042
c0003c26: xor        $a1, $a2, $a3
c0003c2a: sw16       $v1, ($s1)
c0003c2c: sw16       $v0, 4($s1)
c0003c2e: sw         $s2, 8($s1)
c0003c32: bgez       $a1, 0xc
c0003c36: sw         $s4, 0xc($s1)
c0003c3a: lw         $a2, 0x160($a0)
c0003c3e: lw         $a3, 0x164($a0)
c0003c42: andi16     $v1, $a3, 0xffff
c0003c44: lui        $a0, 0xbfc0
c0003c48: li16       $a3, 1
c0003c4a: sw16       $a2, 0x10($s1)
c0003c4c: sw16       $v1, 0x14($s1)
c0003c4e: sw         $a3, 0x1800($a0)
c0003c52: ehb        
c0003c56: sync       0
c0003c5a: lw         $v1, 0x1800($a0)
c0003c5e: lw         $v1, -0x1530($gp)
c0003c62: lui        $a2, 0xcf80
c0003c66: lw16       $a1, 0x20($a2)
c0003c68: addu16     $v0, $v0, $v1
c0003c6a: lw         $v1, -0x152c($gp)
c0003c6e: sltu       $v1, $v0, $v1
c0003c72: beqz16     $v1, 0x10
c0003c74: lw         $a1, -0x1518($gp)
c0003c78: sw16       $v0, 0x10($a1)
c0003c7a: sw         $v0, -0x1530($gp)
c0003c7e: lwm32      $s0, $s1, $s2, $s3, $s4, $s5, $s6, $fp, $ra, 0x38($sp)
c0003c82: jraddiusp  0x60
c0003c84: sw16       $v0, 0x14($a1)
c0003c86: sw         $a3, 0x1800($a0)
c0003c8a: ehb        
c0003c8e: sync       0
c0003c92: lw         $v0, 0x1800($a0)
c0003c96: lw16       $v0, 0x20($a2)
c0003c98: b16        -0x22
c0003c9a: move       $v0, $zero
c0003c9c: lui        $v1, 0xcf80
c0003ca0: addiu      $s7, $s6, 0xc8
c0003ca4: addiu      $a3, $s6, 0x1008
c0003ca8: move       $fp, $zero
c0003caa: addiu      $t0, $zero, -0x4001
c0003cae: ori        $t1, $zero, 0x8480
c0003cb2: b16        0x12
c0003cb4: ori        $t2, $v1, 0x84a0
c0003cb8: addiu      $s7, $s7, 0x40
c0003cbc: beq        $s7, $a3, -0xe2
c0003cc0: nop        
c0003cc2: lw         $v0, 0xbc($s6)
c0003cc6: sltu       $v0, $fp, $v0
c0003cca: beqzc      $v0, -0xf0
c0003cce: lw         $v0, -4($s7)
c0003cd2: beqz16     $v0, -0x18
c0003cd4: addiu      $s7, $s7, 0x40
c0003cd8: addiu      $s7, $s7, -0x40
c0003cdc: lw         $a1, ($s7)
c0003ce0: addiur1sp  $a0, 0x10
c0003ce2: swp        $t1, 0x28($sp)
c0003ce6: sw         $v1, 0x24($sp)
c0003ce8: and        $a1, $a1, $t0
c0003cec: sw         $a3, 0x20($sp)
c0003cee: sw         $t0, 0x1c($sp)
c0003cf0: jal        0xe19c
c0003cf4: sw         $a1, 0x18($sp)
c0003cf8: lw         $a1, 0x18($sp)
c0003cfa: lw         $t0, 0x1c($sp)
c0003cfc: lw         $a3, 0x20($sp)
c0003cfe: sltiu      $a0, $a1, 5
c0003d02: lwp        $t1, 0x28($sp)
c0003d06: bnez16     $a0, 0x10
c0003d08: lw         $v1, 0x24($sp)
c0003d0a: addiu      $a0, $a1, -6
c0003d0e: sltiu      $a0, $a0, 0x6a
c0003d12: beqz16     $a0, -0x5c
c0003d14: srl16      $a1, $a1, 4
c0003d16: addiur2    $a1, $a1, 4
c0003d18: sltu       $v0, $a1, $v0
c0003d1c: beqz16     $v0, -0x66
c0003d1e: lw         $a0, 0x10($sp)
c0003d20: sll16      $a2, $a1, 2
c0003d22: sll16      $a1, $a1, 5
c0003d24: addu       $t3, $a2, $a1
c0003d28: addu       $a0, $a0, $t3
c0003d2c: lw16       $v0, 0x20($a0)
c0003d2e: movep      $a1, $a2, $zero, $zero
c0003d30: swp        $t1, 0x24($sp)
c0003d34: sw         $v1, 0x20($sp)
c0003d36: swp        $a3, 0x18($sp)
c0003d3a: jalr       $v0
c0003d3c: sw         $t3, 0x2c($sp)
c0003d40: lwp        $a3, 0x18($sp)
c0003d44: lwp        $t1, 0x24($sp)
c0003d48: beqz       $v0, -0x94
c0003d4c: lw         $v1, 0x20($sp)
c0003d4e: lw         $a2, 0x10($sp)
c0003d50: lw         $t3, 0x2c($sp)
c0003d52: addu       $a2, $a2, $t3
c0003d56: beqzc      $a2, -0xa2
c0003d5a: lw16       $v0, ($a2)
c0003d5c: lw         $t3, ($s7)
c0003d60: lw         $t5, 0x1c($a2)
c0003d64: swp        $a3, 0x24($sp)
c0003d68: move       $a0, $v0
c0003d6a: subu       $t4, $t3, $v0
c0003d6e: andi       $a1, $t4, 0xff
c0003d72: swp        $t1, 0x30($sp)
c0003d76: sw         $v1, 0x2c($sp)
c0003d78: sw         $a2, 0x20($sp)
c0003d7a: sw         $t3, 0x1c($sp)
c0003d7c: jalr       $t5
c0003d7e: sw         $t4, 0x18($sp)
c0003d82: lw         $t4, 0x18($sp)
c0003d84: lw         $t3, 0x1c($sp)
c0003d86: lwp        $a2, 0x20($sp)
c0003d8a: lw         $t0, 0x28($sp)
c0003d8c: lwp        $t1, 0x30($sp)
c0003d90: beqz       $v0, -0xdc
c0003d94: lw         $v1, 0x2c($sp)
c0003d96: lw16       $v0, 4($a2)
c0003d98: beqz16     $v0, 6
c0003d9a: or16       $v0, $v1
c0003d9c: sw         $t4, ($v0)
c0003da0: lw16       $v0, 8($a2)
c0003da2: or16       $v0, $v1
c0003da4: lw16       $v0, ($v0)
c0003da6: andi16     $v0, $v0, 1
c0003da8: beqzc      $v0, -0xf4
c0003dac: lbu        $t6, 0x14($a2)
c0003db0: beqzc      $t6, 0x22c
c0003db4: lw         $t8, 0xc($a2)
c0003db8: lbu        $t7, 0x17($a2)
c0003dbc: beq        $t8, $t1, 0x1e6
c0003dc0: move       $a0, $zero
c0003dc2: move       $a1, $zero
c0003dc4: addiu      $t9, $zero, 1
c0003dc8: sllv       $v0, $a1, $t7
c0003dcc: addu       $v0, $v0, $t8
c0003dd0: or16       $v0, $v1
c0003dd2: lw         $t4, ($v0)
c0003dd6: lw         $t5, 4($v0)
c0003dda: sllv       $v0, $t9, $a1
c0003dde: or16       $v0, $a0
c0003de0: addiur2    $a1, $a1, 1
c0003de2: or         $t4, $t4, $t5
c0003de6: bne        $t6, $a1, -0x22
c0003dea: movn       $a0, $v0, $t4
c0003dee: sll        $v0, $t3, 0x10
c0003df2: or16       $v0, $a0
c0003df4: sw16       $v0, ($s0)
c0003df6: addius5    $fp, 1
c0003df8: addiur2    $s0, $s0, 4
c0003dfa: lbu        $t3, 0x14($a2)
c0003dfe: beqz       $t3, -0x14a
c0003e02: addius5    $s3, 1
c0003e04: move       $v0, $zero
c0003e06: srlv       $a1, $a0, $v0
c0003e0a: andi16     $a1, $a1, 1
c0003e0c: beqz16     $a1, 0x18
c0003e0e: sll16      $a1, $v0, 3
c0003e10: lw         $t3, 0x10($a2)
c0003e14: addiur2    $s0, $s0, 4
c0003e16: addu       $a1, $a1, $t3
c0003e1a: or16       $a1, $v1
c0003e1c: lw16       $a1, ($a1)
c0003e1e: sw         $a1, -4($s0)
c0003e22: lbu        $t3, 0x14($a2)
c0003e26: addiur2    $v0, $v0, 1
c0003e28: sltu       $a1, $v0, $t3
c0003e2c: bnez16     $a1, -0x24
c0003e2e: srlv       $a1, $a0, $v0
c0003e32: b16        -0x178
c0003e34: addiu      $s7, $s7, 0x40
c0003e38: addiu      $t2, $zero, 1
c0003e3c: lw         $fp, -0x1074($gp)
c0003e40: lw         $s7, -0x1070($gp)
c0003e44: sw         $v0, 0x18($sp)
c0003e46: lw         $v0, -0x1068($gp)
c0003e4a: sllv       $t2, $t2, $s2
c0003e4e: move       $t6, $t2
c0003e50: move       $a1, $s6
c0003e52: sw         $v0, 0x1c($sp)
c0003e54: lui        $t5, 0xc003
c0003e58: andi       $v0, $s2, 0x20
c0003e5c: lui        $s6, 0xc003
c0003e60: movz       $t6, $zero, $v0
c0003e64: movn       $t2, $zero, $v0
c0003e68: addiu      $t4, $zero, 0x70f0
c0003e6c: addiu      $t5, $t5, 0x2340
c0003e70: addiu      $s6, $s6, 0x3830
c0003e74: lui        $t7, 0xcf80
c0003e78: addiu      $t9, $zero, 0x70f5
c0003e7c: lw16       $a3, 8($a1)
c0003e7e: beqz16     $a3, 0x54
c0003e80: move       $t8, $a3
c0003e82: andi       $t1, $t4, 0xffff
c0003e86: xori       $t1, $t1, 0x70f4
c0003e8a: sltu       $t1, $zero, $t1
c0003e8e: movz       $t8, $zero, $t1
c0003e92: addiur2    $a0, $s0, 4
c0003e94: move       $v0, $a1
c0003e96: move       $v1, $zero
c0003e98: beqzc      $t1, 0x48
c0003e9c: lw16       $a2, 0xc($v0)
c0003e9e: addiur2    $a0, $a0, 8
c0003ea0: sw         $a2, -8($a0)
c0003ea4: lw16       $a2, 0xc($v0)
c0003ea6: or         $a2, $a2, $t7
c0003eaa: lw16       $a2, ($a2)
c0003eac: sw         $a2, -4($a0)
c0003eb0: lw16       $a3, 8($a1)
c0003eb2: addiur2    $v1, $v1, 1
c0003eb4: sltu       $a2, $v1, $a3
c0003eb8: bnez16     $a2, -0x22
c0003eba: addiur2    $v0, $v0, 4
c0003ebc: beqz       $t8, 0x14
c0003ec0: andi       $t8, $t8, 0xff
c0003ec4: sll        $v0, $t4, 0x10
c0003ec8: or         $t8, $t8, $v0
c0003ecc: sw         $t8, ($s0)
c0003ed0: addius5    $s3, 1
c0003ed2: move       $s0, $a0
c0003ed4: addius5    $t4, 1
c0003ed6: bne        $t4, $t9, -0x5e
c0003eda: addiu      $a1, $a1, 0x24
c0003ede: b16        -0x2f2
c0003ee0: sll        $s3, $s3, 0x10
c0003ee4: lw         $t3, 0xc($v0)
c0003ee8: sll        $a2, $t3, 3
c0003eec: addu       $a2, $a2, $t5
c0003ef0: lw         $t0, ($a2)
c0003ef4: lw16       $a2, 4($a2)
c0003ef6: and        $t0, $t0, $t2
c0003efa: bne        $t2, $t0, -0x4c
c0003efe: and        $a2, $a2, $t6
c0003f02: bne        $t6, $a2, -0x54
c0003f06: nop        
c0003f08: sw         $t3, ($a0)
c0003f0c: lw16       $a2, 0xc($v0)
c0003f0e: sltiu      $a3, $a2, 5
c0003f12: beqzc      $a3, 0x1e
c0003f16: lwxs       $a3, $a2($s6)
c0003f1a: jrc        $a3
c0003f1c: lw         $a2, 0x1c($sp)
c0003f1e: beqzc      $a2, 0x12
c0003f22: lw16       $a2, 0x1c($a2)
c0003f24: sw16       $a2, 4($a0)
c0003f26: addius5    $t8, 1
c0003f28: addiur2    $a0, $a0, 8
c0003f2a: b16        -0x7a
c0003f2c: lw16       $a3, 8($a1)
c0003f2e: lw         $a2, 0x18($sp)
c0003f30: bnezc      $a2, -0x12
c0003f34: move       $a2, $zero
c0003f36: sw16       $a2, 4($a0)
c0003f38: addius5    $t8, 1
c0003f3a: addiur2    $a0, $a0, 8
c0003f3c: b16        -0x8c
c0003f3e: lw16       $a3, 8($a1)
c0003f40: beqz       $s7, -0xe
c0003f44: move       $a2, $zero
c0003f46: lw         $a2, 0x1c($s7)
c0003f4a: addius5    $t8, 1
c0003f4c: addiur2    $a0, $a0, 8
c0003f4e: sw         $a2, -4($a0)
c0003f52: b16        -0xa2
c0003f54: lw16       $a3, 8($a1)
c0003f56: beqzc      $fp, -0x36
c0003f5a: lw         $a2, 0x1c($fp)
c0003f5e: addius5    $t8, 1
c0003f60: addiur2    $a0, $a0, 8
c0003f62: sw         $a2, -4($a0)
c0003f66: b16        -0xb6
c0003f68: lw16       $a3, 8($a1)
c0003f6a: lw         $a2, 0xf38($t7)
c0003f6e: addius5    $t8, 1
c0003f70: addiur2    $a0, $a0, 8
c0003f72: ext        $a2, $a2, 0xc, 4
c0003f76: addiur2    $a2, $a2, 1
c0003f78: sw         $a2, -4($a0)
c0003f7c: b16        -0xcc
c0003f7e: lw16       $a3, 8($a1)
c0003f80: sltu       $v0, $t0, $t4
c0003f84: bnez16     $v0, 0xc
c0003f86: subu       $v0, $t4, $t0
c0003f8a: addu       $v0, $t4, $v1
c0003f8e: subu       $v0, $v0, $t0
c0003f92: sltiu      $v0, $v0, 0xc01
c0003f96: bnezc      $v0, 6
c0003f9a: b          -0x418
c0003f9e: move       $v0, $t4
c0003fa0: b16        -0x324
c0003fa2: sw         $t4, -0x1534($gp)
c0003fa6: move       $v0, $zero
c0003fa8: addiu      $t8, $zero, 1
c0003fac: sllv       $a1, $v0, $t7
c0003fb0: addu       $a1, $a1, $t1
c0003fb4: xori       $t4, $v0, 3
c0003fb8: or16       $a1, $v1
c0003fba: movz       $a1, $t2, $t4
c0003fbe: lw         $t4, ($a1)
c0003fc2: lw         $t5, 4($a1)
c0003fc6: sllv       $a1, $t8, $v0
c0003fca: or16       $a1, $a0
c0003fcc: addiur2    $v0, $v0, 1
c0003fce: or         $t4, $t4, $t5
c0003fd2: bne        $v0, $t6, -0x2a
c0003fd6: movn       $a0, $a1, $t4
c0003fda: b16        -0x1ea
c0003fdc: sll        $v0, $t3, 0x10
c0003fe0: b16        -0x1f4
c0003fe2: move       $a0, $zero
c0003fe4: addiusp    -0x28
c0003fe6: li16       $v0, 3
c0003fe8: swm32      $s0, $s1, $s2, $s3, $s4, $ra, 0x10($sp)
c0003fec: move       $s0, $a1
c0003fee: move       $s3, $a2
c0003ff0: beq        $a1, $v0, 0x96
c0003ff4: move       $s4, $a3
c0003ff6: li16       $v0, 4
c0003ff8: beq        $a1, $v0, 0x7e
c0003ffc: li16       $v0, 2
c0003ffe: beq        $a1, $v0, 0x6c
c0004002: lui        $v0, 0xcf80
c0004006: move       $s2, $zero
c0004008: move       $s1, $zero
c000400a: li16       $a1, 0x20
c000400c: jals       0x3730
c0004010: li16       $a2, 0x38
c0004012: beqz16     $v0, 0x54
c0004014: lui        $v1, 0xc003
c0004018: addiu      $v1, $v1, 0x2368
c000401c: lwxs       $s0, $s0($v1)
c0004020: lui        $a0, 0xbfc0
c0004024: li16       $a3, 1
c0004026: sw         $s0, ($v0)
c000402a: sw16       $zero, 0xc($v0)
c000402c: swp        $s3, 4($v0)
c0004030: sw         $s2, 0x10($v0)
c0004034: sw16       $s1, 0x14($v0)
c0004036: sw         $a3, 0x1800($a0)
c000403a: ehb        
c000403e: sync       0
c0004042: lw         $v0, 0x1800($a0)
c0004046: lw         $v0, -0x1530($gp)
c000404a: lw         $v1, -0x152c($gp)
c000404e: lui        $a2, 0xcf80
c0004052: lw16       $a1, 0x20($a2)
c0004054: addiu      $v0, $v0, 0x38
c0004058: sltu       $v1, $v0, $v1
c000405c: beqz16     $v1, 0x3c
c000405e: lw         $a1, -0x1518($gp)
c0004062: sw16       $v0, 0x10($a1)
c0004064: sw         $v0, -0x1530($gp)
c0004068: lwm32      $s0, $s1, $s2, $s3, $s4, $ra, 0x10($sp)
c000406c: jraddiusp  0x28
c000406e: lw         $s2, 0x6020($v0)
c0004072: lw         $s1, 0x6008($v0)
c0004076: b16        -0x6c
c0004078: li16       $a1, 0x20
c000407a: lui        $v0, 0xcf80
c000407e: lw         $s2, 0x6030($v0)
c0004082: lw         $s1, 0x6018($v0)
c0004086: b16        -0x7c
c0004088: li16       $a1, 0x20
c000408a: lui        $v0, 0xcf80
c000408e: lw         $s2, 0x6028($v0)
c0004092: lw         $s1, 0x6010($v0)
c0004096: b16        -0x8c
c0004098: li16       $a1, 0x20
c000409a: sw16       $v0, 0x14($a1)
c000409c: sw         $a3, 0x1800($a0)
c00040a0: ehb        
c00040a4: sync       0
c00040a8: lw         $v0, 0x1800($a0)
c00040ac: lw16       $v0, 0x20($a2)
c00040ae: b16        -0x4e
c00040b0: move       $v0, $zero
c00040b2: nop        
c00040b4: addiusp    -0x20
c00040b6: li16       $a1, 0x20
c00040b8: swm16      $s0, $s1, $s2, $ra, 0x10($sp)
c00040ba: move       $s2, $a0
c00040bc: move       $s0, $a2
c00040be: li16       $a0, 0x1a
c00040c0: li16       $a2, 0x38
c00040c2: jals       0x3730
c00040c6: move       $s1, $a3
c00040c8: beqzc      $v0, 0x64
c00040cc: lw         $a1, -0xda8($gp)
c00040d0: lui        $t0, 0xbfc0
c00040d4: li16       $a2, 1
c00040d6: lbu        $a3, 0x2800($a1)
c00040da: sw         $s2, 8($v0)
c00040de: swm32      $s0, $s1, ($v0)
c00040e2: sll16      $v1, $a3, 3
c00040e4: sll16      $a3, $a3, 5
c00040e6: addu16     $a3, $v1, $a3
c00040e8: addu16     $v1, $a1, $a3
c00040ea: lw16       $a0, 0x20($v1)
c00040ec: sw16       $a0, 0xc($v0)
c00040ee: lwp        $a0, ($v1)
c00040f2: swp        $a0, 0x10($v0)
c00040f6: lwp        $a0, 0x10($v1)
c00040fa: swp        $a0, 0x18($v0)
c00040fe: sw         $a2, 0x1800($t0)
c0004102: ehb        
c0004106: sync       0
c000410a: lw         $v0, 0x1800($t0)
c000410e: lw         $v0, -0x1530($gp)
c0004112: lw         $v1, -0x152c($gp)
c0004116: lui        $a1, 0xcf80
c000411a: lw16       $a0, 0x20($a1)
c000411c: addiu      $v0, $v0, 0x38
c0004120: sltu       $v1, $v0, $v1
c0004124: beqz16     $v1, 0xe
c0004126: lw         $a0, -0x1518($gp)
c000412a: sw16       $v0, 0x10($a0)
c000412c: sw         $v0, -0x1530($gp)
c0004130: lwm16      $s0, $s1, $s2, $ra, 0x10($sp)
c0004132: jraddiusp  0x20
c0004134: sw16       $v0, 0x14($a0)
c0004136: sw         $a2, 0x1800($t0)
c000413a: ehb        
c000413e: sync       0
c0004142: lw         $v0, 0x1800($t0)
c0004146: lw16       $v0, 0x20($a1)
c0004148: b16        -0x20
c000414a: move       $v0, $zero
c000414c: addiusp    -0x18
c000414e: li16       $a1, 0x10
c0004150: li16       $a2, 0x28
c0004152: swm16      $s0, $ra, 0x10($sp)
c0004154: move       $s0, $a0
c0004156: jals       0x3730
c000415a: li16       $a0, 0x1b
c000415c: beqzc      $v0, 0x3c
c0004160: lui        $a1, 0xbfc0
c0004164: li16       $a3, 1
c0004166: sw         $s0, ($v0)
c000416a: sw         $a3, 0x1800($a1)
c000416e: ehb        
c0004172: sync       0
c0004176: lw         $v0, 0x1800($a1)
c000417a: lw         $v0, -0x1530($gp)
c000417e: lw         $v1, -0x152c($gp)
c0004182: lui        $a2, 0xcf80
c0004186: lw16       $a0, 0x20($a2)
c0004188: addiu      $v0, $v0, 0x28
c000418c: sltu       $v1, $v0, $v1
c0004190: beqz16     $v1, 0xe
c0004192: lw         $a0, -0x1518($gp)
c0004196: sw16       $v0, 0x10($a0)
c0004198: sw         $v0, -0x1530($gp)
c000419c: lwm16      $s0, $ra, 0x10($sp)
c000419e: jraddiusp  0x18
c00041a0: sw16       $v0, 0x14($a0)
c00041a2: sw         $a3, 0x1800($a1)
c00041a6: ehb        
c00041aa: sync       0
c00041ae: lw         $v0, 0x1800($a1)
c00041b2: lw16       $v0, 0x20($a2)
c00041b4: b16        -0x20
c00041b6: move       $v0, $zero
c00041b8: addiusp    -0x20
c00041ba: addius5    $a1, 2
c00041bc: swm16      $s0, $s1, $s2, $ra, 0x10($sp)
c00041be: sll16      $s0, $a1, 2
c00041c0: addiu      $v0, $s0, 7
c00041c4: addiu      $s1, $zero, -8
c00041c8: and16      $s1, $v0
c00041ca: addiur2    $s1, $s1, 0x18
c00041cc: andi16     $s1, $s1, 0xffff
c00041ce: move       $s2, $a2
c00041d0: addiu      $a1, $zero, 0xbe8
c00041d4: jals       0x3730
c00041d8: move       $a2, $s1
c00041da: beqz16     $v0, 0x4e
c00041dc: addiu      $a2, $s0, -8
c00041e0: lui        $v1, 0x4850
c00041e4: addiu      $v1, $v1, 0x4531
c00041e8: sw16       $v1, ($v0)
c00041ea: sw16       $a2, 4($v0)
c00041ec: addiur2    $a0, $v0, 8
c00041ee: jals       0x15a18
c00041f2: move       $a1, $s2
c00041f4: lui        $v1, 0xbfc0
c00041f8: li16       $a3, 1
c00041fa: sw         $a3, 0x1800($v1)
c00041fe: ehb        
c0004202: sync       0
c0004206: lw         $a2, -0x1530($gp)
c000420a: lw         $v0, 0x1800($v1)
c000420e: lw         $v0, -0x152c($gp)
c0004212: lui        $a1, 0xcf80
c0004216: addu16     $a2, $s1, $a2
c0004218: lw16       $a0, 0x20($a1)
c000421a: sltu       $v0, $a2, $v0
c000421e: beqz16     $v0, 0xe
c0004220: lw         $a0, -0x1518($gp)
c0004224: sw16       $a2, 0x10($a0)
c0004226: sw         $a2, -0x1530($gp)
c000422a: lwm16      $s0, $s1, $s2, $ra, 0x10($sp)
c000422c: jraddiusp  0x20
c000422e: sw16       $a2, 0x14($a0)
c0004230: sw         $a3, 0x1800($v1)
c0004234: ehb        
c0004238: sync       0
c000423c: move       $a2, $zero
c000423e: lw         $v0, 0x1800($v1)
c0004242: b16        -0x20
c0004244: lw16       $v0, 0x20($a1)
c0004246: nop        
c0004248: addiusp    -0x20
c000424a: li16       $a2, 0x38
c000424c: swm16      $s0, $s1, $ra, 0x14($sp)
c000424e: move       $s0, $a0
c0004250: move       $s1, $a1
c0004252: li16       $a0, 0x23
c0004254: jals       0x3730
c0004258: li16       $a1, 0x20
c000425a: beqz16     $v0, 0x52
c000425c: li16       $v1, 1
c000425e: swm32      $s0, $s1, ($v0)
c0004262: beq        $s0, $v1, 0x4c
c0004266: lw         $a0, -0xda8($gp)
c000426a: sw16       $zero, 0x18($v0)
c000426c: movep      $a1, $a2, $zero, $zero
c000426e: swp        $a0, 8($v0)
c0004272: swp        $a0, 0x10($v0)
c0004276: lui        $a0, 0xbfc0
c000427a: li16       $a3, 1
c000427c: sw         $a3, 0x1800($a0)
c0004280: ehb        
c0004284: sync       0
c0004288: lw         $v0, 0x1800($a0)
c000428c: lw         $v0, -0x1530($gp)
c0004290: lw         $v1, -0x152c($gp)
c0004294: lui        $a2, 0xcf80
c0004298: lw16       $a1, 0x20($a2)
c000429a: addiu      $v0, $v0, 0x38
c000429e: sltu       $v1, $v0, $v1
c00042a2: beqz16     $v1, 0x30
c00042a4: lw         $a1, -0x1518($gp)
c00042a8: sw16       $v0, 0x10($a1)
c00042aa: sw         $v0, -0x1530($gp)
c00042ae: lwm16      $s0, $s1, $ra, 0x14($sp)
c00042b0: jraddiusp  0x20
c00042b2: lbu        $a1, 0x2800($a0)
c00042b6: sll16      $v1, $a1, 3
c00042b8: sll16      $a1, $a1, 5
c00042ba: addu16     $a1, $v1, $a1
c00042bc: addu16     $v1, $a0, $a1
c00042be: lwp        $a0, ($v1)
c00042c2: swp        $a0, 8($v0)
c00042c6: lwp        $a0, 0x10($v1)
c00042ca: swp        $a0, 0x10($v0)
c00042ce: lw16       $v1, 0x20($v1)
c00042d0: b16        -0x5c
c00042d2: sw16       $v1, 0x18($v0)
c00042d4: sw16       $v0, 0x14($a1)
c00042d6: sw         $a3, 0x1800($a0)
c00042da: ehb        
c00042de: sync       0
c00042e2: lw         $v0, 0x1800($a0)
c00042e6: lw16       $v0, 0x20($a2)
c00042e8: b16        -0x42
c00042ea: move       $v0, $zero
c00042ec: lw         $t2, -0x1524($gp)
c00042f0: lw16       $a3, 4($a2)
c00042f2: sltiu      $t4, $a0, 1
c00042f6: addiur2    $v1, $a2, 0x10
c00042f8: addiu      $v0, $t2, 1
c00042fc: srl16      $a3, $a3, 3
c00042fe: lw         $t1, -0x1518($gp)
c0004302: bne        $t4, $zero, 0xe
c0004306: sw         $v0, -0x1524($gp)
c000430a: sltiu      $v0, $a0, 3
c000430e: bne        $v0, $zero, 0x1ca
c0004312: sll16      $v0, $a3, 3
c0004314: sll16      $v0, $a3, 2
c0004316: sll        $t0, $a3, 4
c000431a: subu       $v0, $t0, $v0
c000431e: addiu      $v0, $v0, 0x24
c0004322: lw         $t0, -0x1530($gp)
c0004326: lw         $t5, -0x152c($gp)
c000432a: lw         $t6, 0x10($t1)
c000432e: lw         $t3, -0x1534($gp)
c0004332: lw         $t7, 0xc($t1)
c0004336: sltu       $t8, $t0, $t5
c000433a: beqz       $t8, 0x25c
c000433e: lw         $t1, 0x18($t1)
c0004342: sltu       $t8, $t3, $t5
c0004346: beqzc      $t8, 0x250
c000434a: sltu       $t6, $t6, $t1
c000434e: beqzc      $t6, 0x248
c0004352: sltu       $t6, $t7, $t1
c0004356: beqzc      $t6, 0x240
c000435a: bne        $t5, $t1, 0x23c
c000435e: nop        
c0004360: addiu      $t1, $zero, -8
c0004364: addius5    $v0, 7
c0004366: and        $v0, $v0, $t1
c000436a: addiur2    $v0, $v0, 0x18
c000436c: addu       $t6, $t5, $t3
c0004370: andi       $t1, $v0, 0xffff
c0004374: subu       $t8, $t3, $t0
c0004378: sltu       $v0, $t0, $t3
c000437c: subu       $t6, $t6, $t0
c0004380: movn       $t6, $t8, $v0
c0004384: addiu      $t8, $t1, 0x18
c0004388: sltu       $t6, $t8, $t6
c000438c: beqz       $t6, 0x1ea
c0004390: sltu       $v0, $t0, $t7
c0004394: lw         $v0, -0x1510($gp)
c0004398: addu       $t0, $v0, $t0
c000439c: beqz       $t0, 0x1fa
c00043a0: sw         $t3, -0x1534($gp)
c00043a4: lw         $v0, 0x90($a1)
c00043a8: sw         $a0, 0x18($t0)
c00043ac: sw         $a1, 0x2c($t0)
c00043b0: sll        $t3, $a3, 0x10
c00043b4: sw         $v0, 0x20($t0)
c00043b8: lw         $v0, -0xda8($gp)
c00043bc: ori        $t3, $t3, 0x24
c00043c0: lbu        $t5, 0x2800($v0)
c00043c4: addiu      $v0, $t0, 0x3c
c00043c8: sw         $t5, 0x1c($t0)
c00043cc: lw         $t5, 8($a2)
c00043d0: sw         $t5, 0x24($t0)
c00043d4: lw16       $a2, 0xc($a2)
c00043d6: sw         $t3, 0x30($t0)
c00043da: sw         $a2, 0x28($t0)
c00043de: li16       $a2, 8
c00043e0: lw16       $a1, 0x3c($a1)
c00043e2: sltiu      $t3, $a1, 9
c00043e6: movn       $a2, $a1, $t3
c00043ea: lui        $a1, 0xc003
c00043ee: addiu      $a1, $a1, 0x2368
c00043f2: lwxs       $a1, $a2($a1)
c00043f6: bne        $t4, $zero, 0xe8
c00043fa: sw         $a1, 0x34($t0)
c00043fe: sltiu      $a1, $a0, 3
c0004402: bne        $a1, $zero, 0xae
c0004406: sltiu      $a1, $a0, 5
c000440a: beqzc      $a1, 0xd4
c000440e: beqz16     $a3, 0x34
c0004410: sll16      $a0, $a3, 2
c0004412: sll16      $a3, $a3, 4
c0004414: subu16     $a3, $a3, $a0
c0004416: lui        $a2, 0xc1ff
c000441a: addu16     $a3, $v0, $a3
c000441c: ori        $a2, $a2, 0xfffc
c0004420: lw16       $a0, ($v1)
c0004422: addiur2    $v0, $v0, 0xc
c0004424: addiur2    $v1, $v1, 8
c0004426: sw         $a0, -0xc($v0)
c000442a: and        $a1, $a0, $a2
c000442e: movz       $a1, $zero, $a0
c0004432: lw16       $a0, ($a1)
c0004434: sw         $a0, -8($v0)
c0004438: lw         $a0, -4($v1)
c000443c: bne        $v0, $a3, -0x20
c0004440: sw         $a0, -4($v0)
c0004444: lui        $a1, 0xcf80
c0004448: lw         $v0, 0x160($a1)
c000444c: lw         $v1, 0x164($a1)
c0004450: lui        $a0, 0x4857
c0004454: addiu      $a0, $a0, 0x5042
c0004458: sw         $a0, ($t0)
c000445c: xor        $a2, $v0, $v1
c0004460: li16       $a0, 0x38
c0004462: sw         $t1, 4($t0)
c0004466: sw         $a0, 8($t0)
c000446a: bltz       $a2, 0x100
c000446e: sw         $t2, 0xc($t0)
c0004472: andi16     $v1, $v1, 0xffff
c0004474: lui        $a0, 0xbfc0
c0004478: li16       $a3, 1
c000447a: swp        $v0, 0x10($t0)
c000447e: sw         $a3, 0x1800($a0)
c0004482: ehb        
c0004486: sync       0
c000448a: lw         $v0, 0x1800($a0)
c000448e: lw         $v0, -0x1530($gp)
c0004492: lw         $v1, -0x152c($gp)
c0004496: lui        $a2, 0xcf80
c000449a: lw16       $a1, 0x20($a2)
c000449c: addu       $v0, $t1, $v0
c00044a0: sltu       $v1, $v0, $v1
c00044a4: beqz       $v1, 0x7e
c00044a8: lw         $a1, -0x1518($gp)
c00044ac: sw16       $v0, 0x10($a1)
c00044ae: jr16       $ra
c00044b0: sw         $v0, -0x1530($gp)
c00044b4: beqz16     $a3, -0x72
c00044b6: sll16      $a3, $a3, 3
c00044b8: addiur2    $a3, $a3, 4
c00044ba: addiu      $a0, $t0, 0x40
c00044be: addu16     $v0, $v0, $a3
c00044c0: lw16       $a1, ($v1)
c00044c2: addiur2    $a0, $a0, 8
c00044c4: addiur2    $v1, $v1, 8
c00044c6: sw         $a1, -0xc($a0)
c00044ca: lw         $a1, -4($v1)
c00044ce: bne        $a0, $v0, -0x12
c00044d2: sw         $a1, -8($a0)
c00044d6: b16        -0x90
c00044d8: lui        $a1, 0xcf80
c00044dc: b16        -0x1bc
c00044de: addiu      $v0, $v0, 0x24
c00044e2: beqz       $a3, -0xa2
c00044e6: li16       $a1, 5
c00044e8: beq        $a0, $a1, 0x58
c00044ec: sll16      $a2, $a3, 2
c00044ee: sll16      $a3, $a3, 4
c00044f0: subu16     $a2, $a3, $a2
c00044f2: lui        $a3, 0xc1ff
c00044f6: addu16     $a2, $v0, $a2
c00044f8: ori        $a3, $a3, 0xfffc
c00044fc: lw16       $a0, ($v1)
c00044fe: addiur2    $v0, $v0, 0xc
c0004500: addiur2    $v1, $v1, 8
c0004502: sw         $a0, -0xc($v0)
c0004506: and        $a1, $a0, $a3
c000450a: movz       $a1, $zero, $a0
c000450e: move       $a0, $a1
c0004510: lw16       $a0, ($a0)
c0004512: lw         $a1, -4($v1)
c0004516: swp        $a0, -8($v0)
c000451a: bne        $v0, $a2, -0x22
c000451e: lui        $a1, 0xcf80
c0004522: b16        -0xdc
c0004524: nop        
c0004526: sw16       $v0, 0x14($a1)
c0004528: sw         $a3, 0x1800($a0)
c000452c: ehb        
c0004530: sync       0
c0004534: lw         $v0, 0x1800($a0)
c0004538: lw16       $v0, 0x20($a2)
c000453a: move       $v0, $zero
c000453c: sw16       $v0, 0x10($a1)
c000453e: jr16       $ra
c0004540: sw         $v0, -0x1530($gp)
c0004544: sll16      $a0, $a3, 2
c0004546: sll16      $a3, $a3, 4
c0004548: subu16     $a0, $a3, $a0
c000454a: addu16     $a0, $v0, $a0
c000454c: addiu      $a2, $zero, 0xeff
c0004550: lw16       $a1, ($v1)
c0004552: addiur2    $v0, $v0, 0xc
c0004554: addiur2    $v1, $v1, 8
c0004556: sw         $a1, -0xc($v0)
c000455a: lw         $a1, -4($v1)
c000455e: swp        $a1, -8($v0)
c0004562: bne        $v0, $a0, -0x16
c0004566: lui        $a1, 0xcf80
c000456a: b16        -0x124
c000456c: nop        
c000456e: lw         $v0, 0x160($a1)
c0004572: lw         $v1, 0x164($a1)
c0004576: b16        -0x104
c0004578: andi16     $v1, $v1, 0xffff
c000457a: bnez16     $v0, 0xc
c000457c: subu       $v0, $t7, $t0
c0004580: addu       $v0, $t7, $t5
c0004584: subu       $v0, $v0, $t0
c0004588: sltu       $v0, $t8, $v0
c000458c: beqzc      $v0, 4
c0004590: b16        -0x1fe
c0004592: move       $t3, $t7
c0004594: jr16       $ra
c0004596: sw         $t7, -0x1534($gp)
c000459a: jrc        $ra
c000459c: lw         $t4, -0x1524($gp)
c00045a0: lw         $t0, -0x1530($gp)
c00045a4: lw         $t3, -0x152c($gp)
c00045a8: lw         $v0, -0x1518($gp)
c00045ac: addiu      $t1, $t4, 1
c00045b0: sltu       $t2, $t0, $t3
c00045b4: lw16       $v1, 0x10($v0)
c00045b6: sw         $t1, -0x1524($gp)
c00045ba: lw         $t5, 0xc($v0)
c00045be: lw         $t1, -0x1534($gp)
c00045c2: beqz       $t2, 0x1a0
c00045c6: lw16       $v0, 0x18($v0)
c00045c8: sltu       $t2, $t1, $t3
c00045cc: beqzc      $t2, 0x196
c00045d0: sltu       $v1, $v1, $v0
c00045d4: beqzc      $v1, 0x18e
c00045d8: sltu       $v1, $t5, $v0
c00045dc: beqzc      $v1, 0x186
c00045e0: bne        $t3, $v0, 0x182
c00045e4: nop        
c00045e6: sll16      $v1, $a2, 4
c00045e8: sll16      $v0, $a2, 2
c00045ea: subu16     $v0, $v1, $v0
c00045ec: addiu      $t2, $zero, -8
c00045f0: addiu      $v0, $v0, 0x2b
c00045f4: and        $v0, $v0, $t2
c00045f8: addiur2    $v0, $v0, 0x18
c00045fa: addu       $t6, $t3, $t1
c00045fe: andi       $t2, $v0, 0xffff
c0004602: sltu       $v1, $t0, $t1
c0004606: subu       $t7, $t1, $t0
c000460a: subu       $v0, $t6, $t0
c000460e: movn       $v0, $t7, $v1
c0004612: addiu      $v1, $t2, 0x18
c0004616: sltu       $v0, $v1, $v0
c000461a: beqz       $v0, 0x128
c000461e: sltu       $v0, $t0, $t5
c0004622: lw         $v0, -0x1510($gp)
c0004626: addu       $t0, $v0, $t0
c000462a: beqz       $t0, 0x138
c000462e: sw         $t1, -0x1534($gp)
c0004632: lw         $v0, 0x90($a0)
c0004636: li16       $v1, 5
c0004638: sw         $v1, 0x18($t0)
c000463c: sw         $a0, 0x2c($t0)
c0004640: sw         $v0, 0x20($t0)
c0004644: lw         $v0, -0xda8($gp)
c0004648: sll        $t3, $a2, 0x10
c000464c: ori        $t3, $t3, 0x24
c0004650: addiu      $t1, $zero, 0xeff
c0004654: lbu        $v1, 0x2800($v0)
c0004658: addiu      $v0, $t0, 0x3c
c000465c: sw         $v1, 0x1c($t0)
c0004660: move       $v1, $zero
c0004662: lw         $t5, 8($a1)
c0004666: sw         $t5, 0x24($t0)
c000466a: lw16       $a1, 0xc($a1)
c000466c: sw         $t3, 0x30($t0)
c0004670: sw         $a1, 0x28($t0)
c0004674: li16       $a1, 8
c0004676: lw16       $a0, 0x3c($a0)
c0004678: sltiu      $t3, $a0, 9
c000467c: movn       $a1, $a0, $t3
c0004680: lui        $a0, 0xc003
c0004684: addiu      $a0, $a0, 0x2368
c0004688: lwxs       $a0, $a1($a0)
c000468c: beqz16     $a2, 0x20
c000468e: sw         $a0, 0x34($t0)
c0004692: lw16       $a0, ($a3)
c0004694: addiur2    $v0, $v0, 0xc
c0004696: addiur2    $a3, $a3, 8
c0004698: addiur2    $v1, $v1, 1
c000469a: sw         $a0, -0xc($v0)
c000469e: lw         $a0, -4($a3)
c00046a2: sw         $t1, -4($v0)
c00046a6: bne        $v1, $a2, -0x18
c00046aa: sw         $a0, -8($v0)
c00046ae: lui        $a1, 0xcf80
c00046b2: lw         $v0, 0x160($a1)
c00046b6: lw         $v1, 0x164($a1)
c00046ba: lui        $a0, 0x4857
c00046be: addiu      $a0, $a0, 0x5042
c00046c2: sw         $a0, ($t0)
c00046c6: xor        $a2, $v0, $v1
c00046ca: li16       $a0, 0x38
c00046cc: sw         $t2, 4($t0)
c00046d0: sw         $a0, 8($t0)
c00046d4: bltz       $a2, 0x62
c00046d8: sw         $t4, 0xc($t0)
c00046dc: andi16     $v1, $v1, 0xffff
c00046de: lui        $a0, 0xbfc0
c00046e2: li16       $a3, 1
c00046e4: swp        $v0, 0x10($t0)
c00046e8: sw         $a3, 0x1800($a0)
c00046ec: ehb        
c00046f0: sync       0
c00046f4: lw         $v0, 0x1800($a0)
c00046f8: lw         $v0, -0x1530($gp)
c00046fc: lw         $v1, -0x152c($gp)
c0004700: lui        $a2, 0xcf80
c0004704: lw16       $a1, 0x20($a2)
c0004706: addu       $v0, $t2, $v0
c000470a: sltu       $v1, $v0, $v1
c000470e: beqz16     $v1, 0xc
c0004710: lw         $a1, -0x1518($gp)
c0004714: sw16       $v0, 0x10($a1)
c0004716: jr16       $ra
c0004718: sw         $v0, -0x1530($gp)
c000471c: sw16       $v0, 0x14($a1)
c000471e: sw         $a3, 0x1800($a0)
c0004722: ehb        
c0004726: sync       0
c000472a: lw         $v0, 0x1800($a0)
c000472e: lw16       $v0, 0x20($a2)
c0004730: move       $v0, $zero
c0004732: sw16       $v0, 0x10($a1)
c0004734: jr16       $ra
c0004736: sw         $v0, -0x1530($gp)
c000473a: lw         $v0, 0x160($a1)
c000473e: lw         $v1, 0x164($a1)
c0004742: b16        -0x66
c0004744: andi16     $v1, $v1, 0xffff
c0004746: bnez16     $v0, 0xc
c0004748: subu       $v0, $t5, $t0
c000474c: addu       $v0, $t5, $t3
c0004750: subu       $v0, $v0, $t0
c0004754: sltu       $v0, $v1, $v0
c0004758: beqzc      $v0, 4
c000475c: b16        -0x13c
c000475e: move       $t1, $t5
c0004760: jr16       $ra
c0004762: sw         $t5, -0x1534($gp)
c0004766: jrc        $ra
c0004768: lw         $v0, -0xdb8($gp)
c000476c: lw         $v1, -0x153c($gp)
c0004770: lbu        $a0, -0xee8($gp)
c0004774: addiusp    -0x38
c0004776: andi       $v0, $v0, 0x1c
c000477a: ext        $v1, $v1, 0x12, 1
c000477e: sltiu      $v0, $v0, 1
c0004782: movz       $a0, $zero, $v0
c0004786: swm16      $s0, $s1, $ra, -0x14($sp)
c0004788: beqz       $v1, 0xb6
c000478c: sb         $v0, -0xee8($gp)
c0004790: lui        $a1, 0xcf80
c0004794: lw         $v0, 0x160($a1)
c0004798: lw         $v1, 0x164($a1)
c000479c: addiu      $s1, $a2, 2
c00047a0: sltu       $a2, $s1, $a2
c00047a4: addu16     $s0, $a2, $a3
c00047a6: xor        $a2, $v0, $v1
c00047aa: bgez       $a2, 0xa
c00047ae: nop        
c00047b0: lw         $v0, 0x160($a1)
c00047b4: lw         $v1, 0x164($a1)
c00047b8: subu16     $v0, $v0, $s1
c00047ba: bnez16     $a0, 0x6c
c00047bc: sll16      $v0, $v0, 2
c00047be: sw         $v0, 0x14($sp)
c00047c0: sw         $zero, 0x10($sp)
c00047c2: sw         $zero, 0x18($sp)
c00047c4: sw         $zero, 0x1c($sp)
c00047c6: sw         $zero, 0x20($sp)
c00047c8: sw         $zero, 0x24($sp)
c00047ca: movep      $a1, $a2, $zero, $zero
c00047cc: li16       $a0, 0x12
c00047ce: jals       0x3b18
c00047d2: move       $a3, $zero
c00047d4: lw         $a0, -0xef8($gp)
c00047d8: lui        $t1, 0xcf80
c00047dc: lw         $v0, 0x160($t1)
c00047e0: lw         $v1, 0x164($t1)
c00047e4: addiu      $t0, $a0, -2
c00047e8: sltu       $a0, $t0, $a0
c00047ec: addu       $a1, $s1, $t0
c00047f0: addiur2    $a0, $a0, -1
c00047f2: addu16     $a2, $s0, $a0
c00047f4: sltu       $s1, $a1, $s1
c00047f8: addu16     $s0, $s1, $a2
c00047fa: xor        $t2, $v0, $v1
c00047fe: move       $a2, $a1
c0004800: bltz       $t2, 0x58
c0004804: move       $a3, $s0
c0004806: andi16     $v1, $v1, 0xffff
c0004808: sltu       $t1, $v1, $s0
c000480c: bnezc      $t1, 0xe
c0004810: bne        $s0, $v1, 0x32
c0004814: nop        
c0004816: sltu       $a1, $v0, $a1
c000481a: beqzc      $a1, 0x28
c000481e: lwm16      $s0, $s1, $ra, -0x14($sp)
c0004820: li16       $a0, 0x14
c0004822: j          0xac24
c0004826: addiusp    0x38
c0004828: ori        $v0, $v0, 1
c000482c: sw         $zero, 0x10($sp)
c000482e: sw         $v0, 0x14($sp)
c0004830: sw         $zero, 0x18($sp)
c0004832: sw         $zero, 0x1c($sp)
c0004834: sw         $zero, 0x20($sp)
c0004836: sw         $zero, 0x24($sp)
c0004838: li16       $a0, 0x12
c000483a: movep      $a1, $a2, $zero, $zero
c000483c: jals       0x3b18
c0004840: move       $a3, $zero
c0004842: lwm16      $s0, $s1, $ra, -0x14($sp)
c0004844: jraddiusp  0x38
c0004846: addu       $a2, $v0, $t0
c000484a: addu16     $a0, $v1, $a0
c000484c: sltu       $v0, $a2, $v0
c0004850: lwm16      $s0, $s1, $ra, -0x14($sp)
c0004852: addu16     $a3, $v0, $a0
c0004854: li16       $a0, 0x14
c0004856: j          0xac24
c000485a: addiusp    0x38
c000485c: lw         $v0, 0x160($t1)
c0004860: lw         $v1, 0x164($t1)
c0004864: b16        -0x5e
c0004866: andi16     $v1, $v1, 0xffff
c0004868: addiusp    -0x38
c000486a: swm32      $s0, $s1, $s2, $s3, $s4, $s5, $ra, 0x1c($sp)
c000486e: lw         $s4, -0xeec($gp)
c0004872: lui        $s3, 0xcf80
c0004876: lui        $s2, 0x7001
c000487a: addiu      $s2, $s2, 0x1038
c000487e: addiu      $s0, $s4, 0xd0
c0004882: ori        $s1, $s3, 0x84a0
c0004886: b16        0xc
c0004888: addiu      $s4, $s4, 0x1010
c000488c: beq        $s0, $s4, 0x104
c0004890: lw         $a3, -0xeec($gp)
c0004894: lw         $v0, -0x10($s0)
c0004898: beqz16     $v0, -0xe
c000489a: addiu      $s0, $s0, 0x40
c000489e: addiu      $s0, $s0, -0x40
c00048a2: lw         $v0, -8($s0)
c00048a6: addiu      $s5, $zero, -0x4001
c00048aa: addiur1sp  $a0, 0x10
c00048ac: jal        0xe19c
c00048b0: and        $s5, $v0, $s5
c00048b4: sltiu      $v1, $s5, 5
c00048b8: bnez16     $v1, 0x12
c00048ba: addiu      $v1, $s5, -6
c00048be: sltiu      $v1, $v1, 0x6a
c00048c2: beqz       $v1, 0x13c
c00048c6: srl        $s5, $s5, 4
c00048ca: addius5    $s5, 4
c00048cc: sltu       $v0, $s5, $v0
c00048d0: beqz       $v0, 0x12e
c00048d4: lw         $a0, 0x10($sp)
c00048d6: sll        $a1, $s5, 2
c00048da: sll        $s5, $s5, 5
c00048de: addu       $s5, $a1, $s5
c00048e2: addu       $a0, $a0, $s5
c00048e6: lw16       $v0, 0x20($a0)
c00048e8: movep      $a1, $a2, $zero, $zero
c00048ea: jalrs16    $v0
c00048ec: nop        
c00048ee: beqz       $v0, 0x110
c00048f2: lw         $a1, 0x10($sp)
c00048f4: addu       $a1, $a1, $s5
c00048f8: beqz       $a1, 0x10a
c00048fc: lw         $v0, -0x1540($gp)
c0004900: lw16       $v0, 4($a1)
c0004902: beqz16     $v0, 0xe
c0004904: or         $v0, $v0, $s3
c0004908: lw         $v1, -8($s0)
c000490c: lw16       $a0, ($a1)
c000490e: subu16     $v1, $v1, $a0
c0004910: sw16       $v1, ($v0)
c0004912: lbu        $v0, 0x14($a1)
c0004916: move       $t0, $s0
c0004918: beqz16     $v0, 0x50
c000491a: move       $a0, $zero
c000491c: ori        $t3, $zero, 0x8480
c0004920: addiu      $t4, $zero, 3
c0004924: addiu      $t2, $zero, 0x7610
c0004928: lbu        $v0, 0x17($a1)
c000492c: lw16       $v1, 0xc($a1)
c000492e: sllv       $v0, $a0, $v0
c0004932: beq        $v1, $t3, 0x92
c0004936: addu16     $v0, $v0, $v1
c0004938: lw         $v1, -4($s0)
c000493c: srlv       $v1, $v1, $a0
c0004940: andi16     $v1, $v1, 1
c0004942: beqz       $v1, 0x9c
c0004946: or         $t1, $v0, $s3
c000494a: lwp        $a2, ($t0)
c000494e: sw         $a2, ($t1)
c0004952: beq        $v0, $t2, 0x9a
c0004956: sw         $a3, 4($t1)
c000495a: lbu        $v0, 0x14($a1)
c000495e: addiur2    $a0, $a0, 1
c0004960: sltu       $v0, $a0, $v0
c0004964: bnez16     $v0, -0x3e
c0004966: addiu      $t0, $t0, 8
c000496a: lw16       $v0, 8($a1)
c000496c: lw         $v1, -4($s0)
c0004970: or         $v0, $v0, $s3
c0004974: sll16      $v1, $v1, 1
c0004976: sw16       $v1, ($v0)
c0004978: lw         $v1, -0xc($s0)
c000497c: lw16       $v0, 8($a1)
c000497e: addiu      $s0, $s0, 0x40
c0004982: sltu       $v1, $zero, $v1
c0004986: or         $v0, $v0, $s3
c000498a: sw16       $v1, ($v0)
c000498c: bne        $s0, $s4, -0xfc
c0004990: lw         $a3, -0xeec($gp)
c0004994: move       $v1, $zero
c0004996: addiu      $v0, $a3, 0xc4
c000499a: addiu      $a2, $a3, 0x1004
c000499e: lw16       $a1, ($v0)
c00049a0: addiur2    $a0, $v1, 1
c00049a2: addiu      $v0, $v0, 0x40
c00049a6: bne        $v0, $a2, -0xc
c00049aa: movn       $v1, $a0, $a1
c00049ae: jal        0x3318
c00049b2: sw         $v1, 0xbc($a3)
c00049b6: lw         $v0, -0x1538($gp)
c00049ba: ext        $v0, $v0, 0x19, 1
c00049be: bnez16     $v0, 0x64
c00049c0: li16       $a0, 0x39
c00049c2: lwm32      $s0, $s1, $s2, $s3, $s4, $s5, $ra, 0x1c($sp)
c00049c6: jraddiusp  0x38
c00049c8: bne        $a0, $t4, -0x94
c00049cc: nop        
c00049ce: lw         $v1, -4($s0)
c00049d2: move       $t1, $s1
c00049d4: srlv       $v1, $v1, $a0
c00049d8: andi16     $v1, $v1, 1
c00049da: bne        $v1, $zero, -0x94
c00049de: ori        $v0, $zero, 0x84a0
c00049e2: movep      $a1, $a2, $zero, $zero
c00049e4: sw         $a2, ($t1)
c00049e8: bne        $v0, $t2, -0x92
c00049ec: sw         $a3, 4($t1)
c00049f0: lw         $v0, 0x7610($s3)
c00049f4: ori        $v0, $v0, 0x8000
c00049f8: sw         $v0, 0x7610($s3)
c00049fc: b16        -0xa0
c00049fe: lbu        $v0, 0x14($a1)
c0004a02: lw         $v0, -0x1540($gp)
c0004a06: andi16     $v0, $v0, 2
c0004a08: beqz       $v0, -0x180
c0004a0c: addiu      $s0, $s0, 0x40
c0004a10: addiu      $s0, $s0, -0x40
c0004a14: lw         $a1, -8($s0)
c0004a18: jals       0x1e90
c0004a1c: move       $a0, $s2
c0004a1e: b16        -0x194
c0004a20: addiu      $s0, $s0, 0x40
c0004a24: li16       $a1, 0x20
c0004a26: jals       0x3730
c0004a2a: li16       $a2, 0x20
c0004a2c: beqz16     $v0, -0x6c
c0004a2e: li16       $a0, 1
c0004a30: lui        $v1, 0xbfc0
c0004a34: sw16       $a0, ($v0)
c0004a36: sw16       $zero, 4($v0)
c0004a38: sw         $a0, 0x1800($v1)
c0004a3c: ehb        
c0004a40: sync       0
c0004a44: lw         $v0, 0x1800($v1)
c0004a48: lw         $v0, -0x1530($gp)
c0004a4c: lw         $a1, -0x152c($gp)
c0004a50: lui        $a3, 0xcf80
c0004a54: lw16       $a2, 0x20($a3)
c0004a56: addiu      $v0, $v0, 0x20
c0004a5a: sltu       $a1, $v0, $a1
c0004a5e: beqz16     $a1, 0xc
c0004a60: lw         $a2, -0x1518($gp)
c0004a64: sw16       $v0, 0x10($a2)
c0004a66: b16        -0xa6
c0004a68: sw         $v0, -0x1530($gp)
c0004a6c: sw16       $v0, 0x14($a2)
c0004a6e: sw         $a0, 0x1800($v1)
c0004a72: ehb        
c0004a76: sync       0
c0004a7a: lw         $v0, 0x1800($v1)
c0004a7e: lw16       $v0, 0x20($a3)
c0004a80: move       $v0, $zero
c0004a82: sw16       $v0, 0x10($a2)
c0004a84: b16        -0xc4
c0004a86: sw         $v0, -0x1530($gp)
c0004a8a: nop        
c0004a8c: lw         $v0, -0x1510($gp)
c0004a90: addiusp    -0x20
c0004a92: swm16      $s0, $s1, $s2, $ra, 0x10($sp)
c0004a94: move       $s2, $a0
c0004a96: lw         $s1, -0x153c($gp)
c0004a9a: beqz       $v0, 0x122
c0004a9e: lw         $s0, -0x1538($gp)
c0004aa2: lw         $v0, ($s2)
c0004aa6: li16       $v1, 1
c0004aa8: beq        $v0, $v1, 0x102
c0004aac: nop        
c0004aae: beqz       $v0, 0xde
c0004ab2: li16       $v1, 2
c0004ab4: beq        $v0, $v1, 0xbc
c0004ab8: lw         $a1, -0x153c($gp)
c0004abc: lw         $a0, -0x1538($gp)
c0004ac0: or         $v0, $a1, $a0
c0004ac4: beqz       $v0, 0xbe
c0004ac8: lw         $v0, -0x1510($gp)
c0004acc: lui        $v0, 0x200
c0004ad0: addiur2    $v0, $v0, 8
c0004ad2: or16       $v0, $a0
c0004ad4: lw         $a0, -0x1510($gp)
c0004ad8: lui        $v1, 0x400
c0004adc: or16       $v1, $a1
c0004ade: sw         $v1, -0x153c($gp)
c0004ae2: beqz16     $a0, 0x64
c0004ae4: sw         $v0, -0x1538($gp)
c0004ae8: li16       $a0, 0x39
c0004aea: li16       $a1, 0x28
c0004aec: jals       0x3730
c0004af0: li16       $a2, 0x28
c0004af2: beqz       $v0, 0xfc
c0004af6: lw         $a0, -0x153c($gp)
c0004afa: lw         $a1, -0x1538($gp)
c0004afe: lui        $v1, 0xbfc0
c0004b02: li16       $a3, 1
c0004b04: li16       $a2, 7
c0004b06: sw16       $a2, ($v0)
c0004b08: swp        $a0, 4($v0)
c0004b0c: sw         $a3, 0x1800($v1)
c0004b10: ehb        
c0004b14: sync       0
c0004b18: lw         $a0, -0x1530($gp)
c0004b1c: lw         $v0, 0x1800($v1)
c0004b20: lw         $v0, -0x152c($gp)
c0004b24: lui        $a2, 0xcf80
c0004b28: addiu      $a0, $a0, 0x28
c0004b2c: lw16       $a1, 0x20($a2)
c0004b2e: sltu       $v0, $a0, $v0
c0004b32: beqz       $v0, 0xc6
c0004b36: lw         $a1, -0x1518($gp)
c0004b3a: lw         $v1, -0x153c($gp)
c0004b3e: lw         $v0, -0x1538($gp)
c0004b42: sw16       $a0, 0x10($a1)
c0004b44: sw         $a0, -0x1530($gp)
c0004b48: lui        $a0, 0x3ff
c0004b4c: ori        $a0, $a0, 0xff80
c0004b50: and16      $v1, $a0
c0004b52: andi       $v0, $v0, 0x700
c0004b56: or         $a1, $v1, $v0
c0004b5a: beqz16     $a1, 0x26
c0004b5c: and16      $s1, $a0
c0004b5e: beq        $s1, $v1, 0x1a
c0004b62: andi       $s0, $s0, 0x700
c0004b66: jals       0x4868
c0004b6a: nop        
c0004b6c: lwm16      $s0, $s1, $s2, $ra, 0x10($sp)
c0004b6e: j          0x3318
c0004b72: addiusp    0x20
c0004b74: lwm16      $s0, $s1, $s2, $ra, 0x10($sp)
c0004b76: j          0x3900
c0004b7a: addiusp    0x20
c0004b7c: bne        $s0, $v0, -0x1a
c0004b80: nop        
c0004b82: lwm16      $s0, $s1, $s2, $ra, 0x10($sp)
c0004b84: jraddiusp  0x20
c0004b86: bne        $v0, $zero, -0xa0
c0004b8a: li16       $a0, 0x39
c0004b8c: b16        -0xc
c0004b8e: nop        
c0004b90: lw         $a1, 8($s2)
c0004b94: lw         $a0, 0xc($s2)
c0004b98: lw         $v1, -0x153c($gp)
c0004b9c: lw         $v0, -0x1538($gp)
c0004ba0: xor16      $a1, $v1
c0004ba2: xor16      $a0, $v0
c0004ba4: sw         $a1, -0x153c($gp)
c0004ba8: b16        -0xea
c0004baa: sw         $a0, -0x1538($gp)
c0004bae: lw         $a1, 8($s2)
c0004bb2: lw         $a0, 0xc($s2)
c0004bb6: sw         $a1, -0x153c($gp)
c0004bba: b16        -0xfc
c0004bbc: sw         $a0, -0x1538($gp)
c0004bc0: lw         $v0, -0x103c($gp)
c0004bc4: lw         $v1, 0x40($v0)
c0004bc8: lui        $v0, 0xc1ff
c0004bcc: ori        $v0, $v0, 0xfffc
c0004bd0: and16      $v0, $v1
c0004bd2: movz       $v0, $zero, $v1
c0004bd6: sw         $v0, -0x1510($gp)
c0004bda: lui        $v0, 0x9fc0
c0004bde: addiu      $v0, $v0, 0x2c31
c0004be2: jalrs16    $v0
c0004be4: li16       $a0, 1
c0004be6: jals       0x3900
c0004bea: nop        
c0004bec: b16        -0x148
c0004bee: lw         $v0, ($s2)
c0004bf2: lw         $v1, -0x153c($gp)
c0004bf6: b16        -0xb0
c0004bf8: lw         $v0, -0x1538($gp)
c0004bfc: sw16       $a0, 0x14($a1)
c0004bfe: sw         $a3, 0x1800($v1)
c0004c02: ehb        
c0004c06: sync       0
c0004c0a: move       $a0, $zero
c0004c0c: lw         $v0, 0x1800($v1)
c0004c10: lw16       $v0, 0x20($a2)
c0004c12: b16        -0xd6
c0004c14: lw         $v1, -0x153c($gp)
c0004c18: addiusp    -0x30
c0004c1a: swm16      $s0, $s1, $s2, $s3, $ra, 0x1c($sp)
c0004c1c: addiu      $s2, $zero, -0x4001
c0004c20: and        $s2, $a0, $s2
c0004c24: move       $s0, $a0
c0004c26: addiur1sp  $a0, 0x10
c0004c28: jal        0xe19c
c0004c2c: andi       $s3, $a1, 0xff
c0004c30: sltiu      $v1, $s2, 5
c0004c34: bnez16     $v1, 0x10
c0004c36: addiu      $v1, $s2, -6
c0004c3a: sltiu      $v1, $v1, 0x6a
c0004c3e: beqz16     $v1, 0x68
c0004c40: srl        $s2, $s2, 4
c0004c44: addius5    $s2, 4
c0004c46: sltu       $v0, $s2, $v0
c0004c4a: beqz16     $v0, 0x5c
c0004c4c: lw         $a0, 0x10($sp)
c0004c4e: sll        $s1, $s2, 2
c0004c52: sll        $s2, $s2, 5
c0004c56: addu       $s2, $s1, $s2
c0004c5a: addu       $a0, $a0, $s2
c0004c5e: lw16       $v0, 0x20($a0)
c0004c60: movep      $a1, $a2, $zero, $zero
c0004c62: jalrs16    $v0
c0004c64: nop        
c0004c66: beqz16     $v0, 0x40
c0004c68: lw         $v0, 0x10($sp)
c0004c6a: addu       $s1, $v0, $s2
c0004c6e: beqz16     $s1, 0x38
c0004c70: andi       $v0, $s0, 0x4000
c0004c74: beqzc      $v0, 0x4c
c0004c78: lbu        $v0, 0x15($s1)
c0004c7c: beqz16     $v0, 0x26
c0004c7e: andi       $s2, $s0, 0x8000
c0004c82: andi       $s0, $s0, 0xf0
c0004c86: or         $s2, $s2, $s0
c0004c8a: move       $s0, $zero
c0004c8c: movep      $a1, $a2, $s3, $s1
c0004c8e: jal        0x360c
c0004c92: or         $a0, $s0, $s2
c0004c96: lbu        $v0, 0x15($s1)
c0004c9a: addiur2    $s0, $s0, 1
c0004c9c: sltu       $v0, $s0, $v0
c0004ca0: bnezc      $v0, -0x18
c0004ca4: lwm16      $s0, $s1, $s2, $s3, $ra, 0x1c($sp)
c0004ca6: jraddiusp  0x30
c0004ca8: lw         $v0, -0x1540($gp)
c0004cac: andi16     $v0, $v0, 2
c0004cae: beqzc      $v0, -0xe
c0004cb2: lui        $a0, 0x7001
c0004cb6: addiu      $a0, $a0, 0x1038
c0004cba: jals       0x1e90
c0004cbe: move       $a1, $s0
c0004cc0: b16        -0x1e
c0004cc2: nop        
c0004cc4: movep      $a1, $a2, $s0, $s3
c0004cc6: jals       0x360c
c0004cca: move       $a2, $s1
c0004ccc: lwm16      $s0, $s1, $s2, $s3, $ra, 0x1c($sp)
c0004cce: jraddiusp  0x30
c0004cd0: lw16       $v1, 4($a0)
c0004cd2: addiusp    -0x38
c0004cd4: swm32      $s0, $s1, $s2, $s3, $s4, $s5, $s6, $ra, 0x18($sp)
c0004cd8: move       $s1, $a0
c0004cda: lw16       $a0, ($a0)
c0004cdc: lui        $v0, 0xc1ff
c0004ce0: ori        $v0, $v0, 0xfffc
c0004ce4: and16      $v0, $v1
c0004ce6: beqz       $a0, 0x188
c0004cea: movz       $v0, $zero, $v1
c0004cee: lui        $s3, 0x7001
c0004cf2: lui        $s5, 0xc003
c0004cf6: move       $s4, $v0
c0004cf8: move       $s0, $zero
c0004cfa: addiu      $s2, $zero, -0x4001
c0004cfe: addiu      $s3, $s3, 0x1038
c0004d02: addiu      $s5, $s5, 0x3844
c0004d06: lhu        $s6, ($s4)
c0004d0a: jals       0xe19c
c0004d0e: addiur1sp  $a0, 0x10
c0004d10: and        $s6, $s6, $s2
c0004d14: sltiu      $v1, $s6, 5
c0004d18: bnez16     $v1, 0x12
c0004d1a: addiu      $v1, $s6, -6
c0004d1e: sltiu      $v1, $v1, 0x6a
c0004d22: beqz       $v1, 0x198
c0004d26: srl        $s6, $s6, 4
c0004d2a: addius5    $s6, 4
c0004d2c: sltu       $v0, $s6, $v0
c0004d30: beqz       $v0, 0x18a
c0004d34: lw         $a0, 0x10($sp)
c0004d36: sll        $a3, $s6, 2
c0004d3a: sll        $s6, $s6, 5
c0004d3e: addu       $s6, $a3, $s6
c0004d42: addu       $a0, $a0, $s6
c0004d46: lw16       $v0, 0x20($a0)
c0004d48: movep      $a1, $a2, $zero, $zero
c0004d4a: jalrs16    $v0
c0004d4c: nop        
c0004d4e: beqz       $v0, 0x16c
c0004d52: lw         $a3, 0x10($sp)
c0004d54: addu       $a3, $a3, $s6
c0004d58: beqz       $a3, 0x166
c0004d5c: lw         $v0, -0x1540($gp)
c0004d60: lhu        $t2, ($s4)
c0004d64: andi       $v0, $t2, 0x4000
c0004d68: beqz16     $v0, 0x10
c0004d6a: addiu      $t5, $t2, 1
c0004d6e: lw         $t2, ($a3)
c0004d72: lbu        $t5, 0x15($a3)
c0004d76: addu       $t5, $t5, $t2
c0004d7a: sltu       $v0, $t2, $t5
c0004d7e: beqz       $v0, 0xe0
c0004d82: lw         $t4, -0xeec($gp)
c0004d86: addiu      $t3, $zero, 1
c0004d8a: sltiu      $v0, $t2, 0x70
c0004d8e: beqzc      $v0, 0xc6
c0004d92: lwxs       $v0, $t2($s5)
c0004d96: jrc        $v0
c0004d98: move       $v0, $t2
c0004d9a: addiu      $t0, $v0, 3
c0004d9e: sll        $t0, $t0, 6
c0004da2: addu       $t0, $t4, $t0
c0004da6: beqz       $t0, 0xae
c0004daa: sll16      $v0, $v0, 6
c0004dac: addu       $v0, $t4, $v0
c0004db0: sw         $t3, ($t0)
c0004db4: sw         $zero, 4($t0)
c0004db8: sw         $t2, 0xc8($v0)
c0004dbc: lbu        $t1, 2($s4)
c0004dc0: sw         $t1, 0xcc($v0)
c0004dc4: lbu        $v0, 0x14($a3)
c0004dc8: beqzc      $v0, 0x8c
c0004dcc: addiu      $a0, $t0, 0x10
c0004dd0: addiu      $a2, $s4, 0xa
c0004dd4: b16        0x5e
c0004dd6: move       $a1, $zero
c0004dd8: lbu        $v1, 3($s4)
c0004ddc: lbu        $v0, 0x16($a3)
c0004de0: lbu        $t6, 4($t6)
c0004de4: andi       $t7, $a1, 0x20
c0004de8: srlv       $v1, $v1, $a1
c0004dec: movn       $v1, $zero, $t7
c0004df0: lhu        $t8, ($a2)
c0004df4: andi16     $v1, $v1, 1
c0004df6: andi       $t9, $v0, 0x20
c0004dfa: sllv       $v0, $v1, $v0
c0004dfe: move       $t7, $v0
c0004e00: sll        $v1, $t6, 0x10
c0004e04: movn       $v0, $zero, $t9
c0004e08: or16       $v0, $v1
c0004e0a: movz       $t7, $zero, $t9
c0004e0e: or         $v0, $v0, $t8
c0004e12: move       $v1, $t7
c0004e14: or         $t6, $v0, $t7
c0004e18: swp        $v0, ($a0)
c0004e1c: beqzc      $t6, 4
c0004e20: sw         $t3, 4($t0)
c0004e24: lbu        $v0, 0x14($a3)
c0004e28: addiur2    $a1, $a1, 1
c0004e2a: addiur2    $a0, $a0, 8
c0004e2c: sltu       $v0, $a1, $v0
c0004e30: beqz16     $v0, 0x26
c0004e32: addius5    $a2, 2
c0004e34: srlv       $v0, $t1, $a1
c0004e38: andi16     $v0, $v0, 1
c0004e3a: bnez16     $v0, -0x64
c0004e3c: addu       $t6, $s4, $a1
c0004e40: move       $v0, $zero
c0004e42: move       $v1, $zero
c0004e44: swp        $v0, ($a0)
c0004e48: lbu        $v0, 0x14($a3)
c0004e4c: addiur2    $a1, $a1, 1
c0004e4e: addiur2    $a0, $a0, 8
c0004e50: sltu       $v0, $a1, $v0
c0004e54: bnez16     $v0, -0x22
c0004e56: addius5    $a2, 2
c0004e58: addius5    $t2, 1
c0004e5a: bne        $t2, $t5, -0xd0
c0004e5e: sltiu      $v0, $t2, 0x70
c0004e62: lw16       $v0, ($s1)
c0004e64: addiur2    $s0, $s0, 1
c0004e66: sltu       $v0, $s0, $v0
c0004e6a: bne        $v0, $zero, -0x168
c0004e6e: addiu      $s4, $s4, 0x48
c0004e72: jals       0x4868
c0004e76: nop        
c0004e78: jals       0x3318
c0004e7c: nop        
c0004e7e: lwm32      $s0, $s1, $s2, $s3, $s4, $s5, $s6, $ra, 0x18($sp)
c0004e82: jraddiusp  0x38
c0004e84: andi       $v0, $t2, 0xf
c0004e88: b16        -0xf0
c0004e8a: addiu      $v0, $v0, 0x2d
c0004e8e: andi       $v0, $t2, 0xf
c0004e92: b16        -0xfa
c0004e94: addiu      $v0, $v0, 0x29
c0004e98: andi       $v0, $t2, 0xf
c0004e9c: b16        -0x104
c0004e9e: addiu      $v0, $v0, 0x25
c0004ea2: andi       $v0, $t2, 0xf
c0004ea6: b16        -0x10e
c0004ea8: addiu      $v0, $v0, 0x1d
c0004eac: andi       $v0, $t2, 0xf
c0004eb0: b16        -0x118
c0004eb2: addiu      $v0, $v0, 0xd
c0004eb6: andi       $v0, $t2, 0xf
c0004eba: b16        -0x122
c0004ebc: addius5    $v0, 5
c0004ebe: lw         $v0, -0x1540($gp)
c0004ec2: andi16     $v0, $v0, 2
c0004ec4: beqz16     $v0, -0x64
c0004ec6: move       $a0, $s3
c0004ec8: lhu        $a1, ($s4)
c0004ecc: addiur2    $s0, $s0, 1
c0004ece: jal        0x1e90
c0004ed2: addiu      $s4, $s4, 0x48
c0004ed6: lw16       $v0, ($s1)
c0004ed8: sltu       $v0, $s0, $v0
c0004edc: bnezc      $v0, -0x1da
c0004ee0: b16        -0x70
c0004ee2: nop        
c0004ee4: addiusp    -0x18
c0004ee6: sw         $ra, 0x14($sp)
c0004ee8: jals       0x4868
c0004eec: nop        
c0004eee: lw         $ra, 0x14($sp)
c0004ef0: j          0x3318
c0004ef4: addiusp    0x18
c0004ef6: nop        
c0004ef8: lhu        $t0, ($a0)
c0004efc: sltiu      $v0, $t0, 5
c0004f00: beqzc      $v0, 0x120
c0004f04: lhu        $t4, 2($a0)
c0004f08: sltiu      $v0, $t4, 9
c0004f0c: beqzc      $v0, 0x114
c0004f10: lw         $v0, -0xed8($gp)
c0004f14: andi       $v0, $v0, 0x4000
c0004f18: bne        $v0, $zero, 0x10a
c0004f1c: lw         $a1, -0xeec($gp)
c0004f20: beqz       $t4, 0x136
c0004f24: lui        $a3, 0xc1ff
c0004f28: lw16       $v0, 4($a0)
c0004f2a: ori        $a3, $a3, 0xfffc
c0004f2e: addiu      $t1, $t4, -1
c0004f32: and16      $a3, $v0
c0004f34: movz       $a3, $zero, $v0
c0004f38: andi       $t1, $t1, 0xffff
c0004f3c: addiur2    $v0, $a3, 4
c0004f3e: sll        $t1, $t1, 2
c0004f42: lui        $a2, 0xc003
c0004f46: addu       $t1, $v0, $t1
c0004f4a: addiu      $t2, $zero, 4
c0004f4e: lui        $t3, 0xc003
c0004f52: addiu      $a2, $a2, 0x2468
c0004f56: beq        $t0, $t2, 0xbc
c0004f5a: addiu      $v1, $t3, 0x23c0
c0004f5e: lw16       $a1, ($a3)
c0004f60: lw16       $v0, ($v1)
c0004f62: xor16      $v0, $a1
c0004f64: beq        $v1, $a2, 0xa4
c0004f68: sltiu      $v0, $v0, 1
c0004f6c: beqz16     $v0, -0xe
c0004f6e: addiur2    $v1, $v1, 4
c0004f70: addiur2    $a3, $a3, 4
c0004f72: bne        $a3, $t1, -0x20
c0004f76: lw         $a1, -0xeec($gp)
c0004f7a: sll        $v0, $t0, 2
c0004f7e: sll        $a2, $t0, 5
c0004f82: addu16     $v1, $v0, $a2
c0004f84: addu16     $v1, $a1, $v1
c0004f86: sw         $t4, 8($v1)
c0004f8a: li16       $v1, 1
c0004f8c: sllv       $v1, $v1, $t0
c0004f90: lw16       $a3, 4($a1)
c0004f92: or16       $v1, $a3
c0004f94: sw16       $v1, 4($a1)
c0004f96: lw16       $a0, 4($a0)
c0004f98: lui        $v1, 0xc1ff
c0004f9c: addu16     $v0, $v0, $a2
c0004f9e: ori        $v1, $v1, 0xfffc
c0004fa2: addu16     $v0, $a1, $v0
c0004fa4: and16      $v1, $a0
c0004fa6: movz       $v1, $zero, $a0
c0004faa: lw16       $a0, 8($v0)
c0004fac: lw16       $a3, ($v1)
c0004fae: sltiu      $a2, $a0, 2
c0004fb2: bnez16     $a2, 0x52
c0004fb4: sw16       $a3, 0xc($v0)
c0004fb6: lw16       $a3, 4($v1)
c0004fb8: sltiu      $a2, $a0, 3
c0004fbc: bnez16     $a2, 0x48
c0004fbe: sw16       $a3, 0x10($v0)
c0004fc0: lw16       $a3, 8($v1)
c0004fc2: sltiu      $a2, $a0, 4
c0004fc6: bnez16     $a2, 0x3e
c0004fc8: sw16       $a3, 0x14($v0)
c0004fca: lw16       $a3, 0xc($v1)
c0004fcc: sltiu      $a2, $a0, 5
c0004fd0: bnez16     $a2, 0x34
c0004fd2: sw16       $a3, 0x18($v0)
c0004fd4: lw16       $a3, 0x10($v1)
c0004fd6: sltiu      $a2, $a0, 6
c0004fda: bnez16     $a2, 0x2a
c0004fdc: sw16       $a3, 0x1c($v0)
c0004fde: lw16       $a3, 0x14($v1)
c0004fe0: sltiu      $a2, $a0, 7
c0004fe4: bnez16     $a2, 0x20
c0004fe6: sw16       $a3, 0x20($v0)
c0004fe8: lw16       $a2, 0x18($v1)
c0004fea: sltiu      $a0, $a0, 8
c0004fee: bnez16     $a0, 0x16
c0004ff0: sw16       $a2, 0x24($v0)
c0004ff2: addius5    $t0, 1
c0004ff4: lw16       $v1, 0x1c($v1)
c0004ff6: sll        $v0, $t0, 2
c0004ffa: sll        $t0, $t0, 5
c0004ffe: addu       $v0, $v0, $t0
c0005002: addu16     $a1, $a1, $v0
c0005004: sw16       $v1, 4($a1)
c0005006: j          0x3318
c000500a: nop        
c000500c: bne        $v0, $zero, -0x9e
c0005010: addiur2    $a3, $a3, 4
c0005012: jr16       $ra
c0005014: addius5    $a3, -4
c0005016: lw16       $v0, ($a3)
c0005018: sltiu      $v0, $v0, 5
c000501c: bne        $v0, $zero, -0xae
c0005020: addiur2    $a3, $a3, 4
c0005022: addius5    $a3, -4
c0005024: jrc        $ra
c0005026: sll        $v0, $t0, 2
c000502a: sll        $a2, $t0, 5
c000502e: addu16     $v1, $v0, $a2
c0005030: addu16     $v1, $a1, $v1
c0005032: bne        $t4, $zero, 0x16
c0005036: sw         $t4, 8($v1)
c000503a: lbu16      $v1, 4($a1)
c000503c: li16       $v0, 1
c000503e: sllv       $v0, $v0, $t0
c0005042: not16      $v0, $v0
c0005044: and16      $v0, $v1
c0005046: j          0x3318
c000504a: sw16       $v0, 4($a1)
c000504c: lw16       $a3, 4($a1)
c000504e: li16       $v1, 1
c0005050: sllv       $v1, $v1, $t0
c0005054: or16       $v1, $a3
c0005056: b16        -0xc2
c0005058: sw16       $v1, 4($a1)
c000505a: sll        $v0, $t0, 2
c000505e: sll        $v1, $t0, 5
c0005062: addu16     $v0, $v0, $v1
c0005064: addu16     $v0, $a1, $v0
c0005066: b16        -0x2e
c0005068: sw16       $zero, 8($v0)
c000506a: nop        
c000506c: addiur2    $v0, $a0, -1
c000506e: sltiu      $v0, $v0, 7
c0005072: beqz16     $v0, 0x1a
c0005074: addiu      $a0, $a0, 0x240
c0005078: lui        $v0, 0xcf80
c000507c: sll16      $a0, $a0, 3
c000507e: or16       $a0, $v0
c0005080: lw16       $a1, 4($a0)
c0005082: lw16       $a0, ($a0)
c0005084: addiu      $v0, $zero, -0x1000
c0005088: andi16     $v1, $a1, 0xff
c000508a: jr16       $ra
c000508c: and16      $v0, $a0
c000508e: li16       $v0, -1
c0005090: jr16       $ra
c0005092: li16       $v1, -1
c0005094: sltiu      $v1, $a0, 7
c0005098: beqz16     $v1, 0x14
c000509a: move       $v0, $zero
c000509c: lui        $v0, 0xc003
c00050a0: addiu      $v0, $v0, 0x2480
c00050a4: sll16      $a0, $a0, 1
c00050a6: addu16     $a0, $a0, $v0
c00050a8: lhu16      $v0, ($a0)
c00050aa: ext        $v0, $v0, 8, 4
c00050ae: jrc        $ra
c00050b0: lw         $v0, -0x1540($gp)
c00050b4: addiusp    -0x48
c00050b6: andi16     $a3, $a2, 0xff
c00050b8: swm32      $s0, $s1, $s2, $s3, $s4, $s5, $s6, $ra, 0x28($sp)
c00050bc: andi16     $v0, $v0, 0x20
c00050be: move       $s2, $a0
c00050c0: bne        $v0, $zero, 0x18c
c00050c4: move       $s3, $a1
c00050c6: beqz       $s2, 0xe6
c00050ca: move       $v0, $zero
c00050cc: lw         $s1, 8($s2)
c00050d0: lwp        $s4, ($s2)
c00050d4: sltiu      $v0, $s1, 7
c00050d8: beqz       $v0, 0x1f0
c00050dc: addiu      $v0, $s1, 0x241
c00050e0: sll16      $v1, $v0, 3
c00050e2: lui        $v0, 0xcf80
c00050e6: or16       $v0, $v1
c00050e8: lw16       $a0, ($v0)
c00050ea: lw16       $a1, 4($v0)
c00050ec: addiu      $v0, $zero, -0x1000
c00050f0: and16      $v0, $a0
c00050f2: bne        $v0, $s4, 0x1d6
c00050f6: andi16     $a3, $a1, 0xff
c00050f8: bne        $a3, $s5, 0x1d0
c00050fc: lw         $v1, -0x1540($gp)
c0005100: andi16     $v1, $v1, 0x20
c0005102: bne        $v1, $zero, 0x228
c0005106: lui        $a0, 0x7006
c000510a: lui        $s0, 0xc003
c000510e: addiu      $s6, $zero, 1
c0005112: addiu      $s0, $s0, 0x2480
c0005116: li16       $v0, 2
c0005118: beq        $s3, $v0, 0x19a
c000511c: addiur2    $v1, $s1, 1
c000511e: sltiu      $v0, $s3, 3
c0005122: bne        $v0, $zero, 0x90
c0005126: li16       $v0, 3
c0005128: beq        $s3, $v0, 0x160
c000512c: li16       $v0, 4
c000512e: bne        $s3, $v0, 0x130
c0005132: lui        $a0, 0xc003
c0005136: lui        $a2, 0xcf80
c000513a: lw         $t0, 0x1240($a2)
c000513e: lw         $t1, 0x1244($a2)
c0005142: lui        $v0, 7
c0005146: sll        $v1, $v1, 0x10
c000514a: and16      $v1, $v0
c000514c: lui        $v0, 0xfff8
c0005150: ori        $v0, $v0, 0xffff
c0005154: and        $v0, $t0, $v0
c0005158: or         $a0, $v1, $v0
c000515c: sw         $a0, 0x1240($a2)
c0005160: sw         $t1, 0x1244($a2)
c0005164: b16        0x7c
c0005166: sll16      $v1, $s1, 1
c0005168: li16       $v0, 1
c000516a: sw         $v0, 0x18($sp)
c000516c: sw         $s4, 0x10($sp)
c000516e: sw         $zero, 0x14($sp)
c0005170: lui        $a0, 0x7006
c0005174: move       $a1, $s1
c0005176: ori        $a0, $a0, 0x8013
c000517a: move       $a2, $s3
c000517c: jals       0x2748
c0005180: move       $a3, $s5
c0005182: lw         $v0, -0x1540($gp)
c0005186: lui        $s0, 0xc003
c000518a: addiu      $s0, $s0, 0x2480
c000518e: andi16     $v0, $v0, 0x20
c0005190: beqz16     $v0, 0x14
c0005192: lbu16      $s1, 0xe($s0)
c0005194: addiur2    $a2, $s1, 1
c0005196: lui        $a0, 0x7003
c000519a: ori        $a0, $a0, 0x8014
c000519e: move       $a1, $s1
c00051a0: jals       0x22b0
c00051a4: move       $a3, $a2
c00051a6: sltiu      $v0, $s1, 7
c00051aa: bnezc      $v0, 0x13c
c00051ae: move       $v0, $zero
c00051b0: lwm32      $s0, $s1, $s2, $s3, $s4, $s5, $s6, $ra, 0x28($sp)
c00051b4: jraddiusp  0x48
c00051b6: bne        $s3, $zero, 0xa8
c00051ba: lui        $a0, 0xc003
c00051be: lui        $a2, 0xcf80
c00051c2: lw         $t0, 0x1240($a2)
c00051c6: lw         $t1, 0x1244($a2)
c00051ca: addiu      $v0, $zero, -8
c00051ce: andi16     $v1, $v1, 7
c00051d0: sw         $t0, 0x1240($a2)
c00051d4: and        $v0, $t1, $v0
c00051d8: or         $a1, $v1, $v0
c00051dc: sw         $a1, 0x1244($a2)
c00051e0: sll16      $v1, $s1, 1
c00051e2: addu16     $a1, $s0, $v1
c00051e4: lhu16      $a0, ($a1)
c00051e6: ext        $a2, $a0, 8, 4
c00051ea: bnez16     $a2, 0x2c
c00051ec: andi16     $v0, $s1, 0xff
c00051ee: lbu16      $a2, 0xe($s0)
c00051f0: lbu16      $a3, ($a1)
c00051f2: ext        $a0, $a0, 0xc, 4
c00051f6: beq        $a2, $v0, 0x12e
c00051fa: lbu        $t0, 0xf($s0)
c00051fe: sll16      $a2, $a0, 1
c0005200: addu16     $a2, $s0, $a2
c0005202: sb16       $a3, ($a2)
c0005204: bne        $v0, $t0, 0x112
c0005208: nop        
c000520a: sb16       $a0, 0xf($s0)
c000520c: li16       $v0, 8
c000520e: sb16       $v0, ($a1)
c0005210: addu16     $v0, $s0, $v1
c0005212: lhu16      $a2, ($v0)
c0005214: ext        $a2, $a2, 8, 4
c0005218: addu16     $s0, $s0, $v1
c000521a: lbu16      $v0, 1($s0)
c000521c: lw         $v1, -0x1540($gp)
c0005220: addiur2    $a2, $a2, 1
c0005222: andi16     $a2, $a2, 0xf
c0005224: ins        $v0, $a2, 0, 4
c0005228: andi16     $v1, $v1, 0x20
c000522a: bnez16     $v1, 0x4e
c000522c: sb16       $v0, 1($s0)
c000522e: beqzc      $s6, -0x84
c0005232: lw         $v1, 0x14($s2)
c0005236: sw         $s1, 8($s2)
c000523a: andi16     $v1, $v1, 8
c000523c: beqz       $v1, -0x90
c0005240: li16       $v0, 1
c0005242: move       $a0, $s2
c0005244: jal        0xe340
c0005248: sw         $v0, 0x20($sp)
c000524c: b16        -0x9e
c000524e: lw         $v0, 0x20($sp)
c0005250: lui        $a0, 0x7003
c0005254: movep      $a1, $a2, $s2, $s3
c0005256: jal        0x22b0
c000525a: ori        $a0, $a0, 0x800e
c000525e: b16        -0x19a
c0005260: nop        
c0005262: lui        $a2, 0xc003
c0005266: addiu      $a0, $a0, 0x3d08
c000526a: addiu      $a1, $zero, 0x2a3
c000526e: jal        0x7d74
c0005272: addiu      $a2, $a2, 0x3c60
c0005276: b16        -0x96
c0005278: sll16      $v1, $s1, 1
c000527a: lui        $a0, 0x7002
c000527e: ori        $a0, $a0, 0x8004
c0005282: jals       0x2088
c0005286: move       $a1, $s1
c0005288: b16        -0x5c
c000528a: nop        
c000528c: lui        $a2, 0xcf80
c0005290: lw         $t0, 0x1240($a2)
c0005294: lw         $t1, 0x1244($a2)
c0005298: sll16      $v1, $v1, 0
c000529a: addiu      $a0, $zero, -0x701
c000529e: andi       $a1, $v1, 0x700
c00052a2: and        $a0, $t0, $a0
c00052a6: or         $v0, $a1, $a0
c00052aa: sw         $v0, 0x1240($a2)
c00052ae: sw         $t1, 0x1244($a2)
c00052b2: b16        -0xd2
c00052b4: sll16      $v1, $s1, 1
c00052b6: lui        $a2, 0xcf80
c00052ba: lw         $t0, 0x1240($a2)
c00052be: addiu      $v0, $zero, -8
c00052c2: lw         $t1, 0x1244($a2)
c00052c6: b16        -0x170
c00052c8: and        $v0, $t0, $v0
c00052cc: lw         $v0, -0x1540($gp)
c00052d0: andi16     $v0, $v0, 0x20
c00052d2: bne        $v0, $zero, -0x16e
c00052d6: lui        $s0, 0xc003
c00052da: addiu      $s0, $s0, 0x2480
c00052de: lbu16      $s1, 0xe($s0)
c00052e0: sltiu      $v0, $s1, 7
c00052e4: beqz       $v0, -0x138
c00052e8: move       $v0, $zero
c00052ea: jals       0x3360
c00052ee: li16       $a0, 0x1c
c00052f0: addiu      $v1, $s1, 0x241
c00052f4: move       $s6, $v0
c00052f6: lw         $v0, 0x14($s2)
c00052fa: sll16      $a0, $v1, 3
c00052fc: lui        $v1, 0xcf80
c0005300: or16       $v1, $a0
c0005302: andi16     $v0, $v0, 8
c0005304: sw         $s4, ($v1)
c0005308: sw         $s5, 4($v1)
c000530c: beqzc      $v0, -0x1fa
c0005310: jals       0xe340
c0005314: move       $a0, $s2
c0005316: b16        -0x200
c0005318: li16       $v0, 2
c000531a: sll16      $a3, $a3, 1
c000531c: addu16     $a3, $s0, $a3
c000531e: lbu16      $v0, 1($a3)
c0005320: ins        $v0, $a0, 4, 4
c0005324: b16        -0x11a
c0005326: sb16       $v0, 1($a3)
c0005328: sb16       $a3, 0xe($s0)
c000532a: b16        -0x128
c000532c: li16       $a0, 7
c000532e: sw         $v0, 0x10($sp)
c0005330: sw         $zero, 0x14($sp)
c0005332: sw         $zero, 0x18($sp)
c0005334: movep      $a1, $a2, $s1, $s3
c0005336: jal        0x2748
c000533a: ori        $a0, $a0, 0x8013
c000533e: b16        -0x232
c0005340: lui        $s0, 0xc003
c0005344: lw         $v0, -0x1540($gp)
c0005348: addiusp    -0x20
c000534a: swm16      $s0, $s1, $ra, 0x14($sp)
c000534c: move       $s1, $a0
c000534e: andi16     $v0, $v0, 0x20
c0005350: bnez16     $v0, 0x68
c0005352: lw16       $s0, 8($a0)
c0005354: sltiu      $v0, $s0, 7
c0005358: beqz16     $v0, 0x5c
c000535a: lui        $v0, 0xc003
c000535e: sll16      $a1, $s0, 1
c0005360: addiu      $v0, $v0, 0x2480
c0005364: addu16     $v1, $v0, $a1
c0005366: lhu16      $a2, ($v1)
c0005368: lbu16      $a3, 1($v1)
c000536a: ext        $a2, $a2, 8, 4
c000536e: addiu      $a2, $a2, 0xf
c0005372: andi16     $a2, $a2, 0xf
c0005374: ins        $a3, $a2, 0, 4
c0005378: bnez16     $a2, 0x54
c000537a: sb16       $a3, 1($v1)
c000537c: lbu16      $a2, 0xe($v0)
c000537e: sltiu      $a2, $a2, 7
c0005382: beqz16     $a2, 0x64
c0005384: andi16     $a0, $s0, 0xff
c0005386: li16       $a2, 7
c0005388: sb16       $a2, ($v1)
c000538a: lbu        $a2, 0xf($v0)
c000538e: ins        $a3, $a2, 4, 4
c0005392: sb16       $a3, 1($v1)
c0005394: lbu        $a2, 0xf($v0)
c0005398: sll16      $a2, $a2, 1
c000539a: addu16     $a2, $v0, $a2
c000539c: sb16       $a0, ($a2)
c000539e: sb16       $a0, 0xf($v0)
c00053a0: li16       $a0, 7
c00053a2: sb16       $a0, ($v1)
c00053a4: lw         $v1, -0x1540($gp)
c00053a8: andi16     $v1, $v1, 0x20
c00053aa: bnez16     $v1, 0x4e
c00053ac: addu16     $v0, $v0, $a1
c00053ae: lw16       $v0, 0x14($s1)
c00053b0: andi16     $v0, $v0, 8
c00053b2: bnezc      $v0, 0x5c
c00053b6: lwm16      $s0, $s1, $ra, 0x14($sp)
c00053b8: jraddiusp  0x20
c00053ba: lui        $a0, 0x7001
c00053be: ori        $a0, $a0, 0x8002
c00053c2: jals       0x1e90
c00053c6: move       $a1, $s1
c00053c8: b16        -0x72
c00053ca: sltiu      $v0, $s0, 7
c00053ce: lw         $v0, -0x1540($gp)
c00053d2: andi16     $v0, $v0, 0x20
c00053d4: beqz16     $v0, -0x20
c00053d6: lui        $a0, 0x7002
c00053da: move       $a1, $s0
c00053dc: ori        $a0, $a0, 0x8005
c00053e0: lwm16      $s0, $s1, $ra, 0x14($sp)
c00053e2: j          0x2088
c00053e6: addiusp    0x20
c00053e8: li16       $a2, 7
c00053ea: ins        $a3, $a2, 4, 4
c00053ee: sb16       $a0, 0xe($v0)
c00053f0: sb16       $a0, 0xf($v0)
c00053f2: li16       $a0, 7
c00053f4: sb16       $a0, ($v1)
c00053f6: b16        -0x56
c00053f8: sb16       $a3, 1($v1)
c00053fa: lhu16      $a2, ($v0)
c00053fc: lui        $a0, 0x7002
c0005400: ori        $a0, $a0, 0x8005
c0005404: move       $a1, $s0
c0005406: jal        0x2088
c000540a: ext        $a2, $a2, 8, 4
c000540e: b16        -0x60
c0005410: lw16       $v0, 0x14($s1)
c0005412: lwm16      $s0, $s1, $ra, 0x14($sp)
c0005414: j          0xe3c8
c0005418: addiusp    0x20
c000541a: nop        
c000541c: lui        $a1, 0xc003
c0005420: addiu      $v0, $a1, 0x2480
c0005424: lbu16      $a0, 1($v0)
c0005426: li16       $v1, 7
c0005428: sll        $t7, $v1, 4
c000542c: addiu      $t6, $zero, 5
c0005430: ins        $a0, $zero, 0, 4
c0005434: addiu      $t4, $zero, 4
c0005438: addiu      $t2, $zero, 3
c000543c: addiu      $t0, $zero, 2
c0005440: li16       $a2, 1
c0005442: move       $t5, $t7
c0005444: move       $t3, $t7
c0005446: move       $t1, $t7
c0005448: move       $a3, $t7
c000544a: ins        $a0, $v1, 4, 4
c000544e: li16       $v1, 6
c0005450: ins        $t7, $t6, 4, 4
c0005454: ins        $t5, $t4, 4, 4
c0005458: ins        $t3, $t2, 4, 4
c000545c: ins        $t1, $t0, 4, 4
c0005460: ins        $a3, $a2, 4, 4
c0005464: sb16       $v1, 0xf($v0)
c0005466: li16       $v1, 7
c0005468: sb16       $v1, 0xc($v0)
c000546a: li16       $v1, 6
c000546c: sb16       $v1, 0xa($v0)
c000546e: sb         $t7, 0xd($v0)
c0005472: sb         $t6, 8($v0)
c0005476: sb         $t5, 0xb($v0)
c000547a: sb         $t4, 6($v0)
c000547e: sb         $t3, 9($v0)
c0005482: sb         $t2, 4($v0)
c0005486: sb         $t1, 7($v0)
c000548a: sb         $t0, 2($v0)
c000548e: sb16       $a3, 5($v0)
c0005490: sb         $a2, 0x2480($a1)
c0005494: sb16       $a0, 1($v0)
c0005496: sb16       $zero, 3($v0)
c0005498: jr16       $ra
c000549a: sb16       $zero, 0xe($v0)
c000549c: lui        $a2, 0xc003
c00054a0: lw         $v0, 0x2480($a2)
c00054a4: ext        $v1, $v0, 8, 4
c00054a8: bnez16     $v1, 0xc
c00054aa: ext        $v0, $v0, 0x18, 4
c00054ae: beqz       $v0, 0xc4
c00054b2: addiu      $v0, $a2, 0x2480
c00054b6: addiu      $v0, $a2, 0x2480
c00054ba: lbu16      $a0, 0xb($v0)
c00054bc: li16       $v1, 7
c00054be: addiu      $t1, $zero, 4
c00054c2: lbu16      $a1, 0xd($v0)
c00054c4: ins        $a0, $zero, 0, 4
c00054c8: addiu      $t0, $zero, 7
c00054cc: ins        $a0, $v1, 4, 4
c00054d0: sb         $t0, 0xc($v0)
c00054d4: sb16       $a0, 0xb($v0)
c00054d6: lbu16      $a0, 9($v0)
c00054d8: addiu      $t0, $zero, 6
c00054dc: sb         $t0, 0xa($v0)
c00054e0: addiu      $t0, $zero, 3
c00054e4: ins        $a0, $zero, 0, 4
c00054e8: ins        $a1, $zero, 0, 4
c00054ec: ins        $a0, $v1, 4, 4
c00054f0: ins        $a1, $v1, 4, 4
c00054f4: sb16       $a0, 9($v0)
c00054f6: lbu16      $a0, 0xb($v0)
c00054f8: sb16       $a1, 0xd($v0)
c00054fa: li16       $a3, 6
c00054fc: sb16       $a3, 0xf($v0)
c00054fe: ins        $a0, $t1, 4, 4
c0005502: lbu16      $a3, 0xd($v0)
c0005504: sb16       $a0, 0xb($v0)
c0005506: lbu16      $a0, 7($v0)
c0005508: li16       $a1, 5
c000550a: ins        $a3, $a1, 4, 4
c000550e: sb16       $a1, 8($v0)
c0005510: ins        $a0, $zero, 0, 4
c0005514: sb16       $a3, 0xd($v0)
c0005516: ins        $a0, $v1, 4, 4
c000551a: li16       $a3, 2
c000551c: sb16       $a0, 7($v0)
c000551e: lbu16      $a0, 9($v0)
c0005520: li16       $a1, 1
c0005522: sb         $t1, 6($v0)
c0005526: sb         $t0, 4($v0)
c000552a: ins        $a0, $t0, 4, 4
c000552e: sb16       $a3, 2($v0)
c0005530: sb16       $a0, 9($v0)
c0005532: lbu16      $a0, 5($v0)
c0005534: sb         $a1, 0x2480($a2)
c0005538: ins        $a0, $zero, 0, 4
c000553c: ins        $a0, $v1, 4, 4
c0005540: sb16       $a0, 5($v0)
c0005542: lbu16      $a0, 7($v0)
c0005544: ins        $a0, $a3, 4, 4
c0005548: sb16       $a0, 7($v0)
c000554a: lbu16      $a0, 3($v0)
c000554c: ins        $a0, $zero, 0, 4
c0005550: ins        $a0, $v1, 4, 4
c0005554: sb16       $a0, 3($v0)
c0005556: lbu16      $a0, 5($v0)
c0005558: ins        $a0, $a1, 4, 4
c000555c: sb16       $a0, 5($v0)
c000555e: lbu16      $a0, 1($v0)
c0005560: ins        $a0, $zero, 0, 4
c0005564: ins        $a0, $v1, 4, 4
c0005568: lbu16      $v1, 3($v0)
c000556a: sb16       $a0, 1($v0)
c000556c: ins        $v1, $zero, 4, 4
c0005570: sb16       $v1, 3($v0)
c0005572: jr16       $ra
c0005574: sb16       $zero, 0xe($v0)
c0005576: lw16       $v1, 4($v0)
c0005578: ext        $a0, $v1, 8, 4
c000557c: bne        $a0, $zero, -0xc6
c0005580: ext        $v1, $v1, 0x18, 4
c0005584: bnezc      $v1, -0xce
c0005588: lw16       $v1, 8($v0)
c000558a: ext        $a0, $v1, 8, 4
c000558e: bne        $a0, $zero, -0xd8
c0005592: ext        $v1, $v1, 0x18, 4
c0005596: bnezc      $v1, -0xe0
c000559a: lw16       $v1, 0xc($v0)
c000559c: ext        $v1, $v1, 8, 4
c00055a0: bnezc      $v1, -0xea
c00055a4: lbu16      $v1, 0xe($v0)
c00055a6: sltiu      $a1, $v1, 7
c00055aa: beqzc      $a1, -0xf4
c00055ae: sll16      $v1, $v1, 1
c00055b0: addu16     $v1, $v0, $v1
c00055b2: lbu16      $v1, ($v1)
c00055b4: addiur2    $a0, $a0, 1
c00055b6: sltiu      $a1, $v1, 7
c00055ba: bnez16     $a1, -0xe
c00055bc: andi16     $a0, $a0, 0xff
c00055be: li16       $v1, 7
c00055c0: bne        $a0, $v1, -0x10a
c00055c4: nop        
c00055c6: jrc        $ra
c00055c8: lw         $t2, 4($a0)
c00055cc: lui        $v0, 0xc1ff
c00055d0: addiusp    -0x188
c00055d2: ori        $v0, $v0, 0xfffc
c00055d6: swm32      $s0, $s1, $s2, $s3, $s4, $s5, $s6, $fp, $ra, 0x160($sp)
c00055da: beqz       $t2, 0x42c
c00055de: and        $s3, $t2, $v0
c00055e2: lw16       $s0, 8($a1)
c00055e4: lw16       $v0, ($a1)
c00055e6: beq        $s0, $v0, 0x42a
c00055ea: move       $t2, $s3
c00055ec: lui        $s7, 0x2abc
c00055f0: lui        $s4, 0xd543
c00055f4: lui        $s6, 0xc003
c00055f8: move       $s1, $a1
c00055fa: move       $s5, $a0
c00055fc: move       $fp, $zero
c00055fe: ori        $s2, $s7, 0x8000
c0005602: ori        $s4, $s4, 0xff2c
c0005606: addiu      $s6, $s6, 0x3408
c000560a: addu       $t3, $s3, $s0
c000560e: lw         $t1, ($t3)
c0005612: and        $v1, $t1, $s2
c0005616: beq        $v1, $s2, 0x26e
c000561a: addu       $v1, $t1, $s4
c000561e: sltiu      $a0, $v1, 0xa
c0005622: beqzc      $a0, 0x1ac
c0005626: lwxs       $v1, $v1($s6)
c000562a: jrc        $v1
c000562c: movep      $a1, $a2, $s3, $s0
c000562e: move       $a0, $s5
c0005630: sw         $t3, 0x138($sp)
c0005634: sw         $v0, 0x134($sp)
c0005638: jal        0x7cc4
c000563c: sw         $t2, 0x130($sp)
c0005640: lw16       $s0, 8($s1)
c0005642: lw         $t2, 0x130($sp)
c0005646: lw         $v0, 0x134($sp)
c000564a: lw         $t3, 0x138($sp)
c000564e: lw         $v1, 4($t3)
c0005652: lw16       $a0, 0xc($s1)
c0005654: addiur2    $v1, $v1, 0x10
c0005656: addu16     $s0, $v1, $s0
c0005658: and16      $s0, $a0
c000565a: bne        $v0, $s0, -0x54
c000565e: sw         $s0, 8($s1)
c0005662: move       $v0, $fp
c0005664: lwm32      $s0, $s1, $s2, $s3, $s4, $s5, $s6, $fp, $ra, 0x160($sp)
c0005668: jr16       $ra
c000566a: addiusp    0x188
c000566c: lw         $v1, 0x80($s5)
c0005670: beqz16     $v1, 0x28
c0005672: lui        $a0, 0xc1ff
c0005676: andi16     $a1, $v1, 1
c0005678: ori        $a0, $a0, 0xfffc
c000567c: beqz       $a1, 0x490
c0005680: and16      $v1, $a0
c0005682: lw16       $v1, ($v1)
c0005684: addiu      $a0, $zero, 0x519
c0005688: beq        $v1, $a0, 0xa
c000568c: addiu      $a0, $zero, 0xeff
c0005690: bne        $v1, $a0, -0x32
c0005694: nop        
c0005696: sw         $zero, 0x80($s5)
c000569a: lw         $v1, -0x1540($gp)
c000569e: andi16     $v1, $v1, 2
c00056a0: bne        $v1, $zero, 0x3bc
c00056a4: lui        $v1, 0x7002
c00056a8: lw         $t5, 4($t3)
c00056ac: srl        $t5, $t5, 3
c00056b0: sltiu      $v1, $t5, 0x41
c00056b4: beqzc      $v1, -0x56
c00056b8: addiur2    $s0, $s0, 0x10
c00056ba: addu       $s0, $s3, $s0
c00056be: move       $t4, $zero
c00056c0: beqz       $t5, 0x17c
c00056c4: move       $t1, $zero
c00056c6: lui        $t6, 0xc1ff
c00056ca: lui        $t8, 0x7003
c00056ce: ori        $t6, $t6, 0xfffc
c00056d2: addiu      $t8, $t8, 0x1011
c00056d6: addiu      $t7, $zero, 0x519
c00056da: lw16       $v1, ($s0)
c00056dc: beqz       $v1, 0x230
c00056e0: and        $t0, $v1, $t6
c00056e4: lw         $a2, -0x1540($gp)
c00056e8: andi16     $v1, $v1, 1
c00056ea: andi16     $a2, $a2, 2
c00056ec: bne        $a2, $zero, 0x1b8
c00056f0: move       $a1, $t0
c00056f2: beqzc      $v1, 0x20a
c00056f6: lw         $v1, ($t0)
c00056fa: beq        $v1, $t7, 0x12c
c00056fe: addiu      $a0, $zero, 0xeff
c0005702: beq        $v1, $a0, 0x128
c0005706: sll        $v1, $t1, 2
c000570a: lw         $v0, -0x1538($gp)
c000570e: ext        $v0, $v0, 0x18, 1
c0005712: beqz       $v0, 0xa6
c0005716: li16       $a0, 3
c0005718: move       $a1, $s5
c000571a: jals       0x42ec
c000571e: move       $a2, $t3
c0005720: b16        0x9c
c0005722: lw16       $v0, 4($s0)
c0005724: lw         $v1, 0x80($s5)
c0005728: beqz16     $v1, 0x1c
c000572a: lui        $a0, 0xc1ff
c000572e: ori        $a0, $a0, 0xfffc
c0005732: and16      $v1, $a0
c0005734: lw16       $v1, ($v1)
c0005736: lw         $a0, 0x84($s5)
c000573a: subu16     $v1, $v1, $a0
c000573c: bltz       $v1, -0xde
c0005740: nop        
c0005742: sw         $zero, 0x80($s5)
c0005746: lw         $v1, -0x1540($gp)
c000574a: andi16     $v1, $v1, 2
c000574c: bne        $v1, $zero, 0x368
c0005750: lui        $v1, 0x7002
c0005754: lw         $t1, 4($t3)
c0005758: srl        $t1, $t1, 3
c000575c: sltiu      $v1, $t1, 0x41
c0005760: beqzc      $v1, -0x102
c0005764: addiur2    $s0, $s0, 0x10
c0005766: addu       $s0, $s3, $s0
c000576a: beqz       $t1, 0x26a
c000576e: move       $t0, $zero
c0005770: lui        $t4, 0xc1ff
c0005774: lui        $t5, 0x7003
c0005778: ori        $t4, $t4, 0xfffc
c000577c: b16        0xc
c000577e: addiu      $t5, $t5, 0x1013
c0005782: addius5    $t0, 1
c0005784: beq        $t0, $t1, 0x250
c0005788: addiur2    $s0, $s0, 8
c000578a: lw16       $a0, ($s0)
c000578c: beqz       $a0, 0x1dc
c0005790: and        $v1, $a0, $t4
c0005794: move       $a1, $v1
c0005796: lw         $a2, -0x1540($gp)
c000579a: andi16     $a2, $a2, 2
c000579c: bne        $a2, $zero, 0x18a
c00057a0: move       $a0, $t5
c00057a2: lw16       $v1, ($v1)
c00057a4: lw16       $a0, 4($s0)
c00057a6: subu16     $v1, $v1, $a0
c00057a8: bgez       $v1, -0x2a
c00057ac: nop        
c00057ae: lw         $v0, -0x1538($gp)
c00057b2: ext        $v0, $v0, 0x18, 1
c00057b6: bne        $v0, $zero, 0x36a
c00057ba: li16       $a0, 4
c00057bc: lw16       $v0, 4($s0)
c00057be: lw16       $v1, ($s0)
c00057c0: sw         $v0, 0x84($s5)
c00057c4: sw         $v1, 0x80($s5)
c00057c8: move       $v0, $fp
c00057ca: lwm32      $s0, $s1, $s2, $s3, $s4, $s5, $s6, $fp, $ra, 0x160($sp)
c00057ce: jr16       $ra
c00057d0: addiusp    0x188
c00057d2: lw         $a0, -0x1540($gp)
c00057d6: andi16     $a0, $a0, 2
c00057d8: bne        $a0, $zero, 0x196
c00057dc: move       $a3, $t2
c00057de: lui        $v1, 0x8000
c00057e2: addiu      $t0, $v1, 0x800
c00057e6: cache      1, ($v1)
c00057ea: addiur2    $v1, $v1, 0x10
c00057ec: bne        $v1, $t0, -0xa
c00057f0: nop        
c00057f2: bne        $a0, $zero, 0x22a
c00057f6: lui        $a0, 0x700a
c00057fa: lui        $v1, 0xffff
c00057fe: and        $t1, $t1, $v1
c0005802: beq        $t1, $s7, 0x68
c0005806: lui        $a0, 0xc003
c000580a: lui        $a2, 0xc003
c000580e: move       $a3, $s5
c0005810: addiu      $a0, $a0, 0x3d24
c0005814: addiu      $a1, $zero, 0x28c
c0005818: jal        0x7eb0
c000581c: addiu      $a2, $a2, 0x3d40
c0005820: move       $v0, $fp
c0005822: lwm32      $s0, $s1, $s2, $s3, $s4, $s5, $s6, $fp, $ra, 0x160($sp)
c0005826: jr16       $ra
c0005828: addiusp    0x188
c000582a: sll        $v1, $t1, 2
c000582e: addiur1sp  $a0, 0x30
c0005830: addu16     $v1, $a0, $v1
c0005832: sw         $t0, ($v1)
c0005836: addius5    $t1, 1
c0005838: addius5    $t4, 1
c000583a: bne        $t4, $t5, -0x164
c000583e: addiur2    $s0, $s0, 8
c0005840: lw         $v1, -0x1538($gp)
c0005844: ext        $v1, $v1, 0x18, 1
c0005848: bne        $v1, $zero, 0x2e4
c000584c: move       $a2, $t3
c000584e: lw         $a0, -0x10c4($gp)
c0005852: li16       $v1, 1
c0005854: bne        $a0, $v1, 0x162
c0005858: lui        $v1, 0xc1ff
c000585c: lw         $a0, ($s5)
c0005860: ori        $v1, $v1, 0xfffc
c0005864: beqz16     $a0, 8
c0005866: and16      $v1, $a0
c0005868: beq        $s1, $v1, 0x14e
c000586c: nop        
c000586e: lw16       $s0, 8($s1)
c0005870: lw         $v1, 4($t3)
c0005874: lw16       $a0, 0xc($s1)
c0005876: addiur2    $v1, $v1, 0x10
c0005878: addu16     $s0, $v1, $s0
c000587a: and16      $s0, $a0
c000587c: bne        $v0, $s0, -0x276
c0005880: sw         $s0, 8($s1)
c0005884: b16        -0x222
c0005886: move       $v0, $fp
c0005888: lw         $v1, 4($t3)
c000588c: lw16       $a0, 0xc($s1)
c000588e: addiu      $fp, $zero, 1
c0005892: addiur2    $v1, $v1, 0x10
c0005894: addu16     $s0, $v1, $s0
c0005896: and16      $s0, $a0
c0005898: bne        $v0, $s0, -0x292
c000589c: sw         $s0, 8($s1)
c00058a0: b16        -0x23e
c00058a2: move       $v0, $fp
c00058a4: move       $v1, $zero
c00058a6: move       $a1, $zero
c00058a8: lw         $a2, ($t0)
c00058ac: lw16       $a3, 4($s0)
c00058ae: move       $a0, $t8
c00058b0: swp        $t6, 0x154($sp)
c00058b4: sw         $t1, 0x150($sp)
c00058b8: sw         $t5, 0x14c($sp)
c00058bc: sw         $v1, 0x148($sp)
c00058c0: swp        $t3, 0x140($sp)
c00058c4: sw         $v0, 0x13c($sp)
c00058c8: sw         $t2, 0x138($sp)
c00058cc: sw         $t0, 0x134($sp)
c00058d0: jal        0x22b0
c00058d4: sw         $t8, 0x130($sp)
c00058d8: lw         $v1, 0x148($sp)
c00058dc: lwp        $t6, 0x154($sp)
c00058e0: lw         $t1, 0x150($sp)
c00058e4: lw         $t5, 0x14c($sp)
c00058e8: lwp        $t3, 0x140($sp)
c00058ec: lw         $v0, 0x13c($sp)
c00058f0: lw         $t2, 0x138($sp)
c00058f4: lw         $t0, 0x134($sp)
c00058f8: bne        $v1, $zero, -0x206
c00058fc: lw         $t8, 0x130($sp)
c0005900: lw         $a0, ($t0)
c0005904: lw16       $v1, 4($s0)
c0005906: bne        $a0, $v1, -0x200
c000590a: nop        
c000590c: b16        -0xd4
c000590e: addius5    $t4, 1
c0005910: lw         $v1, -0x1540($gp)
c0005914: andi16     $v1, $v1, 2
c0005916: bnez16     $v1, -0x74
c0005918: move       $t0, $zero
c000591a: lw         $a0, ($t0)
c000591e: lw16       $v1, 4($s0)
c0005920: bne        $a0, $v1, -0x21a
c0005924: nop        
c0005926: b16        -0xee
c0005928: addius5    $t4, 1
c000592a: lw16       $a2, ($v1)
c000592c: lw16       $a3, 4($s0)
c000592e: sw         $t4, 0x14c($sp)
c0005932: swp        $t0, 0x144($sp)
c0005936: sw         $t3, 0x140($sp)
c000593a: sw         $v0, 0x13c($sp)
c000593e: sw         $t2, 0x138($sp)
c0005942: sw         $v1, 0x134($sp)
c0005946: jal        0x22b0
c000594a: sw         $t5, 0x130($sp)
c000594e: lw         $t4, 0x14c($sp)
c0005952: lwp        $t0, 0x144($sp)
c0005956: lw         $t3, 0x140($sp)
c000595a: lw         $v0, 0x13c($sp)
c000595e: lw         $t2, 0x138($sp)
c0005962: lw         $v1, 0x134($sp)
c0005966: b16        -0x1c6
c0005968: lw         $t5, 0x130($sp)
c000596c: move       $v1, $zero
c000596e: b16        -0x1da
c0005970: move       $a1, $zero
c0005972: lw16       $v1, 0xc($s1)
c0005974: sw         $t1, 0x24($sp)
c0005976: sw         $v0, 0x18($sp)
c0005978: sw         $t3, 0x20($sp)
c000597a: sw         $s0, 0x10($sp)
c000597c: sw         $s0, 0x14($sp)
c000597e: sw         $v1, 0x1c($sp)
c0005980: lui        $a0, 0x700a
c0005984: addiu      $a0, $a0, 0x10ab
c0005988: lw         $v1, 4($t3)
c000598c: move       $a1, $s5
c000598e: move       $a2, $s1
c0005990: sw         $v1, 0x28($sp)
c0005992: sw         $v0, 0x138($sp)
c0005996: sw         $t3, 0x134($sp)
c000599a: jal        0x2880
c000599e: sw         $t2, 0x130($sp)
c00059a2: lw         $t3, 0x134($sp)
c00059a6: lw         $a0, -0x1540($gp)
c00059aa: lw         $v0, 0x138($sp)
c00059ae: lw         $t2, 0x130($sp)
c00059b2: lw         $t1, ($t3)
c00059b6: b16        -0x1da
c00059b8: andi16     $a0, $a0, 2
c00059ba: beqz       $t1, -0x150
c00059be: addiur1sp  $v1, 0x30
c00059c0: sll        $a2, $t1, 2
c00059c4: addu16     $a2, $v1, $a2
c00059c6: lw16       $a1, ($v1)
c00059c8: addiur2    $v1, $v1, 4
c00059ca: lw16       $a0, 4($a1)
c00059cc: addiur2    $a0, $a0, 1
c00059ce: bne        $v1, $a2, -0xc
c00059d2: sw16       $a0, 4($a1)
c00059d4: b16        -0x166
c00059d6: lw16       $s0, 8($s1)
c00059d8: lw         $v1, -0x1538($gp)
c00059dc: ext        $v1, $v1, 0x18, 1
c00059e0: beqz       $v1, -0x176
c00059e4: move       $a2, $t3
c00059e6: li16       $a0, 2
c00059e8: move       $a1, $s5
c00059ea: sw         $v0, 0x138($sp)
c00059ee: sw         $t2, 0x134($sp)
c00059f2: jal        0x42ec
c00059f6: sw         $t3, 0x130($sp)
c00059fa: lw16       $s0, 8($s1)
c00059fc: lw         $t3, 0x130($sp)
c0005a00: lw         $t2, 0x134($sp)
c0005a04: b16        -0x3b8
c0005a06: lw         $v0, 0x138($sp)
c0005a0a: lw16       $s0, 8($a1)
c0005a0c: lw16       $v0, ($a1)
c0005a0e: bne        $s0, $v0, -0x426
c0005a12: move       $s3, $zero
c0005a14: move       $fp, $zero
c0005a16: move       $v0, $fp
c0005a18: lwm32      $s0, $s1, $s2, $s3, $s4, $s5, $s6, $fp, $ra, 0x160($sp)
c0005a1c: jr16       $ra
c0005a1e: addiusp    0x188
c0005a20: lw16       $v1, 0xc($s1)
c0005a22: sw         $t1, 0x24($sp)
c0005a24: sw         $v0, 0x18($sp)
c0005a26: sw         $t3, 0x20($sp)
c0005a28: sw         $s0, 0x10($sp)
c0005a2a: sw         $s0, 0x14($sp)
c0005a2c: sw         $v1, 0x1c($sp)
c0005a2e: move       $a3, $t2
c0005a30: lw         $v1, 4($t3)
c0005a34: addiu      $a0, $a0, 0x10ab
c0005a38: move       $a1, $s5
c0005a3a: move       $a2, $s1
c0005a3c: sw         $v1, 0x28($sp)
c0005a3e: sw         $v0, 0x138($sp)
c0005a42: sw         $t3, 0x134($sp)
c0005a46: jal        0x2880
c0005a4a: sw         $t2, 0x130($sp)
c0005a4e: lw         $t3, 0x134($sp)
c0005a52: lw         $v0, 0x138($sp)
c0005a56: lw         $t2, 0x130($sp)
c0005a5a: b16        -0x262
c0005a5c: lw         $t1, ($t3)
c0005a60: addiu      $a0, $v1, 0x1010
c0005a64: move       $a1, $s5
c0005a66: move       $a2, $s0
c0005a68: sw         $t3, 0x13c($sp)
c0005a6c: sw         $v0, 0x138($sp)
c0005a70: sw         $t2, 0x134($sp)
c0005a74: jal        0x2088
c0005a78: sw         $v1, 0x130($sp)
c0005a7c: lw         $t3, 0x13c($sp)
c0005a80: lw         $v1, 0x130($sp)
c0005a84: lw         $t2, 0x134($sp)
c0005a88: lw         $t5, 4($t3)
c0005a8c: srl        $t5, $t5, 3
c0005a90: sltiu      $a0, $t5, 0x41
c0005a94: bne        $a0, $zero, -0x3e0
c0005a98: lw         $v0, 0x138($sp)
c0005a9c: lw         $v0, -0x1540($gp)
c0005aa0: andi16     $v0, $v0, 2
c0005aa2: beqz       $v0, -0x444
c0005aa6: addiu      $a0, $v1, 0x1093
c0005aaa: move       $a1, $t5
c0005aac: jals       0x2088
c0005ab0: li16       $a2, 0x40
c0005ab2: b          -0x452
c0005ab6: move       $v0, $fp
c0005ab8: addiu      $a0, $v1, 0x1010
c0005abc: move       $a1, $s5
c0005abe: move       $a2, $s0
c0005ac0: sw         $t3, 0x13c($sp)
c0005ac4: sw         $v0, 0x138($sp)
c0005ac8: sw         $t2, 0x134($sp)
c0005acc: jal        0x2088
c0005ad0: sw         $v1, 0x130($sp)
c0005ad4: lw         $t3, 0x13c($sp)
c0005ad8: lw         $v1, 0x130($sp)
c0005adc: lw         $t2, 0x134($sp)
c0005ae0: lw         $t1, 4($t3)
c0005ae4: srl        $t1, $t1, 3
c0005ae8: sltiu      $a0, $t1, 0x41
c0005aec: bne        $a0, $zero, -0x38c
c0005af0: lw         $v0, 0x138($sp)
c0005af4: lw         $v0, -0x1540($gp)
c0005af8: andi16     $v0, $v0, 2
c0005afa: beqz       $v0, -0x49c
c0005afe: addiu      $a0, $v1, 0x1093
c0005b02: move       $a1, $t1
c0005b04: jals       0x2088
c0005b08: li16       $a2, 0x40
c0005b0a: b          -0x4aa
c0005b0e: move       $v0, $fp
c0005b10: lw16       $a0, ($v1)
c0005b12: lw         $v1, 0x84($s5)
c0005b16: bne        $a0, $v1, -0x4b8
c0005b1a: nop        
c0005b1c: b          -0x486
c0005b20: sw         $zero, 0x80($s5)
c0005b24: move       $a1, $s5
c0005b26: jals       0x42ec
c0005b2a: move       $a2, $t3
c0005b2c: b16        -0x370
c0005b2e: lw16       $v0, 4($s0)
c0005b30: li16       $a0, 1
c0005b32: move       $a1, $s5
c0005b34: sw         $t1, 0x13c($sp)
c0005b38: sw         $v0, 0x138($sp)
c0005b3c: sw         $t2, 0x134($sp)
c0005b40: jal        0x42ec
c0005b44: sw         $t3, 0x130($sp)
c0005b48: lw         $t1, 0x13c($sp)
c0005b4c: lw         $v0, 0x138($sp)
c0005b50: lw         $t2, 0x134($sp)
c0005b54: b16        -0x308
c0005b56: lw         $t3, 0x130($sp)
c0005b5a: nop        
c0005b5c: addiusp    -0x50
c0005b5e: swm32      $s0, $s1, $s2, $s3, $s4, $s5, $s6, $fp, $ra, 0x28($sp)
c0005b62: lw16       $s0, 4($a2)
c0005b64: lw         $fp, 8($a2)
c0005b68: lui        $s1, 0xd543
c0005b6c: lui        $s2, 0xc003
c0005b70: move       $s6, $a2
c0005b72: sw         $a0, 0x50($sp)
c0005b74: move       $s4, $a1
c0005b76: move       $s3, $a3
c0005b78: move       $s5, $zero
c0005b7a: ori        $s1, $s1, 0xff2b
c0005b7e: beq        $s0, $fp, 0x9c
c0005b82: addiu      $s2, $s2, 0x3430
c0005b86: addu       $s7, $s4, $s0
c0005b8a: lw         $v0, ($s7)
c0005b8e: lui        $v1, 0xffff
c0005b92: lui        $a0, 0x2abc
c0005b96: and16      $v1, $v0
c0005b98: bne        $v1, $a0, 0x2b2
c0005b9c: andi16     $a1, $v0, 0x8000
c0005b9e: bne        $a1, $zero, 0x2ca
c0005ba2: addu16     $v0, $v0, $s1
c0005ba4: sltiu      $v1, $v0, 7
c0005ba8: beqzc      $v1, 0x58
c0005bac: lwxs       $v0, $v0($s2)
c0005bb0: jrc        $v0
c0005bb2: lui        $a0, 0xcf80
c0005bb6: lw         $v0, 0x160($a0)
c0005bba: lw         $v1, 0x164($a0)
c0005bbe: xor        $a2, $v0, $v1
c0005bc2: bgez       $a2, 0xa
c0005bc6: nop        
c0005bc8: lw         $v0, 0x160($a0)
c0005bcc: lw         $v1, 0x164($a0)
c0005bd0: lw         $a0, 0x10($s7)
c0005bd4: andi16     $v1, $v1, 0xffff
c0005bd6: swp        $v0, 0x10($sp)
c0005bda: lui        $v0, 0xc1ff
c0005bde: ori        $v0, $v0, 0xfffc
c0005be2: beqz       $a0, 0x2cc
c0005be6: and16      $v0, $a0
c0005be8: move       $a1, $v0
c0005bea: move       $s0, $v0
c0005bec: lw         $v0, -0x1540($gp)
c0005bf0: andi16     $v0, $v0, 2
c0005bf2: bne        $v0, $zero, 0x29c
c0005bf6: lui        $a0, 0x7001
c0005bfa: jals       0x84a0
c0005bfe: addiur1sp  $a0, 0x10
c0005c00: swp        $v0, ($s0)
c0005c04: lw         $a0, 4($s7)
c0005c08: lw         $v1, 4($s6)
c0005c0c: lw         $s0, 0xc($s6)
c0005c10: addiur2    $v1, $v1, 0x10
c0005c12: addu16     $v0, $v1, $a0
c0005c14: and16      $s0, $v0
c0005c16: bne        $s0, $fp, -0x94
c0005c1a: sw         $s0, 4($s6)
c0005c1e: lw         $fp, ($s6)
c0005c22: bne        $s0, $fp, 0x1c0
c0005c26: move       $s7, $zero
c0005c28: beqz       $s5, 0x3c
c0005c2c: lw         $a1, -0x1514($gp)
c0005c30: lui        $v1, 0xbfc0
c0005c34: li16       $a0, 1
c0005c36: lw         $v0, 0x230($a1)
c0005c3a: addiur2    $v0, $v0, 1
c0005c3c: sw         $v0, 0x230($a1)
c0005c40: sw         $a0, 0x1800($v1)
c0005c44: ehb        
c0005c48: sync       0
c0005c4c: lui        $v0, 0xcf80
c0005c50: lw         $v1, 0x1800($v1)
c0005c54: lw16       $v1, 0x20($v0)
c0005c56: lw         $v1, -0xc28($gp)
c0005c5a: sw         $a0, 0x8a8($v0)
c0005c5e: addiur2    $v1, $v1, 1
c0005c60: sw         $v1, -0xc28($gp)
c0005c64: sw         $zero, 0xb00($v0)
c0005c68: beqz       $s3, 6
c0005c6c: move       $v0, $s7
c0005c6e: sw         $fp, ($s3)
c0005c72: lwm32      $s0, $s1, $s2, $s3, $s4, $s5, $s6, $fp, $ra, 0x28($sp)
c0005c76: jraddiusp  0x50
c0005c78: lw         $v0, -0x1540($gp)
c0005c7c: andi16     $v0, $v0, 2
c0005c7e: bne        $v0, $zero, 0x21c
c0005c82: lw         $a1, 0x50($sp)
c0005c84: lw         $a0, 4($s7)
c0005c88: addiur2    $v0, $s0, 0x10
c0005c8a: srl        $t2, $a0, 3
c0005c8e: beqz       $t2, 0x1b6
c0005c92: addu       $v0, $s4, $v0
c0005c96: lui        $t1, 0xc1ff
c0005c9a: lui        $s5, 0x7002
c0005c9e: move       $a3, $zero
c0005ca0: ori        $t1, $t1, 0xfffc
c0005ca4: b16        0x1c
c0005ca6: addiu      $s5, $s5, 0x1052
c0005caa: lw         $v1, -0x1540($gp)
c0005cae: andi16     $v1, $v1, 2
c0005cb0: bnez16     $v1, 0x24
c0005cb2: move       $a1, $s0
c0005cb4: lw16       $v1, ($s0)
c0005cb6: addiur2    $a3, $a3, 1
c0005cb8: addiur2    $v0, $v0, 8
c0005cba: addiur2    $v1, $v1, 1
c0005cbc: beq        $a3, $t2, 0x40
c0005cc0: sw16       $v1, ($s0)
c0005cc2: lw16       $v1, ($v0)
c0005cc4: bnez16     $v1, -0x1c
c0005cc6: and        $s0, $v1, $t1
c0005cca: lw         $v1, -0x1540($gp)
c0005cce: move       $a1, $zero
c0005cd0: andi16     $v1, $v1, 2
c0005cd2: beqz16     $v1, -0x20
c0005cd4: move       $s0, $zero
c0005cd6: lw16       $a2, ($s0)
c0005cd8: move       $a0, $s5
c0005cda: sw         $t1, 0x24($sp)
c0005cdc: sw         $t2, 0x20($sp)
c0005cde: addiur2    $a2, $a2, 1
c0005ce0: sw         $v0, 0x1c($sp)
c0005ce2: jal        0x2088
c0005ce6: sw         $a3, 0x18($sp)
c0005cea: lw16       $v1, ($s0)
c0005cec: lw         $a3, 0x18($sp)
c0005cee: lw         $v0, 0x1c($sp)
c0005cf0: lw         $t2, 0x20($sp)
c0005cf2: addiur2    $v1, $v1, 1
c0005cf4: addiur2    $a3, $a3, 1
c0005cf6: lw         $t1, 0x24($sp)
c0005cf8: addiur2    $v0, $v0, 8
c0005cfa: bne        $a3, $t2, -0x3c
c0005cfe: sw16       $v1, ($s0)
c0005d00: lw         $a0, 4($s7)
c0005d04: b16        -0xfe
c0005d06: addiu      $s5, $zero, 1
c0005d0a: lw         $v0, -0x1540($gp)
c0005d0e: andi16     $v0, $v0, 2
c0005d10: bne        $v0, $zero, 0x16a
c0005d14: lw         $a1, 0x50($sp)
c0005d16: lw         $v0, -0x1538($gp)
c0005d1a: ext        $v0, $v0, 0x18, 1
c0005d1e: bne        $v0, $zero, 0x14e
c0005d22: lw         $a1, 0x50($sp)
c0005d24: lw         $a0, 4($s7)
c0005d28: addiur2    $s0, $s0, 0x10
c0005d2a: srl        $s5, $a0, 3
c0005d2e: sltiu      $v0, $s5, 0x41
c0005d32: beqz16     $v0, 0x62
c0005d34: addu       $s0, $s4, $s0
c0005d38: beqzc      $s5, 0x10c
c0005d3c: sll        $s5, $s5, 3
c0005d40: addius5    $s5, 4
c0005d42: addu       $a3, $s0, $s5
c0005d46: lui        $t2, 0xc1ff
c0005d4a: lui        $s5, 0x7002
c0005d4e: addiu      $t1, $s0, 4
c0005d52: ori        $t2, $t2, 0xfffc
c0005d56: addiu      $t3, $zero, 0x519
c0005d5a: b16        0x18
c0005d5c: addiu      $s5, $s5, 0x1017
c0005d60: lw16       $v0, 4($s0)
c0005d62: addiur2    $v0, $v0, 1
c0005d64: sw16       $v0, 4($s0)
c0005d66: sw         $t3, ($s0)
c0005d6a: addiu      $t1, $t1, 8
c0005d6e: beq        $t1, $a3, -0x72
c0005d72: nop        
c0005d74: lw         $v1, -4($t1)
c0005d78: lw         $v0, -0x1540($gp)
c0005d7c: and        $s0, $v1, $t2
c0005d80: beqz16     $v1, 0x56
c0005d82: andi16     $v0, $v0, 2
c0005d84: bnez16     $v0, 0x30
c0005d86: move       $a1, $s0
c0005d88: andi16     $v1, $v1, 1
c0005d8a: bnezc      $v1, -0x2e
c0005d8e: lw         $v0, ($t1)
c0005d92: b16        -0x2a
c0005d94: sw16       $v0, ($s0)
c0005d96: lw         $v0, -0x1540($gp)
c0005d9a: andi16     $v0, $v0, 2
c0005d9c: beqz16     $v0, -0x62
c0005d9e: move       $a1, $s5
c0005da0: lui        $a0, 0x7002
c0005da4: addiu      $a0, $a0, 0x1093
c0005da8: jals       0x2088
c0005dac: li16       $a2, 0x40
c0005dae: b16        -0x70
c0005db0: sll        $s5, $s5, 3
c0005db4: move       $s0, $zero
c0005db6: lw         $a2, ($t1)
c0005dba: move       $a0, $s5
c0005dbc: swp        $t2, 0x20($sp)
c0005dc0: sw         $a3, 0x1c($sp)
c0005dc2: jal        0x2088
c0005dc6: sw         $t1, 0x18($sp)
c0005dca: lw         $t1, 0x18($sp)
c0005dcc: lwp        $t2, 0x20($sp)
c0005dd0: lw         $a3, 0x1c($sp)
c0005dd2: b16        -0x4c
c0005dd4: lw         $v1, -4($t1)
c0005dd8: bnez16     $v0, -0x26
c0005dda: move       $a1, $zero
c0005ddc: lw         $v0, ($t1)
c0005de0: move       $s0, $zero
c0005de2: b16        -0x7a
c0005de4: sw16       $v0, ($s0)
c0005de6: lw         $a0, 0x50($sp)
c0005de8: jals       0x55c8
c0005dec: move       $a1, $s6
c0005dee: beqz16     $v0, 0x4e
c0005df0: lw         $fp, 8($s6)
c0005df4: lw         $v0, 0x50($sp)
c0005df6: lw         $v1, 0x50($sp)
c0005df8: lw         $v0, 0x7c($v0)
c0005dfc: bnez16     $v0, 0x40
c0005dfe: lw16       $v1, 0x3c($v1)
c0005e00: sltiu      $v0, $v1, 9
c0005e04: addiu      $s7, $zero, 8
c0005e08: movz       $v1, $s7, $v0
c0005e0c: lw         $a1, 0x50($sp)
c0005e0e: sll        $s7, $v1, 5
c0005e12: addiu      $v0, $gp, -0x1544
c0005e16: addu       $a0, $v0, $s7
c0005e1a: addiu      $a0, $a0, 0x48
c0005e1e: jal        0x7720
c0005e22: sw         $v0, 0x18($sp)
c0005e26: lw         $v0, 0x18($sp)
c0005e28: addu       $v0, $v0, $s7
c0005e2c: lw16       $v1, 0x38($v0)
c0005e2e: li16       $v0, 1
c0005e30: sllv       $v1, $v0, $v1
c0005e34: lw         $v0, -0xe44($gp)
c0005e38: or16       $v0, $v1
c0005e3a: sw         $v0, -0xe44($gp)
c0005e3e: bne        $s0, $fp, -0x2bc
c0005e42: move       $s7, $zero
c0005e44: b16        -0x21e
c0005e46: nop        
c0005e48: b16        -0x242
c0005e4a: addiu      $s5, $zero, 1
c0005e4e: lw         $a3, 0x50($sp)
c0005e50: lui        $a0, 0xc003
c0005e54: lui        $a2, 0xc003
c0005e58: addiu      $a0, $a0, 0x3d24
c0005e5c: addiu      $a1, $zero, 0x597
c0005e60: jal        0x7eb0
c0005e64: addiu      $a2, $a2, 0x3d40
c0005e68: b16        -0x242
c0005e6a: move       $fp, $s0
c0005e6c: b16        -0x246
c0005e6e: move       $fp, $s0
c0005e70: move       $a0, $zero
c0005e72: jals       0x42ec
c0005e76: move       $a2, $s7
c0005e78: b16        -0x152
c0005e7a: lw         $a0, 4($s7)
c0005e7e: lui        $a0, 0x7002
c0005e82: addiu      $a0, $a0, 0x1016
c0005e86: jals       0x2088
c0005e8a: move       $a2, $s0
c0005e8c: b16        -0x174
c0005e8e: lw         $v0, -0x1538($gp)
c0005e92: jal        0x1e90
c0005e96: addiu      $a0, $a0, 0x1050
c0005e9a: b16        -0x2a2
c0005e9c: nop        
c0005e9e: lui        $a0, 0x7002
c0005ea2: addiu      $a0, $a0, 0x1051
c0005ea6: jals       0x2088
c0005eaa: move       $a2, $s0
c0005eac: b16        -0x226
c0005eae: lw         $a0, 4($s7)
c0005eb2: b16        -0x2c8
c0005eb4: move       $s0, $zero
c0005eb6: nop        
c0005eb8: lw16       $v0, ($a1)
c0005eba: addiusp    -0x38
c0005ebc: swm32      $s0, $s1, $s2, $s3, $s4, $s5, $s6, $ra, 0x18($sp)
c0005ec0: lui        $s0, 0xc1ff
c0005ec4: ori        $s0, $s0, 0xfffc
c0005ec8: and16      $s0, $v0
c0005eca: movz       $s0, $zero, $v0
c0005ece: move       $s2, $a1
c0005ed0: move       $s5, $a0
c0005ed2: movep      $a1, $a2, $s2, $s0
c0005ed4: jal        0x55c8
c0005ed8: lw         $s1, 0x24($s2)
c0005edc: lw16       $v1, 8($s0)
c0005ede: lw16       $a0, ($s0)
c0005ee0: beq        $v1, $a0, 0x28
c0005ee4: nop        
c0005ee6: lw         $a0, 0x74($s2)
c0005eea: beqz16     $a0, 0x52
c0005eec: addiu      $a0, $s2, 0x70
c0005ef0: beqzc      $v0, 0x3c
c0005ef4: lw16       $v0, 4($s0)
c0005ef6: beq        $v1, $v0, 0xc
c0005efa: nop        
c0005efc: lw         $v0, 0x7c($s2)
c0005f00: beqz16     $v0, 0x5a
c0005f02: addiu      $a0, $s5, 0x10
c0005f06: lwm32      $s0, $s1, $s2, $s3, $s4, $s5, $s6, $ra, 0x18($sp)
c0005f0a: jraddiusp  0x38
c0005f0c: lw         $a0, 0x74($s2)
c0005f10: beqzc      $a0, -0x24
c0005f14: lw         $a1, 0x70($s2)
c0005f18: sw16       $a1, ($a0)
c0005f1a: lw         $a1, 0x70($s2)
c0005f1e: sw16       $a0, 4($a1)
c0005f20: li16       $a0, 1
c0005f22: sw         $zero, 0x70($s2)
c0005f26: sw         $zero, 0x74($s2)
c0005f2a: bnez16     $v0, -0x38
c0005f2c: sb         $a0, 0xc($s5)
c0005f30: lw         $v0, 0x24($s2)
c0005f34: bne        $s1, $v0, -0x44
c0005f38: nop        
c0005f3a: b16        -0x36
c0005f3c: nop        
c0005f3e: lw         $a2, 4($s5)
c0005f42: sw         $a0, 4($s5)
c0005f46: addiu      $a1, $s5, 4
c0005f4a: sw         $a2, 0x70($s2)
c0005f4e: sw16       $a0, 4($a2)
c0005f50: li16       $a0, 1
c0005f52: sw         $a1, 0x74($s2)
c0005f56: b16        -0x68
c0005f58: sb         $a0, 0xc($s5)
c0005f5c: jals       0x7720
c0005f60: move       $a1, $s2
c0005f62: lw         $v1, ($s5)
c0005f66: li16       $v0, 1
c0005f68: addiu      $s1, $gp, -0x13e8
c0005f6c: addiu      $s6, $gp, -0x14f4
c0005f70: sllv       $v1, $v0, $v1
c0005f74: lw         $v0, -0xe44($gp)
c0005f78: move       $s0, $zero
c0005f7a: lui        $s4, 0xc
c0005f7e: addiu      $s3, $zero, 9
c0005f82: or16       $v0, $v1
c0005f84: sw         $v0, -0xe44($gp)
c0005f88: lw         $v0, -0xdc4($gp)
c0005f8c: movep      $a1, $a2, $s2, $s0
c0005f8e: addiur1sp  $a3, 0x10
c0005f90: and        $v0, $v0, $s4
c0005f94: bnez16     $v0, 0x16
c0005f96: sb         $zero, 0x10($sp)
c0005f9a: lw16       $v0, ($s1)
c0005f9c: beqz16     $v0, 0xe
c0005f9e: move       $a0, $v0
c0005fa0: jals       0x8c90
c0005fa4: nop        
c0005fa6: bgtz       $v0, 0x3e
c0005faa: nop        
c0005fac: addiur2    $s0, $s0, 1
c0005fae: addiu      $s1, $s1, 0x50
c0005fb2: bne        $s0, $s3, -0x2e
c0005fb6: addiu      $s6, $s6, 0x20
c0005fba: lw         $v0, -0xe44($gp)
c0005fbe: bnez16     $v0, 0x10
c0005fc0: lw         $v0, -0x1540($gp)
c0005fc4: lw         $v0, -0xe40($gp)
c0005fc8: beqz       $v0, -0xc6
c0005fcc: lw         $v0, -0x1540($gp)
c0005fd0: andi16     $v0, $v0, 4
c0005fd2: bnez16     $v0, 0x44
c0005fd4: lui        $a0, 0x7001
c0005fd8: li16       $v1, 0x20
c0005fda: lui        $v0, 0xcf80
c0005fde: sw         $v1, 0xb00($v0)
c0005fe2: lwm32      $s0, $s1, $s2, $s3, $s4, $s5, $s6, $ra, 0x18($sp)
c0005fe6: jraddiusp  0x38
c0005fe8: lw         $v0, ($s5)
c0005fec: movep      $a1, $a2, $s0, $s2
c0005fee: bne        $s0, $v0, 0xe
c0005ff2: nop        
c0005ff4: jal        0x93d0
c0005ff8: lbu        $a2, 0x10($sp)
c0005ffc: b16        -0x50
c0005ffe: addiur2    $s0, $s0, 1
c0006000: lw         $v0, ($s6)
c0006004: andi16     $v0, $v0, 0x20
c0006006: beqz16     $v0, -0x5a
c0006008: addiur2    $s0, $s0, 1
c000600a: addiur2    $s0, $s0, -1
c000600c: movep      $a1, $a2, $s0, $s2
c000600e: jals       0x93d0
c0006012: move       $a2, $zero
c0006014: b16        -0x68
c0006016: addiur2    $s0, $s0, 1
c0006018: addiu      $a0, $a0, 0x7006
c000601c: jals       0x1e90
c0006020: move       $a1, $zero
c0006022: b16        -0x4a
c0006024: li16       $v1, 0x20
c0006026: nop        
c0006028: lw16       $v0, ($a3)
c000602a: lui        $v1, 0x2abc
c000602e: addiusp    -0x18
c0006030: ori        $v1, $v1, 0x80c9
c0006034: swm16      $s0, $ra, 0x10($sp)
c0006036: beq        $v0, $v1, 0x36
c000603a: move       $s0, $a0
c000603c: lui        $v1, 0xd543
c0006040: addiu      $v1, $v1, 0x7f35
c0006044: addu16     $v0, $v0, $v1
c0006046: addiu      $v1, $zero, -9
c000604a: and16      $v0, $v1
c000604c: beqz16     $v0, 0x74
c000604e: lui        $v0, 0xc1ff
c0006052: lw16       $v0, 4($a3)
c0006054: lw16       $v1, 4($a2)
c0006056: lw16       $a3, 0xc($a2)
c0006058: move       $a0, $s0
c000605a: addu16     $v0, $v1, $v0
c000605c: addiur2    $v0, $v0, 0x10
c000605e: and16      $v0, $a3
c0006060: sw16       $v0, 4($a2)
c0006062: jals       0x5b5c
c0006066: move       $a3, $zero
c0006068: beqzc      $v0, 0x38
c000606c: lwm16      $s0, $ra, 0x10($sp)
c000606e: jraddiusp  0x18
c0006070: lw16       $v1, 0x14($a3)
c0006072: lui        $v0, 0xc1ff
c0006076: ori        $v0, $v0, 0xfffc
c000607a: move       $a0, $s0
c000607c: and16      $v0, $v1
c000607e: movz       $v0, $zero, $v1
c0006082: lw         $v1, 0x6c($v0)
c0006086: addiur2    $v1, $v1, 1
c0006088: sw         $v1, 0x6c($v0)
c000608c: lw16       $v0, 4($a3)
c000608e: lw16       $v1, 4($a2)
c0006090: lw16       $a3, 0xc($a2)
c0006092: addu16     $v0, $v1, $v0
c0006094: addiur2    $v0, $v0, 0x10
c0006096: and16      $v0, $a3
c0006098: sw16       $v0, 4($a2)
c000609a: jals       0x5b5c
c000609e: move       $a3, $zero
c00060a0: bnezc      $v0, -0x38
c00060a4: lw         $v0, 0x7c($s0)
c00060a8: beqzc      $v0, -0x40
c00060ac: lw         $v1, 0x78($s0)
c00060b0: sw16       $v1, ($v0)
c00060b2: lw         $v1, 0x78($s0)
c00060b6: sw16       $v0, 4($v1)
c00060b8: sw         $zero, 0x78($s0)
c00060bc: b16        -0x52
c00060be: sw         $zero, 0x7c($s0)
c00060c2: lw16       $v1, 0x14($a3)
c00060c4: ori        $v0, $v0, 0xfffc
c00060c8: and16      $v0, $v1
c00060ca: movz       $v0, $zero, $v1
c00060ce: lw         $v1, 0x68($v0)
c00060d2: beqzc      $v1, 0xa
c00060d6: lw         $v1, 0x6c($v0)
c00060da: addiur2    $v1, $v1, 1
c00060dc: sw         $v1, 0x6c($v0)
c00060e0: lw16       $v1, 0x18($a3)
c00060e2: lui        $v0, 0xc1ff
c00060e6: ori        $v0, $v0, 0xfffc
c00060ea: beqz16     $v1, 6
c00060ec: and16      $v0, $v1
c00060ee: bnezc      $v0, 0x1c
c00060f2: lw16       $v1, 0x1c($a3)
c00060f4: lui        $v0, 0xc1ff
c00060f8: ori        $v0, $v0, 0xfffc
c00060fc: beqz       $v1, -0xae
c0006100: and16      $v0, $v1
c0006102: beqzc      $v0, -0xb4
c0006106: lw16       $v1, 0x14($v0)
c0006108: addiur2    $v1, $v1, 1
c000610a: b16        -0xba
c000610c: sw16       $v1, 0x14($v0)
c000610e: lw16       $v1, 0x14($v0)
c0006110: addiur2    $v1, $v1, 1
c0006112: b16        -0x22
c0006114: sw16       $v1, 0x14($v0)
c0006116: nop        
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
c0006202: ori        $v0, $v0, 0xfffc
c0006206: beqz       $a0, 0x194
c000620a: and        $s2, $a0, $v0
c000620e: move       $a1, $s2
c0006210: lw         $v0, -0x1540($gp)
c0006214: andi16     $v0, $v0, 2
c0006216: bne        $v0, $zero, 0x178
c000621a: lui        $a0, 0x7001
c000621e: jals       0x84a0
c0006222: addiur1sp  $a0, 0x30
c0006224: swp        $v0, ($s2)
c0006228: b16        -0xc4
c000622a: lw         $v0, 0x68($sp)
c000622c: lw         $v0, -0x1540($gp)
c0006230: andi16     $v0, $v0, 2
c0006232: bne        $v0, $zero, 0x148
c0006236: lw         $a2, 0x68($sp)
c0006238: lw         $v1, -0x1538($gp)
c000623c: andi       $v1, $v1, 0x400
c0006240: bne        $v1, $zero, 0x116
c0006244: lw         $v0, -0x153c($gp)
c0006248: ext        $v0, $v0, 0x12, 1
c000624c: bne        $v0, $zero, 0xb2
c0006250: lw         $v0, -0xf94($gp)
c0006254: lw         $v1, -0xdc4($gp)
c0006258: lui        $v0, 0x10
c000625c: or16       $v0, $v1
c000625e: b16        -0xfc
c0006260: sw         $v0, -0xdc4($gp)
c0006264: lw         $a0, -0x1540($gp)
c0006268: andi16     $a0, $a0, 2
c000626a: bnez16     $a0, 0x60
c000626c: lw         $v0, 0x60($sp)
c000626e: lui        $v0, 0x8000
c0006272: addiu      $v1, $v0, 0x800
c0006276: cache      1, ($v0)
c000627a: addiur2    $v0, $v0, 0x10
c000627c: bne        $v0, $v1, -0xa
c0006280: nop        
c0006282: bne        $a0, $zero, 0x130
c0006286: lw         $v0, 0x60($sp)
c0006288: lui        $v0, 0xffff
c000628c: and        $t0, $t0, $v0
c0006290: lui        $v0, 0x2abc
c0006294: beq        $t0, $v0, -0x134
c0006298: lui        $a0, 0xc003
c000629c: lui        $a2, 0xc003
c00062a0: addiu      $a0, $a0, 0x3d24
c00062a4: addiu      $a1, $zero, 0x82a
c00062a8: addiu      $a2, $a2, 0x3d40
c00062ac: jals       0x7eb0
c00062b0: move       $a3, $s1
c00062b2: b16        -0x14e
c00062b4: lw         $v0, 0x68($sp)
c00062b6: lw16       $a1, ($a1)
c00062b8: lui        $a0, 0x7003
c00062bc: movep      $a1, $a2, $s4, $s0
c00062be: jal        0x22b0
c00062c2: addiu      $a0, $a0, 0x7009
c00062c6: b16        -0x192
c00062c8: lw         $t0, ($s0)
c00062cc: lw         $a2, 0x68($sp)
c00062ce: move       $a3, $s4
c00062d0: lw16       $a1, 8($v0)
c00062d2: lw16       $a0, ($v0)
c00062d4: lw16       $v1, 0xc($v0)
c00062d6: lw16       $v0, 4($s0)
c00062d8: sw         $a2, 0x10($sp)
c00062da: lw         $a2, 0x60($sp)
c00062dc: sw         $t0, 0x24($sp)
c00062de: sw         $a1, 0x14($sp)
c00062e0: sw         $a0, 0x18($sp)
c00062e2: sw         $v1, 0x1c($sp)
c00062e4: sw         $s0, 0x20($sp)
c00062e6: sw         $v0, 0x28($sp)
c00062e8: lui        $a0, 0x700a
c00062ec: addiu      $a0, $a0, 0x10ac
c00062f0: jals       0x2880
c00062f4: move       $a1, $s1
c00062f6: lw         $a0, -0x1540($gp)
c00062fa: lw         $t0, ($s0)
c00062fe: b16        -0x92
c0006300: andi16     $a0, $a0, 2
c0006302: beqz16     $v0, 0xa
c0006304: lw         $v1, -0xf90($gp)
c0006308: b16        -0xb6
c000630a: sb         $zero, -0xee8($gp)
c000630e: lui        $v0, 0xffff
c0006312: bne        $v1, $v0, -0xe
c0006316: lui        $v0, 0xcf80
c000631a: lw         $a2, 0x160($v0)
c000631e: lw         $a3, 0x164($v0)
c0006322: xor        $v1, $a2, $a3
c0006326: bgez       $v1, 0xa
c000632a: nop        
c000632c: lw         $a2, 0x160($v0)
c0006330: lw         $a3, 0x164($v0)
c0006334: lw         $v0, -0xef8($gp)
c0006338: andi16     $a1, $a3, 0xffff
c000633a: li16       $a0, 0x14
c000633c: addiu      $v1, $v0, -2
c0006340: sltu       $v0, $v1, $v0
c0006344: addu16     $a2, $v1, $a2
c0006346: addiur2    $v0, $v0, -1
c0006348: sltu       $v1, $a2, $v1
c000634c: addu16     $a3, $v0, $a1
c000634e: jals       0xac24
c0006352: addu16     $a3, $v1, $a3
c0006354: b16        -0x102
c0006356: sb         $zero, -0xee8($gp)
c000635a: lw16       $a0, 8($s0)
c000635c: lw16       $v0, 0x20($s1)
c000635e: lw16       $v1, 0xc($s0)
c0006360: lw         $a3, 0x90($s1)
c0006364: sw         $a0, 0x10($sp)
c0006366: sw         $v0, 0x24($sp)
c0006368: sw         $v1, 0x14($sp)
c000636a: sw         $s1, 0x18($sp)
c000636c: sw         $zero, 0x1c($sp)
c000636e: sw         $zero, 0x20($sp)
c0006370: movep      $a1, $a2, $zero, $zero
c0006372: jals       0x3b18
c0006376: li16       $a0, 0x2a
c0006378: b16        -0x132
c000637a: lw         $v0, -0x153c($gp)
c000637e: lui        $a0, 0x7002
c0006382: addiu      $a0, $a0, 0x1053
c0006386: jals       0x2088
c000638a: move       $a1, $s1
c000638c: b16        -0x152
c000638e: lw         $v1, -0x1538($gp)
c0006392: jal        0x1e90
c0006396: addiu      $a0, $a0, 0x1050
c000639a: b16        -0x17e
c000639c: nop        
c000639e: move       $s2, $zero
c00063a0: b16        -0x192
c00063a2: move       $a1, $zero
c00063a4: lui        $a0, 0x7002
c00063a8: addiu      $a0, $a0, 0x10da
c00063ac: jals       0x2088
c00063b0: move       $a1, $s1
c00063b2: b16        -0x24e
c00063b4: lw         $v0, 0x68($sp)
c00063b6: lw         $a2, 0x68($sp)
c00063b8: move       $a3, $s4
c00063ba: lw16       $a1, 8($v0)
c00063bc: lw16       $a0, ($v0)
c00063be: lw16       $v1, 0xc($v0)
c00063c0: lw16       $v0, 4($s0)
c00063c2: sw         $a2, 0x10($sp)
c00063c4: lw         $a2, 0x60($sp)
c00063c6: sw         $t0, 0x24($sp)
c00063c8: sw         $a1, 0x14($sp)
c00063ca: sw         $a0, 0x18($sp)
c00063cc: sw         $v1, 0x1c($sp)
c00063ce: sw         $s0, 0x20($sp)
c00063d0: sw         $v0, 0x28($sp)
c00063d2: lui        $a0, 0x700a
c00063d6: addiu      $a0, $a0, 0x10ac
c00063da: jals       0x2880
c00063de: move       $a1, $s1
c00063e0: b16        -0x15a
c00063e2: lw         $t0, ($s0)
c00063e6: nop        
c00063e8: lw16       $v0, ($a0)
c00063ea: lui        $v1, 0xc1ff
c00063ee: addiusp    -0x50
c00063f0: ori        $v1, $v1, 0xfffc
c00063f4: and        $a1, $v0, $v1
c00063f8: swm32      $s0, $s1, $s2, $s3, $s4, $s5, $s6, $fp, $ra, 0x28($sp)
c00063fc: lw         $s2, 4($a0)
c0006400: movz       $a1, $zero, $v0
c0006404: lw         $t0, ($a1)
c0006408: lw16       $a3, 4($a1)
c000640a: lw16       $a2, 8($a1)
c000640c: lw16       $v0, 0xc($a1)
c000640e: and        $v1, $s2, $v1
c0006412: movz       $v1, $zero, $s2
c0006416: addiur1sp  $a1, 0x10
c0006418: move       $s5, $a0
c000641a: sw         $t0, 0x10($sp)
c000641c: move       $s2, $v1
c000641e: sw         $a3, 0x14($sp)
c0006420: sw         $a2, 0x18($sp)
c0006422: jal        0x55c8
c0006426: sw         $v0, 0x1c($sp)
c000642a: lw         $t0, 0x18($sp)
c000642c: lw         $v0, 0x10($sp)
c000642e: beq        $t0, $v0, 0x1c
c0006432: sw         $zero, 0x80($s5)
c0006436: addu       $s4, $s2, $t0
c000643a: lw         $v1, ($s4)
c000643e: lui        $v0, 0x2abc
c0006442: addiu      $v0, $v0, 0xd7
c0006446: beq        $v1, $v0, 0xc
c000644a: lw         $v0, -0x1540($gp)
c000644e: move       $v0, $zero
c0006450: lwm32      $s0, $s1, $s2, $s3, $s4, $s5, $s6, $fp, $ra, 0x28($sp)
c0006454: jraddiusp  0x50
c0006456: andi16     $v1, $v0, 2
c0006458: bne        $v1, $zero, 0x182
c000645c: lui        $a0, 0x7001
c0006460: lw         $t1, 4($s4)
c0006464: srl        $s3, $t1, 3
c0006468: sltiu      $v1, $s3, 0x41
c000646c: beqzc      $v1, -0x22
c0006470: addiu      $v1, $s4, 0x10
c0006474: addiu      $s6, $v1, 8
c0006478: beqz       $s3, 0x96
c000647c: move       $s7, $zero
c000647e: lui        $v1, 0x7003
c0006482: lui        $fp, 0xc1ff
c0006486: addiu      $v1, $v1, 0x104f
c000648a: ori        $fp, $fp, 0xfffc
c000648e: b16        0x10
c0006490: sw         $v1, 0x24($sp)
c0006492: addius5    $s7, 1
c0006494: addiu      $s6, $s6, 8
c0006498: beq        $s7, $s3, 0x76
c000649c: lw         $v0, -0x1540($gp)
c00064a0: lw         $a2, -8($s6)
c00064a4: beqz16     $a2, 0x66
c00064a6: and        $s0, $a2, $fp
c00064aa: move       $a1, $s0
c00064ac: lw         $a2, -0x10c0($gp)
c00064b0: beqz16     $a2, 0x54
c00064b2: and        $s1, $a2, $fp
c00064b6: move       $v1, $s1
c00064b8: andi16     $v0, $v0, 2
c00064ba: bnez16     $v0, 0x32
c00064bc: lui        $v0, 0x7003
c00064c0: lw16       $a2, ($s0)
c00064c2: lw         $v0, -4($s6)
c00064c6: subu16     $v0, $a2, $v0
c00064c8: bgez       $v0, -0x3a
c00064cc: nop        
c00064ce: bne        $s0, $s1, -0x84
c00064d2: lw         $v0, -0x1540($gp)
c00064d6: andi16     $v0, $v0, 2
c00064d8: bne        $v0, $zero, 0xf6
c00064dc: lw         $a3, -0x10bc($gp)
c00064e0: lw         $v0, -0x10bc($gp)
c00064e4: beq        $v0, $a2, -0x54
c00064e8: addius5    $s7, 1
c00064ea: b16        -0x9c
c00064ec: move       $v0, $zero
c00064ee: lw16       $a2, ($s0)
c00064f0: lw         $a3, -4($s6)
c00064f4: ori        $v0, $v0, 0x104e
c00064f8: move       $a0, $v0
c00064fa: jal        0x22b0
c00064fe: sw         $v1, 0x20($sp)
c0006502: b16        -0x44
c0006504: lw         $v1, 0x20($sp)
c0006506: move       $s1, $zero
c0006508: b16        -0x52
c000650a: move       $v1, $zero
c000650c: move       $s0, $zero
c000650e: b16        -0x64
c0006510: move       $a1, $zero
c0006512: lw         $v1, 0x18($sp)
c0006514: lw         $a0, 4($s4)
c0006518: addu16     $a0, $v1, $a0
c000651a: addiur2    $v1, $a0, 0x10
c000651c: lw         $a0, 0x1c($sp)
c000651e: and16      $a0, $v1
c0006520: addu       $s2, $s2, $a0
c0006524: lw         $a1, 0x18($s2)
c0006528: lui        $v1, 0xc1ff
c000652c: ori        $v1, $v1, 0xfffc
c0006530: sw         $a0, 0x18($sp)
c0006532: beqz16     $a1, 0x2e
c0006534: and16      $v1, $a1
c0006536: beqzc      $v1, 0x28
c000653a: lbu16      $a1, 4($v1)
c000653c: beqz16     $a1, 0x24
c000653e: li16       $a1, 2
c0006540: lw16       $a2, 8($v1)
c0006542: bne        $a2, $a1, 0x1c
c0006546: move       $a1, $zero
c0006548: andi       $v0, $v0, 0x100
c000654c: beqz       $v0, -0x102
c0006550: lui        $a0, 0x7002
c0006554: lw16       $a2, ($v1)
c0006556: jal        0x2088
c000655a: addiu      $a0, $a0, 0x6035
c000655e: b16        -0x110
c0006560: move       $v0, $zero
c0006562: lw         $a1, 0x1c($s2)
c0006566: lui        $v1, 0xc1ff
c000656a: ori        $v1, $v1, 0xfffc
c000656e: beqz16     $a1, 0x14
c0006570: and16      $v1, $a1
c0006572: beqzc      $v1, 0xe
c0006576: lbu16      $a1, 4($v1)
c0006578: beqz16     $a1, 0xa
c000657a: li16       $a1, 2
c000657c: lw16       $a2, 8($v1)
c000657e: beq        $a2, $a1, -0x3a
c0006582: li16       $a1, 1
c0006584: lw         $a2, 0x18($s2)
c0006588: lw         $a1, 0x1c($s2)
c000658c: lui        $v1, 0xc1ff
c0006590: ori        $v1, $v1, 0xfffc
c0006594: and        $a3, $a2, $v1
c0006598: and16      $v1, $a1
c000659a: movz       $v1, $zero, $a1
c000659e: movz       $a3, $zero, $a2
c00065a2: sw         $v1, -0x10b0($gp)
c00065a6: andi       $v0, $v0, 0x100
c00065aa: li16       $v1, 3
c00065ac: sw         $s5, -0x10b8($gp)
c00065b0: sw         $a0, -0x10ac($gp)
c00065b4: sw         $a3, -0x10b4($gp)
c00065b8: bnez16     $v0, 0x5c
c00065ba: sw         $v1, -0x10c4($gp)
c00065be: lw         $v1, -0xe44($gp)
c00065c2: li16       $v0, 1
c00065c4: lwm32      $s0, $s1, $s2, $s3, $s4, $s5, $s6, $fp, $ra, 0x28($sp)
c00065c8: ori        $v1, $v1, 8
c00065cc: sw         $v1, -0xe44($gp)
c00065d0: jraddiusp  0x50
c00065d2: lw         $a0, 0x24($sp)
c00065d4: jals       0x22b0
c00065d8: move       $a1, $v1
c00065da: b16        -0xfc
c00065dc: lw16       $a2, ($s0)
c00065de: addiu      $a0, $a0, 0x1014
c00065e2: jals       0x1e90
c00065e6: move       $a1, $s5
c00065e8: lw         $t1, 4($s4)
c00065ec: srl        $s3, $t1, 3
c00065f0: sltiu      $v0, $s3, 0x41
c00065f4: bne        $v0, $zero, -0x188
c00065f8: lw         $v0, -0x1540($gp)
c00065fc: andi16     $v0, $v0, 2
c00065fe: beqz       $v0, -0x1b4
c0006602: lui        $a0, 0x7002
c0006606: addiu      $a0, $a0, 0x1093
c000660a: move       $a1, $s3
c000660c: jals       0x2088
c0006610: li16       $a2, 0x40
c0006612: b16        -0x1c4
c0006614: move       $v0, $zero
c0006616: lui        $a0, 0x7000
c000661a: jal        0x1c98
c000661e: addiu      $a0, $a0, 0x6023
c0006622: b16        -0x62
c0006624: lw         $v1, -0xe44($gp)
c0006628: lw16       $v1, ($a1)
c000662a: lui        $v0, 0xc1ff
c000662e: addiusp    -0x30
c0006630: ori        $v0, $v0, 0xfffc
c0006634: move       $a3, $a0
c0006636: swm32      $s0, $s1, $s2, $s3, $s4, $s5, $ra, 0x14($sp)
c000663a: beqz       $v1, 0x11a
c000663e: and        $s1, $v1, $v0
c0006642: sll        $a2, $a0, 0x19
c0006646: addu16     $s1, $a2, $s1
c0006648: beqz       $s1, 0x110
c000664c: lw         $s3, 4($a1)
c0006650: lw         $s2, ($s1)
c0006654: lw         $s4, 4($s1)
c0006658: and        $v1, $s2, $v0
c000665c: addu16     $v1, $a2, $v1
c000665e: movz       $v1, $zero, $s2
c0006662: move       $s2, $v1
c0006664: beqz       $s4, 0x178
c0006668: and        $v0, $s4, $v0
c000666c: addu       $s4, $a2, $v0
c0006670: move       $s0, $s4
c0006672: lw16       $v0, 8($a1)
c0006674: lw16       $a3, 0xc($a1)
c0006676: lw         $s5, ($s2)
c000667a: beqz16     $a3, 0x2e
c000667c: sw         $v0, 0xc($s2)
c0006680: lui        $v0, 0xc1ff
c0006684: addiu      $t0, $a1, 0x10
c0006688: move       $t1, $zero
c000668a: ori        $v0, $v0, 0xfffc
c000668e: lw         $a0, ($t0)
c0006692: addius5    $t1, 1
c0006694: addius5    $t0, 4
c0006696: and        $v1, $a0, $v0
c000669a: addu16     $v1, $v1, $a2
c000669c: movz       $v1, $zero, $a0
c00066a0: lw16       $a0, ($v1)
c00066a2: addiur2    $a0, $a0, 1
c00066a4: bne        $t1, $a3, -0x1a
c00066a8: sw16       $a0, ($v1)
c00066aa: lw         $v0, -0x1540($gp)
c00066ae: andi16     $v0, $v0, 2
c00066b0: bne        $v0, $zero, 0x130
c00066b4: li16       $v1, 8
c00066b6: sltu       $v0, $s3, $s5
c00066ba: bne        $v0, $zero, 0xbc
c00066be: subu       $v1, $s3, $s5
c00066c2: sltiu      $v0, $v1, 0x801
c00066c6: beqz16     $v0, 0x7a
c00066c8: lui        $v0, 0x8000
c00066cc: addu       $s0, $s0, $s5
c00066d0: addiu      $v1, $v1, 0xf
c00066d4: addiu      $v0, $zero, -0x10
c00066d8: addu16     $v1, $v1, $s0
c00066da: and16      $v1, $v0
c00066dc: and16      $v0, $s0
c00066de: beq        $v1, $v0, 0xe
c00066e2: nop        
c00066e4: cache      0x15, ($v0)
c00066e8: addiur2    $v0, $v0, 0x10
c00066ea: bne        $v1, $v0, -0xa
c00066ee: nop        
c00066f0: lw         $v0, 0x74($s1)
c00066f4: bnez16     $v0, 0x46
c00066f6: sw         $s3, ($s2)
c00066fa: .word 0c02fc00
c00066fe: addiu      $s2, $zero, -2
c0006702: and        $v0, $s0, $s2
c0006706: .word 4c00fc02
c000670a: ehb        
c000670e: lw16       $v0, 0x3c($s1)
c0006710: li16       $v1, 8
c0006712: addiu      $a0, $gp, -0x150c
c0006716: move       $a1, $s1
c0006718: sltiu      $a2, $v0, 9
c000671c: movn       $v1, $v0, $a2
c0006720: sll16      $v1, $v1, 5
c0006722: jals       0x5eb8
c0006726: addu16     $a0, $v1, $a0
c0006728: .word 6c00fc00
c000672c: andi16     $s0, $s0, 1
c000672e: and        $v0, $v1, $s2
c0006732: or16       $v0, $s0
c0006734: .word 4c00fc02
c0006738: ehb        
c000673c: lwm32      $s0, $s1, $s2, $s3, $s4, $s5, $ra, 0x14($sp)
c0006740: jraddiusp  0x30
c0006742: addiu      $v1, $v0, 0x800
c0006746: cache      1, ($v0)
c000674a: addiur2    $v0, $v0, 0x10
c000674c: bne        $v0, $v1, -0xa
c0006750: nop        
c0006752: b16        -0x60
c0006754: lw         $v0, 0x74($s1)
c0006758: lw         $s3, 4($a1)
c000675c: lw         $v0, -0x1540($gp)
c0006760: andi16     $v0, $v0, 2
c0006762: beqz16     $v0, -0x28
c0006764: move       $a2, $s3
c0006766: lui        $a0, 0x7002
c000676a: addiu      $a0, $a0, 0x10ad
c000676e: lwm32      $s0, $s1, $s2, $s3, $s4, $s5, $ra, 0x14($sp)
c0006772: move       $a1, $a3
c0006774: j          0x2088
c0006778: addiusp    0x30
c000677a: lw         $v0, 0xc($s2)
c000677e: sltiu      $v1, $s3, 0x800
c0006782: addiur2    $v0, $v0, 1
c0006784: beqz16     $v1, 0x7e
c0006786: subu       $v0, $v0, $s5
c000678a: sltiu      $v1, $v0, 0x800
c000678e: beqz16     $v1, 0x74
c0006790: addu       $s0, $s0, $s5
c0006794: addiu      $v1, $v0, 0xf
c0006798: addu16     $v1, $v1, $s0
c000679a: addiu      $v0, $zero, -0x10
c000679e: and16      $v1, $v0
c00067a0: and16      $v0, $s0
c00067a2: beq        $v1, $v0, 0xe
c00067a6: nop        
c00067a8: cache      0x15, ($v0)
c00067ac: addiur2    $v0, $v0, 0x10
c00067ae: bne        $v1, $v0, -0xa
c00067b2: nop        
c00067b4: addiu      $v0, $s3, 0xf
c00067b8: addiu      $v1, $zero, -0x10
c00067bc: addu       $v0, $v0, $s4
c00067c0: and16      $v0, $v1
c00067c2: and        $s4, $s4, $v1
c00067c6: beq        $v0, $s4, -0xda
c00067ca: nop        
c00067cc: cache      0x15, ($s4)
c00067d0: addiu      $s4, $s4, 0x10
c00067d4: bne        $v0, $s4, -0xc
c00067d8: nop        
c00067da: b16        -0xe8
c00067dc: lw         $v0, 0x74($s1)
c00067e0: b16        -0x170
c00067e2: move       $s0, $zero
c00067e4: lw16       $v0, 0x3c($s1)
c00067e6: lui        $a0, 0x7003
c00067ea: addiu      $a0, $a0, 0x100e
c00067ee: sltiu      $a2, $v0, 9
c00067f2: movn       $v1, $v0, $a2
c00067f6: movep      $a1, $a2, $v1, $s1
c00067f8: jals       0x22b0
c00067fc: move       $a1, $s3
c00067fe: b16        -0x146
c0006800: sltu       $v0, $s3, $s5
c0006804: lui        $v1, 0x8000
c0006808: lui        $v0, 0x8000
c000680c: addiu      $v1, $v1, 0x800
c0006810: cache      1, ($v0)
c0006814: addiur2    $v0, $v0, 0x10
c0006816: bne        $v0, $v1, -0xa
c000681a: nop        
c000681c: b16        -0x12a
c000681e: lw         $v0, 0x74($s1)
c0006822: nop        
c0006824: addiusp    -0x258
c0006826: swm32      $s0, $s1, $s2, $s3, $s4, $s5, $s6, $fp, $ra, 0x230($sp)
c000682a: lw         $s2, ($a0)
c000682e: lui        $v0, 0xc1ff
c0006832: ori        $v0, $v0, 0xfffc
c0006836: move       $s4, $a0
c0006838: move       $s3, $a1
c000683a: beqz       $s2, 0x166
c000683e: and        $v0, $s2, $v0
c0006842: sll        $s2, $a1, 0x19
c0006846: addu       $s2, $s2, $v0
c000684a: move       $s5, $s2
c000684c: lw         $v0, 4($s5)
c0006850: lui        $s0, 0xc1ff
c0006854: ori        $s0, $s0, 0xfffc
c0006858: beqz       $v0, 0x15c
c000685c: and16      $s0, $v0
c000685e: lw         $v1, ($s5)
c0006862: sll        $v0, $s3, 0x19
c0006866: addu16     $s0, $v0, $s0
c0006868: lui        $v0, 0xc1ff
c000686c: ori        $v0, $v0, 0xfffc
c0006870: beqz       $v1, 0x158
c0006874: and16      $v0, $v1
c0006876: sll        $v1, $s3, 0x19
c000687a: addu16     $v0, $v1, $v0
c000687c: lw         $a2, 4($s4)
c0006880: lui        $v1, 0x2abc
c0006884: addiu      $a1, $v1, 0xd4
c0006888: addu16     $s0, $s0, $a2
c000688a: lw16       $a0, ($s0)
c000688c: beq        $a0, $a1, 0x22
c0006890: addiu      $v1, $v1, 0xd7
c0006894: beq        $a0, $v1, 0x1a
c0006898: nop        
c000689a: lw         $v0, -0x1540($gp)
c000689e: andi16     $v0, $v0, 2
c00068a0: bne        $v0, $zero, 0x12c
c00068a4: lui        $a0, 0x7005
c00068a8: lwm32      $s0, $s1, $s2, $s3, $s4, $s5, $s6, $fp, $ra, 0x230($sp)
c00068ac: li16       $v0, 1
c00068ae: jr16       $ra
c00068b0: addiusp    0x258
c00068b2: lw16       $v0, 8($v0)
c00068b4: bne        $a2, $v0, -0x1a
c00068b8: lw         $v0, -0x1540($gp)
c00068bc: lw16       $v0, 4($s0)
c00068be: addiu      $s6, $zero, 0x40
c00068c2: srl16      $v0, $v0, 3
c00068c4: sltiu      $v1, $v0, 0x41
c00068c8: movn       $s6, $v0, $v1
c00068cc: beqz       $s6, 0x110
c00068d0: lui        $s7, 0xc1ff
c00068d4: lui        $t1, 0x7004
c00068d8: sll        $fp, $s3, 0x19
c00068dc: sll        $s6, $s6, 3
c00068e0: move       $s1, $zero
c00068e2: move       $t0, $zero
c00068e4: ori        $s7, $s7, 0xfffc
c00068e8: addiu      $t1, $t1, 0x1097
c00068ec: addu16     $v0, $s0, $s1
c00068ee: lw16       $v0, 0x10($v0)
c00068f0: addiur2    $s1, $s1, 8
c00068f2: and        $v1, $v0, $s7
c00068f6: addu       $v1, $v1, $fp
c00068fa: beqz16     $v0, 0x12
c00068fc: andi16     $a1, $v0, 1
c00068fe: beqz16     $a1, 0xe
c0006900: addiu      $v0, $zero, 0xac1
c0006904: lw16       $a1, ($v1)
c0006906: beq        $a1, $v0, 0x72
c000690a: lw         $v0, -0x1540($gp)
c000690e: bne        $s1, $s6, -0x24
c0006912: addu16     $v0, $s0, $s1
c0006914: beqz       $t0, 0xc8
c0006918: lui        $a0, 0xcf80
c000691c: lw         $v0, 0x160($a0)
c0006920: lw         $v1, 0x164($a0)
c0006924: xor        $a1, $v0, $v1
c0006928: bgez       $a1, 0xc
c000692c: andi16     $a2, $v1, 0xffff
c000692e: lw         $v0, 0x160($a0)
c0006932: lw         $v1, 0x164($a0)
c0006936: andi16     $a2, $v1, 0xffff
c0006938: sll        $a1, $s3, 2
c000693c: addiu      $v1, $gp, -0x1544
c0006940: addu16     $a1, $v1, $a1
c0006942: lw16       $s1, 0x30($a1)
c0006944: addiu      $a0, $sp, 0x218
c0006948: sw         $t0, 0x220($sp)
c000694c: sw         $v0, 0x218($sp)
c0006950: jal        0x84a0
c0006954: sw         $a2, 0x21c($sp)
c0006958: lw         $t0, 0x220($sp)
c000695c: swp        $v0, 0x228($s1)
c0006960: lw         $v0, -0x1538($gp)
c0006964: ext        $v0, $v0, 0x18, 1
c0006968: beqz       $v0, -0xc4
c000696c: move       $a0, $s5
c000696e: move       $a1, $s0
c0006970: move       $a2, $t0
c0006972: jals       0x459c
c0006976: addiur1sp  $a3, 0x18
c0006978: b16        -0xd2
c000697a: nop        
c000697c: andi16     $v0, $v0, 2
c000697e: bne        $v0, $zero, 0x80
c0006982: addiu      $v0, $zero, 0xeff
c0006986: sll        $v0, $t0, 3
c000698a: addiur1sp  $a0, 0x18
c000698c: addu16     $v0, $a0, $v0
c000698e: sw16       $v1, ($v0)
c0006990: addius5    $t0, 1
c0006992: lw16       $a0, ($v1)
c0006994: sw16       $a0, 4($v0)
c0006996: addiu      $v0, $zero, 0xeff
c000699a: bne        $s1, $s6, -0xb2
c000699e: sw16       $v0, ($v1)
c00069a0: b16        -0x8e
c00069a2: nop        
c00069a4: move       $s5, $zero
c00069a6: lw         $v0, 4($s5)
c00069aa: lui        $s0, 0xc1ff
c00069ae: ori        $s0, $s0, 0xfffc
c00069b2: bne        $v0, $zero, -0x158
c00069b6: and16      $s0, $v0
c00069b8: lw         $v1, ($s5)
c00069bc: lui        $v0, 0xc1ff
c00069c0: ori        $v0, $v0, 0xfffc
c00069c4: move       $s0, $zero
c00069c6: bne        $v1, $zero, -0x154
c00069ca: and16      $v0, $v1
c00069cc: b16        -0x152
c00069ce: move       $v0, $zero
c00069d0: addiu      $a0, $a0, 0x1098
c00069d4: move       $a1, $s2
c00069d6: jals       0x22b0
c00069da: li16       $a3, 1
c00069dc: b16        -0x136
c00069de: nop        
c00069e0: lw         $v0, -0x1540($gp)
c00069e4: andi16     $v0, $v0, 2
c00069e6: beqz       $v0, -0x142
c00069ea: lui        $a0, 0x7005
c00069ee: lw         $a2, 4($s4)
c00069f2: addiu      $a0, $a0, 0x1098
c00069f6: move       $a1, $s2
c00069f8: jals       0x22b0
c00069fc: li16       $a3, 2
c00069fe: b16        -0x158
c0006a00: nop        
c0006a02: lw         $a2, 4($s4)
c0006a06: sw         $v0, 0x10($sp)
c0006a08: move       $a0, $t1
c0006a0a: movep      $a1, $a2, $s2, $v1
c0006a0c: sw         $t0, 0x228($sp)
c0006a10: sw         $t1, 0x224($sp)
c0006a14: jal        0x24d8
c0006a18: sw         $v1, 0x220($sp)
c0006a1c: lw         $t0, 0x228($sp)
c0006a20: lw         $t1, 0x224($sp)
c0006a24: b16        -0xa0
c0006a26: lw         $v1, 0x220($sp)
c0006a2a: nop        
c0006a2c: addiusp    -0x48
c0006a2e: swm32      $s0, $s1, $s2, $s3, $s4, $s5, $s6, $fp, $ra, 0x24($sp)
c0006a32: addiu      $s3, $a0, 0x100
c0006a36: addiu      $s5, $gp, -0x1544
c0006a3a: sll        $v0, $s3, 2
c0006a3e: addu       $v0, $s5, $v0
c0006a42: lw         $s4, 0x28($v0)
c0006a46: lw         $s6, 0x2c($v0)
c0006a4a: lw         $s1, 4($s4)
c0006a4e: lw         $s7, ($s4)
c0006a52: beqzc      $s6, 0xc0
c0006a56: beq        $s1, $s7, 0xbc
c0006a5a: sll        $s2, $s1, 6
c0006a5e: addu       $s2, $s6, $s2
c0006a62: addiu      $v0, $zero, -0x10
c0006a66: addiu      $v1, $s2, 0x4f
c0006a6a: and16      $v1, $v0
c0006a6c: and        $v0, $s2, $v0
c0006a70: beq        $v1, $v0, 0xe
c0006a74: nop        
c0006a76: cache      0x15, ($v0)
c0006a7a: addiur2    $v0, $v0, 0x10
c0006a7c: bne        $v1, $v0, -0xa
c0006a80: nop        
c0006a82: lw         $v0, -0x1540($gp)
c0006a86: andi16     $v0, $v0, 4
c0006a88: bne        $v0, $zero, 0x90
c0006a8c: move       $s0, $a0
c0006a8e: lw         $a1, ($s2)
c0006a92: lui        $v0, 0xd543
c0006a96: ori        $v0, $v0, 0xff9b
c0006a9a: addu16     $v0, $a1, $v0
c0006a9c: sltiu      $v1, $v0, 0x76
c0006aa0: beqz       $v1, 0x3b6
c0006aa4: lui        $v1, 0xc003
c0006aa8: addiu      $v1, $v1, 0x3478
c0006aac: lwxs       $v0, $v0($v1)
c0006ab0: jrc        $v0
c0006ab2: bnez16     $s0, 0x42
c0006ab4: li16       $v0, 2
c0006ab6: lw         $a1, 8($s2)
c0006aba: beq        $a1, $v0, 0x4d4
c0006abe: sltiu      $v0, $a1, 3
c0006ac2: bne        $v0, $zero, 0x43c
c0006ac6: li16       $v0, 3
c0006ac8: beq        $a1, $v0, 0x508
c0006acc: li16       $v0, 4
c0006ace: bne        $a1, $v0, 0x4e4
c0006ad2: lw         $v0, -0x103c($gp)
c0006ad6: lw16       $a1, ($v0)
c0006ad8: lw         $v0, -0x1540($gp)
c0006adc: andi       $v0, $v0, 0x200
c0006ae0: beqz16     $v0, 0x14
c0006ae2: sw         $a1, -0xdb4($gp)
c0006ae6: lw         $a2, -0xef0($gp)
c0006aea: lui        $a0, 0x7002
c0006aee: jal        0x2088
c0006af2: ori        $a0, $a0, 0xa017
c0006af6: sll16      $s0, $s0, 2
c0006af8: addu       $s5, $s5, $s0
c0006afc: lw         $v1, 0x30($s5)
c0006b00: lw         $a0, 8($s4)
c0006b04: addiur2    $s1, $s1, 1
c0006b06: lw         $v0, 0x234($v1)
c0006b0a: and16      $s1, $a0
c0006b0c: sw         $s1, 4($s4)
c0006b10: addiur2    $v0, $v0, 1
c0006b12: sw         $v0, 0x234($v1)
c0006b16: lwm32      $s0, $s1, $s2, $s3, $s4, $s5, $s6, $fp, $ra, 0x24($sp)
c0006b1a: jraddiusp  0x48
c0006b1c: lw         $a2, ($s2)
c0006b20: lui        $a0, 0x7003
c0006b24: movep      $a1, $a2, $s1, $s0
c0006b26: jal        0x22b0
c0006b2a: addiu      $a0, $a0, 0x7013
c0006b2e: b16        -0x9e
c0006b30: lw         $a1, ($s2)
c0006b34: jal        0x4cd0
c0006b38: addiu      $a0, $s2, 8
c0006b3c: lw         $v1, -0x1540($gp)
c0006b40: addiu      $s2, $zero, 1
c0006b44: andi16     $v1, $v1, 4
c0006b46: bne        $v1, $zero, 0x38a
c0006b4a: lui        $a0, 0x7002
c0006b4e: sll        $s3, $s3, 2
c0006b52: addu       $s3, $s5, $s3
c0006b56: lw         $v1, 0x30($s3)
c0006b5a: sll16      $v0, $s1, 2
c0006b5c: addu16     $v1, $v1, $v0
c0006b5e: sw         $s2, ($v1)
c0006b62: sll16      $v0, $s0, 2
c0006b64: addu       $v0, $s5, $v0
c0006b68: lw16       $a1, 0x30($v0)
c0006b6a: lui        $a0, 0xbfc0
c0006b6e: li16       $v1, 1
c0006b70: lw         $v0, 0x230($a1)
c0006b74: addiur2    $v0, $v0, 1
c0006b76: sw         $v0, 0x230($a1)
c0006b7a: sw         $v1, 0x1800($a0)
c0006b7e: ehb        
c0006b82: sync       0
c0006b86: lui        $v0, 0xcf80
c0006b8a: lw         $a0, 0x1800($a0)
c0006b8e: lw16       $a0, 0x20($v0)
c0006b90: sw         $v1, 0x8a8($v0)
c0006b94: b16        -0x9e
c0006b96: sll16      $s0, $s0, 2
c0006b98: jals       0x7ad0
c0006b9c: nop        
c0006b9e: lw         $v1, -0x1540($gp)
c0006ba2: b16        -0x60
c0006ba4: addiu      $s2, $zero, 1
c0006ba8: jal        0x4ef8
c0006bac: addiu      $a0, $s2, 8
c0006bb0: addiu      $s2, $zero, 1
c0006bb4: b16        -0x72
c0006bb6: lw         $v1, -0x1540($gp)
c0006bba: lw         $a0, 8($s2)
c0006bbe: jal        0x1c24
c0006bc2: addiu      $s2, $zero, 1
c0006bc6: b16        -0x84
c0006bc8: lw         $v1, -0x1540($gp)
c0006bcc: jal        0x8578
c0006bd0: lw         $a0, 8($s2)
c0006bd4: b16        -0xde
c0006bd6: sll16      $s0, $s0, 2
c0006bd8: lw         $v0, 0xc($s2)
c0006bdc: addiu      $s7, $s2, 0x10
c0006be0: beqz16     $v0, -0x44
c0006be2: move       $s6, $zero
c0006be4: lhu        $a0, ($s7)
c0006be8: lbu        $a1, 8($s2)
c0006bec: addius5    $s6, 1
c0006bee: jals       0x4c18
c0006bf2: addius5    $s7, 2
c0006bf4: lw         $v0, 0xc($s2)
c0006bf8: sltu       $v0, $s6, $v0
c0006bfc: bnez16     $v0, -0x1a
c0006bfe: lw         $v1, -0x1540($gp)
c0006c02: b16        -0xc0
c0006c04: addiu      $s2, $zero, 1
c0006c08: jal        0x4a8c
c0006c0c: addiu      $a0, $s2, 8
c0006c10: addiu      $s2, $zero, 1
c0006c14: b16        -0xd2
c0006c16: lw         $v1, -0x1540($gp)
c0006c1a: addiu      $a1, $s2, 8
c0006c1e: jals       0x6628
c0006c22: move       $a0, $s0
c0006c24: move       $a0, $s0
c0006c26: jal        0x6628
c0006c2a: addiu      $a1, $s2, 0x24
c0006c2e: b16        -0x138
c0006c30: sll16      $s0, $s0, 2
c0006c32: addiu      $a0, $s2, 8
c0006c36: jals       0x6824
c0006c3a: move       $a1, $s0
c0006c3c: beqz       $v0, -0x14a
c0006c40: move       $s2, $v0
c0006c42: b16        -0x100
c0006c44: lw         $v1, -0x1540($gp)
c0006c48: lw         $a0, 8($s2)
c0006c4c: sltiu      $v0, $a0, 9
c0006c50: beqz       $v0, -0x15e
c0006c54: addiu      $a1, $s2, 0xc
c0006c58: jals       0x12ab8
c0006c5c: move       $a2, $s0
c0006c5e: beqz16     $v0, 0x22
c0006c60: addiu      $v0, $s0, 0x1a0
c0006c64: sll16      $v0, $v0, 2
c0006c66: addu       $v0, $s5, $v0
c0006c6a: lw16       $v1, 0x24($v0)
c0006c6c: li16       $a1, 1
c0006c6e: addiu      $a0, $s0, 0xa
c0006c72: sll16      $a0, $a0, 2
c0006c74: ins        $v1, $a1, 3, 1
c0006c78: sw16       $v1, 0x24($v0)
c0006c7a: lw         $v0, -0x1518($gp)
c0006c7e: addu16     $v0, $v0, $a0
c0006c80: sw16       $v1, 4($v0)
c0006c82: lw         $v1, -0xe44($gp)
c0006c86: lw         $v0, -0x1540($gp)
c0006c8a: ori        $v1, $v1, 0xc
c0006c8e: andi16     $v0, $v0, 4
c0006c90: bne        $v0, $zero, 0x3d0
c0006c94: sw         $v1, -0xe44($gp)
c0006c98: li16       $v1, 0x20
c0006c9a: lui        $v0, 0xcf80
c0006c9e: sw         $v1, 0xb00($v0)
c0006ca2: b16        -0x1ac
c0006ca4: sll16      $s0, $s0, 2
c0006ca6: lw         $v1, 8($s2)
c0006caa: lui        $v0, 0xc1ff
c0006cae: ori        $v0, $v0, 0xfffc
c0006cb2: beqz       $v1, 0x34c
c0006cb6: and16      $v0, $v1
c0006cb8: sll        $a1, $s0, 0x19
c0006cbc: addu16     $a1, $a1, $v0
c0006cbe: lwp        $a2, 0x10($s2)
c0006cc2: jals       0x120bc
c0006cc6: move       $a0, $s0
c0006cc8: addiu      $v0, $s0, 0x1a0
c0006ccc: sll16      $v0, $v0, 2
c0006cce: addu       $v0, $s5, $v0
c0006cd2: lw16       $a0, 0x24($v0)
c0006cd4: addiu      $v1, $s0, 0xa
c0006cd8: sll16      $a1, $v1, 2
c0006cda: ins        $a0, $zero, 4, 1
c0006cde: sw16       $a0, 0x24($v0)
c0006ce0: lw         $v1, -0x1518($gp)
c0006ce4: addu16     $v1, $v1, $a1
c0006ce6: sw16       $a0, 4($v1)
c0006ce8: lw16       $v0, 0x24($v0)
c0006cea: ext        $v0, $v0, 3, 1
c0006cee: bnezc      $v0, -0x1fc
c0006cf2: jals       0x12878
c0006cf6: move       $a0, $s0
c0006cf8: b16        -0x202
c0006cfa: sll16      $s0, $s0, 2
c0006cfc: lw         $v1, 8($s2)
c0006d00: lui        $v0, 0xc1ff
c0006d04: ori        $v0, $v0, 0xfffc
c0006d08: beqz       $v1, 0x2fa
c0006d0c: and16      $v0, $v1
c0006d0e: sll        $v1, $s0, 0x19
c0006d12: addu16     $v0, $v0, $v1
c0006d14: lw         $v1, -0x1540($gp)
c0006d18: andi       $v1, $v1, 0x100
c0006d1c: beqz       $v1, -0x22a
c0006d20: sw16       $zero, 8($v0)
c0006d22: lw16       $a1, ($v0)
c0006d24: lui        $a0, 0x7001
c0006d28: jal        0x1e90
c0006d2c: addiu      $a0, $a0, 0x6018
c0006d30: b16        -0x23a
c0006d32: sll16      $s0, $s0, 2
c0006d34: addiu      $a0, $s2, 8
c0006d38: jals       0x3590
c0006d3c: move       $a1, $s0
c0006d3e: bne        $v0, $zero, -0x1a0
c0006d42: lw         $v1, -0x1540($gp)
c0006d46: b16        -0x204
c0006d48: addiu      $s2, $zero, 5
c0006d4c: lw         $a1, 8($s2)
c0006d50: li16       $v0, 1
c0006d52: beq        $a1, $v0, 0x21c
c0006d56: nop        
c0006d58: beqz       $a1, 0x1fa
c0006d5c: lui        $v0, 0xc1ff
c0006d60: li16       $v0, 2
c0006d62: beq        $a1, $v0, 0x1d4
c0006d66: lui        $v0, 0xc1ff
c0006d6a: li16       $v0, 3
c0006d6c: bne        $a1, $v0, 0x1aa
c0006d70: lw         $v1, -0x1540($gp)
c0006d74: lw         $v1, 0xc($s2)
c0006d78: lui        $v0, 0xc1ff
c0006d7c: ori        $v0, $v0, 0xfffc
c0006d80: beqz       $v1, 0x2f2
c0006d84: and16      $v0, $v1
c0006d86: sll        $a0, $s0, 0x19
c0006d8a: addu16     $a0, $a0, $v0
c0006d8c: jals       0xdbb4
c0006d90: move       $a1, $s0
c0006d92: beqz       $v0, -0x1f4
c0006d96: lw         $v1, -0x1540($gp)
c0006d9a: li16       $v1, 2
c0006d9c: bne        $v0, $v1, 0x2f8
c0006da0: nop        
c0006da2: lw         $v1, -0x1540($gp)
c0006da6: b16        -0x264
c0006da8: addiu      $s2, $zero, 7
c0006dac: lw         $v1, 8($s2)
c0006db0: lui        $v0, 0xc1ff
c0006db4: ori        $v0, $v0, 0xfffc
c0006db8: lbu        $a0, 0xc($s2)
c0006dbc: beqz       $v1, 0x24a
c0006dc0: and16      $v0, $v1
c0006dc2: sll        $v1, $s0, 0x19
c0006dc6: addu16     $v0, $v0, $v1
c0006dc8: beqz       $a0, 0x118
c0006dcc: lw         $v1, -0x1540($gp)
c0006dd0: li16       $v1, 1
c0006dd2: sw16       $v1, 8($v0)
c0006dd4: lw         $v1, -0x1540($gp)
c0006dd8: andi       $v1, $v1, 0x100
c0006ddc: beqz       $v1, -0x2ea
c0006de0: lui        $a0, 0x7001
c0006de4: lw16       $a1, ($v0)
c0006de6: jal        0x1e90
c0006dea: addiu      $a0, $a0, 0x6016
c0006dee: b16        -0x2f8
c0006df0: sll16      $s0, $s0, 2
c0006df2: lw         $v1, 0xc($s2)
c0006df6: lui        $v0, 0xc1ff
c0006dfa: ori        $v0, $v0, 0xfffc
c0006dfe: addiu      $a0, $s2, 8
c0006e02: beqz       $v1, 0x218
c0006e06: and16      $v0, $v1
c0006e08: sll        $s6, $s0, 0x19
c0006e0c: addu       $s6, $s6, $v0
c0006e10: jals       0x34d4
c0006e14: nop        
c0006e16: lw         $v1, 0x10($s2)
c0006e1a: sw         $v1, ($s6)
c0006e1e: lw         $v1, 8($s2)
c0006e22: ext        $v1, $v1, 0x1a, 1
c0006e26: bnezc      $v1, 0x1e4
c0006e2a: bne        $v0, $zero, -0x338
c0006e2e: addiu      $s2, $zero, 4
c0006e32: b16        -0x2f0
c0006e34: lw         $v1, -0x1540($gp)
c0006e38: move       $a0, $s0
c0006e3a: jal        0x6628
c0006e3e: addiu      $a1, $s2, 8
c0006e42: b16        -0x34c
c0006e44: sll16      $s0, $s0, 2
c0006e46: addiu      $a0, $s2, 8
c0006e4a: jals       0xe1a8
c0006e4e: move       $a1, $s0
c0006e50: addiu      $s2, $zero, 1
c0006e54: b16        -0x312
c0006e56: lw         $v1, -0x1540($gp)
c0006e5a: lw         $a0, -0x1540($gp)
c0006e5e: andi16     $a0, $a0, 2
c0006e60: bnez16     $a0, 0x4a
c0006e62: move       $a2, $s6
c0006e64: lui        $v0, 0x8000
c0006e68: addiu      $v1, $v0, 0x800
c0006e6c: cache      1, ($v0)
c0006e70: addiur2    $v0, $v0, 0x10
c0006e72: bne        $v0, $v1, -0xa
c0006e76: nop        
c0006e78: bne        $a0, $zero, 0x166
c0006e7c: lui        $a0, 0x7007
c0006e80: lui        $v0, 0xffff
c0006e84: and16      $a1, $v0
c0006e86: lui        $v0, 0x2abc
c0006e8a: beq        $a1, $v0, -0x398
c0006e8e: lui        $a0, 0xc003
c0006e92: lui        $a2, 0xc003
c0006e96: addiu      $a0, $a0, 0x3d60
c0006e9a: addiu      $a1, $zero, 0x4da
c0006e9e: addiu      $a2, $a2, 0x3d7c
c0006ea2: jals       0x7eb0
c0006ea6: move       $a3, $s2
c0006ea8: b16        -0x3b2
c0006eaa: sll16      $s0, $s0, 2
c0006eac: sw         $s7, 0x10($sp)
c0006eae: lui        $a0, 0x7007
c0006eb2: addiu      $a0, $a0, 0x10aa
c0006eb6: lw         $v0, 8($s4)
c0006eba: sw         $a1, 0x1c($sp)
c0006ebc: sw         $s2, 0x18($sp)
c0006ebe: move       $a1, $s4
c0006ec0: sw         $v0, 0x14($sp)
c0006ec2: jals       0x2790
c0006ec6: move       $a3, $s1
c0006ec8: lw         $a0, -0x1540($gp)
c0006ecc: lw         $a1, ($s2)
c0006ed0: b16        -0x6e
c0006ed2: andi16     $a0, $a0, 2
c0006ed4: movep      $a1, $a2, $s1, $s2
c0006ed6: jal        0x2088
c0006eda: addiu      $a0, $a0, 0x7011
c0006ede: b16        -0x38e
c0006ee0: sll        $s3, $s3, 2
c0006ee4: andi       $v1, $v1, 0x100
c0006ee8: beqz       $v1, -0x3f6
c0006eec: sw16       $zero, 8($v0)
c0006eee: lw16       $a1, ($v0)
c0006ef0: lui        $a0, 0x7001
c0006ef4: jal        0x1e90
c0006ef8: addiu      $a0, $a0, 0x602a
c0006efc: b          -0x408
c0006f00: sll16      $s0, $s0, 2
c0006f02: li16       $v0, 1
c0006f04: bne        $a1, $v0, 0xb2
c0006f08: lw         $v0, -0x1540($gp)
c0006f0c: jal        0xa494
c0006f10: lbu        $a0, 0xc($s2)
c0006f14: b          -0x420
c0006f18: sll16      $s0, $s0, 2
c0006f1a: andi16     $v0, $v1, 8
c0006f1c: bnez16     $v0, 0xa
c0006f1e: lui        $a0, 0x7001
c0006f22: b16        -0x3e0
c0006f24: addiu      $s2, $zero, 3
c0006f28: jal        0x1e90
c0006f2c: addiu      $a0, $a0, 0x200f
c0006f30: addiu      $s2, $zero, 3
c0006f34: b16        -0x3f2
c0006f36: lw         $v1, -0x1540($gp)
c0006f3a: lw         $v1, 0xc($s2)
c0006f3e: ori        $v0, $v0, 0xfffc
c0006f42: beqz       $v1, 0x148
c0006f46: and16      $v0, $v1
c0006f48: sll        $a0, $s0, 0x19
c0006f4c: jals       0xda2c
c0006f50: addu16     $a0, $a0, $v0
c0006f52: b16        -0x1c2
c0006f54: nop        
c0006f56: lw         $v1, 0xc($s2)
c0006f5a: ori        $v0, $v0, 0xfffc
c0006f5e: beqz       $v1, 0x122
c0006f62: and16      $v0, $v1
c0006f64: sll        $a0, $s0, 0x19
c0006f68: jals       0xd854
c0006f6c: addu16     $a0, $a0, $v0
c0006f6e: b16        -0x1de
c0006f70: nop        
c0006f72: lw         $v1, 0xc($s2)
c0006f76: lui        $v0, 0xc1ff
c0006f7a: ori        $v0, $v0, 0xfffc
c0006f7e: beqz       $v1, 0xf8
c0006f82: and16      $v0, $v1
c0006f84: sll        $a0, $s0, 0x19
c0006f88: jals       0xd934
c0006f8c: addu16     $a0, $a0, $v0
c0006f8e: b16        -0x1fe
c0006f90: nop        
c0006f92: lw         $v0, 0xc($s2)
c0006f96: beq        $v0, $a1, 0xbc
c0006f9a: li16       $v1, 3
c0006f9c: beq        $v0, $v1, 0x82
c0006fa0: li16       $v1, 1
c0006fa2: bne        $v0, $v1, -0x4b0
c0006fa6: nop        
c0006fa8: jals       0xa2ec
c0006fac: sll16      $s0, $s0, 2
c0006fae: b          -0x4b6
c0006fb2: addu       $s5, $s5, $s0
c0006fb6: lw         $v0, -0x1540($gp)
c0006fba: andi       $v0, $v0, 0x200
c0006fbe: beqz       $v0, -0x4cc
c0006fc2: lui        $a0, 0x7001
c0006fc6: jal        0x1e90
c0006fca: ori        $a0, $a0, 0xa03c
c0006fce: b          -0x4da
c0006fd2: sll16      $s0, $s0, 2
c0006fd4: jal        0x9c24
c0006fd8: lw         $a0, 0xc($s2)
c0006fdc: b          -0x4e8
c0006fe0: sll16      $s0, $s0, 2
c0006fe2: sw         $s7, 0x10($sp)
c0006fe4: addiu      $a0, $a0, 0x10aa
c0006fe8: lw         $v0, 8($s4)
c0006fec: sw         $a1, 0x1c($sp)
c0006fee: sw         $s2, 0x18($sp)
c0006ff0: move       $a1, $s4
c0006ff2: sw         $v0, 0x14($sp)
c0006ff4: move       $a2, $s6
c0006ff6: jals       0x2790
c0006ffa: move       $a3, $s1
c0006ffc: b16        -0x17e
c0006ffe: lw         $a1, ($s2)
c0007002: b16        -0x346
c0007004: move       $a1, $zero
c0007006: b16        -0x2f4
c0007008: move       $v0, $zero
c000700a: b16        -0x244
c000700c: move       $v0, $zero
c000700e: bnezc      $v0, -0x474
c0007012: addiu      $s2, $zero, 5
c0007016: b          -0x4d6
c000701a: lw         $v1, -0x1540($gp)
c000701e: b16        -0x210
c0007020: move       $s6, $zero
c0007022: lw         $v0, -0x1540($gp)
c0007026: andi       $v0, $v0, 0x200
c000702a: bnez16     $v0, 0x78
c000702c: lw         $v0, -0x1518($gp)
c0007030: lui        $v1, 0xcf80
c0007034: lw         $v0, 0xb58($v1)
c0007038: ori        $v0, $v0, 0x1000
c000703c: sw         $v0, 0xb58($v1)
c0007040: lui        $v0, 0xfff3
c0007044: ori        $v1, $v0, 0xffff
c0007048: lw         $v0, -0xdc4($gp)
c000704c: and16      $v0, $v1
c000704e: b          -0x55c
c0007052: sw         $v0, -0xdc4($gp)
c0007056: jals       0xa3f4
c000705a: sll16      $s0, $s0, 2
c000705c: b          -0x564
c0007060: addu       $s5, $s5, $s0
c0007064: lui        $a0, 0x7001
c0007068: addiu      $a0, $a0, 0x7006
c000706c: jals       0x1e90
c0007070: move       $a1, $zero
c0007072: b16        -0x3da
c0007074: li16       $v1, 0x20
c0007076: b16        -0x2ec
c0007078: move       $a0, $zero
c000707a: jals       0xd934
c000707e: move       $a0, $zero
c0007080: b16        -0x2f0
c0007082: nop        
c0007084: jals       0xd854
c0007088: move       $a0, $zero
c000708a: b16        -0x2fa
c000708c: nop        
c000708e: jals       0xda2c
c0007092: move       $a0, $zero
c0007094: b16        -0x304
c0007096: nop        
c0007098: lw         $v1, -0x1540($gp)
c000709c: b          -0x55c
c00070a0: addiu      $s2, $zero, 3
c00070a4: lw         $a1, -0xdbc($gp)
c00070a8: lw         $a3, -0xdc4($gp)
c00070ac: lui        $a0, 0x7003
c00070b0: lw16       $a2, 8($v0)
c00070b2: jal        0x22b0
c00070b6: ori        $a0, $a0, 0xa02d
c00070ba: b16        -0x88
c00070bc: lui        $v1, 0xcf80
c00070c0: lw         $v0, -0x153c($gp)
c00070c4: addiusp    -0x38
c00070c6: swm32      $s0, $s1, $s2, $s3, $s4, $s5, $s6, $fp, $ra, 0x10($sp)
c00070ca: lw         $s5, -0xdb8($gp)
c00070ce: andi16     $v0, $v0, 2
c00070d0: bne        $v0, $zero, 0x2b8
c00070d4: lw         $s4, -0xc28($gp)
c00070d8: lw         $v0, -0x1540($gp)
c00070dc: andi16     $v0, $v0, 4
c00070de: bne        $v0, $zero, 0x204
c00070e2: lui        $a0, 0x7001
c00070e6: lbu        $v0, -0xef4($gp)
c00070ea: bne        $v0, $zero, 0x1de
c00070ee: lbu        $v0, -0xefc($gp)
c00070f2: bnezc      $v0, 0x1e4
c00070f6: lw         $s1, -0x111c($gp)
c00070fa: addiu      $s2, $zero, -2
c00070fe: lw16       $v1, 4($s1)
c0007100: lw16       $v0, ($s1)
c0007102: beq        $v1, $v0, 0x36
c0007106: nop        
c0007108: .word 0c02fc00
c000710c: and        $v0, $s0, $s2
c0007110: .word 4c00fc02
c0007114: ehb        
c0007118: jals       0x6a2c
c000711c: move       $a0, $zero
c000711e: .word 4c00fc00
c0007122: andi16     $s0, $s0, 1
c0007124: and        $v0, $v0, $s2
c0007128: or16       $v0, $s0
c000712a: .word 4c00fc02
c000712e: ehb        
c0007132: lw16       $v1, 4($s1)
c0007134: lw16       $v0, ($s1)
c0007136: bne        $v1, $v0, -0x32
c000713a: nop        
c000713c: .word 0c02fc00
c0007140: addiu      $v0, $zero, -2
c0007144: and16      $v0, $s0
c0007146: .word 4c00fc02
c000714a: ehb        
c000714e: lbu        $v0, -0xea4($gp)
c0007152: andi16     $s0, $s0, 1
c0007154: bnez16     $v0, 0xc
c0007156: addiu      $s2, $zero, 1
c000715a: lbu        $s2, -0x1535($gp)
c000715e: andi       $s2, $s2, 1
c0007162: sb         $zero, -0xea4($gp)
c0007166: addiu      $s7, $gp, -0x1508
c000716a: addiu      $s3, $gp, -0x1468
c000716e: addiu      $fp, $zero, -2
c0007172: addiu      $s1, $s7, -4
c0007176: lw         $a1, 4($s7)
c000717a: beq        $a1, $s7, 0x52
c000717e: lw         $s6, 4($a1)
c0007182: bne        $s2, $zero, 0xd0
c0007186: move       $a0, $s1
c0007188: b16        6
c000718a: nop        
c000718c: move       $s6, $v0
c000718e: move       $a0, $s1
c0007190: jal        0x5eb8
c0007194: addiu      $a1, $a1, -0x70
c0007198: sb         $zero, 8($s7)
c000719c: .word 4c00fc00
c00071a0: and        $v0, $v0, $fp
c00071a4: or16       $s0, $v0
c00071a6: .word 0c02fc02
c00071aa: ehb        
c00071ae: .word 0c02fc00
c00071b2: and        $v0, $s0, $fp
c00071b6: .word 4c00fc02
c00071ba: ehb        
c00071be: lbu        $v0, 8($s7)
c00071c2: andi16     $s0, $s0, 1
c00071c4: bnez16     $v0, -0x50
c00071c6: move       $a1, $s6
c00071c8: bne        $s6, $s7, -0x40
c00071cc: lw         $v0, 4($s6)
c00071d0: addiu      $s7, $s7, 0x20
c00071d4: bne        $s7, $s3, -0x66
c00071d8: lw         $v1, -0x10c4($gp)
c00071dc: li16       $v0, 1
c00071de: beq        $v1, $v0, 0x114
c00071e2: nop        
c00071e4: .word 4c00fc00
c00071e8: addiu      $v1, $zero, -2
c00071ec: and16      $v0, $v1
c00071ee: or16       $s0, $v0
c00071f0: .word 0c02fc02
c00071f4: ehb        
c00071f8: lw         $s0, -0xc28($gp)
c00071fc: xor        $s0, $s4, $s0
c0007200: sltu       $s0, $zero, $s0
c0007204: lw         $v0, -0x1540($gp)
c0007208: andi16     $v0, $v0, 4
c000720a: bne        $v0, $zero, 0x15a
c000720e: lw         $v0, -0x153c($gp)
c0007212: andi16     $v0, $v0, 4
c0007214: bnezc      $v0, 0x168
c0007218: bnez16     $s0, 0x10
c000721a: sw         $s4, -0xc24($gp)
c000721e: andi       $s5, $s5, 0x1c
c0007222: bne        $s5, $zero, 0x88
c0007226: lw         $v0, -0x1544($gp)
c000722a: lw         $v0, -0x1540($gp)
c000722e: andi16     $v0, $v0, 4
c0007230: bne        $v0, $zero, 0x166
c0007234: lui        $a0, 0x7001
c0007238: lui        $v0, 0xcf80
c000723c: li16       $v1, 0x20
c000723e: sw         $v1, 0xb00($v0)
c0007242: lui        $v0, 0xcf80
c0007246: sw         $zero, 0xb08($v0)
c000724a: lwm32      $s0, $s1, $s2, $s3, $s4, $s5, $s6, $fp, $ra, 0x10($sp)
c000724e: lw         $v0, 0xb08($v0)
c0007252: jraddiusp  0x38
c0007254: move       $s6, $v0
c0007256: addiu      $a1, $a1, -0x70
c000725a: sw         $zero, 0x80($a1)
c000725e: jals       0x5eb8
c0007262: move       $a0, $s1
c0007264: sb         $zero, 8($s7)
c0007268: .word 4c00fc00
c000726c: and        $v0, $v0, $fp
c0007270: or16       $s0, $v0
c0007272: .word 0c02fc02
c0007276: ehb        
c000727a: .word 0c02fc00
c000727e: and        $v0, $s0, $fp
c0007282: .word 4c00fc02
c0007286: ehb        
c000728a: lbu        $v0, 8($s7)
c000728e: andi16     $s0, $s0, 1
c0007290: bne        $v0, $zero, -0x11e
c0007294: move       $a1, $s6
c0007296: bne        $s6, $s7, -0x46
c000729a: lw         $v0, 4($s6)
c000729e: addiu      $s7, $s7, 0x20
c00072a2: bne        $s7, $s3, -0x134
c00072a6: lw         $v1, -0x10c4($gp)
c00072aa: b16        -0xce
c00072ac: li16       $v0, 1
c00072ae: ext        $v0, $v0, 0x12, 1
c00072b2: bne        $v0, $zero, -0x88
c00072b6: lw         $v0, -0x1540($gp)
c00072ba: lui        $v0, 0xcf80
c00072be: sw         $zero, 0xb08($v0)
c00072c2: lwm32      $s0, $s1, $s2, $s3, $s4, $s5, $s6, $fp, $ra, 0x10($sp)
c00072c6: lw         $v0, 0xb08($v0)
c00072ca: jraddiusp  0x38
c00072cc: jals       0xb2d8
c00072d0: nop        
c00072d2: lbu        $v0, -0xefc($gp)
c00072d6: beqzc      $v0, -0x1e4
c00072da: jals       0xaa50
c00072de: nop        
c00072e0: b16        -0x1e8
c00072e2: lw         $s1, -0x111c($gp)
c00072e6: addiu      $a0, $a0, 0x7012
c00072ea: jals       0x1e90
c00072ee: move       $a1, $zero
c00072f0: b16        -0x208
c00072f2: lbu        $v0, -0xef4($gp)
c00072f6: addiu      $s2, $gp, -0x14a8
c00072fa: addiu      $s3, $zero, -2
c00072fe: lw         $a0, -0x14a4($gp)
c0007302: bne        $a0, $s2, 0x3e
c0007306: lw16       $s1, 4($a0)
c0007308: b16        -0x126
c000730a: nop        
c000730c: sb         $zero, -0x14a0($gp)
c0007310: .word 4c00fc00
c0007314: and        $v0, $v0, $s3
c0007318: or16       $s0, $v0
c000731a: .word 0c02fc02
c000731e: ehb        
c0007322: .word 0c02fc00
c0007326: and        $v0, $s0, $s3
c000732a: .word 4c00fc02
c000732e: ehb        
c0007332: lbu        $v0, -0x14a0($gp)
c0007336: andi16     $s0, $s0, 1
c0007338: bnez16     $v0, -0x3c
c000733a: move       $a0, $s1
c000733c: beq        $s1, $s2, -0x15c
c0007340: lw16       $v0, 4($s1)
c0007342: move       $s1, $v0
c0007344: jal        0x63e8
c0007348: addiu      $a0, $a0, -0x70
c000734c: beqzc      $v0, -0x44
c0007350: .word 4c00fc00
c0007354: addiu      $v1, $zero, -2
c0007358: and16      $v0, $v1
c000735a: or16       $s0, $v0
c000735c: .word 0c02fc02
c0007360: ehb        
c0007364: b16        -0x162
c0007366: li16       $s0, 1
c0007368: lui        $a0, 0x7001
c000736c: addiu      $a0, $a0, 0x700d
c0007370: jals       0x1e90
c0007374: move       $a1, $s0
c0007376: lw         $v0, -0x153c($gp)
c000737a: andi16     $v0, $v0, 4
c000737c: beqzc      $v0, -0x168
c0007380: movep      $a1, $a2, $zero, $zero
c0007382: jals       0x39e0
c0007386: li16       $a0, 2
c0007388: b16        -0x172
c000738a: nop        
c000738c: movep      $a1, $a2, $zero, $zero
c000738e: jals       0x39e0
c0007392: li16       $a0, 1
c0007394: b16        -0x2ba
c0007396: lw         $v0, -0x1540($gp)
c000739a: addiu      $a0, $a0, 0x7006
c000739e: jals       0x1e90
c00073a2: move       $a1, $zero
c00073a4: b16        -0x16a
c00073a6: lui        $v0, 0xcf80
c00073aa: nop        
c00073ac: lw         $v0, -0x153c($gp)
c00073b0: addiusp    -0x38
c00073b2: swm32      $s0, $s1, $s2, $s3, $s4, $s5, $s6, $fp, $ra, 0x14($sp)
c00073b6: andi16     $v0, $v0, 8
c00073b8: bne        $v0, $zero, 0x2ec
c00073bc: lui        $v0, 0xcf80
c00073c0: lw         $s0, 0x130($v0)
c00073c4: lw         $v0, -0x1540($gp)
c00073c8: andi16     $v0, $v0, 4
c00073ca: bne        $v0, $zero, 0x2f8
c00073ce: lui        $a0, 0x7001
c00073d2: andi       $s0, $s0, 0x200
c00073d6: bne        $s0, $zero, 0x302
c00073da: lw         $v0, -0x10c4($gp)
c00073de: addius5    $v0, -5
c00073e0: sltiu      $v0, $v0, 2
c00073e4: bnezc      $v0, 0x308
c00073e8: lui        $s0, 0xc003
c00073ec: lui        $s3, 0xc003
c00073f0: lui        $s2, 0xc003
c00073f4: addiu      $s4, $gp, -0x1544
c00073f8: addiu      $s0, $s0, 0x2e40
c00073fc: move       $s5, $zero
c00073fe: li16       $s1, 1
c0007400: addiu      $s3, $s3, 0x3d94
c0007404: addiu      $s2, $s2, 0x3c60
c0007408: beqz       $s5, 0xd8
c000740c: lui        $v0, 0xcf80
c0007410: lw         $v0, 0x15c($s4)
c0007414: beqz16     $v0, 0x10
c0007416: lui        $v0, 0xcf80
c000741a: lw         $v0, 0x130($v0)
c000741e: lw16       $v1, ($s0)
c0007420: and16      $v0, $v1
c0007422: bnezc      $v0, 0x150
c0007426: addius5    $s5, 1
c0007428: li16       $v0, 5
c000742a: addiu      $s4, $s4, 0x50
c000742e: bne        $s5, $v0, -0x2a
c0007432: addiur2    $s0, $s0, 4
c0007434: lw         $v0, -0xe44($gp)
c0007438: bnez16     $v0, 0x5e
c000743a: lw         $v0, -0x1520($gp)
c000743e: lw         $v0, -0xe40($gp)
c0007442: bnez16     $v0, 0x54
c0007444: lw         $v0, -0x1520($gp)
c0007448: andi16     $v0, $v0, 1
c000744a: beqzc      $v0, 0x1b2
c000744e: jals       0x9e50
c0007452: nop        
c0007454: jals       0xa598
c0007458: move       $s0, $v0
c000745a: lw         $v1, -0x1520($gp)
c000745e: andi       $v0, $v1, 0x140
c0007462: bne        $v0, $zero, 0x1be
c0007466: andi16     $v1, $v1, 0x80
c0007468: lw         $v0, -0x1540($gp)
c000746c: andi16     $v0, $v0, 4
c000746e: bne        $v0, $zero, 0x28c
c0007472: lui        $a0, 0x7000
c0007476: lw         $v1, -0x153c($gp)
c000747a: andi16     $v1, $v1, 0x10
c000747c: bnezc      $v1, 0x1f4
c0007480: bne        $s0, $zero, 0x200
c0007484: lui        $v0, 0xcf80
c0007488: li16       $v1, 2
c000748a: sw         $v1, 0xb08($v0)
c000748e: lwm32      $s0, $s1, $s2, $s3, $s4, $s5, $s6, $fp, $ra, 0x14($sp)
c0007492: lw         $v0, 0xb08($v0)
c0007496: jraddiusp  0x38
c0007498: li16       $v1, 1
c000749a: andi       $v0, $v0, 0x41
c000749e: bne        $v0, $v1, -0x5a
c00074a2: lw         $v0, -0x1520($gp)
c00074a6: lw         $v0, -0x10c4($gp)
c00074aa: bnez16     $v0, 0x18
c00074ac: lw         $v0, -0x1544($gp)
c00074b0: lw         $v0, -0xdc4($gp)
c00074b4: lui        $v1, 0xc
c00074b8: and16      $v0, $v1
c00074ba: bnez16     $v0, -0x74
c00074bc: lw         $v0, -0x1520($gp)
c00074c0: lw         $v0, -0x1544($gp)
c00074c4: ext        $v0, $v0, 0x10, 1
c00074c8: bne        $v0, $zero, -0x84
c00074cc: lw         $v0, -0x1520($gp)
c00074d0: andi       $v1, $v0, 0x100
c00074d4: bnezc      $v1, -0x90
c00074d8: jals       0x94bc
c00074dc: nop        
c00074de: b16        -0x98
c00074e0: lw         $v0, -0x1520($gp)
c00074e4: lw         $v0, 0x130($v0)
c00074e8: lw16       $v1, ($s0)
c00074ea: and16      $v0, $v1
c00074ec: beqz       $v0, -0xc8
c00074f0: addius5    $s5, 1
c00074f2: addius5    $s5, -1
c00074f4: lw         $a2, 0x194($s4)
c00074f8: bnez16     $a2, 0x1a
c00074fa: sll        $v1, $s5, 6
c00074fe: jals       0x15630
c0007502: nop        
c0007504: lui        $v0, 0xcf80
c0007508: sb         $s1, -0xef4($gp)
c000750c: sw         $zero, 0xb00($v0)
c0007510: b16        -0xea
c0007512: addius5    $s5, 1
c0007514: sll        $v0, $s5, 4
c0007518: addu16     $v0, $v0, $v1
c000751a: addiu      $v1, $gp, -0x1404
c000751e: addu16     $v0, $v1, $v0
c0007520: lw         $s7, 0x54($v0)
c0007524: andi16     $v0, $a2, 1
c0007526: andi       $s7, $s7, 0x1c
c000752a: beqz       $v0, 0xaa
c000752e: sltu       $s7, $zero, $s7
c0007532: lw         $v0, -0x1540($gp)
c0007536: andi       $v0, $v0, 0x400
c000753a: bne        $v0, $zero, 0x1ce
c000753e: lw         $s6, -0xec4($gp)
c0007542: sll        $v0, $s5, 2
c0007546: addu       $s6, $s6, $v0
c000754a: lw         $v0, 0x8fc($s6)
c000754e: addiur2    $v0, $v0, 1
c0007550: beqz       $s7, 0x102
c0007554: sw         $v0, 0x8fc($s6)
c0007558: lw         $v0, 0x158($s4)
c000755c: addiu      $v1, $zero, -0x7e1
c0007560: and16      $a2, $v1
c0007562: lw         $v1, -0x1518($gp)
c0007566: addiu      $v0, $v0, 0x37a
c000756a: sll16      $v0, $v0, 2
c000756c: sw         $a2, 0x194($s4)
c0007570: addu16     $v0, $v1, $v0
c0007572: b16        -0x70
c0007574: sw16       $a2, 4($v0)
c0007576: lw         $a2, 0x194($s4)
c000757a: bnez16     $a2, -0x68
c000757c: sll        $v1, $s5, 6
c0007580: li16       $v0, 2
c0007582: beq        $s5, $v0, 0x3a
c0007586: nop        
c0007588: sltiu      $v0, $s5, 3
c000758c: bnez16     $v0, 0x1c
c000758e: li16       $v0, 3
c0007590: beq        $s5, $v0, 0x38
c0007594: nop        
c0007596: li16       $v0, 4
c0007598: bne        $s5, $v0, 0x14
c000759c: move       $a0, $s3
c000759e: jals       0x1487c
c00075a2: nop        
c00075a4: b16        -0x9e
c00075a6: lui        $v0, 0xcf80
c00075aa: beqz       $s5, -0xb0
c00075ae: move       $a0, $s3
c00075b0: addiu      $a1, $zero, 0x17b
c00075b4: jals       0x7d74
c00075b8: move       $a2, $s2
c00075ba: b16        -0xb4
c00075bc: lui        $v0, 0xcf80
c00075c0: jals       0x1084c
c00075c4: nop        
c00075c6: b16        -0xc0
c00075c8: lui        $v0, 0xcf80
c00075cc: jals       0xfafc
c00075d0: nop        
c00075d2: b16        -0xcc
c00075d4: lui        $v0, 0xcf80
c00075d8: beqz       $s7, 0x7a
c00075dc: lw         $v0, -0x1540($gp)
c00075e0: andi       $v0, $v0, 0x400
c00075e4: bne        $v0, $zero, 0x124
c00075e8: lw         $s6, -0xec4($gp)
c00075ec: sll        $v0, $s5, 2
c00075f0: addu       $s6, $s6, $v0
c00075f4: lw         $v0, 0x8fc($s6)
c00075f8: addiur2    $v0, $v0, 1
c00075fa: b16        -0xa4
c00075fc: sw         $v0, 0x8fc($s6)
c0007600: jals       0xb6e0
c0007604: nop        
c0007606: jals       0x9e50
c000760a: nop        
c000760c: jals       0xa598
c0007610: move       $s0, $v0
c0007612: lw         $v1, -0x1520($gp)
c0007616: andi       $v0, $v1, 0x140
c000761a: beqz       $v0, -0x1b2
c000761e: lw         $v0, -0x1540($gp)
c0007622: andi16     $v1, $v1, 0x80
c0007624: bne        $v1, $zero, -0x1bc
c0007628: lw         $v0, -0x1540($gp)
c000762c: lw         $v1, -0xdb8($gp)
c0007630: andi       $v1, $v1, 0x1c
c0007634: bne        $v1, $zero, -0x1ca
c0007638: andi16     $v0, $v0, 4
c000763a: jals       0x7ab0
c000763e: nop        
c0007640: lw         $v1, -0x1520($gp)
c0007644: lw         $v0, -0x1518($gp)
c0007648: ori        $v1, $v1, 0x80
c000764c: sw         $v1, -0x1520($gp)
c0007650: b16        -0x1ea
c0007652: sw         $v1, 0xde8($v0)
c0007656: lw         $v0, 0x158($s4)
c000765a: addiu      $v1, $zero, -0x7e1
c000765e: and16      $a2, $v1
c0007660: lw         $v1, -0x1518($gp)
c0007664: addiu      $v0, $v0, 0x37a
c0007668: sll16      $v0, $v0, 2
c000766a: sw         $a2, 0x194($s4)
c000766e: addu16     $v0, $v1, $v0
c0007670: b16        -0xf2
c0007672: sw16       $a2, 4($v0)
c0007674: movep      $a1, $a2, $zero, $zero
c0007676: jals       0x39e0
c000767a: li16       $a0, 4
c000767c: beqz       $s0, -0x1f8
c0007680: lui        $v0, 0xcf80
c0007684: jals       0xa1fc
c0007688: nop        
c000768a: lui        $v0, 0xcf80
c000768e: li16       $v1, 2
c0007690: sw         $v1, 0xb08($v0)
c0007694: lw         $v0, 0xb08($v0)
c0007698: di         $v0
c000769c: ehb        
c00076a0: wait       
c00076a4: b16        -0xe
c00076a6: nop        
c00076a8: movep      $a1, $a2, $zero, $zero
c00076aa: jals       0x39e0
c00076ae: li16       $a0, 3
c00076b0: lui        $v0, 0xcf80
c00076b4: lw         $s0, 0x130($v0)
c00076b8: lw         $v0, -0x1540($gp)
c00076bc: andi16     $v0, $v0, 4
c00076be: beqz       $v0, -0x2f0
c00076c2: lui        $a0, 0x7001
c00076c6: move       $a1, $s0
c00076c8: addiu      $a0, $a0, 0x7014
c00076cc: jal        0x1e90
c00076d0: andi       $s0, $s0, 0x200
c00076d4: beqz       $s0, -0x2fa
c00076d8: lw         $v0, -0x10c4($gp)
c00076dc: jals       0xc24c
c00076e0: nop        
c00076e2: lw         $v0, -0x10c4($gp)
c00076e6: addius5    $v0, -5
c00076e8: sltiu      $v0, $v0, 2
c00076ec: beqzc      $v0, -0x308
c00076f0: jal        0x13da4
c00076f4: addiu      $a0, $gp, -0x134c
c00076f8: b16        -0x30e
c00076fa: lui        $s0, 0xc003
c00076fe: jal        0x1c98
c0007702: addiu      $a0, $a0, 0x700e
c0007706: b16        -0x28e
c0007708: lw         $v1, -0x153c($gp)
c000770c: lui        $a0, 0x7002
c0007710: ori        $a0, $a0, 0xb025
c0007714: jals       0x2088
c0007718: move       $a1, $s5
c000771a: b16        -0x1da
c000771c: lw         $a2, 0x194($s4)
c0007720: lw16       $v1, 4($a0)
c0007722: beq        $a0, $v1, 0x3c
c0007726: lw16       $v0, 4($v1)
c0007728: lw16       $a3, 0x20($a1)
c000772a: lw         $a2, -0x58($v1)
c000772e: slt        $a2, $a2, $a3
c0007732: beqzc      $a2, 6
c0007736: b16        0x3e
c0007738: move       $v0, $v1
c000773a: move       $v0, $a2
c000773c: beq        $a0, $v0, 0x22
c0007740: lw16       $a2, 4($v0)
c0007742: lw         $v1, -0x58($v0)
c0007746: slt        $v1, $v1, $a3
c000774a: beqzc      $v1, -0x14
c000774e: lw16       $v1, ($v0)
c0007750: addiu      $a0, $a1, 0x78
c0007754: sw16       $a0, ($v0)
c0007756: sw         $v1, 0x78($a1)
c000775a: sw16       $a0, 4($v1)
c000775c: jr16       $ra
c000775e: sw         $v0, 0x7c($a1)
c0007762: lw16       $v0, ($a0)
c0007764: addiu      $v1, $a1, 0x78
c0007768: sw16       $v1, ($a0)
c000776a: sw         $v0, 0x78($a1)
c000776e: sw16       $v1, 4($v0)
c0007770: jr16       $ra
c0007772: sw         $a0, 0x7c($a1)
c0007776: b16        -0x28
c0007778: lw16       $v1, ($v0)
c000777a: nop        
c000777c: addiusp    -0x40
c000777e: swm32      $s0, $s1, $s2, $s3, $s4, $s5, $s6, $fp, $ra, 0x18($sp)
c0007782: move       $s1, $a1
c0007784: lw16       $s0, ($s1)
c0007786: lui        $s7, 0x7001
c000778a: lui        $s2, 0xc003
c000778e: lui        $s4, 0x2abc
c0007792: move       $s5, $a0
c0007794: move       $s6, $zero
c0007796: addiu      $s2, $s2, 0x24c0
c000779a: addiu      $v1, $s7, 0x602f
c000779e: addiu      $s3, $zero, 1
c00077a2: beqz16     $s0, 0x6e
c00077a4: addiu      $s4, $s4, 0x65
c00077a8: lbu16      $v0, 4($s0)
c00077aa: beqzc      $v0, 0x44
c00077ae: lw16       $v0, 8($s0)
c00077b0: beq        $v0, $s3, 0x3e
c00077b4: addiu      $fp, $zero, 2
c00077b8: beq        $v0, $fp, 0x72
c00077bc: move       $a0, $s5
c00077be: jal        0x8b48
c00077c2: sw         $v1, 0x10($sp)
c00077c6: lw16       $a1, ($s0)
c00077c8: sw         $s4, ($v0)
c00077cc: move       $a0, $s5
c00077ce: jals       0x8bc8
c00077d2: sw16       $a1, 8($v0)
c00077d4: lw         $v0, 4($s2)
c00077d8: sw         $fp, 8($s0)
c00077dc: andi       $v0, $v0, 0x100
c00077e0: beqz16     $v0, 0x1c
c00077e2: lw         $v1, 0x10($sp)
c00077e4: lw16       $a1, ($s0)
c00077e6: jal        0x1e90
c00077ea: addiu      $a0, $s7, 0x6031
c00077ee: b16        0xe
c00077f0: lw         $v1, 0x10($sp)
c00077f2: lw         $v0, 4($s2)
c00077f6: andi       $v0, $v0, 0x100
c00077fa: bnez16     $v0, 0x4e
c00077fc: move       $a0, $v1
c00077fe: bne        $s6, $s3, 8
c0007802: addiur2    $s1, $s1, 4
c0007804: lwm32      $s0, $s1, $s2, $s3, $s4, $s5, $s6, $fp, $ra, 0x18($sp)
c0007808: jraddiusp  0x40
c000780a: lw16       $s0, ($s1)
c000780c: bnez16     $s0, -0x66
c000780e: addiu      $s6, $zero, 1
c0007812: lw         $v0, 4($s2)
c0007816: andi       $v0, $v0, 0x100
c000781a: beqz16     $v0, -0x1e
c000781c: addiu      $a0, $s7, 0x602e
c0007820: move       $a1, $s6
c0007822: jal        0x1e90
c0007826: sw         $v1, 0x10($sp)
c000782a: b16        -0x2e
c000782c: lw         $v1, 0x10($sp)
c000782e: lw         $v0, 4($s2)
c0007832: andi       $v0, $v0, 0x100
c0007836: beqz16     $v0, -0x3a
c0007838: addiu      $a0, $s7, 0x6033
c000783c: lw16       $a1, ($s0)
c000783e: jal        0x1e90
c0007842: sw         $v1, 0x10($sp)
c0007846: b16        -0x4a
c0007848: lw         $v1, 0x10($sp)
c000784a: lw16       $a1, ($s0)
c000784c: jal        0x1e90
c0007850: sw         $v1, 0x10($sp)
c0007854: b16        -0x58
c0007856: lw         $v1, 0x10($sp)
c0007858: beqzc      $a1, 0x5c
c000785c: lbu16      $v0, 4($a1)
c000785e: beqz16     $v0, 0x4c
c0007860: lui        $v0, 0xc003
c0007864: lw16       $v0, 8($a1)
c0007866: beqzc      $v0, 0x3e
c000786a: addiusp    -0x20
c000786c: swm16      $s0, $s1, $s2, $ra, 0x10($sp)
c000786e: addiu      $s2, $zero, 3
c0007872: beq        $v0, $s2, 0x44
c0007876: move       $s0, $a1
c0007878: jals       0x8b48
c000787c: move       $s1, $a0
c000787e: lw16       $a0, ($s0)
c0007880: lui        $v1, 0x2abc
c0007884: addiu      $v1, $v1, 0x66
c0007888: sw16       $v1, ($v0)
c000788a: sw16       $a0, 8($v0)
c000788c: jals       0x8bc8
c0007890: move       $a0, $s1
c0007892: lui        $v0, 0xc003
c0007896: lw         $v0, 0x24c4($v0)
c000789a: andi       $v0, $v0, 0x100
c000789e: bnez16     $v0, 0x4a
c00078a0: sw         $s2, 8($s0)
c00078a4: lwm16      $s0, $s1, $s2, $ra, 0x10($sp)
c00078a6: jraddiusp  0x20
c00078a8: lui        $v0, 0xc003
c00078ac: lw         $v0, 0x24c4($v0)
c00078b0: andi       $v0, $v0, 0x100
c00078b4: bnezc      $v0, 0x24
c00078b8: jrc        $ra
c00078ba: lui        $v0, 0xc003
c00078be: lw         $v0, 0x24c4($v0)
c00078c2: andi       $v0, $v0, 0x100
c00078c6: beqzc      $v0, -0x26
c00078ca: lw16       $a1, ($a1)
c00078cc: lui        $a0, 0x7001
c00078d0: lwm16      $s0, $s1, $s2, $ra, 0x10($sp)
c00078d2: addiu      $a0, $a0, 0x6034
c00078d6: j          0x1e90
c00078da: addiusp    0x20
c00078dc: lw16       $a1, ($a1)
c00078de: lui        $a0, 0x7001
c00078e2: j          0x1e90
c00078e6: addiu      $a0, $a0, 0x6030
c00078ea: lw16       $a1, ($s0)
c00078ec: lui        $a0, 0x7001
c00078f0: lwm16      $s0, $s1, $s2, $ra, 0x10($sp)
c00078f2: addiu      $a0, $a0, 0x6032
c00078f6: j          0x1e90
c00078fa: addiusp    0x20
c00078fc: addiusp    -0x48
c00078fe: lui        $t0, 0xc003
c0007902: swm32      $s0, $s1, $s2, $s3, $s4, $s5, $s6, $fp, $ra, 0x20($sp)
c0007906: lui        $s0, 0xc003
c000790a: lui        $s2, 0xc1ff
c000790e: move       $s4, $a0
c0007910: addiu      $s0, $s0, 0x261c
c0007914: addiu      $s5, $t0, 0x28ec
c0007918: move       $v1, $zero
c000791a: ori        $s2, $s2, 0xfffc
c000791e: addiu      $s3, $zero, -1
c0007922: lw16       $v0, ($s0)
c0007924: beqzc      $v0, 0x36
c0007928: lw         $v1, 0x88($v0)
c000792c: lw         $s7, 0x60($v0)
c0007930: lw         $s6, 0x64($v0)
c0007934: and        $s1, $v1, $s2
c0007938: movz       $s1, $zero, $v1
c000793c: or         $v0, $s7, $s6
c0007940: beqz16     $v0, 0x1a
c0007942: lw         $fp, 8($s1)
c0007946: beq        $fp, $s3, 0x12
c000794a: move       $a0, $fp
c000794c: jals       0x5094
c0007950: nop        
c0007952: beqz16     $v0, 8
c0007954: andi       $v1, $s7, 3
c0007958: beqz16     $v1, 0x18
c000795a: li16       $v0, 8
c000795c: li16       $v1, 1
c000795e: addiu      $s0, $s0, 0x50
c0007962: bne        $s0, $s5, -0x44
c0007966: nop        
c0007968: bnezc      $v1, 0x30
c000796c: lwm32      $s0, $s1, $s2, $s3, $s4, $s5, $s6, $fp, $ra, 0x20($sp)
c0007970: jraddiusp  0x48
c0007972: sw         $v0, 0x14($sp)
c0007974: li16       $v0, 1
c0007976: sw         $v0, 0x18($sp)
c0007978: sw         $zero, 0x10($sp)
c000797a: sw         $zero, 0x1c($sp)
c000797c: move       $a0, $s7
c000797e: move       $a1, $s6
c0007980: move       $a2, $s1
c0007982: jal        0xdd5c
c0007986: addiu      $a3, $fp, 1
c000798a: beqzc      $v0, -0x32
c000798e: sw         $s4, ($v0)
c0007992: jals       0xde34
c0007996: sw16       $zero, 4($v0)
c0007998: b16        -0x3c
c000799a: li16       $v1, 1
c000799c: jals       0x8b48
c00079a0: move       $a0, $zero
c00079a2: li16       $v1, 2
c00079a4: sw16       $v1, 0x18($v0)
c00079a6: lui        $v1, 0x2abc
c00079aa: sw         $s4, 0xc($v0)
c00079ae: sw16       $zero, 0x14($v0)
c00079b0: sw16       $zero, 0x10($v0)
c00079b2: addiu      $v1, $v1, 0x69
c00079b6: movep      $a1, $a2, $zero, $zero
c00079b8: sw16       $v1, ($v0)
c00079ba: swp        $a0, 0x20($v0)
c00079be: swp        $a0, 0x28($v0)
c00079c2: lwm32      $s0, $s1, $s2, $s3, $s4, $s5, $s6, $fp, $ra, 0x20($sp)
c00079c6: j          0x8bc8
c00079ca: addiusp    0x48
c00079cc: addiusp    -0x60
c00079ce: swm32      $s0, $s1, $s2, $s3, $s4, $s5, $s6, $fp, $ra, 0x38($sp)
c00079d2: lwp        $s4, 0x78($sp)
c00079d6: lwp        $s2, 0x80($sp)
c00079da: lw         $s1, 0x88($sp)
c00079de: beqz       $a1, 0xc6
c00079e2: lbu        $fp, 0x70($sp)
c00079e6: sw         $a3, 0x20($sp)
c00079e8: move       $s6, $a2
c00079ea: sw         $a0, 0x24($sp)
c00079ec: jals       0x8b48
c00079f0: move       $s7, $a1
c00079f2: move       $s0, $v0
c00079f4: addiu      $v0, $s1, -2
c00079f8: sltiu      $v0, $v0, 3
c00079fc: bnez16     $v0, 0x3c
c00079fe: lui        $v0, 0xc1ff
c0007a02: sw16       $zero, 0x18($s0)
c0007a04: lui        $v0, 0x2abc
c0007a08: addiu      $v0, $v0, 0x69
c0007a0c: lw         $v1, 0x8c($s7)
c0007a10: sw16       $v0, ($s0)
c0007a12: lw         $v0, 0x20($sp)
c0007a14: sw         $s6, 0xc($s0)
c0007a18: sw16       $v1, 8($s0)
c0007a1a: beqz       $fp, 6
c0007a1e: sw16       $v0, 0x14($s0)
c0007a20: li16       $v0, 1
c0007a22: sw16       $v0, 0x18($s0)
c0007a24: sw16       $s1, 0x10($s0)
c0007a26: lw         $a0, 0x24($sp)
c0007a28: swp        $s4, 0x20($s0)
c0007a2c: swp        $s2, 0x28($s0)
c0007a30: lwm32      $s0, $s1, $s2, $s3, $s4, $s5, $s6, $fp, $ra, 0x38($sp)
c0007a34: j          0x8bc8
c0007a38: addiusp    0x60
c0007a3a: lw         $a2, 0x88($s7)
c0007a3e: lw         $t1, 0x60($s7)
c0007a42: lw         $a1, 0x64($s7)
c0007a46: ori        $v0, $v0, 0xfffc
c0007a4a: and16      $v0, $a2
c0007a4c: movz       $v0, $zero, $a2
c0007a50: move       $a2, $v0
c0007a52: or         $v0, $t1, $a1
c0007a56: sw         $a1, 0x30($sp)
c0007a58: sw         $t1, 0x2c($sp)
c0007a5a: lw16       $a3, 8($a2)
c0007a5c: beqz16     $v0, -0x5c
c0007a5e: sw         $a2, 0x28($sp)
c0007a60: li16       $v0, -1
c0007a62: beq        $a3, $v0, -0x64
c0007a66: move       $a0, $a3
c0007a68: jal        0x5094
c0007a6c: sw         $a3, 0x34($sp)
c0007a70: beqz16     $v0, -0x70
c0007a72: lw         $t1, 0x2c($sp)
c0007a74: lw         $a3, 0x34($sp)
c0007a76: lw         $a2, 0x28($sp)
c0007a78: andi       $v0, $t1, 3
c0007a7c: bnez16     $v0, -0x7c
c0007a7e: lw         $a1, 0x30($sp)
c0007a80: li16       $v0, 8
c0007a82: sw         $v0, 0x14($sp)
c0007a84: li16       $v0, 1
c0007a86: sw         $zero, 0x10($sp)
c0007a88: sw         $v0, 0x18($sp)
c0007a8a: sw         $zero, 0x1c($sp)
c0007a8c: move       $a0, $t1
c0007a8e: jals       0xdd5c
c0007a92: addiur2    $a3, $a3, 1
c0007a94: beqz       $v0, -0x96
c0007a98: lw         $v1, 0x20($sp)
c0007a9a: sw         $s6, ($v0)
c0007a9e: jals       0xde34
c0007aa2: sw16       $v1, 4($v0)
c0007aa4: b16        -0xa2
c0007aa6: sw16       $zero, 0x18($s0)
c0007aa8: lwm32      $s0, $s1, $s2, $s3, $s4, $s5, $s6, $fp, $ra, 0x38($sp)
c0007aac: jraddiusp  0x60
c0007aae: nop        
c0007ab0: addiusp    -0x18
c0007ab2: sw         $ra, 0x14($sp)
c0007ab4: jals       0x8b48
c0007ab8: move       $a0, $zero
c0007aba: lui        $v1, 0x2abc
c0007abe: lw         $ra, 0x14($sp)
c0007ac0: addiu      $v1, $v1, 0x6d
c0007ac4: sw16       $v1, ($v0)
c0007ac6: move       $a0, $zero
c0007ac8: j          0x8bc8
c0007acc: addiusp    0x18
c0007ace: nop        
c0007ad0: lui        $t0, 0xc003
c0007ad4: addiu      $v0, $t0, 0x24c0
c0007ad8: lw         $v1, 0x504($v0)
c0007adc: lui        $a0, 0xc1ff
c0007ae0: ori        $a0, $a0, 0xfffc
c0007ae4: addiu      $t2, $zero, 8
c0007ae8: lw         $a2, 0x144($v1)
c0007aec: lw         $v1, 0x24c0($t0)
c0007af0: addiu      $v0, $zero, 0x80
c0007af4: addiu      $t1, $zero, 0x88
c0007af8: and16      $a0, $a2
c0007afa: movz       $a0, $zero, $a2
c0007afe: lw16       $a1, ($a0)
c0007b00: move       $a2, $a0
c0007b02: addiu      $a0, $zero, -0x489
c0007b06: and16      $v1, $a0
c0007b08: andi16     $a0, $a1, 0x80
c0007b0a: movz       $t2, $zero, $a0
c0007b0e: movz       $t1, $v0, $a0
c0007b12: move       $a0, $t2
c0007b14: andi       $t2, $a1, 0x2000
c0007b18: movn       $a0, $t1, $t2
c0007b1c: lui        $a3, 0x10
c0007b20: and        $t2, $a1, $a3
c0007b24: ori        $t1, $a0, 0x400
c0007b28: movn       $a0, $t1, $t2
c0007b2c: or16       $a0, $v1
c0007b2e: andi16     $v1, $a0, 8
c0007b30: addiu      $t2, $zero, 0x2080
c0007b34: addiu      $t1, $zero, 0x2000
c0007b38: movn       $t1, $t2, $v1
c0007b3c: movz       $v0, $zero, $v1
c0007b40: andi16     $v1, $a0, 0x80
c0007b42: movn       $v0, $t1, $v1
c0007b46: or16       $a3, $v0
c0007b48: andi       $v1, $a0, 0x400
c0007b4c: movn       $v0, $a3, $v1
c0007b50: andi       $t1, $a0, 0x10
c0007b54: ori        $a3, $v0, 0x100
c0007b58: andi       $v1, $a0, 0x200
c0007b5c: sw         $a0, 0x24c0($t0)
c0007b60: bnez16     $v1, 0x1e
c0007b62: movn       $v0, $a3, $t1
c0007b66: lui        $v1, 0x18
c0007b6a: addiu      $v1, $v1, 0x2180
c0007b6e: and16      $v0, $v1
c0007b70: lui        $v1, 0xffe7
c0007b74: ori        $v1, $v1, 0xde7f
c0007b78: and16      $a1, $v1
c0007b7a: or16       $v0, $a1
c0007b7c: jr16       $ra
c0007b7e: sw16       $v0, ($a2)
c0007b80: lui        $v1, 8
c0007b84: or16       $v0, $v1
c0007b86: lui        $v1, 0x18
c0007b8a: addiu      $v1, $v1, 0x2180
c0007b8e: and16      $v0, $v1
c0007b90: lui        $v1, 0xffe7
c0007b94: ori        $v1, $v1, 0xde7f
c0007b98: and16      $a1, $v1
c0007b9a: or16       $v0, $a1
c0007b9c: jr16       $ra
c0007b9e: sw16       $v0, ($a2)
c0007ba0: lw16       $v0, 4($a0)
c0007ba2: sltu       $v1, $v0, $a2
c0007ba6: bnezc      $v1, 0x9a
c0007baa: beqzc      $a2, 0x90
c0007bae: sll16      $v1, $a2, 3
c0007bb0: addius5    $v1, 2
c0007bb2: lui        $t4, 0xc1ff
c0007bb6: addiu      $v0, $a1, 2
c0007bba: lui        $t6, 0xcf80
c0007bbe: addu16     $a1, $a1, $v1
c0007bc0: b16        0x28
c0007bc2: ori        $t4, $t4, 0xfffc
c0007bc6: lhu        $v1, -2($v0)
c0007bca: or         $v1, $v1, $t6
c0007bce: lw16       $a3, ($v1)
c0007bd0: lw16       $v1, ($a0)
c0007bd2: addiur2    $v0, $v0, 8
c0007bd4: and        $t0, $v1, $t4
c0007bd8: movz       $t0, $zero, $v1
c0007bdc: sw         $a3, ($t0)
c0007be0: lw16       $v1, ($a0)
c0007be2: addiur2    $v1, $v1, 4
c0007be4: beq        $v0, $a1, 0x54
c0007be8: sw16       $v1, ($a0)
c0007bea: lhu16      $a3, ($v0)
c0007bec: beqzc      $a3, -0x2a
c0007bf0: lhu16      $v1, 2($v0)
c0007bf2: lhu        $t5, 4($v0)
c0007bf6: sltu       $t0, $t5, $v1
c0007bfa: bne        $t0, $zero, 0x56
c0007bfe: lhu        $t3, -2($v0)
c0007c02: or         $t0, $a3, $t6
c0007c06: or         $t3, $t3, $t6
c0007c0a: move       $a3, $zero
c0007c0c: sw         $v1, ($t0)
c0007c10: addiur2    $v1, $v1, 1
c0007c12: sltu       $t1, $t5, $v1
c0007c16: lw         $t2, ($t3)
c0007c1a: beqz       $t1, -0x12
c0007c1e: addu       $a3, $a3, $t2
c0007c22: lw16       $v1, ($a0)
c0007c24: addiur2    $v0, $v0, 8
c0007c26: and        $t0, $v1, $t4
c0007c2a: movz       $t0, $zero, $v1
c0007c2e: sw         $a3, ($t0)
c0007c32: lw16       $v1, ($a0)
c0007c34: addiur2    $v1, $v1, 4
c0007c36: bne        $v0, $a1, -0x50
c0007c3a: sw16       $v1, ($a0)
c0007c3c: lw16       $v0, 4($a0)
c0007c3e: subu16     $a2, $v0, $a2
c0007c40: jr16       $ra
c0007c42: sw16       $a2, 4($a0)
c0007c44: lw16       $v1, ($a0)
c0007c46: subu16     $v0, $a2, $v0
c0007c48: sll16      $v0, $v0, 2
c0007c4a: sw16       $a2, 4($a0)
c0007c4c: subu16     $v0, $v1, $v0
c0007c4e: sw16       $v0, ($a0)
c0007c50: b16        -0xa8
c0007c52: move       $v0, $a2
c0007c54: b16        -0x86
c0007c56: move       $a3, $zero
c0007c58: lui        $v0, 0xcf80
c0007c5c: lw         $t0, 0x160($v0)
c0007c60: lw         $t1, 0x164($v0)
c0007c64: xor        $v1, $t0, $t1
c0007c68: bgez       $v1, 0xa
c0007c6c: nop        
c0007c6e: lw         $t0, 0x160($v0)
c0007c72: lw         $t1, 0x164($v0)
c0007c76: addiur2    $v0, $a0, 1
c0007c78: sltu       $a0, $v0, $a0
c0007c7c: addu16     $a1, $a0, $a1
c0007c7e: andi       $a2, $t1, 0xffff
c0007c82: addu       $t0, $v0, $t0
c0007c86: addu16     $a2, $a1, $a2
c0007c88: sltu       $v0, $t0, $v0
c0007c8c: addu16     $a2, $v0, $a2
c0007c8e: lui        $a1, 0xcf80
c0007c92: lw         $v0, 0x160($a1)
c0007c96: lw         $v1, 0x164($a1)
c0007c9a: xor        $a0, $v0, $v1
c0007c9e: bgez       $a0, 0xc
c0007ca2: andi16     $v1, $v1, 0xffff
c0007ca4: lw         $v0, 0x160($a1)
c0007ca8: lw         $v1, 0x164($a1)
c0007cac: andi16     $v1, $v1, 0xffff
c0007cae: sltu       $a0, $v1, $a2
c0007cb2: bnezc      $a0, -0x24
c0007cb6: bne        $a2, $v1, 8
c0007cba: sltu       $v0, $v0, $t0
c0007cbe: bnezc      $v0, -0x30
c0007cc2: jrc        $ra
c0007cc4: lui        $v1, 0xc003
c0007cc8: move       $v0, $a0
c0007cca: addu16     $a1, $a1, $a2
c0007ccc: lw16       $a0, 0x24($a0)
c0007cce: lw         $v1, 0x24c4($v1)
c0007cd2: lw16       $a2, 0x10($a1)
c0007cd4: addiur2    $a0, $a0, 1
c0007cd6: andi16     $v1, $v1, 0x10
c0007cd8: sw16       $a0, 0x24($v0)
c0007cda: bnez16     $v1, 4
c0007cdc: sw16       $a2, 0x20($v0)
c0007cde: jrc        $ra
c0007ce0: lui        $a0, 0x7002
c0007ce4: addiu      $a0, $a0, 0x3013
c0007ce8: j          0x2088
c0007cec: move       $a1, $v0
c0007cee: nop        
c0007cf0: sltiu      $v0, $a2, 2
c0007cf4: addiu      $t4, $a1, 4
c0007cf8: addiu      $t0, $zero, 1
c0007cfc: beqz16     $v0, 0x10
c0007cfe: addiu      $t7, $zero, -1
c0007d02: b16        0x6e
c0007d04: nop        
c0007d06: addius5    $t0, 1
c0007d08: beq        $t0, $a2, 0x64
c0007d0c: addius5    $t4, 4
c0007d0e: addiu      $t2, $t0, -1
c0007d12: bltz       $t2, -0x10
c0007d16: sll        $v0, $t2, 2
c0007d1a: addiur2    $v1, $v0, 4
c0007d1c: addu16     $v1, $a1, $v1
c0007d1e: lw         $t5, ($v1)
c0007d22: addu16     $v0, $a1, $v0
c0007d24: lw         $t3, ($v0)
c0007d28: sll        $a3, $t5, 2
c0007d2c: addu16     $a3, $a0, $a3
c0007d2e: lw         $t6, ($a3)
c0007d32: lwxs       $t1, $t3($a0)
c0007d36: sltu       $t1, $t1, $t6
c0007d3a: beqz       $t1, -0x38
c0007d3e: move       $t6, $t4
c0007d40: addius5    $t2, -1
c0007d42: sw         $t5, ($v0)
c0007d46: beq        $t2, $t7, -0x44
c0007d4a: sw         $t3, ($v1)
c0007d4e: lw         $t3, -8($t6)
c0007d52: lw         $t8, ($a3)
c0007d56: addius5    $v0, -4
c0007d58: addius5    $v1, -4
c0007d5a: lwxs       $t1, $t3($a0)
c0007d5e: sltu       $t1, $t1, $t8
c0007d62: bne        $t1, $zero, -0x26
c0007d66: addius5    $t6, -4
c0007d68: addius5    $t0, 1
c0007d6a: bne        $t0, $a2, -0x60
c0007d6e: addius5    $t4, 4
c0007d70: jrc        $ra
c0007d72: jrc        $ra
c0007d74: lui        $t2, 0xc003
c0007d78: addiu      $t2, $t2, 0x24c0
c0007d7c: lw         $a3, 0x28($t2)
c0007d80: addiusp    -0x20
c0007d82: move       $v0, $zero
c0007d84: swm16      $s0, $s1, $s2, $ra, 0x10($sp)
c0007d86: move       $s0, $a0
c0007d88: move       $s2, $a1
c0007d8a: move       $s1, $a2
c0007d8c: bnez16     $a3, 0x12
c0007d8e: addiu      $a0, $zero, 0xc7
c0007d92: b16        0xac
c0007d94: nop        
c0007d96: addiur2    $v0, $v0, 1
c0007d98: beq        $v0, $a0, 0xe
c0007d9c: sb         $v1, 0xe8($t0)
c0007da0: addu16     $v1, $s1, $v0
c0007da2: lbu16      $v1, ($v1)
c0007da4: bnez16     $v1, -0x10
c0007da6: addu       $t0, $a3, $v0
c0007daa: addu16     $v0, $a3, $v0
c0007dac: sb         $zero, 0xe8($v0)
c0007db0: lbu16      $v0, ($s0)
c0007db2: beqz       $v0, 0x98
c0007db6: move       $v1, $zero
c0007db8: addiur2    $v1, $v1, 1
c0007dba: addu       $t1, $s0, $v1
c0007dbe: lbu        $v0, ($t1)
c0007dc2: bnez16     $v0, -0xa
c0007dc4: addiur2    $v1, $v1, 1
c0007dc6: addiur2    $v1, $v1, -1
c0007dc8: sltiu      $v0, $v1, 0xc8
c0007dcc: bne        $v0, $zero, 0x7e
c0007dd0: addiu      $t0, $v1, -0xc8
c0007dd4: addu       $t0, $s0, $t0
c0007dd8: andi       $a0, $t0, 3
c0007ddc: bne        $a0, $zero, 0xac
c0007de0: addiu      $v0, $a3, 0x20
c0007de4: addiu      $a0, $v1, -0xc4
c0007de8: addiu      $a1, $a3, 0x24
c0007dec: addu16     $a0, $s0, $a0
c0007dee: sltu       $a1, $t0, $a1
c0007df2: sltu       $a0, $v0, $a0
c0007df6: xori       $a1, $a1, 1
c0007dfa: xori       $a0, $a0, 1
c0007dfe: or16       $a0, $a1
c0007e00: beqz       $a0, 0x88
c0007e04: addiu      $a1, $a3, 0xe4
c0007e08: move       $v1, $t0
c0007e0a: lw16       $a0, ($v1)
c0007e0c: addiur2    $v0, $v0, 4
c0007e0e: addiur2    $v1, $v1, 4
c0007e10: bne        $v0, $a1, -0xa
c0007e14: sw         $a0, -4($v0)
c0007e18: lbu        $v0, -4($t1)
c0007e1c: sb         $v0, 0xe4($a3)
c0007e20: lbu        $v0, -3($t1)
c0007e24: sb         $v0, 0xe5($a3)
c0007e28: lbu        $v0, -2($t1)
c0007e2c: sb         $zero, 0xe7($a3)
c0007e30: sb         $v0, 0xe6($a3)
c0007e34: lw         $v0, 4($t2)
c0007e38: andi16     $v0, $v0, 2
c0007e3a: bnez16     $v0, 0x3e
c0007e3c: sw         $s2, 0x1b0($a3)
c0007e40: movep      $a1, $a2, $s1, $s0
c0007e42: jals       0x54c
c0007e46: move       $a2, $s2
c0007e48: move       $v0, $zero
c0007e4a: lwm16      $s0, $s1, $s2, $ra, 0x10($sp)
c0007e4c: jraddiusp  0x20
c0007e4e: move       $v0, $zero
c0007e50: b16        0xe
c0007e52: addiu      $a1, $zero, 0xc7
c0007e56: addiur2    $v0, $v0, 1
c0007e58: beq        $v0, $a1, 0xc
c0007e5c: sb         $v1, 0x20($a0)
c0007e60: addu16     $v1, $s0, $v0
c0007e62: lbu16      $v1, ($v1)
c0007e64: bnez16     $v1, -0x10
c0007e66: addu16     $a0, $a3, $v0
c0007e68: addu16     $v0, $a3, $v0
c0007e6a: sb         $zero, 0x20($v0)
c0007e6e: lw         $v0, 4($t2)
c0007e72: andi16     $v0, $v0, 2
c0007e74: beqz16     $v0, -0x36
c0007e76: sw         $s2, 0x1b0($a3)
c0007e7a: lui        $a0, 0x7001
c0007e7e: addiu      $a0, $a0, 0x1018
c0007e82: jals       0x1e90
c0007e86: move       $a1, $s2
c0007e88: b16        -0x4a
c0007e8a: nop        
c0007e8c: move       $v0, $zero
c0007e8e: addiu      $a2, $zero, 0xc7
c0007e92: addu       $t0, $v0, $v1
c0007e96: addu       $t0, $s0, $t0
c0007e9a: lbu        $a1, -0xc8($t0)
c0007e9e: addu16     $a0, $a3, $v0
c0007ea0: addiur2    $v0, $v0, 1
c0007ea2: bne        $v0, $a2, -0x14
c0007ea6: sb         $a1, 0x20($a0)
c0007eaa: b16        -0x78
c0007eac: sb         $zero, 0xe7($a3)
c0007eb0: addiusp    -0x28
c0007eb2: swm16      $s0, $s1, $ra, 0x1c($sp)
c0007eb4: lui        $s1, 0xc003
c0007eb8: addiu      $s1, $s1, 0x24c0
c0007ebc: lw16       $s0, 0x2c($s1)
c0007ebe: beqz       $s0, 0x202
c0007ec2: move       $v0, $zero
c0007ec4: lw         $t8, 0xdd0($s0)
c0007ec8: addiu      $t1, $zero, 0xc7
c0007ecc: andi       $t8, $t8, 7
c0007ed0: sll        $t7, $t8, 4
c0007ed4: sll        $t8, $t8, 6
c0007ed8: subu       $v1, $t8, $t7
c0007edc: sll        $t3, $v1, 3
c0007ee0: addu       $t3, $v1, $t3
c0007ee4: b16        0xe
c0007ee6: addu       $t3, $s0, $t3
c0007eea: addiur2    $v0, $v0, 1
c0007eec: beq        $v0, $t1, 0xe
c0007ef0: sb         $v1, 0x130($t0)
c0007ef4: addu16     $v1, $a2, $v0
c0007ef6: lbu16      $v1, ($v1)
c0007ef8: bnez16     $v1, -0x10
c0007efa: addu       $t0, $t3, $v0
c0007efe: subu       $v1, $t8, $t7
c0007f02: sll16      $a2, $v1, 3
c0007f04: addu16     $v1, $v1, $a2
c0007f06: addu16     $v1, $s0, $v1
c0007f08: addu16     $v0, $v1, $v0
c0007f0a: sb         $zero, 0x130($v0)
c0007f0e: lbu16      $v0, ($a0)
c0007f10: beqz       $v0, 0x160
c0007f14: move       $t4, $zero
c0007f16: addius5    $t4, 1
c0007f18: addu       $v0, $a0, $t4
c0007f1c: lbu16      $v0, ($v0)
c0007f1e: bnez16     $v0, -8
c0007f20: addius5    $t4, 1
c0007f22: addius5    $t4, -1
c0007f24: sltiu      $v0, $t4, 0xc8
c0007f28: bne        $v0, $zero, 0x148
c0007f2c: addiu      $t5, $t4, -0xc8
c0007f30: addu       $t5, $a0, $t5
c0007f34: move       $v0, $zero
c0007f36: move       $a2, $zero
c0007f38: move       $v1, $zero
c0007f3a: addiu      $t6, $zero, 0xc7
c0007f3e: addu       $t0, $v1, $t4
c0007f42: addu       $t0, $a0, $t0
c0007f46: lbu        $t2, -0xc8($t0)
c0007f4a: addu       $t0, $t3, $v1
c0007f4e: srl        $t1, $v0, 0x18
c0007f52: sll16      $a2, $a2, 0
c0007f54: sb         $t2, 0x68($t0)
c0007f58: sll16      $v0, $v0, 0
c0007f5a: addiur2    $v1, $v1, 1
c0007f5c: lbu        $t0, ($t5)
c0007f60: or         $a2, $t1, $a2
c0007f64: bne        $v1, $t6, -0x2a
c0007f68: or         $v0, $t0, $v0
c0007f6c: subu       $v1, $t8, $t7
c0007f70: sll16      $a0, $v1, 3
c0007f72: addu16     $v1, $v1, $a0
c0007f74: addu16     $v1, $s0, $v1
c0007f76: sb         $zero, 0x12f($v1)
c0007f7a: subu       $v1, $t8, $t7
c0007f7e: sll16      $a0, $v1, 3
c0007f80: addu16     $v1, $v1, $a0
c0007f82: addu16     $v1, $s0, $v1
c0007f84: lw         $a0, -0xda8($gp)
c0007f88: sw         $a1, 0x1f8($v1)
c0007f8c: lw         $t0, -0xc3c($gp)
c0007f90: lw         $v1, 0x2800($a0)
c0007f94: bne        $t0, $v1, 0x15c
c0007f98: andi       $t0, $v1, 0xff
c0007f9c: lui        $v1, 0xcf80
c0007fa0: lw         $t0, 0x160($v1)
c0007fa4: lw         $t1, 0x164($v1)
c0007fa8: xor        $a0, $t0, $t1
c0007fac: bltz       $a0, 0x136
c0007fb0: nop        
c0007fb2: lw         $t2, -0xc54($gp)
c0007fb6: lw         $v1, -0xc48($gp)
c0007fba: lw         $a0, -0xc50($gp)
c0007fbe: lw         $t3, -0xc4c($gp)
c0007fc2: subu       $t2, $t0, $t2
c0007fc6: mult       $v1, $t2
c0007fca: andi       $t1, $t1, 0xffff
c0007fce: sltu       $v1, $t0, $t2
c0007fd2: subu       $a0, $t1, $a0
c0007fd6: subu16     $a0, $a0, $v1
c0007fd8: madd       $t3, $a0
c0007fdc: subu       $t7, $t8, $t7
c0007fe0: mflo       $v1
c0007fe2: multu      $t3, $t2
c0007fe6: mfhi       $t3
c0007fe8: mflo       $t2
c0007fea: addu       $t3, $v1, $t3
c0007fee: sll        $v1, $t3, 0xc
c0007ff2: srl        $a0, $t2, 0x14
c0007ff6: or16       $a0, $v1
c0007ff8: sll        $v1, $t7, 3
c0007ffc: addu       $t7, $t7, $v1
c0008000: addu       $v1, $s0, $t7
c0008004: srl        $t2, $t3, 0x14
c0008008: swp        $t0, 0x50($v1)
c000800c: lw         $t0, -0xc64($gp)
c0008010: lw         $t3, -0xc60($gp)
c0008014: lw         $t1, 4($s1)
c0008018: sw         $a3, 0x60($v1)
c000801c: addu       $t0, $a0, $t0
c0008020: sltu       $a0, $t0, $a0
c0008024: addu       $t2, $t2, $t3
c0008028: addu       $a0, $a0, $t2
c000802c: andi       $t1, $t1, 2
c0008030: sw         $t0, 0x58($v1)
c0008034: bne        $t1, $zero, 0x98
c0008038: sw         $a0, 0x5c($v1)
c000803c: lui        $a0, 0xbfc0
c0008040: li16       $v0, 1
c0008042: sw         $v0, 0x1800($a0)
c0008046: ehb        
c000804a: sync       0
c000804e: lw16       $v0, 0x24($s1)
c0008050: lw         $v1, 0xdd0($s0)
c0008054: lw16       $a1, 0x2c($s1)
c0008056: lw         $a0, 0x1800($a0)
c000805a: ori        $v0, $v0, 0x40
c000805e: sw16       $v0, 0x24($s1)
c0008060: addiur2    $v1, $v1, 1
c0008062: lui        $a0, 0xcf80
c0008066: lw16       $a0, 0x20($a0)
c0008068: sw         $v1, 0xdd0($s0)
c000806c: sw         $v0, 0xde8($a1)
c0008070: lwm16      $s0, $s1, $ra, 0x1c($sp)
c0008072: jraddiusp  0x28
c0008074: move       $v0, $zero
c0008076: move       $a2, $zero
c0008078: move       $v1, $zero
c000807a: b16        0x1a
c000807c: addiu      $t6, $zero, 0xc7
c0008080: sb         $t0, 0x68($t5)
c0008084: addiur2    $v1, $v1, 1
c0008086: or         $a2, $t4, $t2
c000808a: lbu16      $v0, ($a0)
c000808c: addiur2    $a0, $a0, 1
c000808e: beq        $v1, $t6, 0x1c
c0008092: or         $v0, $v0, $t1
c0008096: lbu        $t0, ($a0)
c000809a: addu       $t5, $t3, $v1
c000809e: srl        $t4, $v0, 0x18
c00080a2: sll        $t2, $a2, 8
c00080a6: bne        $t0, $zero, -0x2a
c00080aa: sll        $t1, $v0, 8
c00080ae: subu       $a0, $t8, $t7
c00080b2: sll        $t0, $a0, 3
c00080b6: addu       $a0, $a0, $t0
c00080ba: addu16     $a0, $s0, $a0
c00080bc: addu16     $v1, $a0, $v1
c00080be: b16        -0x146
c00080c0: sb         $zero, 0x68($v1)
c00080c4: lw16       $v0, 0x24($s1)
c00080c6: ori        $v0, $v0, 0x40
c00080ca: sw16       $v0, 0x24($s1)
c00080cc: lwm16      $s0, $s1, $ra, 0x1c($sp)
c00080ce: jraddiusp  0x28
c00080d0: sw         $a3, 0x10($sp)
c00080d2: lui        $a0, 0x7004
c00080d6: addiu      $a0, $a0, 0x109f
c00080da: jals       0x24d8
c00080de: move       $a3, $v0
c00080e0: b16        -0xa2
c00080e2: lui        $a0, 0xbfc0
c00080e6: lw         $t0, 0x160($v1)
c00080ea: lw         $t1, 0x164($v1)
c00080ee: b16        -0x13a
c00080f0: lw         $t2, -0xc54($gp)
c00080f4: sll        $t1, $t0, 3
c00080f8: sll        $t0, $t0, 5
c00080fc: addu       $t0, $t1, $t0
c0008100: addu       $a0, $a0, $t0
c0008104: addiu      $t1, $a0, 0x20
c0008108: addiu      $t0, $gp, -0xc64
c000810c: lw         $t5, ($a0)
c0008110: lw         $t4, 4($a0)
c0008114: lw         $t3, 8($a0)
c0008118: lw         $t2, 0xc($a0)
c000811c: addiur2    $a0, $a0, 0x10
c000811e: sw         $t5, ($t0)
c0008122: sw         $t4, 4($t0)
c0008126: sw         $t3, 8($t0)
c000812a: sw         $t2, 0xc($t0)
c000812e: bne        $a0, $t1, -0x26
c0008132: addiu      $t0, $t0, 0x10
c0008136: lw         $t1, ($a0)
c000813a: lw16       $a0, 4($a0)
c000813c: sw         $t1, ($t0)
c0008140: sw         $a0, 4($t0)
c0008144: b16        -0x1aa
c0008146: sw         $v1, -0xc3c($gp)
c000814a: nop        
c000814c: addiusp    -0x20
c000814e: swm16      $s0, $s1, $s2, $ra, 0x10($sp)
c0008150: lw16       $s1, 0x30($a1)
c0008152: blez       $s1, 0x5e
c0008156: move       $s0, $a1
c0008158: lw16       $v0, ($a0)
c000815a: li16       $v1, 2
c000815c: beq        $v0, $v1, 0xb6
c0008160: li16       $v1, 3
c0008162: beq        $v0, $v1, 0x130
c0008166: li16       $v1, 4
c0008168: bne        $v0, $v1, 0x60
c000816c: lui        $v0, 0xc003
c0008170: lw         $v0, 0x28f4($v0)
c0008174: lw         $s2, 0x90($a1)
c0008178: lw16       $a0, ($v0)
c000817a: lw16       $a1, 8($v0)
c000817c: lw16       $v1, 4($v0)
c000817e: addu16     $a0, $a0, $a1
c0008180: addiur2    $a0, $a0, 1
c0008182: addiur2    $v0, $a1, 1
c0008184: subu16     $v1, $a0, $v1
c0008186: and16      $v1, $a1
c0008188: srl16      $v0, $v0, 1
c000818a: sltu       $v0, $v0, $v1
c000818e: bnezc      $v0, 0x3a
c0008192: jals       0x8b48
c0008196: move       $a0, $zero
c0008198: lui        $v1, 0x2abc
c000819c: addiu      $v1, $v1, 0x6b
c00081a0: sw16       $v1, ($v0)
c00081a2: li16       $v1, 5
c00081a4: sw16       $v1, 8($v0)
c00081a6: sw         $s2, 0xc($v0)
c00081aa: sw16       $s1, 0x10($v0)
c00081ac: jals       0x8bc8
c00081b0: move       $a0, $zero
c00081b2: sw16       $zero, 0x30($s0)
c00081b4: lw16       $s1, 0x34($s0)
c00081b6: bgtz       $s1, 0x96
c00081ba: lui        $v0, 0xc003
c00081be: lw16       $s1, 0x38($s0)
c00081c0: bgtz       $s1, 0xc
c00081c4: lui        $v0, 0xc003
c00081c8: sb         $zero, 0x2c($s0)
c00081cc: lwm16      $s0, $s1, $s2, $ra, 0x10($sp)
c00081ce: jraddiusp  0x20
c00081d0: lw         $v0, 0x28f4($v0)
c00081d4: lw         $s2, 0x90($s0)
c00081d8: lw16       $a1, 8($v0)
c00081da: lw16       $a0, ($v0)
c00081dc: lw16       $v1, 4($v0)
c00081de: addiur2    $v0, $a1, 1
c00081e0: addu16     $a0, $a0, $a1
c00081e2: addiur2    $a0, $a0, 1
c00081e4: subu16     $v1, $a0, $v1
c00081e6: and16      $v1, $a1
c00081e8: srl16      $v0, $v0, 1
c00081ea: sltu       $v0, $v0, $v1
c00081ee: bnezc      $v0, -0x26
c00081f2: jals       0x8b48
c00081f6: move       $a0, $zero
c00081f8: lui        $v1, 0x2abc
c00081fc: addiu      $v1, $v1, 0x6b
c0008200: sw16       $v1, ($v0)
c0008202: li16       $v1, 1
c0008204: sw16       $v1, 8($v0)
c0008206: sw         $s2, 0xc($v0)
c000820a: sw16       $s1, 0x10($v0)
c000820c: jals       0x8bc8
c0008210: move       $a0, $zero
c0008212: b16        -0x4c
c0008214: sw16       $zero, 0x38($s0)
c0008216: lui        $v0, 0xc003
c000821a: lw         $v0, 0x28f4($v0)
c000821e: lw         $s2, 0x90($a1)
c0008222: lw16       $a0, ($v0)
c0008224: lw16       $a1, 8($v0)
c0008226: lw16       $v1, 4($v0)
c0008228: addu16     $a0, $a0, $a1
c000822a: addiur2    $a0, $a0, 1
c000822c: addiur2    $v0, $a1, 1
c000822e: subu16     $v1, $a0, $v1
c0008230: and16      $v1, $a1
c0008232: srl16      $v0, $v0, 1
c0008234: sltu       $v0, $v0, $v1
c0008238: bnezc      $v0, -0x70
c000823c: jals       0x8b48
c0008240: move       $a0, $zero
c0008242: lui        $v1, 0x2abc
c0008246: addiu      $v1, $v1, 0x6b
c000824a: sw16       $v1, ($v0)
c000824c: b16        -0xaa
c000824e: li16       $v1, 3
c0008250: lw         $v0, 0x28f4($v0)
c0008254: lw         $s2, 0x90($s0)
c0008258: lw16       $a1, 8($v0)
c000825a: lw16       $a0, ($v0)
c000825c: lw16       $v1, 4($v0)
c000825e: addiur2    $v0, $a1, 1
c0008260: addu16     $a0, $a0, $a1
c0008262: addiur2    $a0, $a0, 1
c0008264: subu16     $v1, $a0, $v1
c0008266: and16      $v1, $a1
c0008268: srl16      $v0, $v0, 1
c000826a: sltu       $v0, $v0, $v1
c000826e: bnezc      $v0, -0xa6
c0008272: jals       0x8b48
c0008276: move       $a0, $zero
c0008278: lui        $v1, 0x2abc
c000827c: addiu      $v1, $v1, 0x6b
c0008280: sw16       $v1, ($v0)
c0008282: li16       $v1, 2
c0008284: sw16       $v1, 8($v0)
c0008286: sw         $s2, 0xc($v0)
c000828a: sw16       $s1, 0x10($v0)
c000828c: jals       0x8bc8
c0008290: move       $a0, $zero
c0008292: b16        -0xd6
c0008294: sw16       $zero, 0x34($s0)
c0008296: lui        $v0, 0xc003
c000829a: lw         $v0, 0x28f4($v0)
c000829e: lw         $s2, 0x90($a1)
c00082a2: lw16       $a0, ($v0)
c00082a4: lw16       $a1, 8($v0)
c00082a6: lw16       $v1, 4($v0)
c00082a8: addu16     $a0, $a0, $a1
c00082aa: addiur2    $a0, $a0, 1
c00082ac: addiur2    $v0, $a1, 1
c00082ae: subu16     $v1, $a0, $v1
c00082b0: and16      $v1, $a1
c00082b2: srl16      $v0, $v0, 1
c00082b4: sltu       $v0, $v0, $v1
c00082b8: bnezc      $v0, -0xf0
c00082bc: jals       0x8b48
c00082c0: move       $a0, $zero
c00082c2: lui        $v1, 0x2abc
c00082c6: addiu      $v1, $v1, 0x6b
c00082ca: sw16       $v1, ($v0)
c00082cc: b16        -0x12a
c00082ce: li16       $v1, 4
c00082d0: lui        $v1, 0xc003
c00082d4: addiu      $v1, $v1, 0x24c0
c00082d8: lw         $a1, 0x48($v1)
c00082dc: lui        $a0, 0xc003
c00082e0: addiu      $a0, $a0, 0x2508
c00082e4: beq        $a1, $a0, 4
c00082e8: li16       $v0, 1
c00082ea: jrc        $ra
c00082ec: lw         $a0, 0x4c($v1)
c00082f0: bne        $a0, $a1, -0xa
c00082f4: lui        $a0, 0xc003
c00082f8: lw         $a1, 0x68($v1)
c00082fc: addiu      $a0, $a0, 0x2528
c0008300: bne        $a1, $a0, -0x1a
c0008304: nop        
c0008306: lw         $a0, 0x6c($v1)
c000830a: bne        $a0, $a1, -0x24
c000830e: lui        $a0, 0xc003
c0008312: lw         $a1, 0x88($v1)
c0008316: addiu      $a0, $a0, 0x2548
c000831a: bne        $a1, $a0, -0x34
c000831e: nop        
c0008320: lw         $a0, 0x8c($v1)
c0008324: bne        $a0, $a1, -0x3e
c0008328: lui        $a0, 0xc003
c000832c: lw         $a1, 0xa8($v1)
c0008330: addiu      $a0, $a0, 0x2568
c0008334: bne        $a1, $a0, -0x4e
c0008338: nop        
c000833a: lw         $a0, 0xac($v1)
c000833e: bne        $a0, $a1, -0x58
c0008342: lui        $a0, 0xc003
c0008346: lw         $a1, 0xc8($v1)
c000834a: addiu      $a0, $a0, 0x2588
c000834e: bne        $a1, $a0, -0x68
c0008352: nop        
c0008354: lw         $v0, 0xcc($v1)
c0008358: subu16     $v0, $v0, $a1
c000835a: jr16       $ra
c000835c: sltu       $v0, $zero, $v0
c0008360: lui        $v0, 0x3e00
c0008364: addius5    $v0, 3
c0008366: and16      $v0, $a0
c0008368: jr16       $ra
c000836a: sltiu      $v0, $v0, 1
c000836e: nop        
c0008370: addiusp    -0x38
c0008372: swm16      $s0, $s1, $s2, $s3, $ra, -0x1c($sp)
c0008374: sll        $s2, $a0, 0x19
c0008378: lui        $s0, 0xc1fe
c000837c: addu       $s0, $s2, $s0
c0008380: lw16       $a3, ($s0)
c0008382: lui        $v1, 0x3e00
c0008386: addius5    $v1, 3
c0008388: move       $s1, $a0
c000838a: and        $v0, $a3, $v1
c000838e: lw         $t3, 4($s0)
c0008392: lw         $t2, 0xc($s0)
c0008396: bnez16     $v0, 0x22
c0008398: lw         $t1, 0x10($s0)
c000839c: and        $v0, $t3, $v1
c00083a0: bnez16     $v0, 0x1c
c00083a2: lui        $v0, 0xc003
c00083a6: and        $v0, $t2, $v1
c00083aa: bnez16     $v0, 0x12
c00083ac: lui        $v0, 0xc003
c00083b0: and        $v1, $t1, $v1
c00083b4: beqz16     $v1, 0x2e
c00083b6: lui        $a0, 0xc003
c00083ba: lui        $v0, 0xc003
c00083be: lw         $v1, 0x24c4($v0)
c00083c2: andi16     $v1, $v1, 2
c00083c4: bnez16     $v1, 0xa
c00083c6: lui        $a0, 0x7006
c00083ca: move       $v0, $zero
c00083cc: lwm16      $s0, $s1, $s2, $s3, $ra, -0x1c($sp)
c00083ce: jraddiusp  0x38
c00083d0: sw         $t3, 0x10($sp)
c00083d2: sw         $t2, 0x14($sp)
c00083d4: sw         $t1, 0x18($sp)
c00083d6: movep      $a1, $a2, $s1, $zero
c00083d8: jal        0x2748
c00083dc: addiu      $a0, $a0, 0x109a
c00083e0: b16        -0x16
c00083e2: move       $v0, $zero
c00083e4: addiu      $s3, $a0, 0x24c0
c00083e8: lw         $v0, 4($s3)
c00083ec: andi16     $v0, $v0, 2
c00083ee: bnez16     $v0, 0x6c
c00083f0: lui        $a0, 0x7006
c00083f4: lw         $t4, 8($s0)
c00083f8: lui        $v1, 0xc1ff
c00083fc: ori        $v0, $v1, 0xfffc
c0008400: and        $a1, $t2, $v0
c0008404: and        $t0, $a3, $v0
c0008408: and        $a2, $t3, $v0
c000840c: and        $t5, $t4, $v0
c0008410: and        $v1, $t1, $v0
c0008414: addu       $a1, $a1, $s2
c0008418: addiu      $s1, $s1, 0x100
c000841c: addu       $v0, $v1, $s2
c0008420: addu       $t0, $t0, $s2
c0008424: sll16      $s1, $s1, 2
c0008426: addu       $a2, $a2, $s2
c000842a: addu       $t5, $s2, $t5
c000842e: move       $v1, $a1
c0008430: addu       $a0, $s3, $s1
c0008434: movz       $v0, $zero, $t1
c0008438: movz       $t0, $zero, $a3
c000843c: movz       $a2, $zero, $t3
c0008440: movz       $t5, $zero, $t4
c0008444: movz       $v1, $zero, $t2
c0008448: sw16       $v0, 0x38($a0)
c000844a: sw         $t0, 0x28($a0)
c000844e: li16       $v0, 1
c0008450: sw16       $a2, 0x2c($a0)
c0008452: sw         $t5, 0x30($a0)
c0008456: sw16       $v1, 0x34($a0)
c0008458: lwm16      $s0, $s1, $s2, $s3, $ra, -0x1c($sp)
c000845a: jraddiusp  0x38
c000845c: sw         $t3, 0x10($sp)
c000845e: sw         $t2, 0x14($sp)
c0008460: sw         $t1, 0x18($sp)
c0008462: addiu      $a0, $a0, 0x109a
c0008466: move       $a1, $s1
c0008468: jals       0x2748
c000846c: li16       $a2, 1
c000846e: lw16       $a3, ($s0)
c0008470: lw         $t3, 4($s0)
c0008474: lw         $t2, 0xc($s0)
c0008478: b16        -0x86
c000847a: lw         $t1, 0x10($s0)
c000847e: nop        
c0008480: sll        $a0, $a0, 0x19
c0008484: lui        $v0, 0xc1fd
c0008488: jr16       $ra
c000848a: addu16     $v0, $a0, $v0
c000848c: sll        $a0, $a0, 0x19
c0008490: lui        $v0, 0xc1fe
c0008494: jr16       $ra
c0008496: addu16     $v0, $a0, $v0
c0008498: jr16       $ra
c000849a: lui        $v0, 0xc1ff
c000849e: nop        
c00084a0: lw         $v0, -0xda8($gp)
c00084a4: lw         $a1, -0xc3c($gp)
c00084a8: lw         $v1, 0x2800($v0)
c00084ac: bne        $a1, $v1, 0x84
c00084b0: andi16     $a1, $v1, 0xff
c00084b2: lui        $v0, 0xcf80
c00084b6: lw         $t0, 0x160($v0)
c00084ba: lw         $t1, 0x164($v0)
c00084be: xor        $v1, $t0, $t1
c00084c2: bgez       $v1, 0x10
c00084c6: lw         $a2, -0xc54($gp)
c00084ca: lw         $t0, 0x160($v0)
c00084ce: lw         $t1, 0x164($v0)
c00084d2: lw         $a2, -0xc54($gp)
c00084d6: lw         $v1, -0xc48($gp)
c00084da: lw         $a1, -0xc50($gp)
c00084de: lw         $v0, -0xc4c($gp)
c00084e2: subu       $a2, $t0, $a2
c00084e6: mult       $v1, $a2
c00084ea: andi       $t2, $t1, 0xffff
c00084ee: sltu       $v1, $t0, $a2
c00084f2: subu       $a1, $t2, $a1
c00084f6: subu16     $a1, $a1, $v1
c00084f8: madd       $v0, $a1
c00084fc: mflo       $v1
c00084fe: multu      $v0, $a2
c0008502: mfhi       $a3
c0008504: addu16     $a3, $v1, $a3
c0008506: mflo       $a2
c0008508: sll        $v0, $a3, 0xc
c000850c: srl        $v1, $a2, 0x14
c0008510: or16       $v1, $v0
c0008512: beqz16     $a0, 0xc
c0008514: srl        $a1, $a3, 0x14
c0008518: sw         $t0, ($a0)
c000851c: sw         $t2, 4($a0)
c0008520: lw         $v0, -0xc64($gp)
c0008524: lw         $a0, -0xc60($gp)
c0008528: addu16     $v0, $v1, $v0
c000852a: sltu       $v1, $v0, $v1
c000852e: addu16     $a0, $a1, $a0
c0008530: jr16       $ra
c0008532: addu16     $v1, $v1, $a0
c0008534: sll16      $a2, $a1, 3
c0008536: sll16      $a1, $a1, 5
c0008538: addu16     $a1, $a2, $a1
c000853a: addu16     $v0, $v0, $a1
c000853c: addiu      $a2, $v0, 0x20
c0008540: addiu      $a1, $gp, -0xc64
c0008544: lw         $t2, ($v0)
c0008548: lw         $t1, 4($v0)
c000854c: lw         $t0, 8($v0)
c0008550: lw16       $a3, 0xc($v0)
c0008552: addiur2    $v0, $v0, 0x10
c0008554: sw         $t2, ($a1)
c0008558: sw         $t1, 4($a1)
c000855c: sw         $t0, 8($a1)
c0008560: sw16       $a3, 0xc($a1)
c0008562: bne        $v0, $a2, -0x22
c0008566: addiur2    $a1, $a1, 0x10
c0008568: lw16       $a2, ($v0)
c000856a: lw16       $v0, 4($v0)
c000856c: sw16       $a2, ($a1)
c000856e: sw16       $v0, 4($a1)
c0008570: b16        -0xc0
c0008572: sw         $v1, -0xc3c($gp)
c0008576: nop        
c0008578: addiusp    -0x20
c000857a: swm16      $s0, $s1, $ra, 0x14($sp)
c000857c: lui        $s0, 0xc003
c0008580: addiu      $s0, $s0, 0x24c0
c0008584: lw16       $v0, 4($s0)
c0008586: andi16     $v0, $v0, 2
c0008588: bnez16     $v0, 0x28
c000858a: move       $s1, $a0
c000858c: lui        $v0, 0x1062
c0008590: addiu      $v0, $v0, 0x4dd3
c0008594: multu      $s1, $v0
c0008598: lw16       $v1, 8($s0)
c000859a: sw         $s1, 0x654($s0)
c000859e: mfhi       $v0
c00085a0: ext        $v1, $v1, 0x1a, 1
c00085a4: srl        $v0, $v0, 0xe
c00085a8: bnez16     $v1, 0x38
c00085aa: sw         $v0, 0x64c($s0)
c00085ae: lwm16      $s0, $s1, $ra, 0x14($sp)
c00085b0: jraddiusp  0x20
c00085b2: lui        $a0, 0x7001
c00085b6: addiu      $a0, $a0, 0x105d
c00085ba: jals       0x1e90
c00085be: move       $a1, $s1
c00085c0: lui        $v0, 0x1062
c00085c4: addiu      $v0, $v0, 0x4dd3
c00085c8: multu      $s1, $v0
c00085cc: lw16       $v1, 8($s0)
c00085ce: sw         $s1, 0x654($s0)
c00085d2: mfhi       $v0
c00085d4: ext        $v1, $v1, 0x1a, 1
c00085d8: srl        $v0, $v0, 0xe
c00085dc: beqz16     $v1, -0x30
c00085de: sw         $v0, 0x64c($s0)
c00085e2: movep      $a1, $a2, $s1, $zero
c00085e4: li16       $a0, 1
c00085e6: lwm16      $s0, $s1, $ra, 0x14($sp)
c00085e8: j          0x40b4
c00085ec: addiusp    0x20
c00085ee: nop        
c00085f0: addiusp    -0x28
c00085f2: move       $v1, $a0
c00085f4: swm32      $s0, $s1, $s2, $s3, $s4, $ra, 0x10($sp)
c00085f8: beqz16     $a1, 0xa
c00085fa: lw         $s2, -0x1518($gp)
c00085fe: lui        $v1, 0x8000
c0008602: or16       $v1, $a0
c0008604: lw         $v0, 0xddc($s2)
c0008608: sw         $v1, 0xdd4($s2)
c000860c: sw         $a2, 0xdd8($s2)
c0008610: addiur2    $v0, $v0, 1
c0008612: sw         $v0, 0xddc($s2)
c0008616: addiu      $v0, $zero, 0x130
c000861a: beq        $a0, $v0, 0xb4
c000861e: addiu      $v0, $zero, 0x100
c0008622: lui        $t3, 1
c0008626: addiu      $t3, $t3, 0x312d
c000862a: lui        $a3, 0xcf80
c000862e: lw         $v0, 0x160($a3)
c0008632: lw         $v1, 0x164($a3)
c0008636: xor        $t0, $v0, $v1
c000863a: bgez       $t0, 0x10
c000863e: move       $t5, $v0
c0008640: lw         $v0, 0x160($a3)
c0008644: lw         $v1, 0x164($a3)
c0008648: lui        $a3, 0xcf80
c000864c: move       $t5, $v0
c000864e: andi       $t4, $v1, 0xffff
c0008652: or16       $a3, $a0
c0008654: lui        $t1, 0xcf80
c0008658: lw16       $v0, ($a3)
c000865a: and16      $v0, $a2
c000865c: beq        $a1, $v0, 0x80
c0008660: addiu      $t0, $t1, 0x12b0
c0008664: lw         $v0, 0x12b0($t1)
c0008668: andi16     $v0, $v0, 1
c000866a: bnez16     $v0, 0x3c
c000866c: lw         $v0, -0x1540($gp)
c0008670: lw         $v0, -0x1150($t0)
c0008674: lw         $v1, -0x114c($t0)
c0008678: xor        $t2, $v0, $v1
c000867c: bgez       $t2, 0xa
c0008680: nop        
c0008682: lw         $v0, -0x1150($t0)
c0008686: lw         $v1, -0x114c($t0)
c000868a: subu       $t0, $v0, $t5
c000868e: andi16     $v1, $v1, 0xffff
c0008690: sltu       $v0, $v0, $t0
c0008694: subu       $v1, $v1, $t4
c0008698: bne        $v1, $v0, 8
c000869c: sltu       $t0, $t3, $t0
c00086a0: beqzc      $t0, -0x4c
c00086a4: lw         $v0, -0x1540($gp)
c00086a8: move       $s0, $a2
c00086aa: move       $s1, $a1
c00086ac: move       $s3, $a0
c00086ae: andi       $v0, $v0, 0x400
c00086b2: lw         $s4, ($a3)
c00086b6: bnez16     $v0, 0x34
c00086b8: lui        $a0, 0x7003
c00086bc: movep      $a1, $a2, $s3, $s1
c00086be: movep      $a1, $a2, $s0, $s4
c00086c0: jals       0xd564
c00086c4: nop        
c00086c6: sw         $zero, 0xdd4($s2)
c00086ca: move       $v0, $zero
c00086cc: lwm32      $s0, $s1, $s2, $s3, $s4, $ra, 0x10($sp)
c00086d0: jraddiusp  0x28
c00086d2: bne        $a2, $v0, -0xb4
c00086d6: lui        $t3, 2
c00086da: b16        -0xb2
c00086dc: addiu      $t3, $t3, 0x625a
c00086e0: sw         $zero, 0xdd4($s2)
c00086e4: li16       $v0, 1
c00086e6: lwm32      $s0, $s1, $s2, $s3, $s4, $ra, 0x10($sp)
c00086ea: jraddiusp  0x28
c00086ec: ori        $a0, $a0, 0xb00d
c00086f0: movep      $a1, $a2, $s3, $s1
c00086f2: jal        0x22b0
c00086f6: sltu       $a1, $zero, $a1
c00086fa: b16        -0x40
c00086fc: nop        
c00086fe: nop        
c0008700: addiusp    -0x28
c0008702: move       $v1, $a1
c0008704: swm32      $s0, $s1, $s2, $s3, $s4, $ra, 0x10($sp)
c0008708: beqz16     $a2, 0xa
c000870a: lw         $s0, -0x1518($gp)
c000870e: lui        $v1, 0x8000
c0008712: or16       $v1, $a1
c0008714: lw         $v0, 0xddc($s0)
c0008718: sw         $v1, 0xdd4($s0)
c000871c: sw         $a3, 0xdd8($s0)
c0008720: addiur2    $v0, $v0, 1
c0008722: sw         $v0, 0xddc($s0)
c0008726: addiu      $v0, $zero, 0x130
c000872a: beq        $a1, $v0, 0x10e
c000872e: addiu      $v0, $zero, 0x100
c0008732: lui        $t4, 1
c0008736: addiu      $t4, $t4, 0x312d
c000873a: lui        $t0, 0xcf80
c000873e: lw         $v0, 0x160($t0)
c0008742: lw         $v1, 0x164($t0)
c0008746: xor        $t1, $v0, $v1
c000874a: bgez       $t1, 0xa
c000874e: nop        
c0008750: lw         $v0, 0x160($t0)
c0008754: lw         $v1, 0x164($t0)
c0008758: andi16     $a0, $a0, 1
c000875a: move       $t0, $v0
c000875c: beqz16     $a0, 0x6a
c000875e: andi       $t5, $v1, 0xffff
c0008762: lui        $t6, 0xcf80
c0008766: or         $t7, $a1, $t6
c000876a: lw         $v1, ($t7)
c000876e: lw         $v0, 0x12b0($t6)
c0008772: andi16     $v0, $v0, 1
c0008774: bne        $v0, $zero, 0x94
c0008778: and        $t1, $v1, $a3
c000877c: lw         $v0, 0x160($t6)
c0008780: lw         $v1, 0x164($t6)
c0008784: xor        $t2, $v0, $v1
c0008788: bgez       $t2, 0xa
c000878c: nop        
c000878e: lw         $v0, 0x160($t6)
c0008792: lw         $v1, 0x164($t6)
c0008796: subu       $t2, $v0, $t0
c000879a: andi       $t3, $v1, 0xffff
c000879e: sltu       $v0, $v0, $t2
c00087a2: subu       $t3, $t3, $t5
c00087a6: bne        $t3, $v0, 0x62
c00087aa: sltu       $t2, $t4, $t2
c00087ae: bne        $t2, $zero, 0x5e
c00087b2: lui        $v0, 0xcf80
c00087b6: bne        $a2, $t1, -0x50
c00087ba: nop        
c00087bc: sw         $zero, 0xdd4($s0)
c00087c0: li16       $v0, 1
c00087c2: lwm32      $s0, $s1, $s2, $s3, $s4, $ra, 0x10($sp)
c00087c6: jraddiusp  0x28
c00087c8: lui        $t1, 0xcf80
c00087cc: lw         $v0, 0x12b0($t1)
c00087d0: andi16     $v0, $v0, 1
c00087d2: bnez16     $v0, 0x3c
c00087d4: lui        $v0, 0xcf80
c00087d8: lw         $v0, 0x160($t1)
c00087dc: lw         $v1, 0x164($t1)
c00087e0: xor        $a0, $v0, $v1
c00087e4: bgez       $a0, 0xc
c00087e8: andi16     $v1, $v1, 0xffff
c00087ea: lw         $v0, 0x160($t1)
c00087ee: lw         $v1, 0x164($t1)
c00087f2: andi16     $v1, $v1, 0xffff
c00087f4: subu       $t0, $v0, $t0
c00087f8: sltu       $v0, $v0, $t0
c00087fc: subu       $v1, $v1, $t5
c0008800: bne        $v1, $v0, 8
c0008804: sltu       $t0, $t4, $t0
c0008808: beqzc      $t0, -0x50
c000880c: lui        $v0, 0xcf80
c0008810: or16       $v0, $a1
c0008812: lw         $s4, ($v0)
c0008816: lw         $v0, -0x1540($gp)
c000881a: move       $s2, $a3
c000881c: move       $s3, $a2
c000881e: andi       $v0, $v0, 0x400
c0008822: bnez16     $v0, 0x26
c0008824: move       $s1, $a1
c0008826: movep      $a1, $a2, $s1, $s3
c0008828: movep      $a1, $a2, $s2, $s4
c000882a: jals       0xd564
c000882e: nop        
c0008830: sw         $zero, 0xdd4($s0)
c0008834: move       $v0, $zero
c0008836: lwm32      $s0, $s1, $s2, $s3, $s4, $ra, 0x10($sp)
c000883a: jraddiusp  0x28
c000883c: bne        $a3, $v0, -0x10e
c0008840: lui        $t4, 2
c0008844: b16        -0x10c
c0008846: addiu      $t4, $t4, 0x625a
c000884a: lui        $a0, 0x7003
c000884e: sltu       $a1, $zero, $a2
c0008852: movep      $a1, $a2, $s1, $s3
c0008854: jal        0x22b0
c0008858: ori        $a0, $a0, 0xb00d
c000885c: b16        -0x38
c000885e: nop        
c0008860: lui        $a3, 0xcf80
c0008864: or16       $a3, $a0
c0008866: lw16       $v0, ($a3)
c0008868: and16      $v0, $a2
c000886a: beq        $a1, $v0, 0x22
c000886e: move       $v1, $zero
c0008870: b16        0xa
c0008872: addiu      $t0, $zero, 0x7d0
c0008876: beq        $v1, $t0, 0x1a
c000887a: nop        
c000887c: lw16       $v0, ($a3)
c000887e: and16      $v0, $a2
c0008880: bne        $a1, $v0, -0xe
c0008884: addiur2    $v1, $v1, 1
c0008886: addiu      $v0, $zero, 0x7d0
c000888a: beq        $v1, $v0, 6
c000888e: nop        
c0008890: jr16       $ra
c0008892: li16       $v0, 1
c0008894: j          0x85f0
c0008898: nop        
c000889a: nop        
c000889c: andi16     $v0, $a0, 1
c000889e: beqz16     $v0, 0x30
c00088a0: lui        $t0, 0xcf80
c00088a4: move       $v1, $zero
c00088a6: or         $t0, $a1, $t0
c00088aa: addiu      $t1, $zero, 0x7d0
c00088ae: lw         $v0, ($t0)
c00088b2: and16      $v0, $a3
c00088b4: beq        $a2, $v0, 0xe
c00088b8: addiur2    $v1, $v1, 1
c00088ba: bne        $v1, $t1, -0x10
c00088be: nop        
c00088c0: j          0x8700
c00088c4: nop        
c00088c6: addiu      $v0, $zero, 0x7d0
c00088ca: beq        $v1, $v0, -0xe
c00088ce: nop        
c00088d0: jr16       $ra
c00088d2: li16       $v0, 1
c00088d4: lw         $v0, -0x1540($gp)
c00088d8: addiusp    -0x40
c00088da: swm32      $s0, $s1, $s2, $s3, $s4, $s5, $s6, $fp, $ra, 0x18($sp)
c00088de: sw         $a3, 0x4c($sp)
c00088e0: andi       $v0, $v0, 0x400
c00088e4: move       $s1, $a0
c00088e6: move       $s7, $a1
c00088e8: move       $s0, $a2
c00088ea: bne        $v0, $zero, 0x1b0
c00088ee: lw         $s5, -0x1518($gp)
c00088f2: lw         $v0, 0x4c($sp)
c00088f4: addiu      $s3, $gp, -0x1544
c00088f8: addiu      $s2, $v0, 0xa0
c00088fc: sll        $v0, $s2, 3
c0008900: addu       $v0, $s3, $v0
c0008904: lw16       $v1, 0x10($v0)
c0008906: beqzc      $v1, 0x164
c000890a: lui        $v0, 0x8000
c000890e: or16       $v0, $s1
c0008910: lui        $s6, 0xcf80
c0008914: sll        $v1, $s2, 3
c0008918: or         $s6, $s1, $s6
c000891c: movn       $s1, $v0, $s7
c0008920: sw         $s1, 0x10($sp)
c0008922: move       $s4, $zero
c0008924: move       $s2, $zero
c0008926: addiu      $fp, $zero, 0x7d0
c000892a: lui        $s1, 0xcf80
c000892e: addu       $s3, $s3, $v1
c0008932: lw         $v0, ($s6)
c0008936: and16      $v0, $s0
c0008938: beq        $s7, $v0, 0xea
c000893c: nop        
c000893e: lw         $v0, -0x111c($gp)
c0008942: lw16       $v1, 4($v0)
c0008944: lw16       $v0, ($v0)
c0008946: beq        $v1, $v0, 0xc
c000894a: nop        
c000894c: jals       0x6a2c
c0008950: move       $a0, $zero
c0008952: addiu      $s4, $zero, 1
c0008956: lw         $v0, ($s6)
c000895a: and16      $v0, $s0
c000895c: beq        $s7, $v0, 0xc6
c0008960: move       $v1, $zero
c0008962: b16        8
c0008964: nop        
c0008966: beq        $v1, $fp, 0x14
c000896a: nop        
c000896c: lw         $v0, ($s6)
c0008970: and16      $v0, $s0
c0008972: bne        $s7, $v0, -0x10
c0008976: addiur2    $v1, $v1, 1
c0008978: bne        $v1, $fp, 0xaa
c000897c: nop        
c000897e: bne        $s2, $zero, 0xe
c0008982: lw         $v0, 0xddc($s5)
c0008986: lw         $v1, 0x10($sp)
c0008988: sw         $s0, 0xdd8($s5)
c000898c: sw         $v1, 0xdd4($s5)
c0008990: addiur2    $v0, $v0, 1
c0008992: sw         $v0, 0xddc($s5)
c0008996: lw         $v0, 0x130($s1)
c000899a: andi       $v0, $v0, 0x200
c000899e: bnezc      $v0, 0x5e
c00089a2: lw         $v0, 0x160($s1)
c00089a6: lw         $v1, 0x164($s1)
c00089aa: lwp        $a2, 0x10($s3)
c00089ae: xor        $a0, $v0, $v1
c00089b2: bgez       $a0, 0xc
c00089b6: andi16     $v1, $v1, 0xffff
c00089b8: lw         $v0, 0x160($s1)
c00089bc: lw         $v1, 0x164($s1)
c00089c0: andi16     $v1, $v1, 0xffff
c00089c2: sltu       $a0, $a3, $v1
c00089c6: bnezc      $a0, 0x44
c00089ca: beq        $v1, $a3, 0x3c
c00089ce: sltu       $v0, $a2, $v0
c00089d2: lw         $v0, -0x1520($gp)
c00089d6: addiu      $s2, $zero, 1
c00089da: andi       $v0, $v0, 0x41
c00089de: beq        $v0, $s2, -0xb0
c00089e2: move       $v0, $zero
c00089e4: bne        $s4, $zero, 0x4c
c00089e8: sw         $zero, 0xdd4($s5)
c00089ec: lw         $v1, -0x1540($gp)
c00089f0: andi       $v1, $v1, 0x400
c00089f4: bnez16     $v1, 0x62
c00089f6: lui        $a0, 0x7001
c00089fa: lwm32      $s0, $s1, $s2, $s3, $s4, $s5, $s6, $fp, $ra, 0x18($sp)
c00089fe: jraddiusp  0x40
c0008a00: jals       0xc24c
c0008a04: nop        
c0008a06: b16        -0x66
c0008a08: nop        
c0008a0a: beqzc      $v0, -0x3c
c0008a0e: lw         $a0, 0x4c($sp)
c0008a10: move       $v0, $zero
c0008a12: lui        $v1, 0xffff
c0008a16: swp        $v0, 0x10($s3)
c0008a1a: jals       0xc6a4
c0008a1e: nop        
c0008a20: b16        -0x4c
c0008a22: lw         $v0, -0x1520($gp)
c0008a26: bne        $s2, $zero, -0x46
c0008a2a: li16       $v0, 1
c0008a2c: beqz       $s4, -0x40
c0008a30: lw         $v1, -0x1540($gp)
c0008a34: lw         $v1, -0x1540($gp)
c0008a38: andi16     $v1, $v1, 4
c0008a3a: bnez16     $v1, 0x7a
c0008a3c: lui        $a0, 0x7001
c0008a40: lui        $v1, 0xcf80
c0008a44: li16       $a0, 0x20
c0008a46: sw         $a0, 0xb00($v1)
c0008a4a: lw         $v1, -0x1540($gp)
c0008a4e: andi       $v1, $v1, 0x400
c0008a52: beqz16     $v1, -0x5a
c0008a54: lui        $a0, 0x7001
c0008a58: move       $a1, $v0
c0008a5a: ori        $a0, $a0, 0xb048
c0008a5e: jal        0x1e90
c0008a62: sw         $v0, 0x10($sp)
c0008a66: lw         $v0, 0x10($sp)
c0008a68: lwm32      $s0, $s1, $s2, $s3, $s4, $s5, $s6, $fp, $ra, 0x18($sp)
c0008a6c: jraddiusp  0x40
c0008a6e: lw16       $v1, 0x14($v0)
c0008a70: lui        $v0, 0xffff
c0008a74: bne        $v1, $v0, -0x16a
c0008a78: lui        $v0, 0x8000
c0008a7c: lw         $v0, 0x4c($sp)
c0008a7e: lw         $v1, 0x4c($sp)
c0008a80: sll16      $v0, $v0, 4
c0008a82: sll16      $v1, $v1, 6
c0008a84: addu16     $v0, $v0, $v1
c0008a86: addu       $v0, $s3, $v0
c0008a8a: lbu        $v0, 0x184($v0)
c0008a8e: beqzc      $v0, -0x188
c0008a92: jals       0xb2d8
c0008a96: nop        
c0008a98: b16        -0x18c
c0008a9a: lui        $v0, 0x8000
c0008a9e: lui        $a0, 0x7003
c0008aa2: ori        $a0, $a0, 0xb047
c0008aa6: sltu       $a1, $zero, $a1
c0008aaa: move       $a2, $s1
c0008aac: jals       0x22b0
c0008ab0: move       $a3, $s7
c0008ab2: b16        -0x1c0
c0008ab4: lw         $v0, 0x4c($sp)
c0008ab6: addiu      $a0, $a0, 0x7006
c0008aba: move       $a1, $zero
c0008abc: jal        0x1e90
c0008ac0: sw         $v0, 0x10($sp)
c0008ac4: b16        -0x86
c0008ac6: lw         $v0, 0x10($sp)
c0008ac8: lui        $a3, 0xcf80
c0008acc: lw         $v0, 0x160($a3)
c0008ad0: lw         $v1, 0x164($a3)
c0008ad4: lw         $t5, 0x10($sp)
c0008ad6: xor        $t0, $v0, $v1
c0008ada: bgez       $t0, 0xa
c0008ade: lw         $t2, 0x14($sp)
c0008ae0: lw         $v0, 0x160($a3)
c0008ae4: lw         $v1, 0x164($a3)
c0008ae8: move       $t4, $v0
c0008aea: lui        $v0, 0xcf80
c0008aee: andi       $t3, $v1, 0xffff
c0008af2: or16       $a0, $v0
c0008af4: b16        8
c0008af6: lui        $t1, 0xcf80
c0008afa: beqzc      $v1, 0x38
c0008afe: lw16       $a3, ($a0)
c0008b00: lw         $v0, 0x160($t1)
c0008b04: lw         $v1, 0x164($t1)
c0008b08: xor        $t0, $v0, $v1
c0008b0c: bgez       $t0, 0xa
c0008b10: and16      $a3, $a2
c0008b12: lw         $v0, 0x160($t1)
c0008b16: lw         $v1, 0x164($t1)
c0008b1a: subu       $t0, $v0, $t4
c0008b1e: andi16     $v1, $v1, 0xffff
c0008b20: subu       $v1, $v1, $t3
c0008b24: sltu       $v0, $v0, $t0
c0008b28: subu16     $v0, $v1, $v0
c0008b2a: bne        $a3, $a1, -0x34
c0008b2e: sltu       $v1, $v0, $t2
c0008b32: jr16       $ra
c0008b34: li16       $v0, 1
c0008b36: bne        $t2, $v0, 8
c0008b3a: sltu       $t0, $t0, $t5
c0008b3e: bnezc      $t0, -0x44
c0008b42: jr16       $ra
c0008b44: move       $v0, $zero
c0008b46: nop        
c0008b48: addiusp    -0x28
c0008b4a: swm16      $s0, $s1, $s2, $s3, $ra, 0x14($sp)
c0008b4c: addiu      $s3, $a0, 0x100
c0008b50: addiu      $s2, $gp, -0x1544
c0008b54: sll        $v0, $s3, 2
c0008b58: addu       $v0, $s2, $v0
c0008b5c: lw16       $s1, 0x34($v0)
c0008b5e: lw16       $v0, ($s1)
c0008b60: lw16       $s0, 8($s1)
c0008b62: lw16       $v1, 4($s1)
c0008b64: addiur2    $v0, $v0, 1
c0008b66: and16      $s0, $v0
c0008b68: beq        $s0, $v1, 0x1e
c0008b6c: lw         $v0, -0x1540($gp)
c0008b70: lw16       $v1, ($s1)
c0008b72: sll        $s3, $s3, 2
c0008b76: addu       $s2, $s2, $s3
c0008b7a: lw         $v0, 0x38($s2)
c0008b7e: sll16      $a0, $v1, 4
c0008b80: sll16      $v1, $v1, 6
c0008b82: subu16     $v1, $v1, $a0
c0008b84: addu16     $v0, $v0, $v1
c0008b86: lwm16      $s0, $s1, $s2, $s3, $ra, 0x14($sp)
c0008b88: jraddiusp  0x28
c0008b8a: andi16     $v0, $v0, 2
c0008b8c: bnezc      $v0, 0x22
c0008b90: lw16       $v0, 4($s1)
c0008b92: beq        $v0, $s0, -6
c0008b96: nop        
c0008b98: lw16       $v1, ($s1)
c0008b9a: sll        $s3, $s3, 2
c0008b9e: addu       $s2, $s2, $s3
c0008ba2: lw         $v0, 0x38($s2)
c0008ba6: sll16      $a0, $v1, 4
c0008ba8: sll16      $v1, $v1, 6
c0008baa: subu16     $v1, $v1, $a0
c0008bac: addu16     $v0, $v0, $v1
c0008bae: lwm16      $s0, $s1, $s2, $s3, $ra, 0x14($sp)
c0008bb0: jraddiusp  0x28
c0008bb2: lw16       $a2, 4($s1)
c0008bb4: lw16       $a3, ($s1)
c0008bb6: move       $a1, $a0
c0008bb8: lui        $a0, 0x7003
c0008bbc: jal        0x22b0
c0008bc0: addiu      $a0, $a0, 0x105a
c0008bc4: b16        -0x36
c0008bc6: nop        
c0008bc8: addiu      $v0, $a0, 0x100
c0008bcc: addiu      $a1, $gp, -0x1544
c0008bd0: sll16      $v0, $v0, 2
c0008bd2: addu16     $v0, $a1, $v0
c0008bd4: lui        $v1, 0xbfc0
c0008bd8: li16       $a3, 1
c0008bda: lw         $t0, 0x34($v0)
c0008bde: sw         $a3, 0x1800($v1)
c0008be2: ehb        
c0008be6: sync       0
c0008bea: lui        $a2, 0xcf80
c0008bee: lw         $v0, 0x1800($v1)
c0008bf2: lw16       $v0, 0x20($a2)
c0008bf4: lw         $v0, ($t0)
c0008bf8: lw         $t1, 8($t0)
c0008bfc: sll16      $a0, $a0, 2
c0008bfe: addu16     $a1, $a1, $a0
c0008c00: addiur2    $v0, $v0, 1
c0008c02: lw16       $a0, 0x30($a1)
c0008c04: and        $v0, $v0, $t1
c0008c08: sw         $v0, ($t0)
c0008c0c: lw         $v0, 0x230($a0)
c0008c10: addiur2    $v0, $v0, 1
c0008c12: sw         $v0, 0x230($a0)
c0008c16: sw         $a3, 0x1800($v1)
c0008c1a: ehb        
c0008c1e: sync       0
c0008c22: lw         $v0, 0x1800($v1)
c0008c26: lw16       $v0, 0x20($a2)
c0008c28: sw         $a3, 0x8a8($a2)
c0008c2c: jrc        $ra
c0008c2e: nop        
c0008c30: lui        $a2, 0xc003
c0008c34: addiu      $v1, $a2, 0x2bc8
c0008c38: lui        $a0, 0xc003
c0008c3c: addiu      $v0, $a0, 0x2bc0
c0008c40: sw         $zero, 0x2bc8($a2)
c0008c44: sw16       $zero, 0x20($v1)
c0008c46: sw16       $zero, 0x1c($v1)
c0008c48: sw16       $zero, 0x18($v1)
c0008c4a: sw16       $zero, 0x14($v1)
c0008c4c: sw16       $zero, 0x10($v1)
c0008c4e: sw16       $zero, 0xc($v1)
c0008c50: sw16       $zero, 8($v1)
c0008c52: sw16       $zero, 4($v1)
c0008c54: li16       $v1, 3
c0008c56: sw16       $v1, 0x2c($v0)
c0008c58: li16       $v1, 4
c0008c5a: sw16       $v1, 0x34($v0)
c0008c5c: li16       $v1, 5
c0008c5e: sw         $v1, 0x40($v0)
c0008c62: li16       $v1, 6
c0008c64: sw         $v1, 0x44($v0)
c0008c68: li16       $v1, 7
c0008c6a: sw         $v1, 0x48($v0)
c0008c6e: li16       $v1, 8
c0008c70: li16       $a1, 2
c0008c72: sw         $v1, 0x4c($v0)
c0008c76: li16       $v1, 0x1c
c0008c78: sw16       $a1, 0x30($v0)
c0008c7a: sw16       $zero, 0x38($v0)
c0008c7c: sw16       $a1, 0x3c($v0)
c0008c7e: sw         $v1, 0x2bc0($a0)
c0008c82: sw16       $zero, 4($v0)
c0008c84: sb         $zero, 0x50($v0)
c0008c88: jr16       $ra
c0008c8a: sw         $zero, 0x54($v0)
c0008c8e: nop        
c0008c90: sb16       $zero, ($a3)
c0008c92: addiu      $v0, $gp, -0x1544
c0008c96: sll16      $a2, $a2, 5
c0008c98: addu16     $a2, $v0, $a2
c0008c9a: lw         $v1, 0x50($a2)
c0008c9e: andi16     $v1, $v1, 1
c0008ca0: bnez16     $v1, 4
c0008ca2: move       $v0, $zero
c0008ca4: jrc        $ra
c0008ca6: lw16       $v0, 0x20($a1)
c0008ca8: lw16       $v1, 0x20($a0)
c0008caa: jr16       $ra
c0008cac: subu16     $v0, $v0, $v1
c0008cae: nop        
c0008cb0: lw         $v0, -0x1520($gp)
c0008cb4: andi16     $v0, $v0, 0x20
c0008cb6: bne        $v0, $zero, 0x132
c0008cba: lw         $v0, -0x10c4($gp)
c0008cbe: lw         $v0, -0x1544($gp)
c0008cc2: andi       $v0, $v0, 0x200
c0008cc6: bnez16     $v0, 0x3a
c0008cc8: lw         $a3, -0x1348($gp)
c0008ccc: bne        $a3, $zero, 0xac
c0008cd0: lw         $v1, -0x12a8($gp)
c0008cd4: bne        $v1, $zero, 0xc4
c0008cd8: sll        $t0, $a2, 5
c0008cdc: move       $a3, $v1
c0008cde: lw         $v0, -0x12f8($gp)
c0008ce2: bnez16     $v0, 0x3e
c0008ce4: sll        $t1, $a2, 5
c0008ce8: li16       $v0, 3
c0008cea: beq        $a2, $v0, 0x1b8
c0008cee: li16       $v0, 4
c0008cf0: beq        $a2, $v0, 0x74
c0008cf4: nop        
c0008cf6: li16       $v0, 2
c0008cf8: beq        $a2, $v0, 0x226
c0008cfc: nop        
c0008cfe: jr16       $ra
c0008d00: move       $v0, $zero
c0008d02: lw         $v0, -0x12f8($gp)
c0008d06: bnezc      $v0, 0xe6
c0008d0a: bne        $a3, $zero, 0x184
c0008d0e: lw         $v1, -0x10c4($gp)
c0008d12: lw         $a3, -0x12a8($gp)
c0008d16: bnezc      $a3, 0xd6
c0008d1a: beqz16     $v0, -0x34
c0008d1c: move       $v1, $zero
c0008d1e: sll        $t1, $a2, 5
c0008d22: addiu      $t0, $gp, -0x1544
c0008d26: addu       $t0, $t0, $t1
c0008d2a: lw         $t0, 0x50($t0)
c0008d2e: andi       $t1, $t0, 0x20
c0008d32: bnezc      $t1, 0x10e
c0008d36: li16       $v0, 3
c0008d38: beq        $a2, $v0, 0x16a
c0008d3c: li16       $v0, 4
c0008d3e: bne        $a2, $v0, -0x4a
c0008d42: li16       $v0, 2
c0008d44: lbu        $v0, -0xedf($gp)
c0008d48: bne        $v0, $zero, 0xa4
c0008d4c: li16       $v1, 1
c0008d4e: b16        0x1c
c0008d50: lw16       $a2, ($a1)
c0008d52: beqz       $v0, 0xdc
c0008d56: li16       $a0, 3
c0008d58: beq        $a2, $a0, 0x14a
c0008d5c: li16       $a0, 4
c0008d5e: bne        $a2, $a0, -0x6c
c0008d62: nop        
c0008d64: bnezc      $v0, -0x24
c0008d68: move       $v1, $zero
c0008d6a: lw16       $a2, ($a1)
c0008d6c: lui        $a0, 0x2abc
c0008d70: ori        $a0, $a0, 0x80cd
c0008d74: beq        $a2, $a0, 0x7c
c0008d78: move       $v0, $zero
c0008d7a: jrc        $ra
c0008d7c: sll        $t0, $a2, 5
c0008d80: addiu      $v0, $gp, -0x1544
c0008d84: addu       $v0, $v0, $t0
c0008d88: lw         $v0, 0x50($v0)
c0008d8c: andi16     $v1, $v0, 0x20
c0008d8e: bne        $v1, $zero, 0xcc
c0008d92: lw         $v1, -0x12a8($gp)
c0008d96: b16        -0xb6
c0008d98: lw         $v0, -0x12f8($gp)
c0008d9c: addiu      $v0, $gp, -0x1544
c0008da0: addu       $v0, $v0, $t0
c0008da4: lw         $v0, 0x50($v0)
c0008da8: andi       $t0, $v0, 0x20
c0008dac: beqz       $t0, -0xd2
c0008db0: andi16     $v0, $v0, 1
c0008db2: bnezc      $v0, 0x62
c0008db6: lw         $v0, -0x12f8($gp)
c0008dba: bne        $v0, $zero, 0x1a6
c0008dbe: li16       $a0, 3
c0008dc0: li16       $a0, 3
c0008dc2: beq        $a2, $a0, 0x100
c0008dc6: sltu       $v1, $zero, $v1
c0008dca: li16       $v1, 4
c0008dcc: beq        $a2, $v1, 0x160
c0008dd0: nop        
c0008dd2: li16       $v0, 2
c0008dd4: bne        $a2, $v0, -0xda
c0008dd8: nop        
c0008dda: lbu        $v0, -0xee0($gp)
c0008dde: bnezc      $v0, 0xe
c0008de2: lw         $v0, -0x1398($gp)
c0008de6: bnezc      $v0, 0x194
c0008dea: jrc        $ra
c0008dec: bnezc      $v0, -0x132
c0008df0: jr16       $ra
c0008df2: li16       $v0, 1
c0008df4: bnezc      $a3, 0x13e
c0008df8: bnezc      $v1, 0x1a4
c0008dfc: jr16       $ra
c0008dfe: move       $v0, $a3
c0008e00: lw16       $v1, 0x20($a0)
c0008e02: lw         $t1, 0x20($a3)
c0008e06: subu       $v1, $v1, $t1
c0008e0a: bltz       $v1, -0x94
c0008e0e: li16       $v0, 1
c0008e10: lw         $v1, -0x12a8($gp)
c0008e14: beqzc      $v1, 0x54
c0008e18: lw         $t0, 0x20($a0)
c0008e1c: lw         $t1, 0x20($v1)
c0008e20: subu       $t0, $t0, $t1
c0008e24: bltz       $t0, -0xae
c0008e28: li16       $v0, 1
c0008e2a: lw         $v0, -0x12f8($gp)
c0008e2e: bnezc      $v0, 0x1a
c0008e32: b16        -0x74
c0008e34: move       $v0, $a3
c0008e36: addiu      $v1, $gp, -0x1544
c0008e3a: addu       $t0, $v1, $t0
c0008e3e: lw         $t0, 0x50($t0)
c0008e42: move       $v1, $zero
c0008e44: andi       $t0, $t0, 1
c0008e48: beqzc      $t0, -0x116
c0008e4c: lw         $t0, 0x20($v0)
c0008e50: lw16       $a0, 0x20($a0)
c0008e52: subu       $a0, $a0, $t0
c0008e56: bgez       $a0, -0x124
c0008e5a: li16       $v0, 1
c0008e5c: jrc        $ra
c0008e5e: andi16     $v0, $v0, 1
c0008e60: bnezc      $v0, -0x64
c0008e64: bne        $v1, $zero, -0x116
c0008e68: lw         $v0, -0x12f8($gp)
c0008e6c: lw         $v0, -0x12f8($gp)
c0008e70: bnezc      $v0, -0x3e
c0008e74: li16       $v0, 3
c0008e76: beq        $a2, $v0, 0x2c
c0008e7a: move       $v1, $zero
c0008e7c: li16       $v0, 4
c0008e7e: beq        $a2, $v0, -0x118
c0008e82: nop        
c0008e84: li16       $v0, 2
c0008e86: bne        $a2, $v0, -0x18c
c0008e8a: nop        
c0008e8c: b16        -0xa8
c0008e8e: lw         $v0, -0x1398($gp)
c0008e92: beqz       $v1, -0x11c
c0008e96: li16       $v0, 1
c0008e98: lw         $v1, -0x12a8($gp)
c0008e9c: beqz       $v1, -0x120
c0008ea0: sll        $t0, $a2, 5
c0008ea4: jrc        $ra
c0008ea6: sltu       $v1, $zero, $v1
c0008eaa: bnez16     $v1, 0x1a
c0008eac: move       $v0, $a3
c0008eae: lw16       $a2, ($a1)
c0008eb0: lui        $v0, 0xd543
c0008eb4: addiu      $v0, $v0, 0x7f35
c0008eb8: addu16     $v0, $a2, $v0
c0008eba: sltiu      $v0, $v0, 2
c0008ebe: bnez16     $v0, 0x34
c0008ec0: lui        $a0, 0x2abc
c0008ec4: jrc        $ra
c0008ec6: lbu        $a0, -0xee0($gp)
c0008eca: bne        $a0, $zero, -0xde
c0008ece: lui        $a0, 0xd543
c0008ed2: lw16       $a2, ($a1)
c0008ed4: addiu      $a0, $a0, 0x7f35
c0008ed8: addu16     $a0, $a2, $a0
c0008eda: sltiu      $a0, $a0, 2
c0008ede: beqzc      $a0, -0x1e4
c0008ee2: lw         $a0, 0x160($a1)
c0008ee6: ext        $a0, $a0, 0x1a, 1
c0008eea: bne        $a0, $zero, -0xfe
c0008eee: move       $a3, $v0
c0008ef0: lui        $a0, 0x2abc
c0008ef4: ori        $a0, $a0, 0x80cb
c0008ef8: bne        $a2, $a0, -0x182
c0008efc: move       $v0, $zero
c0008efe: lw         $a0, -0x10c4($gp)
c0008f02: bnezc      $a0, 0x28
c0008f06: bnezc      $a3, 4
c0008f0a: beqzc      $v1, -0x112
c0008f0e: lui        $v0, 0xcf80
c0008f12: lw         $v0, 0x1780($v0)
c0008f16: lw         $v1, 0x44($a1)
c0008f1a: xor16      $v0, $v1
c0008f1c: jr16       $ra
c0008f1e: sltu       $v0, $zero, $v0
c0008f22: beqz       $v1, -0x144
c0008f26: lbu        $v0, -0xee0($gp)
c0008f2a: b16        -0x14e
c0008f2c: nop        
c0008f2e: jrc        $ra
c0008f30: move       $a3, $v0
c0008f32: b16        -0x1ca
c0008f34: move       $v1, $zero
c0008f36: lw16       $v0, 0x38($a1)
c0008f38: andi16     $a0, $v0, 2
c0008f3a: bnezc      $a0, -0x14e
c0008f3e: bnez16     $v1, 0xc
c0008f40: lw         $a0, -0x10c4($gp)
c0008f44: li16       $v1, 1
c0008f46: beq        $a0, $v1, 8
c0008f4a: nop        
c0008f4c: andi16     $v0, $v0, 0x10
c0008f4e: bnezc      $v0, -0x162
c0008f52: lui        $v0, 0xcf80
c0008f56: lw         $v0, 0x1780($v0)
c0008f5a: lw16       $v1, 0x30($a1)
c0008f5c: xor16      $v0, $v1
c0008f5e: jr16       $ra
c0008f60: sltu       $v0, $zero, $v0
c0008f64: beq        $a2, $a0, -0xbe
c0008f68: sltu       $v1, $zero, $v1
c0008f6c: li16       $v1, 4
c0008f6e: bne        $a2, $v1, -0x1a0
c0008f72: nop        
c0008f74: beqzc      $v0, -0x210
c0008f78: b16        -0x232
c0008f7a: lbu        $v0, -0xedf($gp)
c0008f7e: lw16       $v1, ($a1)
c0008f80: lui        $v0, 0x2abc
c0008f84: ori        $v0, $v0, 0x80c9
c0008f88: bne        $v1, $v0, -0x28e
c0008f8c: nop        
c0008f8e: lui        $v0, 0xcf80
c0008f92: lw         $v0, 0x1780($v0)
c0008f96: lw16       $v1, 0x38($a1)
c0008f98: xor16      $v0, $v1
c0008f9a: jr16       $ra
c0008f9c: sltu       $v0, $zero, $v0
c0008fa0: lw16       $v0, 0x38($a1)
c0008fa2: andi16     $v1, $v0, 2
c0008fa4: beqzc      $v1, -0x5c
c0008fa8: b16        -0x1ba
c0008faa: nop        
c0008fac: lw16       $v0, ($a0)
c0008fae: addiusp    -0x80
c0008fb0: swm32      $s0, $s1, $s2, $s3, $s4, $s5, $s6, $fp, $ra, 0x58($sp)
c0008fb4: move       $v1, $v0
c0008fb6: sll16      $v1, $v1, 6
c0008fb8: sw         $v0, 0x34($sp)
c0008fba: sll16      $v0, $v0, 4
c0008fbc: addu16     $v0, $v0, $v1
c0008fbe: addiu      $v1, $gp, -0x1544
c0008fc2: addu16     $v0, $v1, $v0
c0008fc4: lw         $v0, 0x15c($v0)
c0008fc8: bnezc      $v0, 0x220
c0008fcc: lw16       $a2, 0x3c($a0)
c0008fce: bne        $a2, $zero, 0x30e
c0008fd2: move       $s1, $a0
c0008fd4: lw         $v0, 0x34($sp)
c0008fd6: addius5    $v0, -2
c0008fd8: sltiu      $v0, $v0, 2
c0008fdc: bne        $v0, $zero, 0x31e
c0008fe0: lw         $v0, -0xea0($gp)
c0008fe4: lw         $v0, 0x34($sp)
c0008fe6: sll        $s2, $v0, 5
c0008fea: addiu      $v0, $gp, -0x1544
c0008fee: addu       $s0, $v0, $s2
c0008ff2: lw         $v0, 0x48($s0)
c0008ff6: addiu      $v1, $s0, 0x48
c0008ffa: beq        $v1, $v0, 0x2d0
c0008ffe: sw         $v1, 0x50($sp)
c0009000: lw         $v0, 0x4c($s0)
c0009004: lw16       $v1, 4($v0)
c0009006: sw         $v1, 0x38($sp)
c0009008: lw         $v1, 0x50($sp)
c000900a: beq        $v1, $v0, 0x1de
c000900e: nop        
c0009010: lui        $v1, 0xc1ff
c0009014: ori        $v1, $v1, 0xfffc
c0009018: sw         $v1, 0x44($sp)
c000901a: lui        $s6, 0xc003
c000901e: addiu      $s6, $s6, 0x2bc0
c0009022: lw         $s5, ($s1)
c0009026: addiu      $fp, $v0, -0x78
c000902a: lw         $a0, -0x78($v0)
c000902e: lw         $a1, 4($fp)
c0009032: lw         $v1, 0x44($sp)
c0009034: sll        $s0, $s5, 5
c0009038: addiu      $v0, $gp, -0x1544
c000903c: addu16     $v0, $v0, $s0
c000903e: and        $s3, $a1, $v1
c0009042: and        $s2, $a0, $v1
c0009046: addiu      $s4, $zero, 1
c000904a: addiu      $v1, $v0, 0x38
c000904e: sll        $a2, $s5, 2
c0009052: movz       $s2, $zero, $a0
c0009056: sw         $v0, 0x3c($sp)
c0009058: sllv       $s4, $s4, $s5
c000905c: addiu      $v0, $v0, 0x48
c0009060: movz       $s3, $zero, $a1
c0009064: sw         $v1, 0x30($sp)
c0009066: sw         $v0, 0x40($sp)
c0009068: nor        $v1, $zero, $s4
c000906c: addu       $v0, $a2, $s6
c0009070: move       $a0, $fp
c0009072: movep      $a1, $a2, $s3, $s2
c0009074: addiur1sp  $a3, 0x28
c0009076: sw         $v1, 0x48($sp)
c0009078: jal        0x5b5c
c000907c: sw         $v0, 0x4c($sp)
c0009080: beqz       $v0, 0x134
c0009084: move       $s7, $v0
c0009086: move       $a0, $fp
c0009088: move       $a1, $v0
c000908a: jals       0x8cb0
c000908e: move       $a2, $s5
c0009090: bne        $v0, $zero, 0xd2
c0009094: lw         $v0, -0x1540($gp)
c0009098: andi16     $v0, $v0, 4
c000909a: bne        $v0, $zero, 0x19e
c000909e: lui        $a0, 0x7003
c00090a2: lw         $v0, 4($s6)
c00090a6: and        $a0, $s4, $v0
c00090aa: beq        $s4, $a0, 0x146
c00090ae: lw         $v1, 0x3c($sp)
c00090b0: lw         $v0, 0x28($sp)
c00090b2: lw         $a1, 0x30($sp)
c00090b4: sw         $fp, 4($s1)
c00090b8: sw         $s2, 0x10($sp)
c00090ba: sw         $s7, 0x14($sp)
c00090bc: sw16       $v0, 8($s1)
c00090be: sw         $v0, 0x18($sp)
c00090c0: move       $a0, $s1
c00090c2: move       $a2, $fp
c00090c4: jals       0x6118
c00090c8: move       $a3, $s3
c00090ca: beqz       $v0, 0xda
c00090ce: move       $a0, $fp
c00090d0: lw         $v0, 0x7c($fp)
c00090d4: beqz       $v0, 0x178
c00090d8: addiu      $a0, $fp, 0x78
c00090dc: addiu      $v1, $gp, -0x1544
c00090e0: beq        $v0, $a0, 0x7c
c00090e4: addu16     $s0, $v1, $s0
c00090e6: addiu      $a0, $s0, 0x48
c00090ea: beq        $v0, $a0, 0x1e
c00090ee: lw         $v1, 0x34($sp)
c00090f0: lw         $a2, 0x78($fp)
c00090f4: move       $a1, $fp
c00090f6: sw16       $a2, ($v0)
c00090f8: lw         $a2, 0x78($fp)
c00090fc: sw16       $v0, 4($a2)
c00090fe: sw         $zero, 0x78($fp)
c0009102: jal        0x7720
c0009106: sw         $zero, 0x7c($fp)
c000910a: lw         $v1, 0x34($sp)
c000910c: li16       $v0, 1
c000910e: move       $s0, $zero
c0009110: addiu      $s4, $gp, -0x13ec
c0009114: sllv       $a0, $v0, $v1
c0009118: lw         $v0, -0xdb8($gp)
c000911c: addiu      $s3, $gp, -0x1544
c0009120: li16       $s1, 1
c0009122: addiu      $s2, $zero, 9
c0009126: or16       $v0, $a0
c0009128: sw         $v0, -0xdb8($gp)
c000912c: lui        $v0, 0x7008
c0009130: addiu      $s7, $v0, 0x3026
c0009134: move       $v0, $v1
c0009136: addiu      $s6, $zero, 3
c000913a: bne        $v0, $s0, 0x13c
c000913e: addiu      $s5, $zero, 4
c0009142: beq        $s1, $s2, 0xa6
c0009146: nop        
c0009148: lw         $v0, 0x34($sp)
c000914a: addiur2    $s0, $s0, 1
c000914c: addiur2    $s1, $s1, 1
c000914e: addiu      $s4, $s4, 0x50
c0009152: beq        $v0, $s0, -0x14
c0009156: addiu      $s3, $s3, 0x20
c000915a: b16        0x122
c000915c: lw         $a2, 4($s4)
c0009160: b16        -0x72
c0009162: addiu      $a0, $s0, 0x48
c0009166: lw         $v0, 4($s6)
c000916a: lw         $a0, 0x20($fp)
c000916e: or         $s4, $s4, $v0
c0009172: bltz       $a0, 0x18
c0009176: sw         $s4, 4($s6)
c000917a: sll        $v0, $s5, 2
c000917e: addu       $v0, $v0, $s6
c0009182: lw16       $a0, 8($v0)
c0009184: li16       $a1, 1
c0009186: sb         $a1, 0x50($s6)
c000918a: addiur2    $a0, $a0, 1
c000918c: sw16       $a0, 8($v0)
c000918e: lw         $v0, -0x1540($gp)
c0009192: andi16     $v0, $v0, 2
c0009194: bne        $v0, $zero, 0xcc
c0009198: lw         $a3, 0x28($sp)
c000919a: lw         $v0, 0x38($sp)
c000919c: lw         $a0, 0x50($sp)
c000919e: beq        $v0, $a0, 0x4a
c00091a2: lw16       $v1, 4($v0)
c00091a4: b16        -0x184
c00091a6: sw         $v1, 0x38($sp)
c00091a8: sw16       $zero, 4($s1)
c00091aa: movep      $a1, $a2, $s3, $s2
c00091ac: jals       0x5b5c
c00091b0: addiur1sp  $a3, 0x28
c00091b2: bne        $v0, $zero, -0x130
c00091b6: move       $s7, $v0
c00091b8: lw         $a0, 4($s2)
c00091bc: lw         $v0, 8($s2)
c00091c0: bne        $a0, $v0, -0x28
c00091c4: lw         $v0, 0x38($sp)
c00091c6: lw         $v0, 0x7c($fp)
c00091ca: beqzc      $v0, -0x34
c00091ce: lw         $a0, 0x78($fp)
c00091d2: sw16       $a0, ($v0)
c00091d4: lw         $a0, 0x78($fp)
c00091d8: sw16       $v0, 4($a0)
c00091da: lw         $v0, 0x38($sp)
c00091dc: lw         $a0, 0x50($sp)
c00091de: sw         $zero, 0x7c($fp)
c00091e2: sw         $zero, 0x78($fp)
c00091e6: bne        $v0, $a0, -0x46
c00091ea: lw16       $v1, 4($v0)
c00091ec: lwm32      $s0, $s1, $s2, $s3, $s4, $s5, $s6, $fp, $ra, 0x58($sp)
c00091f0: jr16       $ra
c00091f2: addiusp    0x80
c00091f4: lw         $a0, 0x4c($v1)
c00091f8: lw         $v1, 0x40($sp)
c00091fa: beq        $a0, $v1, -0x14e
c00091fe: addiu      $a1, $fp, 0x78
c0009202: bne        $a0, $a1, -0x156
c0009206: lw         $v1, 0x48($sp)
c0009208: lw         $a0, -0x1540($gp)
c000920c: li16       $a1, 1
c000920e: sb         $a1, 0x50($s6)
c0009212: and16      $v0, $v1
c0009214: lw         $v1, 0x4c($sp)
c0009216: andi16     $a0, $a0, 2
c0009218: sw         $v0, 4($s6)
c000921c: beqz       $a0, -0x170
c0009220: sw16       $zero, 8($v1)
c0009222: lw         $a3, 0x28($sp)
c0009224: sw         $v0, 0x10($sp)
c0009226: lui        $v0, 0x7004
c000922a: ori        $v0, $v0, 0x1058
c000922e: move       $a0, $v0
c0009230: move       $a1, $s5
c0009232: jals       0x24d8
c0009236: move       $a2, $fp
c0009238: b16        -0x188
c000923a: lw         $v0, 0x28($sp)
c000923c: addiu      $a0, $a0, 0x700a
c0009240: move       $a1, $zero
c0009242: move       $a2, $s5
c0009244: jals       0x22b0
c0009248: move       $a3, $fp
c000924a: b16        -0x1a6
c000924c: lw         $v0, 4($s6)
c0009250: addiu      $v0, $gp, -0x1544
c0009254: addu16     $a0, $v0, $s0
c0009256: addiu      $a0, $a0, 0x48
c000925a: jals       0x7720
c000925e: move       $a1, $fp
c0009260: b16        -0x156
c0009262: lw         $v1, 0x34($sp)
c0009264: sw         $s4, 0x10($sp)
c0009266: lui        $v0, 0x7004
c000926a: addiu      $a0, $v0, 0x1056
c000926e: move       $a1, $s5
c0009270: jals       0x24d8
c0009274: move       $a2, $fp
c0009276: b16        -0xdc
c0009278: lw         $v0, 0x38($sp)
c000927a: lw         $a2, 4($s4)
c000927e: beqzc      $a2, -0x140
c0009282: lw         $a0, 0x50($s3)
c0009286: andi16     $a1, $a0, 0x20
c0009288: beqz       $a1, -0x14a
c000928c: andi16     $a0, $a0, 1
c000928e: beqzc      $a0, -0x150
c0009292: lw         $a1, 0x20($fp)
c0009296: lw16       $a2, 0x20($a2)
c0009298: subu16     $a0, $a1, $a2
c000929a: blez       $a0, -0x15c
c000929e: nop        
c00092a0: lw         $a0, 0x3c($s4)
c00092a4: bne        $a0, $zero, -0x166
c00092a8: lw         $a0, -0x1540($gp)
c00092ac: andi16     $a0, $a0, 0x10
c00092ae: bnez16     $a0, 0x78
c00092b0: move       $a0, $s7
c00092b2: beq        $s0, $s6, 0x92
c00092b6: nop        
c00092b8: beq        $s0, $s5, 0x82
c00092bc: li16       $a0, 2
c00092be: bne        $s0, $a0, -0x180
c00092c2: nop        
c00092c4: jals       0x10e1c
c00092c8: move       $a0, $s4
c00092ca: b16        -0x182
c00092cc: lw         $v0, 0x34($sp)
c00092ce: lw         $v0, 0x4c($s0)
c00092d2: beq        $v1, $v0, 0x7c
c00092d6: lui        $s3, 0xc1ff
c00092da: lw16       $v1, 4($v0)
c00092dc: b16        -0x2ce
c00092de: sw         $v1, 0x38($sp)
c00092e0: lw         $v0, -0x1540($gp)
c00092e4: andi       $v0, $v0, 0x400
c00092e8: beqz       $v0, -0x100
c00092ec: lw         $a1, 0x34($sp)
c00092ee: lui        $a0, 0x7002
c00092f2: jal        0x2088
c00092f6: ori        $a0, $a0, 0xb01a
c00092fa: b16        -0x110
c00092fc: nop        
c00092fe: ext        $v0, $v0, 3, 1
c0009302: bne        $v0, $zero, -0x320
c0009306: lw         $v0, 0x34($sp)
c0009308: lw         $v0, -0x1540($gp)
c000930c: andi       $v0, $v0, 0x400
c0009310: beqz       $v0, -0x128
c0009314: lw         $a1, 0x34($sp)
c0009316: lui        $a0, 0x7002
c000931a: ori        $a0, $a0, 0xb03f
c000931e: jals       0x2088
c0009322: move       $a2, $zero
c0009324: b16        -0x13a
c0009326: nop        
c0009328: sw         $a2, 0x10($sp)
c000932a: sw         $a1, 0x1c($sp)
c000932c: sw         $zero, 0x14($sp)
c000932e: sw         $zero, 0x18($sp)
c0009330: sw         $zero, 0x20($sp)
c0009332: movep      $a1, $a2, $s0, $zero
c0009334: jals       0x27dc
c0009338: move       $a3, $zero
c000933a: b16        -0x8a
c000933c: nop        
c000933e: jals       0x14bb8
c0009342: nop        
c0009344: b16        -0x1fc
c0009346: lw         $v0, 0x34($sp)
c0009348: jals       0xf6c8
c000934c: nop        
c000934e: b16        -0x206
c0009350: lw         $v0, 0x34($sp)
c0009352: lw         $s4, 0x40($s0)
c0009356: addiu      $s0, $s0, 0x3c
c000935a: ori        $s3, $s3, 0xfffc
c000935e: bne        $s0, $s4, 0xa
c0009362: lw         $s5, 4($s4)
c0009366: b16        -0x17c
c0009368: nop        
c000936a: move       $s5, $v0
c000936c: lw         $v0, -0x70($s4)
c0009370: addiu      $s6, $s4, -0x70
c0009374: and        $a1, $v0, $s3
c0009378: movz       $a1, $zero, $v0
c000937c: lw16       $v1, 8($a1)
c000937e: lw16       $v0, ($a1)
c0009380: beq        $v1, $v0, 0xe
c0009384: move       $a0, $s6
c0009386: jals       0x55c8
c000938a: nop        
c000938c: bnez16     $v0, 0x1c
c000938e: addiu      $v0, $gp, -0x1544
c0009392: lw         $v0, 4($s5)
c0009396: bne        $s5, $s0, -0x30
c000939a: move       $s4, $s5
c000939c: addiu      $v0, $gp, -0x1544
c00093a0: addu       $s2, $v0, $s2
c00093a4: b16        -0x3a2
c00093a6: lw         $v0, 0x4c($s2)
c00093aa: addu       $s2, $v0, $s2
c00093ae: lw         $v0, 0x48($s2)
c00093b2: addiu      $s4, $s4, 8
c00093b6: sw         $s4, 0x48($s2)
c00093ba: sw         $v0, 0x78($s6)
c00093be: sw         $s4, 4($v0)
c00093c2: lw         $v0, 0x50($sp)
c00093c4: sw         $v0, 0x7c($s6)
c00093c8: b16        -0x3c6
c00093ca: lw         $v0, 0x4c($s2)
c00093ce: nop        
c00093d0: addiusp    -0x38
c00093d2: sll16      $v1, $a0, 6
c00093d4: sll16      $v0, $a0, 4
c00093d6: addu16     $v0, $v0, $v1
c00093d8: swm16      $s0, $s1, $s2, $ra, -0x18($sp)
c00093da: addiu      $s1, $gp, -0x1544
c00093de: addu16     $v0, $s1, $v0
c00093e0: lw         $v1, 0x15c($v0)
c00093e4: beqz16     $v1, 0x42
c00093e6: andi       $s2, $a2, 0xff
c00093ea: beqzc      $a1, 0x3a
c00093ee: lw         $v0, 0x194($v0)
c00093f2: bnez16     $v0, 0x34
c00093f4: lw         $v0, -0x1540($gp)
c00093f8: andi16     $v0, $v0, 0x10
c00093fa: bne        $v0, $zero, 0x92
c00093fe: move       $s0, $a0
c0009400: li16       $v0, 3
c0009402: beq        $s0, $v0, 0x26
c0009406: li16       $v0, 4
c0009408: beq        $s0, $v0, 0xa6
c000940c: li16       $v0, 2
c000940e: beq        $s0, $v0, 0x24
c0009412: nop        
c0009414: beqz       $s2, 0x10
c0009418: addiu      $v0, $s0, 0xa9
c000941c: sll16      $v0, $v0, 3
c000941e: addu16     $s1, $s1, $v0
c0009420: lw16       $v0, 0x10($s1)
c0009422: beqz16     $v0, 0x1e
c0009424: addiu      $a0, $s0, 9
c0009428: lwm16      $s0, $s1, $s2, $ra, -0x18($sp)
c000942a: jraddiusp  0x38
c000942c: jals       0xf6c8
c0009430: nop        
c0009432: b16        -0x20
c0009434: nop        
c0009436: jal        0x10e1c
c000943a: addiu      $a0, $gp, -0x134c
c000943e: b16        -0x2c
c0009440: nop        
c0009442: lw16       $v1, 0x14($s1)
c0009444: lui        $v0, 0xffff
c0009448: bne        $v1, $v0, -0x24
c000944c: nop        
c000944e: lui        $a1, 0xcf80
c0009452: lw         $v0, 0x160($a1)
c0009456: lw         $v1, 0x164($a1)
c000945a: lw         $a3, -0x103c($gp)
c000945e: lw         $t1, -0xef8($gp)
c0009462: xor        $a2, $v0, $v1
c0009466: bgez       $a2, 0xc
c000946a: lw         $t0, 0x18($a3)
c000946e: lw         $v0, 0x160($a1)
c0009472: lw         $v1, 0x164($a1)
c0009476: mtlo       $v0
c000947a: andi16     $a3, $v1, 0xffff
c000947c: lwm16      $s0, $s1, $s2, $ra, -0x18($sp)
c000947e: addiusp    0x38
c0009480: mthi       $a3
c0009484: maddu      $t1, $t0
c0009488: mflo       $a2
c000948a: j          0xac24
c000948e: mfhi       $a3
c0009490: lw16       $v0, 0x20($a1)
c0009492: lw16       $v1, 0x20($v1)
c0009494: sw         $zero, 0x14($sp)
c0009496: sw         $zero, 0x18($sp)
c0009498: sw         $v0, 0x1c($sp)
c000949a: sw         $v1, 0x10($sp)
c000949c: sw         $s2, 0x20($sp)
c000949e: lui        $a0, 0x7008
c00094a2: addiu      $a0, $a0, 0x3026
c00094a6: movep      $a1, $a2, $s0, $zero
c00094a8: jals       0x27dc
c00094ac: move       $a3, $zero
c00094ae: b16        -0xae
c00094b0: li16       $v0, 3
c00094b2: jals       0x14bb8
c00094b6: nop        
c00094b8: b16        -0xa6
c00094ba: nop        
c00094bc: addiusp    -0x28
c00094be: swm16      $s0, $s1, $s2, $s3, $ra, 0x14($sp)
c00094c0: lui        $s2, 0xc003
c00094c4: addiu      $s0, $s2, 0x2bc0
c00094c8: lw16       $v1, 0x2c($s0)
c00094ca: lw         $s1, 0x2bc0($s2)
c00094ce: li16       $v0, 1
c00094d0: sllv       $v0, $v0, $v1
c00094d4: and        $a0, $v0, $s1
c00094d8: beq        $v0, $a0, 0x104
c00094dc: sw         $zero, 0x2bc0($s2)
c00094e0: lw16       $a0, 4($s0)
c00094e2: and16      $a0, $v0
c00094e4: beq        $v0, $a0, 0xf8
c00094e8: li16       $v0, 1
c00094ea: lw16       $v1, 0x30($s0)
c00094ec: sllv       $v0, $v0, $v1
c00094f0: and        $a0, $v0, $s1
c00094f4: beq        $v0, $a0, 0x110
c00094f8: addiu      $s3, $gp, -0x1544
c00094fc: lw16       $a0, 4($s0)
c00094fe: and16      $a0, $v0
c0009500: beq        $v0, $a0, 0x104
c0009504: li16       $v0, 1
c0009506: lw16       $v1, 0x34($s0)
c0009508: sllv       $v0, $v0, $v1
c000950c: and        $a0, $v0, $s1
c0009510: beq        $v0, $a0, 0x11a
c0009514: sll16      $a0, $v1, 4
c0009516: lw16       $a0, 4($s0)
c0009518: and16      $a0, $v0
c000951a: beq        $v0, $a0, 0x10e
c000951e: li16       $v0, 1
c0009520: lw16       $v1, 0x38($s0)
c0009522: sllv       $v0, $v0, $v1
c0009526: and        $a0, $v0, $s1
c000952a: beq        $v0, $a0, 0x124
c000952e: sll16      $a0, $v1, 4
c0009530: lw16       $a0, 4($s0)
c0009532: and16      $a0, $v0
c0009534: beq        $v0, $a0, 0x118
c0009538: li16       $v0, 1
c000953a: lw16       $v1, 0x3c($s0)
c000953c: sllv       $v0, $v0, $v1
c0009540: and        $a0, $v0, $s1
c0009544: beq        $v0, $a0, 0x12e
c0009548: sll16      $a0, $v1, 4
c000954a: lw16       $a0, 4($s0)
c000954c: and16      $a0, $v0
c000954e: beq        $v0, $a0, 0x122
c0009552: li16       $v0, 1
c0009554: lw         $v1, 0x40($s0)
c0009558: sllv       $v0, $v0, $v1
c000955c: and        $a0, $v0, $s1
c0009560: beq        $v0, $a0, 0x138
c0009564: sll16      $a0, $v1, 4
c0009566: lw16       $a0, 4($s0)
c0009568: and16      $a0, $v0
c000956a: beq        $v0, $a0, 0x12c
c000956e: li16       $v0, 1
c0009570: lw         $v1, 0x44($s0)
c0009574: sllv       $v0, $v0, $v1
c0009578: and        $a0, $v0, $s1
c000957c: beq        $v0, $a0, 0x142
c0009580: sll16      $a0, $v1, 4
c0009582: lw16       $a0, 4($s0)
c0009584: and16      $a0, $v0
c0009586: beq        $v0, $a0, 0x136
c000958a: li16       $v0, 1
c000958c: lw         $v1, 0x48($s0)
c0009590: sllv       $v0, $v0, $v1
c0009594: and        $a0, $v0, $s1
c0009598: beq        $v0, $a0, 0x14c
c000959c: sll16      $a0, $v1, 4
c000959e: lw16       $a0, 4($s0)
c00095a0: and16      $a0, $v0
c00095a2: beq        $v0, $a0, 0x140
c00095a6: li16       $v0, 1
c00095a8: lw         $v1, 0x4c($s0)
c00095ac: sllv       $v0, $v0, $v1
c00095b0: and16      $s1, $v0
c00095b2: beq        $v0, $s1, 0x154
c00095b6: sll16      $a0, $v1, 4
c00095b8: lw16       $a0, 4($s0)
c00095ba: and16      $a0, $v0
c00095bc: beq        $v0, $a0, 0x14a
c00095c0: sll16      $a0, $v1, 4
c00095c2: lw         $v0, -0x12f8($gp)
c00095c6: bnez16     $v0, 0xc
c00095c8: lw         $v1, -0x10c4($gp)
c00095cc: li16       $v0, 3
c00095ce: beq        $v1, $v0, 0x1c6
c00095d2: nop        
c00095d4: lbu        $v0, 0x50($s0)
c00095d8: bnezc      $v0, 0x144
c00095dc: lwm16      $s0, $s1, $s2, $s3, $ra, 0x14($sp)
c00095de: jraddiusp  0x28
c00095e0: sll16      $a0, $v1, 4
c00095e2: sll16      $v1, $v1, 6
c00095e4: addu16     $v1, $a0, $v1
c00095e6: addiu      $s3, $gp, -0x1544
c00095ea: addu       $a0, $s3, $v1
c00095ee: jal        0x8fac
c00095f2: addiu      $a0, $a0, 0x158
c00095f6: lw16       $v1, 0x30($s0)
c00095f8: li16       $v0, 1
c00095fa: sllv       $v0, $v0, $v1
c00095fe: and        $a0, $v0, $s1
c0009602: bne        $v0, $a0, -0x10a
c0009606: nop        
c0009608: sll16      $a0, $v1, 4
c000960a: sll16      $v1, $v1, 6
c000960c: addu16     $v1, $a0, $v1
c000960e: addu       $a0, $s3, $v1
c0009612: jal        0x8fac
c0009616: addiu      $a0, $a0, 0x158
c000961a: lw16       $v1, 0x34($s0)
c000961c: li16       $v0, 1
c000961e: sllv       $v0, $v0, $v1
c0009622: and        $a0, $v0, $s1
c0009626: bne        $v0, $a0, -0x114
c000962a: nop        
c000962c: sll16      $a0, $v1, 4
c000962e: sll16      $v1, $v1, 6
c0009630: addu16     $v1, $a0, $v1
c0009632: addu       $a0, $s3, $v1
c0009636: jal        0x8fac
c000963a: addiu      $a0, $a0, 0x158
c000963e: lw16       $v1, 0x38($s0)
c0009640: li16       $v0, 1
c0009642: sllv       $v0, $v0, $v1
c0009646: and        $a0, $v0, $s1
c000964a: bne        $v0, $a0, -0x11e
c000964e: nop        
c0009650: sll16      $a0, $v1, 4
c0009652: sll16      $v1, $v1, 6
c0009654: addu16     $v1, $a0, $v1
c0009656: addu       $a0, $s3, $v1
c000965a: jal        0x8fac
c000965e: addiu      $a0, $a0, 0x158
c0009662: lw16       $v1, 0x3c($s0)
c0009664: li16       $v0, 1
c0009666: sllv       $v0, $v0, $v1
c000966a: and        $a0, $v0, $s1
c000966e: bne        $v0, $a0, -0x128
c0009672: nop        
c0009674: sll16      $a0, $v1, 4
c0009676: sll16      $v1, $v1, 6
c0009678: addu16     $v1, $a0, $v1
c000967a: addu       $a0, $s3, $v1
c000967e: jal        0x8fac
c0009682: addiu      $a0, $a0, 0x158
c0009686: lw         $v1, 0x40($s0)
c000968a: li16       $v0, 1
c000968c: sllv       $v0, $v0, $v1
c0009690: and        $a0, $v0, $s1
c0009694: bne        $v0, $a0, -0x132
c0009698: nop        
c000969a: sll16      $a0, $v1, 4
c000969c: sll16      $v1, $v1, 6
c000969e: addu16     $v1, $a0, $v1
c00096a0: addu       $a0, $s3, $v1
c00096a4: jal        0x8fac
c00096a8: addiu      $a0, $a0, 0x158
c00096ac: lw         $v1, 0x44($s0)
c00096b0: li16       $v0, 1
c00096b2: sllv       $v0, $v0, $v1
c00096b6: and        $a0, $v0, $s1
c00096ba: bne        $v0, $a0, -0x13c
c00096be: nop        
c00096c0: sll16      $a0, $v1, 4
c00096c2: sll16      $v1, $v1, 6
c00096c4: addu16     $v1, $a0, $v1
c00096c6: addu       $a0, $s3, $v1
c00096ca: jal        0x8fac
c00096ce: addiu      $a0, $a0, 0x158
c00096d2: lw         $v1, 0x48($s0)
c00096d6: li16       $v0, 1
c00096d8: sllv       $v0, $v0, $v1
c00096dc: and        $a0, $v0, $s1
c00096e0: bne        $v0, $a0, -0x146
c00096e4: nop        
c00096e6: sll16      $a0, $v1, 4
c00096e8: sll16      $v1, $v1, 6
c00096ea: addu16     $v1, $a0, $v1
c00096ec: addu       $a0, $s3, $v1
c00096f0: jal        0x8fac
c00096f4: addiu      $a0, $a0, 0x158
c00096f8: lw         $v1, 0x4c($s0)
c00096fc: li16       $v0, 1
c00096fe: sllv       $v0, $v0, $v1
c0009702: and16      $s1, $v0
c0009704: bne        $v0, $s1, -0x150
c0009708: sll16      $a0, $v1, 4
c000970a: sll16      $v1, $v1, 6
c000970c: addu16     $v1, $a0, $v1
c000970e: addu       $a0, $s3, $v1
c0009712: jal        0x8fac
c0009716: addiu      $a0, $a0, 0x158
c000971a: b16        -0x156
c000971c: lw         $v0, -0x12f8($gp)
c0009720: lw16       $v0, 8($s0)
c0009722: bnez16     $v0, 0x5e
c0009724: lui        $a0, 0xc003
c0009728: lw16       $v0, 0xc($s0)
c000972a: bnez16     $v0, 0x5a
c000972c: lui        $a1, 0xc003
c0009730: lw16       $v0, 0x10($s0)
c0009732: bnezc      $v0, 0x50
c0009736: lw16       $v0, 0x14($s0)
c0009738: bnezc      $v0, 0x4a
c000973c: lw16       $v0, 0x18($s0)
c000973e: bnezc      $v0, 0x44
c0009742: lw16       $v0, 0x1c($s0)
c0009744: bnezc      $v0, 0x3e
c0009748: lw16       $v0, 0x20($s0)
c000974a: bnezc      $v0, 0x38
c000974e: lw16       $v0, 0x24($s0)
c0009750: bnezc      $v0, 0x32
c0009754: lw16       $v0, 0x28($s0)
c0009756: bnez16     $v0, 0x2a
c0009758: li16       $v0, 2
c000975a: sw16       $v0, 0x30($s0)
c000975c: sw16       $v0, 0x3c($s0)
c000975e: li16       $v0, 5
c0009760: sw         $v0, 0x40($s0)
c0009764: li16       $v0, 6
c0009766: li16       $v1, 3
c0009768: sw         $v0, 0x44($s0)
c000976c: li16       $v0, 7
c000976e: sw16       $v1, 0x2c($s0)
c0009770: sw         $v0, 0x48($s0)
c0009774: li16       $v1, 4
c0009776: li16       $v0, 8
c0009778: sw16       $v1, 0x34($s0)
c000977a: sw16       $zero, 0x38($s0)
c000977c: b16        -0x1a2
c000977e: sw         $v0, 0x4c($s0)
c0009782: lui        $a1, 0xc003
c0009786: lwm16      $s0, $s1, $s2, $s3, $ra, 0x14($sp)
c0009788: addiu      $a0, $a0, 0x2bc8
c000978c: addiu      $a1, $a1, 0x2bec
c0009790: li16       $a2, 9
c0009792: j          0x7cf0
c0009796: addiusp    0x28
c0009798: jals       0x13b50
c000979c: nop        
c000979e: lw         $v0, -0x12f8($gp)
c00097a2: bne        $v0, $zero, -0x1d2
c00097a6: lw         $v0, 0x2bc0($s2)
c00097aa: ori        $v0, $v0, 8
c00097ae: b16        -0x1dc
c00097b0: sw         $v0, 0x2bc0($s2)
c00097b4: lui        $v1, 0xc003
c00097b8: lw16       $v0, ($a0)
c00097ba: lw         $a1, 0x2bc0($v1)
c00097be: addiu      $a3, $v1, 0x2bc0
c00097c2: lw         $t0, 4($a3)
c00097c6: li16       $a3, 1
c00097c8: sllv       $v0, $a3, $v0
c00097cc: or16       $a1, $v0
c00097ce: sw16       $zero, 4($a0)
c00097d0: bne        $t0, $zero, 0x1a
c00097d4: sw         $a1, 0x2bc0($v1)
c00097d8: lw         $a2, -0x10c4($gp)
c00097dc: bnez16     $a2, 0x10
c00097de: lw         $a2, -0x1520($gp)
c00097e2: andi       $t0, $a2, 0x41
c00097e6: beq        $t0, $a3, 6
c00097ea: lw         $a3, -0xdc4($gp)
c00097ee: jrc        $ra
c00097f0: lui        $t0, 0xc
c00097f4: and        $a3, $a3, $t0
c00097f8: bnez16     $a3, -0xc
c00097fa: lw         $a3, -0x1544($gp)
c00097fe: ext        $a3, $a3, 0x10, 1
c0009802: bnez16     $a3, -0x16
c0009804: andi       $a2, $a2, 0x100
c0009808: bnez16     $a2, -0x1c
c000980a: not16      $v0, $v0
c000980c: and16      $v0, $a1
c000980e: j          0x8fac
c0009812: sw         $v0, 0x2bc0($v1)
c0009816: nop        
c0009818: addiusp    -0x30
c000981a: swm16      $s0, $s1, $s2, $s3, $ra, 0x1c($sp)
c000981c: andi16     $s1, $a0, 1
c000981e: move       $s0, $a0
c0009820: bnez16     $s1, 0xe
c0009822: move       $s3, $a1
c0009824: lw         $v0, -0x1538($gp)
c0009828: andi16     $v0, $v0, 8
c000982a: bne        $v0, $zero, 0x1ca
c000982e: li16       $a0, 4
c0009830: jal        0x158c
c0009834: lui        $s2, 0xcf80
c0009838: sw         $s0, 0x38($s2)
c000983c: li16       $a0, 1
c000983e: jals       0x7c58
c0009842: move       $a1, $zero
c0009844: ori        $a3, $s0, 2
c0009848: sw         $a3, 0x38($s2)
c000984c: lw         $v0, -0x1540($gp)
c0009850: andi       $v0, $v0, 0x200
c0009854: bne        $v0, $zero, 0x1aa
c0009858: lui        $a0, 0x7003
c000985c: lui        $v0, 0xcf80
c0009860: lw         $t8, 0x160($v0)
c0009864: lw         $t9, 0x164($v0)
c0009868: xor        $v1, $t8, $t9
c000986c: bgez       $v1, 0x10
c0009870: lui        $t5, 0x8000
c0009874: lw         $t8, 0x160($v0)
c0009878: lw         $t9, 0x164($v0)
c000987c: lui        $t5, 0x8000
c0009880: move       $t2, $zero
c0009882: lui        $t1, 0xcf80
c0009886: addiu      $t4, $zero, -0xc01
c000988a: addiu      $t3, $zero, 0x7d0
c000988e: addiu      $t5, $t5, 0x130
c0009892: addiu      $t6, $zero, 0xc00
c0009896: lw         $v0, 0x130($t1)
c000989a: li16       $a0, 0x14
c000989c: move       $v1, $zero
c000989e: sw         $v0, 0x14($sp)
c00098a0: lw         $a1, 0x130($t1)
c00098a4: sll16      $v0, $v1, 2
c00098a6: addiur1sp  $a2, 0x10
c00098a8: addu16     $v0, $a2, $v0
c00098aa: sw16       $a1, ($v0)
c00098ac: addiur2    $a0, $a0, -1
c00098ae: lw         $v0, 0x10($sp)
c00098b0: lw         $t0, 0x14($sp)
c00098b2: xor        $v0, $t0, $v0
c00098b6: andi       $v0, $v0, 0xc00
c00098ba: beqz16     $v0, 0xa
c00098bc: xori       $v1, $v1, 1
c00098c0: bnez16     $a0, -0x22
c00098c2: and        $a1, $a1, $t4
c00098c6: andi       $v0, $a1, 0x400
c00098ca: bnez16     $v0, 0x2a
c00098cc: andi       $a1, $a1, 0x800
c00098d0: bnezc      $a1, 0xea
c00098d4: beq        $t2, $t3, 8
c00098d8: lw         $v0, -0x1518($gp)
c00098dc: b16        -0x48
c00098de: addius5    $t2, 1
c00098e0: lw         $v1, 0xddc($v0)
c00098e4: sw         $t5, 0xdd4($v0)
c00098e8: sw         $t6, 0xdd8($v0)
c00098ec: addiur2    $v1, $v1, 1
c00098ee: sw         $v1, 0xddc($v0)
c00098f2: b16        -0x5e
c00098f4: addius5    $t2, 1
c00098f6: sltiu      $t2, $t2, 0x7d0
c00098fa: beqz       $t2, 0xca
c00098fe: addiu      $s2, $zero, 1
c0009902: lui        $a0, 0xcf80
c0009906: lw         $v0, 0x160($a0)
c000990a: lw         $v1, 0x164($a0)
c000990e: xor        $a1, $v0, $v1
c0009912: bgez       $a1, 0xa
c0009916: nop        
c0009918: lw         $v0, 0x160($a0)
c000991c: lw         $v1, 0x164($a0)
c0009920: lw         $a0, -0x1540($gp)
c0009924: andi       $a0, $a0, 0x200
c0009928: bne        $a0, $zero, 0xe6
c000992c: lui        $a0, 0x7002
c0009930: jals       0x15b0
c0009934: nop        
c0009936: lui        $v0, 0xcf80
c000993a: addiu      $v1, $zero, 0xc00
c000993e: sw16       $zero, 0x38($v0)
c0009940: sw         $v1, 0x138($v0)
c0009944: lw         $v0, 0x130($v0)
c0009948: andi       $v0, $v0, 0xc00
c000994c: beqz16     $v0, 0x5e
c000994e: lui        $v0, 0xcf80
c0009952: move       $a0, $zero
c0009954: addiu      $a2, $v0, 0x138
c0009958: addiu      $t2, $zero, 0xc00
c000995c: addiu      $a1, $zero, 0xc00
c0009960: addiu      $a3, $zero, 0x7d0
c0009964: addiu      $t1, $zero, 0x130
c0009968: sw16       $a1, ($a2)
c000996a: addiur2    $a0, $a0, 1
c000996c: lw         $v1, 0x130($v0)
c0009970: andi       $v1, $v1, 0xc00
c0009974: beqzc      $v1, 0x2a
c0009978: bne        $a0, $a3, -0x14
c000997c: lw         $v1, -0x1518($gp)
c0009980: lw         $t0, 0xddc($v1)
c0009984: sw         $t1, 0xdd4($v1)
c0009988: sw         $t2, 0xdd8($v1)
c000998c: addius5    $t0, 1
c000998e: sw         $t0, 0xddc($v1)
c0009992: sw16       $a1, ($a2)
c0009994: addiur2    $a0, $a0, 1
c0009996: lw         $v1, 0x130($v0)
c000999a: andi       $v1, $v1, 0xc00
c000999e: bnezc      $v1, -0x2a
c00099a2: sltiu      $a0, $a0, 0x7d0
c00099a6: beqz16     $a0, 0x3c
c00099a8: lw         $v0, -0x1518($gp)
c00099ac: beqz16     $s1, 0xa
c00099ae: lw         $v0, -0x1538($gp)
c00099b2: andi16     $v0, $v0, 8
c00099b4: bnez16     $v0, 0x6e
c00099b6: li16       $a0, 3
c00099b8: move       $v0, $s2
c00099ba: lwm16      $s0, $s1, $s2, $s3, $ra, 0x1c($sp)
c00099bc: jraddiusp  0x30
c00099be: sltiu      $t2, $t2, 0x7d0
c00099c2: bne        $t2, $zero, -0xc4
c00099c6: move       $s2, $zero
c00099c8: lw         $v0, -0x1518($gp)
c00099cc: lw         $v1, 0xddc($v0)
c00099d0: sw         $zero, 0xdd4($v0)
c00099d4: sw         $zero, 0xdd8($v0)
c00099d8: addiur2    $v1, $v1, 1
c00099da: sw         $v1, 0xddc($v0)
c00099de: b16        -0xda
c00099e0: lui        $a0, 0xcf80
c00099e4: lw         $v1, 0xddc($v0)
c00099e8: sw         $zero, 0xdd4($v0)
c00099ec: sw         $zero, 0xdd8($v0)
c00099f0: addiur2    $v1, $v1, 1
c00099f2: b16        -0x48
c00099f4: sw         $v1, 0xddc($v0)
c00099f8: jals       0x4248
c00099fc: move       $a1, $s0
c00099fe: b16        -0x1d0
c0009a00: nop        
c0009a02: movep      $a1, $a2, $s1, $s3
c0009a04: jal        0x22b0
c0009a08: ori        $a0, $a0, 0xa045
c0009a0c: b16        -0x1ae
c0009a0e: lui        $v0, 0xcf80
c0009a12: ori        $a0, $a0, 0xa02b
c0009a16: move       $a1, $s2
c0009a18: jal        0x2088
c0009a1c: subu       $a2, $v0, $t8
c0009a20: b16        -0xf2
c0009a22: nop        
c0009a24: jals       0x4248
c0009a28: move       $a1, $s0
c0009a2a: b16        -0x72
c0009a2c: move       $v0, $s2
c0009a2e: nop        
c0009a30: jr16       $ra
c0009a32: li16       $v0, 1
c0009a34: li16       $v0, 1
c0009a36: sllv       $a0, $v0, $a0
c0009a3a: addiur2    $a0, $a0, -1
c0009a3c: andi16     $a0, $a0, 0xff
c0009a3e: lui        $v0, 0xcf80
c0009a42: sw         $a0, 0x50($v0)
c0009a46: jrc        $ra
c0009a48: addiusp    -0x30
c0009a4a: swm32      $s0, $s1, $s2, $s3, $s4, $s5, $s6, $ra, 0x10($sp)
c0009a4e: lui        $s5, 0xc003
c0009a52: addiu      $s5, $s5, 0x2c40
c0009a56: lw         $v0, 8($s5)
c0009a5a: andi16     $a0, $a0, 0xff
c0009a5c: beqz       $a0, 0xfe
c0009a60: andi16     $v0, $v0, 2
c0009a62: beqz       $v0, 0x140
c0009a66: lw         $s6, 0x18($s5)
c0009a6a: jals       0x19ec
c0009a6e: nop        
c0009a70: beqz       $s6, 0xf4
c0009a74: sltiu      $v0, $s6, 2
c0009a78: bne        $v0, $zero, 0x136
c0009a7c: addiu      $s4, $zero, -2
c0009a80: li16       $a1, 1
c0009a82: li16       $v0, 1
c0009a84: sllv       $v0, $v0, $s6
c0009a88: addiur2    $v0, $v0, -1
c0009a8a: and        $s4, $v0, $s4
c0009a8e: sll        $s4, $s4, 0xa
c0009a92: ori        $s4, $s4, 1
c0009a96: lw         $v0, -0x1540($gp)
c0009a9a: andi       $v0, $v0, 0x200
c0009a9e: bne        $v0, $zero, 0x16e
c0009aa2: ori        $s0, $s4, 0x200
c0009aa6: addiu      $s1, $zero, -2
c0009aaa: and        $s1, $s4, $s1
c0009aae: lui        $s2, 0x7000
c0009ab2: andi       $s4, $s4, 1
c0009ab6: addiu      $s3, $zero, 0x10
c0009aba: ori        $s2, $s2, 0xa033
c0009abe: beqz       $s4, 0x74
c0009ac2: ori        $s1, $s1, 0x200
c0009ac6: movep      $a1, $a2, $s0, $zero
c0009ac8: jals       0x9818
c0009acc: nop        
c0009ace: bnez16     $v0, 0x28
c0009ad0: lui        $v0, 0xcf80
c0009ad4: lw         $v0, -0x1540($gp)
c0009ad8: andi       $v0, $v0, 0x200
c0009adc: beqzc      $v0, -0x1a
c0009ae0: jals       0x1c98
c0009ae4: move       $a0, $s2
c0009ae6: movep      $a1, $a2, $s0, $zero
c0009ae8: jals       0x9818
c0009aec: nop        
c0009aee: beqz16     $v0, -0x18
c0009af0: lw         $v0, -0x1540($gp)
c0009af4: lui        $v0, 0xcf80
c0009af8: lw16       $v1, 4($v0)
c0009afa: lw16       $v0, ($v0)
c0009afc: andi16     $v0, $v0, 3
c0009afe: bnezc      $v0, 0x104
c0009b02: movep      $a1, $a2, $s1, $zero
c0009b04: jals       0x9818
c0009b08: nop        
c0009b0a: bnez16     $v0, 0x20
c0009b0c: lw         $v0, -0x1540($gp)
c0009b10: andi       $v0, $v0, 0x200
c0009b14: beqzc      $v0, -0x16
c0009b18: jals       0x1c98
c0009b1c: move       $a0, $s2
c0009b1e: movep      $a1, $a2, $s1, $zero
c0009b20: jals       0x9818
c0009b24: nop        
c0009b26: beqz16     $v0, -0x18
c0009b28: lw         $v0, -0x1540($gp)
c0009b2c: addius5    $s3, -1
c0009b2e: beqzc      $s3, 0x6e
c0009b32: bnezc      $s4, -0x70
c0009b36: movep      $a1, $a2, $s0, $zero
c0009b38: jals       0x9818
c0009b3c: nop        
c0009b3e: bnez16     $v0, 0x4a
c0009b40: lw         $v0, -0x1540($gp)
c0009b44: andi       $v0, $v0, 0x200
c0009b48: beqz16     $v0, -0x1c
c0009b4a: addius5    $s3, -1
c0009b4c: addius5    $s3, 1
c0009b4e: move       $a0, $s2
c0009b50: jals       0x1c98
c0009b54: addius5    $s3, -1
c0009b56: bnezc      $s3, -0x28
c0009b5a: b16        0x44
c0009b5c: nop        
c0009b5e: beqzc      $v0, 0x16
c0009b62: jals       0x19ec
c0009b66: nop        
c0009b68: jal        0x15608
c0009b6c: addu       $s6, $zero, $zero
c0009b70: addiu      $s4, $zero, 0x400
c0009b74: b16        -0xe0
c0009b76: li16       $a1, 1
c0009b78: move       $s6, $zero
c0009b7a: move       $a1, $zero
c0009b7c: lw         $v0, -0x1540($gp)
c0009b80: andi       $v0, $v0, 0x200
c0009b84: bnez16     $v0, 0x40
c0009b86: lui        $a0, 0x7002
c0009b8a: bnezc      $s6, 0x46
c0009b8e: lw         $v0, 8($s5)
c0009b92: addiu      $v1, $zero, -8
c0009b96: and16      $v0, $v1
c0009b98: ori        $v0, $v0, 1
c0009b9c: sw         $v0, 8($s5)
c0009ba0: lwm32      $s0, $s1, $s2, $s3, $s4, $s5, $s6, $ra, 0x10($sp)
c0009ba4: jraddiusp  0x30
c0009ba6: beqz       $s6, -0x2e
c0009baa: move       $a1, $zero
c0009bac: b16        -0x12c
c0009bae: addiu      $s4, $zero, -1
c0009bb2: lw         $v0, -0x1540($gp)
c0009bb6: addiu      $s6, $zero, 1
c0009bba: andi       $v0, $v0, 0x200
c0009bbe: beqz16     $v0, -0x36
c0009bc0: li16       $a1, 1
c0009bc2: lui        $a0, 0x7002
c0009bc6: ori        $a0, $a0, 0xa009
c0009bca: jals       0x2088
c0009bce: move       $a2, $s6
c0009bd0: beqzc      $s6, -0x46
c0009bd4: jal        0x15e0
c0009bd8: lw         $a0, -0x1040($gp)
c0009bdc: lw         $v0, 8($s5)
c0009be0: andi16     $v1, $v0, 1
c0009be2: beqz16     $v1, 0x12
c0009be4: addiu      $v1, $zero, -8
c0009be8: jals       0x15594
c0009bec: nop        
c0009bee: lw         $v0, 8($s5)
c0009bf2: addiu      $v1, $zero, -8
c0009bf6: and16      $v0, $v1
c0009bf8: ori        $v0, $v0, 2
c0009bfc: sw         $v0, 8($s5)
c0009c00: lwm32      $s0, $s1, $s2, $s3, $s4, $s5, $s6, $ra, 0x10($sp)
c0009c04: jraddiusp  0x30
c0009c06: bnezc      $s3, -0x80
c0009c0a: lwm32      $s0, $s1, $s2, $s3, $s4, $s5, $s6, $ra, 0x10($sp)
c0009c0e: jraddiusp  0x30
c0009c10: lui        $a0, 0x7002
c0009c14: ori        $a0, $a0, 0xa009
c0009c18: jals       0x2088
c0009c1c: move       $a2, $s6
c0009c1e: b16        -0x176
c0009c20: addiu      $s1, $zero, -2
c0009c24: lw         $v0, -0x1540($gp)
c0009c28: addiusp    -0x20
c0009c2a: swm16      $s0, $s1, $s2, $ra, 0x10($sp)
c0009c2c: move       $s1, $a0
c0009c2e: andi       $v0, $v0, 0x200
c0009c32: lw         $s2, -0x1518($gp)
c0009c36: bne        $v0, $zero, 0x94
c0009c3a: lui        $s0, 0xc003
c0009c3e: lw         $v0, 0x2c40($s0)
c0009c42: ext        $v0, $v0, 0x10, 1
c0009c46: beqzc      $v0, 0x68
c0009c4a: lw         $v1, 8($s2)
c0009c4e: li16       $v0, 2
c0009c50: bne        $v1, $v0, 0x44
c0009c54: lw         $v0, -0x1540($gp)
c0009c58: beqz16     $s1, 0x26
c0009c5a: addiu      $s0, $s0, 0x2c40
c0009c5e: lwp        $v0, 0x14($s0)
c0009c62: beq        $v0, $v1, 0x10
c0009c66: nop        
c0009c68: beqzc      $v0, 0x1a
c0009c6c: lw16       $v1, 8($s0)
c0009c6e: sw16       $v0, 0x18($s0)
c0009c70: andi16     $v0, $v1, 2
c0009c72: bnezc      $v0, 0x4e
c0009c76: lw16       $v0, 4($s0)
c0009c78: li16       $v1, 1
c0009c7a: lwm16      $s0, $s1, $s2, $ra, 0x10($sp)
c0009c7c: sw16       $v1, ($v0)
c0009c7e: jraddiusp  0x20
c0009c80: lw16       $v0, 0x18($s0)
c0009c82: beqzc      $v0, -0x10
c0009c86: lw16       $v0, 8($s0)
c0009c88: andi16     $v0, $v0, 2
c0009c8a: beqzc      $v0, -0x18
c0009c8e: jals       0x9a48
c0009c92: move       $a0, $zero
c0009c94: b16        -0x20
c0009c96: nop        
c0009c98: andi       $v0, $v0, 0x200
c0009c9c: beqz16     $v0, 0x18
c0009c9e: lui        $s0, 0xc003
c0009ca2: lw         $a1, 8($s2)
c0009ca6: lui        $a0, 0x7001
c0009caa: jal        0x1e90
c0009cae: ori        $a0, $a0, 0xa037
c0009cb2: lui        $s0, 0xc003
c0009cb6: addiu      $s0, $s0, 0x2c40
c0009cba: lw16       $v0, 4($s0)
c0009cbc: li16       $v1, 1
c0009cbe: lwm16      $s0, $s1, $s2, $ra, 0x10($sp)
c0009cc0: sw16       $v1, ($v0)
c0009cc2: jraddiusp  0x20
c0009cc4: jals       0x9a48
c0009cc8: li16       $a0, 1
c0009cca: b16        -0x56
c0009ccc: nop        
c0009cce: lw         $a2, 0x2c40($s0)
c0009cd2: lui        $a0, 0x7002
c0009cd6: ori        $a0, $a0, 0xa008
c0009cda: jals       0x2088
c0009cde: move       $a1, $s1
c0009ce0: b16        -0xa0
c0009ce2: lw         $v0, 0x2c40($s0)
c0009ce6: nop        
c0009ce8: lw         $v0, -0x1540($gp)
c0009cec: addiusp    -0x20
c0009cee: swm16      $s0, $s1, $s2, $ra, 0x10($sp)
c0009cf0: lw         $s2, -0x1518($gp)
c0009cf4: andi       $v0, $v0, 0x200
c0009cf8: bnez16     $v0, 0x68
c0009cfa: lui        $s1, 0xc003
c0009cfe: li16       $s0, 1
c0009d00: sw         $s0, 8($s2)
c0009d04: jals       0x14e1c
c0009d08: nop        
c0009d0a: beq        $v0, $s0, 0x10
c0009d0e: lui        $v1, 0xcf80
c0009d12: lw         $v0, 0xb58($v1)
c0009d16: ori        $v0, $v0, 0x1000
c0009d1a: sw         $v0, 0xb58($v1)
c0009d1e: lw         $v0, -0xf9c($gp)
c0009d22: beqz16     $v0, 0x2c
c0009d24: lw         $v1, -0xf98($gp)
c0009d28: move       $v0, $zero
c0009d2a: sw         $v0, -0xf9c($gp)
c0009d2e: lw         $v0, -0x1540($gp)
c0009d32: lui        $v1, 0xffff
c0009d36: andi       $v0, $v0, 0x200
c0009d3a: bnez16     $v0, 0x60
c0009d3c: sw         $v1, -0xf98($gp)
c0009d40: lw         $v0, 0x2c40($s1)
c0009d44: ext        $v1, $v0, 0x11, 1
c0009d48: bnezc      $v1, 0x34
c0009d4c: lwm16      $s0, $s1, $s2, $ra, 0x10($sp)
c0009d4e: jraddiusp  0x20
c0009d50: lui        $v0, 0xffff
c0009d54: bne        $v1, $v0, -0x30
c0009d58: lw         $v0, 0x2c40($s1)
c0009d5c: b16        -0x16
c0009d5e: ext        $v1, $v0, 0x11, 1
c0009d62: addiu      $v0, $s1, 0x2c40
c0009d66: lw         $a2, 8($s2)
c0009d6a: lw16       $a1, 8($v0)
c0009d6c: lw         $a3, 0x2c40($s1)
c0009d70: lui        $a0, 0x7003
c0009d74: jal        0x22b0
c0009d78: ori        $a0, $a0, 0xa012
c0009d7c: b16        -0x7e
c0009d7e: li16       $s0, 1
c0009d80: lui        $v1, 0xfffd
c0009d84: ori        $v1, $v1, 0xffff
c0009d88: and16      $v0, $v1
c0009d8a: sw         $v0, 0x2c40($s1)
c0009d8e: addiu      $s1, $s1, 0x2c40
c0009d92: lw16       $v0, 4($s1)
c0009d94: li16       $v1, 1
c0009d96: lwm16      $s0, $s1, $s2, $ra, 0x10($sp)
c0009d98: sw16       $v1, ($v0)
c0009d9a: jraddiusp  0x20
c0009d9c: addiu      $v0, $s1, 0x2c40
c0009da0: lw         $a2, 8($s2)
c0009da4: lw16       $a1, 8($v0)
c0009da6: lw         $a3, 0x2c40($s1)
c0009daa: lui        $a0, 0x7003
c0009dae: jal        0x22b0
c0009db2: ori        $a0, $a0, 0xa016
c0009db6: b16        -0x74
c0009db8: lw         $v0, 0x2c40($s1)
c0009dbc: lw         $v0, -0x1540($gp)
c0009dc0: addiusp    -0x18
c0009dc2: swm16      $s0, $ra, 0x10($sp)
c0009dc4: andi       $v0, $v0, 0x200
c0009dc8: bnez16     $v0, 0x64
c0009dca: lw         $s0, -0x1518($gp)
c0009dce: lui        $a0, 0xcf80
c0009dd2: lw         $v0, 0x160($a0)
c0009dd6: lw         $v1, 0x164($a0)
c0009dda: xor        $a1, $v0, $v1
c0009dde: bgez       $a1, 0x10
c0009de2: lw         $a2, -0x1514($gp)
c0009de6: lw         $v0, 0x160($a0)
c0009dea: lw         $v1, 0x164($a0)
c0009dee: lw         $a2, -0x1514($gp)
c0009df2: li16       $a0, 3
c0009df4: sw16       $a0, 8($s0)
c0009df6: andi16     $a3, $v1, 0xffff
c0009df8: lui        $a1, 0xbfc0
c0009dfc: lw         $v1, 0x230($a2)
c0009e00: li16       $a0, 1
c0009e02: sw         $v0, 0xde0($s0)
c0009e06: sw         $a3, 0xde4($s0)
c0009e0a: addiur2    $v0, $v1, 1
c0009e0c: sw         $v0, 0x230($a2)
c0009e10: sw         $a0, 0x1800($a1)
c0009e14: ehb        
c0009e18: sync       0
c0009e1c: lui        $v0, 0xcf80
c0009e20: lw         $v1, 0x1800($a1)
c0009e24: lwm16      $s0, $ra, 0x10($sp)
c0009e26: lw16       $v1, 0x20($v0)
c0009e28: sw         $a0, 0x8a8($v0)
c0009e2c: jraddiusp  0x18
c0009e2e: lui        $v0, 0xc003
c0009e32: addiu      $v1, $v0, 0x2c40
c0009e36: lw16       $a2, 8($s0)
c0009e38: lw16       $a1, 8($v1)
c0009e3a: lw         $a3, 0x2c40($v0)
c0009e3e: lui        $a0, 0x7003
c0009e42: jal        0x22b0
c0009e46: ori        $a0, $a0, 0xa002
c0009e4a: b16        -0x7a
c0009e4c: lui        $a0, 0xcf80
c0009e50: lw         $v1, -0x13e8($gp)
c0009e54: addiusp    -0x40
c0009e56: swm32      $s0, $s1, $s2, $s3, $s4, $s5, $ra, 0x24($sp)
c0009e5a: lui        $s2, 0xc003
c0009e5e: addiu      $s1, $s2, 0x2c40
c0009e62: beqz       $v1, 0x162
c0009e66: lw16       $v0, 0xc($s1)
c0009e68: ori        $s0, $v0, 1
c0009e6c: lw         $v0, -0x1398($gp)
c0009e70: beqz       $v0, 0x164
c0009e74: lw         $v0, -0x1360($gp)
c0009e78: ori        $s0, $s0, 2
c0009e7c: lw         $v0, -0x1348($gp)
c0009e80: beqz       $v0, 0x160
c0009e84: lw         $v0, -0x1310($gp)
c0009e88: ori        $s0, $s0, 4
c0009e8c: lw         $v0, -0x12f8($gp)
c0009e90: beqz       $v0, 0x15c
c0009e94: lw         $v0, -0x12c0($gp)
c0009e98: ori        $s0, $s0, 8
c0009e9c: lw         $v0, -0x12a8($gp)
c0009ea0: beqz       $v0, 0x158
c0009ea4: lw         $v0, -0x1270($gp)
c0009ea8: ori        $s0, $s0, 0x10
c0009eac: lw         $v0, -0x1258($gp)
c0009eb0: beqz       $v0, 0x154
c0009eb4: lw         $v0, -0x1220($gp)
c0009eb8: ori        $s0, $s0, 0x20
c0009ebc: lw         $v0, -0x1208($gp)
c0009ec0: beqz       $v0, 0x150
c0009ec4: lw         $v0, -0x11d0($gp)
c0009ec8: ori        $s0, $s0, 0x40
c0009ecc: lw         $v0, -0x11b8($gp)
c0009ed0: beqz       $v0, 0x14c
c0009ed4: lw         $v0, -0x1180($gp)
c0009ed8: ori        $s0, $s0, 0x80
c0009edc: lw         $v0, -0x1168($gp)
c0009ee0: beqz       $v0, 0x148
c0009ee4: lw         $v0, -0x1130($gp)
c0009ee8: ori        $s0, $s0, 0x100
c0009eec: lw         $v0, -0x1540($gp)
c0009ef0: lui        $s5, 0xc003
c0009ef4: sw         $s0, 0xc($s1)
c0009ef8: andi       $v0, $v0, 0x200
c0009efc: bne        $v0, $zero, 0x138
c0009f00: lw         $s3, 8($s1)
c0009f04: andi       $v0, $s3, 4
c0009f08: beqz       $v0, 0x1c0
c0009f0c: andi       $s4, $s0, 0x1c
c0009f10: lw         $a3, 0x2c40($s2)
c0009f14: ext        $v0, $a3, 0x14, 1
c0009f18: bnezc      $v0, 0x18c
c0009f1c: bne        $s4, $zero, 0x268
c0009f20: addiu      $v1, $zero, -8
c0009f24: lwp        $v0, 0x19c($s1)
c0009f28: beq        $v1, $v0, 0xc
c0009f2c: andi       $s3, $s3, 2
c0009f30: move       $v0, $zero
c0009f32: lwm32      $s0, $s1, $s2, $s3, $s4, $s5, $ra, 0x24($sp)
c0009f36: jraddiusp  0x40
c0009f38: bne        $s3, $zero, 0x1e8
c0009f3c: ext        $v0, $a3, 0x10, 1
c0009f40: ext        $v0, $a3, 0x11, 1
c0009f44: bne        $v0, $zero, 0x260
c0009f48: lw         $v1, -0x1518($gp)
c0009f4c: ext        $v0, $a3, 0x12, 1
c0009f50: bne        $v0, $zero, 0x208
c0009f54: lui        $v0, 0xfffb
c0009f58: lw         $v0, -0xf9c($gp)
c0009f5c: bnez16     $v0, -0x2c
c0009f5e: move       $v0, $zero
c0009f60: lw         $a0, -0xf98($gp)
c0009f64: lui        $v0, 0xffff
c0009f68: bne        $a0, $v0, -0x3a
c0009f6c: move       $v0, $zero
c0009f6e: lw16       $a1, 8($v1)
c0009f70: li16       $a0, 1
c0009f72: bne        $a1, $a0, -0x44
c0009f76: nop        
c0009f78: lw         $v0, -0x1540($gp)
c0009f7c: andi       $v0, $v0, 0x200
c0009f80: bnezc      $v0, 0x262
c0009f84: lw16       $a0, 0x10($s1)
c0009f86: beqz       $a0, 0x250
c0009f8a: lui        $a1, 0xcf80
c0009f8e: lw         $v0, 0x160($a1)
c0009f92: lw         $v1, 0x164($a1)
c0009f96: xor        $a2, $v0, $v1
c0009f9a: bgez       $a2, 0xc
c0009f9e: lw         $t0, -0xef8($gp)
c0009fa2: lw         $v0, 0x160($a1)
c0009fa6: lw         $v1, 0x164($a1)
c0009faa: mtlo       $v0
c0009fae: andi16     $a3, $v1, 0xffff
c0009fb0: mthi       $a3
c0009fb4: maddu      $t0, $a0
c0009fb8: li16       $a0, 0x13
c0009fba: mflo       $a2
c0009fbc: jal        0xac24
c0009fc0: mfhi       $a3
c0009fc4: b16        -0x94
c0009fc6: move       $v0, $zero
c0009fc8: lw         $v1, -0x13b0($gp)
c0009fcc: bne        $v1, $zero, -0x168
c0009fd0: addiu      $s0, $zero, -2
c0009fd4: b16        -0x16a
c0009fd6: and16      $s0, $v0
c0009fd8: bne        $v0, $zero, -0x164
c0009fdc: addiu      $v0, $zero, -3
c0009fe0: b16        -0x166
c0009fe2: and16      $s0, $v0
c0009fe4: bne        $v0, $zero, -0x160
c0009fe8: addiu      $v0, $zero, -5
c0009fec: b16        -0x162
c0009fee: and16      $s0, $v0
c0009ff0: bne        $v0, $zero, -0x15c
c0009ff4: addiu      $v0, $zero, -9
c0009ff8: b16        -0x15e
c0009ffa: and16      $s0, $v0
c0009ffc: bne        $v0, $zero, -0x158
c000a000: addiu      $v0, $zero, -0x11
c000a004: b16        -0x15a
c000a006: and16      $s0, $v0
c000a008: bne        $v0, $zero, -0x154
c000a00c: addiu      $v0, $zero, -0x21
c000a010: b16        -0x156
c000a012: and16      $s0, $v0
c000a014: bne        $v0, $zero, -0x150
c000a018: addiu      $v0, $zero, -0x41
c000a01c: b16        -0x152
c000a01e: and16      $s0, $v0
c000a020: bne        $v0, $zero, -0x14c
c000a024: addiu      $v0, $zero, -0x81
c000a028: b16        -0x14e
c000a02a: and16      $s0, $v0
c000a02c: bne        $v0, $zero, -0x148
c000a030: addiu      $v0, $zero, -0x101
c000a034: b16        -0x14a
c000a036: and16      $s0, $v0
c000a038: lw         $a0, -0x1518($gp)
c000a03c: lwp        $v0, 0x19c($s1)
c000a040: lw         $a3, 0x2c40($s5)
c000a044: move       $a1, $s3
c000a046: lw16       $a2, 8($a0)
c000a048: sw         $v0, 0x14($sp)
c000a04a: sw         $v1, 0x10($sp)
c000a04c: lui        $a0, 0x7005
c000a050: jal        0x2704
c000a054: ori        $a0, $a0, 0xa02e
c000a058: andi       $v0, $s3, 4
c000a05c: beqz16     $v0, 0x6e
c000a05e: lw         $v0, -0x1540($gp)
c000a062: andi       $v0, $v0, 0x200
c000a066: beqz       $v0, -0x15a
c000a06a: andi       $s4, $s0, 0x1c
c000a06e: lui        $a0, 0x7002
c000a072: ori        $a0, $a0, 0xa00f
c000a076: move       $a1, $zero
c000a078: jal        0x2088
c000a07c: sltu       $a2, $zero, $s4
c000a080: lw         $a3, 0x2c40($s5)
c000a084: ext        $v0, $a3, 0x14, 1
c000a088: beqz       $v0, -0x170
c000a08c: lw         $v0, -0x1540($gp)
c000a090: andi       $v0, $v0, 0x200
c000a094: beqzc      $v0, 0x10
c000a098: lui        $a0, 0x7000
c000a09c: jal        0x1c98
c000a0a0: ori        $a0, $a0, 0xa019
c000a0a4: lw         $a3, 0x2c40($s5)
c000a0a8: lw         $v1, 0x19c($s1)
c000a0ac: lui        $v0, 0xffef
c000a0b0: ori        $v0, $v0, 0xffff
c000a0b4: and16      $a3, $v0
c000a0b6: addiur2    $v0, $v1, 1
c000a0b8: sw         $v0, 0x19c($s1)
c000a0bc: lui        $v0, 0xcf80
c000a0c0: sw         $a3, 0x2c40($s2)
c000a0c4: sw         $zero, 0xb00($v0)
c000a0c8: b16        -0x198
c000a0ca: move       $v0, $zero
c000a0cc: andi       $s3, $s3, 2
c000a0d0: beqz       $s3, 0x5e
c000a0d4: andi       $s0, $s0, 0x1c
c000a0d8: bne        $s0, $zero, -0x1aa
c000a0dc: move       $v0, $zero
c000a0de: lw         $v0, -0x1540($gp)
c000a0e2: andi       $v0, $v0, 0x200
c000a0e6: bne        $v0, $zero, 0xe4
c000a0ea: lui        $a0, 0x7000
c000a0ee: lw16       $v0, 8($s1)
c000a0f0: lw         $a0, 0x2c40($s2)
c000a0f4: lw         $v1, 0x19c($s1)
c000a0f8: addiu      $a1, $zero, -8
c000a0fc: and16      $v0, $a1
c000a0fe: lui        $a1, 0xffef
c000a102: ori        $v0, $v0, 6
c000a106: ori        $a1, $a1, 0xffff
c000a10a: sw16       $v0, 8($s1)
c000a10c: and16      $a0, $a1
c000a10e: addiur2    $v1, $v1, 1
c000a110: lui        $v0, 0xcf80
c000a114: sw         $a0, 0x2c40($s2)
c000a118: sw         $v1, 0x19c($s1)
c000a11c: sw         $zero, 0xb00($v0)
c000a120: b16        -0x1f0
c000a122: move       $v0, $zero
c000a124: beqz       $v0, -0x1e4
c000a128: ext        $v0, $a3, 0x11, 1
c000a12c: jals       0x9a48
c000a130: move       $a0, $zero
c000a132: lw         $a3, 0x2c40($s2)
c000a136: ext        $v0, $a3, 0x11, 1
c000a13a: bnez16     $v0, 0x5e
c000a13c: lw         $v1, -0x1518($gp)
c000a140: ext        $v0, $a3, 0x12, 1
c000a144: beqz       $v0, -0x1ec
c000a148: lw         $v0, -0xf9c($gp)
c000a14c: lw         $a0, 0x1a0($s1)
c000a150: lw         $v0, 0x19c($s1)
c000a154: bne        $a0, $v0, -0x200
c000a158: lui        $v0, 0xfffb
c000a15c: ori        $v0, $v0, 0xffff
c000a160: and16      $a3, $v0
c000a162: lui        $v0, 8
c000a166: or16       $a3, $v0
c000a168: move       $a0, $zero
c000a16a: lui        $a1, 0xffff
c000a16e: li16       $v0, 2
c000a170: sw         $a0, -0xf9c($gp)
c000a174: sw         $a1, -0xf98($gp)
c000a178: sw         $a3, 0x2c40($s2)
c000a17c: sw16       $v0, 8($v1)
c000a17e: lw16       $v1, 4($s1)
c000a180: li16       $a0, 1
c000a182: move       $v0, $zero
c000a184: b16        -0x254
c000a186: sw16       $a0, ($v1)
c000a188: lw16       $v0, 8($s1)
c000a18a: and16      $v0, $v1
c000a18c: ori        $v0, $v0, 2
c000a190: jals       0x9ce8
c000a194: sw16       $v0, 8($s1)
c000a196: b16        -0x266
c000a198: move       $v0, $zero
c000a19a: lw         $a0, 0x1a0($s1)
c000a19e: lw         $v0, 0x19c($s1)
c000a1a2: bne        $a0, $v0, -0x24e
c000a1a6: nop        
c000a1a8: lw         $a0, -0x1540($gp)
c000a1ac: andi       $a0, $a0, 0x200
c000a1b0: beqz       $a0, -0x282
c000a1b4: li16       $v0, 1
c000a1b6: lw16       $a2, 8($v1)
c000a1b8: lw16       $a1, 8($s1)
c000a1ba: lui        $a0, 0x7003
c000a1be: ori        $a0, $a0, 0xa006
c000a1c2: jal        0x22b0
c000a1c6: sw         $v0, 0x18($sp)
c000a1ca: b16        -0x29a
c000a1cc: lw         $v0, 0x18($sp)
c000a1ce: jal        0x1c98
c000a1d2: ori        $a0, $a0, 0xa00d
c000a1d6: b16        -0xe8
c000a1d8: lw16       $v0, 8($s1)
c000a1da: movep      $a1, $a2, $zero, $zero
c000a1dc: jals       0x9dbc
c000a1e0: li16       $a0, 0x13
c000a1e2: b16        -0x2b2
c000a1e4: move       $v0, $zero
c000a1e6: lw16       $a2, 8($v1)
c000a1e8: lw16       $a1, 8($s1)
c000a1ea: lui        $a0, 0x7003
c000a1ee: jal        0x22b0
c000a1f2: ori        $a0, $a0, 0xa015
c000a1f6: b16        -0x272
c000a1f8: lw16       $a0, 0x10($s1)
c000a1fa: nop        
c000a1fc: addiusp    -0x20
c000a1fe: swm16      $s0, $s1, $ra, 0x14($sp)
c000a200: lui        $s0, 0xc003
c000a204: lw         $v1, 0x2c40($s0)
c000a208: lui        $v0, 0xfff5
c000a20c: ori        $v0, $v0, 0xffff
c000a210: lw         $s1, -0x1518($gp)
c000a214: and16      $v0, $v1
c000a216: lw         $v1, -0x1538($gp)
c000a21a: andi16     $v1, $v1, 8
c000a21c: bnez16     $v1, 0x60
c000a21e: sw         $v0, 0x2c40($s0)
c000a222: ext        $v0, $v0, 0x10, 1
c000a226: bnezc      $v0, 0xc
c000a22a: jals       0x19ec
c000a22e: nop        
c000a230: jals       0x15608
c000a234: nop        
c000a236: jals       0xaa24
c000a23a: nop        
c000a23c: jals       0x18f4
c000a240: nop        
c000a242: sw16       $zero, 8($s1)
c000a244: lui        $v0, 0xbfc0
c000a248: li16       $v1, 1
c000a24a: sw         $v1, 0x1800($v0)
c000a24e: ehb        
c000a252: sync       0
c000a256: addiu      $s0, $s0, 0x2c40
c000a25a: lw16       $a1, 4($s0)
c000a25c: lui        $a0, 0xcf80
c000a260: lw         $a2, 0x1800($v0)
c000a264: lw16       $a2, 0x20($a0)
c000a266: sw16       $v1, ($a1)
c000a268: sw         $v1, 0x1800($v0)
c000a26c: ehb        
c000a270: sync       0
c000a274: lw         $v0, 0x1800($v0)
c000a278: lwm16      $s0, $s1, $ra, 0x14($sp)
c000a27a: lw16       $v0, 0x20($a0)
c000a27c: jraddiusp  0x20
c000a27e: li16       $a0, 2
c000a280: jals       0x4248
c000a284: move       $a1, $zero
c000a286: b16        -0x66
c000a288: lw         $v0, 0x2c40($s0)
c000a28c: addiusp    -0x18
c000a28e: swm16      $s0, $ra, 0x10($sp)
c000a290: lui        $s0, 0xc003
c000a294: lw         $v0, 0x2c40($s0)
c000a298: ext        $v0, $v0, 0x10, 1
c000a29c: bnez16     $v0, 0x40
c000a29e: li16       $a0, 1
c000a2a0: jal        0x158c
c000a2a4: addiu      $s0, $s0, 0x2c40
c000a2a8: jals       0x15b0
c000a2ac: nop        
c000a2ae: jal        0x15e0
c000a2b2: lw         $a0, -0x1040($gp)
c000a2b6: jals       0x15594
c000a2ba: nop        
c000a2bc: lw16       $v0, 8($s0)
c000a2be: addiu      $v1, $zero, -8
c000a2c2: and16      $v0, $v1
c000a2c4: ori        $v0, $v0, 2
c000a2c8: sw16       $v0, 8($s0)
c000a2ca: li16       $v1, 2
c000a2cc: beq        $v0, $v1, 6
c000a2d0: nop        
c000a2d2: lwm16      $s0, $ra, 0x10($sp)
c000a2d4: jraddiusp  0x18
c000a2d6: lwm16      $s0, $ra, 0x10($sp)
c000a2d8: j          0x9ce8
c000a2dc: addiusp    0x18
c000a2de: jal        0x9a48
c000a2e2: addiu      $s0, $s0, 0x2c40
c000a2e6: b16        -0x1e
c000a2e8: lw16       $v0, 8($s0)
c000a2ea: nop        
c000a2ec: lw         $v0, -0xea0($gp)
c000a2f0: addiusp    -0x30
c000a2f2: swm32      $s0, $s1, $s2, $s3, $s4, $s5, $ra, 0x14($sp)
c000a2f6: andi16     $v0, $v0, 8
c000a2f8: beqz       $v0, 0x9e
c000a2fc: lw         $v0, -0x10c4($gp)
c000a300: bne        $v0, $zero, 0x96
c000a304: lw         $v0, -0x1540($gp)
c000a308: andi       $v0, $v0, 0x200
c000a30c: bne        $v0, $zero, 0xcc
c000a310: lui        $s0, 0xc003
c000a314: lw         $a1, 0x2c40($s0)
c000a318: lui        $a0, 4
c000a31c: addiu      $v0, $s0, 0x2c40
c000a320: lui        $v1, 0xcf80
c000a324: or16       $a0, $a1
c000a326: sw         $a0, 0x2c40($s0)
c000a32a: lw16       $a1, 8($v0)
c000a32c: lw         $a0, 0x19c($v0)
c000a330: lw         $a2, 0xb58($v1)
c000a334: addiu      $a3, $zero, -0x1001
c000a338: ori        $a1, $a1, 4
c000a33c: addiur2    $a0, $a0, 1
c000a33e: and16      $a2, $a3
c000a340: sw         $a2, 0xb58($v1)
c000a344: sw16       $a1, 8($v0)
c000a346: sw         $a0, 0x19c($v0)
c000a34a: sw         $zero, 0xb00($v1)
c000a34e: addiu      $s0, $gp, -0x13ec
c000a352: li16       $s1, 1
c000a354: addiu      $s2, $zero, 9
c000a358: addiu      $s4, $zero, 3
c000a35c: addiu      $s5, $zero, 4
c000a360: addiu      $s3, $zero, 2
c000a364: lw16       $v0, 4($s0)
c000a366: beqz16     $v0, 0x24
c000a368: addiur2    $v1, $s1, -1
c000a36a: lbu        $v0, 0x44($s0)
c000a36e: bnezc      $v0, 0x1a
c000a372: lw16       $v0, 0x3c($s0)
c000a374: andi16     $v0, $v0, 1
c000a376: bnezc      $v0, 0x12
c000a37a: beq        $v1, $s4, 0x48
c000a37e: nop        
c000a380: beq        $v1, $s5, 0x36
c000a384: nop        
c000a386: beq        $v1, $s3, 0x22
c000a38a: nop        
c000a38c: beq        $s1, $s2, 0x16
c000a390: nop        
c000a392: addiur2    $s1, $s1, 1
c000a394: b16        -0x32
c000a396: addiu      $s0, $s0, 0x50
c000a39a: lui        $v0, 0xc003
c000a39e: lw         $v0, 0x2c44($v0)
c000a3a2: li16       $v1, 1
c000a3a4: sw16       $v1, ($v0)
c000a3a6: lwm32      $s0, $s1, $s2, $s3, $s4, $s5, $ra, 0x14($sp)
c000a3aa: jraddiusp  0x30
c000a3ac: jals       0x10e1c
c000a3b0: move       $a0, $s0
c000a3b2: addiur2    $s1, $s1, 1
c000a3b4: b16        -0x52
c000a3b6: addiu      $s0, $s0, 0x50
c000a3ba: jals       0x14bb8
c000a3be: addiur2    $s1, $s1, 1
c000a3c0: b16        -0x5e
c000a3c2: addiu      $s0, $s0, 0x50
c000a3c6: lw         $v0, -0x10c4($gp)
c000a3ca: beq        $v0, $s5, -0x3c
c000a3ce: nop        
c000a3d0: jals       0xf6c8
c000a3d4: addiur2    $s1, $s1, 1
c000a3d6: b16        -0x74
c000a3d8: addiu      $s0, $s0, 0x50
c000a3dc: lw         $a1, 0x2c40($s0)
c000a3e0: lui        $a0, 0x7001
c000a3e4: jal        0x1e90
c000a3e8: ori        $a0, $a0, 0xa013
c000a3ec: b16        -0xd6
c000a3ee: lw         $a1, 0x2c40($s0)
c000a3f2: nop        
c000a3f4: addiusp    -0x20
c000a3f6: swm16      $s0, $s1, $ra, 0x14($sp)
c000a3f8: lw         $s1, -0x1518($gp)
c000a3fc: li16       $v0, 2
c000a3fe: lw16       $v1, 8($s1)
c000a400: bne        $v1, $v0, 0x34
c000a404: lui        $s0, 0xc003
c000a408: lw         $v0, -0x1540($gp)
c000a40c: andi       $v0, $v0, 0x200
c000a410: bnez16     $v0, 0x38
c000a412: lw         $a1, 0x2c40($s0)
c000a416: lw         $v1, 0x2c40($s0)
c000a41a: lui        $v0, 0xfff7
c000a41e: ori        $v0, $v0, 0xffff
c000a422: li16       $a0, 1
c000a424: and16      $v0, $v1
c000a426: sw         $v0, 0x2c40($s0)
c000a42a: sw16       $a0, 8($s1)
c000a42c: addiu      $s0, $s0, 0x2c40
c000a430: lw16       $v0, 4($s0)
c000a432: lwm16      $s0, $s1, $ra, 0x14($sp)
c000a434: sw16       $a0, ($v0)
c000a436: jraddiusp  0x20
c000a438: lw         $v0, -0x1540($gp)
c000a43c: andi       $v0, $v0, 0x200
c000a440: bnezc      $v0, 0x34
c000a444: b16        -0x30
c000a446: lui        $s0, 0xc003
c000a44a: lui        $a0, 0x7001
c000a44e: jal        0x1e90
c000a452: ori        $a0, $a0, 0xa014
c000a456: lw         $v1, 0x2c40($s0)
c000a45a: lui        $v0, 0xfff7
c000a45e: ori        $v0, $v0, 0xffff
c000a462: li16       $a0, 1
c000a464: and16      $v0, $v1
c000a466: sw         $v0, 0x2c40($s0)
c000a46a: sw16       $a0, 8($s1)
c000a46c: addiu      $s0, $s0, 0x2c40
c000a470: lw16       $v0, 4($s0)
c000a472: lwm16      $s0, $s1, $ra, 0x14($sp)
c000a474: sw16       $a0, ($v0)
c000a476: jraddiusp  0x20
c000a478: lui        $s0, 0xc003
c000a47c: lw16       $a1, 8($s1)
c000a47e: lw         $a2, 0x2c40($s0)
c000a482: lui        $a0, 0x7002
c000a486: jal        0x2088
c000a48a: ori        $a0, $a0, 0xa035
c000a48e: b16        -0x84
c000a490: lw         $v0, -0x1540($gp)
c000a494: lw         $v0, -0x1540($gp)
c000a498: addiusp    -0x20
c000a49a: swm16      $s0, $s1, $s2, $ra, 0x10($sp)
c000a49c: andi       $s2, $a0, 0xff
c000a4a0: andi       $v0, $v0, 0x200
c000a4a4: lw         $s1, -0x1518($gp)
c000a4a8: bnez16     $v0, 0x68
c000a4aa: lui        $s0, 0xc003
c000a4ae: bne        $s2, $zero, 0x7a
c000a4b2: lw         $a3, 0x2c40($s0)
c000a4b6: lw16       $v1, 8($s1)
c000a4b8: lui        $v0, 2
c000a4bc: or16       $a3, $v0
c000a4be: li16       $v0, 1
c000a4c0: beq        $v1, $v0, 0xca
c000a4c4: sw         $a3, 0x2c40($s0)
c000a4c8: lw         $v0, -0xf9c($gp)
c000a4cc: bne        $v0, $zero, 0x8c
c000a4d0: lw         $v1, -0xf98($gp)
c000a4d4: lui        $v0, 0xffff
c000a4d8: bne        $v1, $v0, 0x82
c000a4dc: move       $v0, $zero
c000a4de: lui        $s0, 0xc003
c000a4e2: addiu      $s0, $s0, 0x2c40
c000a4e6: lw16       $v1, 8($s0)
c000a4e8: lui        $v0, 0xcf80
c000a4ec: addiu      $a0, $zero, -0x1001
c000a4f0: ori        $v1, $v1, 4
c000a4f4: sw16       $v1, 8($s0)
c000a4f6: lw         $v1, 0xb58($v0)
c000a4fa: and16      $v1, $a0
c000a4fc: sw         $v1, 0xb58($v0)
c000a500: lw         $v1, 0x19c($s0)
c000a504: addiur2    $v1, $v1, 1
c000a506: sw         $v1, 0x19c($s0)
c000a50a: sw         $zero, 0xb00($v0)
c000a50e: lwm16      $s0, $s1, $s2, $ra, 0x10($sp)
c000a510: jraddiusp  0x20
c000a512: lw         $a2, 0x2c40($s0)
c000a516: lui        $a0, 0x7002
c000a51a: ori        $a0, $a0, 0xa03b
c000a51e: jals       0x2088
c000a522: move       $a1, $s2
c000a524: beqz       $s2, -0x72
c000a528: lw         $a3, 0x2c40($s0)
c000a52c: lw16       $v1, 8($s1)
c000a52e: li16       $v0, 2
c000a530: beq        $v1, $v0, -0x7e
c000a534: lw         $a3, 0x2c40($s0)
c000a538: lw         $v0, -0x1540($gp)
c000a53c: andi       $v0, $v0, 0x200
c000a540: beqzc      $v0, -0x8e
c000a544: lw16       $a1, 8($s1)
c000a546: lw         $a2, 0x2c40($s0)
c000a54a: lui        $a0, 0x7002
c000a54e: jal        0x2088
c000a552: ori        $a0, $a0, 0xa036
c000a556: b16        -0xa2
c000a558: lw         $a3, 0x2c40($s0)
c000a55c: move       $v0, $zero
c000a55e: sw         $v0, -0xf9c($gp)
c000a562: lw         $v0, -0x1540($gp)
c000a566: lui        $v1, 0xffff
c000a56a: andi       $v0, $v0, 0x200
c000a56e: beqz       $v0, -0x94
c000a572: sw         $v1, -0xf98($gp)
c000a576: addiu      $s0, $s0, 0x2c40
c000a57a: lw16       $a2, 8($s1)
c000a57c: lw16       $a1, 8($s0)
c000a57e: lui        $a0, 0x7003
c000a582: jal        0x22b0
c000a586: ori        $a0, $a0, 0xa016
c000a58a: b16        -0xa4
c000a58c: lw16       $v1, 8($s0)
c000a58e: lwm16      $s0, $s1, $s2, $ra, 0x10($sp)
c000a590: j          0x9ce8
c000a594: addiusp    0x20
c000a596: nop        
c000a598: addiusp    -0x38
c000a59a: swm32      $s0, $s1, $s2, $s3, $s4, $s5, $s6, $fp, $ra, 0x10($sp)
c000a59e: jals       0x84a0
c000a5a2: move       $a0, $zero
c000a5a4: lui        $t3, 0xc003
c000a5a8: addiu      $t3, $t3, 0x2c40
c000a5ac: lw         $t5, 0xc($t3)
c000a5b0: lw         $t8, -0x10c4($gp)
c000a5b4: lw         $s0, 0x1c($t3)
c000a5b8: addiu      $a0, $zero, -4
c000a5bc: and16      $v0, $a0
c000a5be: lui        $t1, 0xc1ff
c000a5c2: move       $t0, $t3
c000a5c4: addiu      $a1, $gp, -0x1508
c000a5c8: move       $t2, $zero
c000a5ca: movep      $a1, $a2, $zero, $zero
c000a5cc: andi       $t7, $t5, 0x1c
c000a5d0: addiu      $t4, $zero, 1
c000a5d4: li16       $a2, 2
c000a5d6: ori        $t1, $t1, 0xfffc
c000a5da: ori        $s2, $v0, 1
c000a5de: ori        $s4, $v0, 2
c000a5e2: addiu      $t6, $zero, 5
c000a5e6: sllv       $s1, $t4, $a3
c000a5ea: beq        $t7, $s1, 0xd2
c000a5ee: nop        
c000a5f0: and        $s1, $s1, $t5
c000a5f4: beqzc      $s1, 0x60
c000a5f8: lw         $s1, 0x40($t0)
c000a5fc: andi       $s3, $s1, 3
c000a600: bne        $s3, $t4, 0x19a
c000a604: lw         $s6, 0x44($t0)
c000a608: li16       $s1, 1
c000a60a: beqzc      $a0, 0xae
c000a60e: beq        $a0, $a2, 0x172
c000a612: nop        
c000a614: li16       $a0, 1
c000a616: addiur2    $a3, $a3, 1
c000a618: addiu      $t0, $t0, 8
c000a61c: addiu      $a1, $a1, 0x20
c000a620: bne        $a3, $t6, -0x3e
c000a624: addiu      $t2, $t2, 0x40
c000a628: lw         $a1, 0x20($t3)
c000a62c: andi16     $a2, $a1, 3
c000a62e: bne        $a2, $a0, 0x21e
c000a632: lw         $a3, 0x24($t3)
c000a636: lui        $v0, 0xbfc0
c000a63a: li16       $v1, 1
c000a63c: sw         $v1, 0x1800($v0)
c000a640: ehb        
c000a644: sync       0
c000a648: lw         $v0, 0x1800($v0)
c000a64c: lui        $v0, 0xcf80
c000a650: lw16       $v0, 0x20($v0)
c000a652: lwm32      $s0, $s1, $s2, $s3, $s4, $s5, $s6, $fp, $ra, 0x10($sp)
c000a656: jraddiusp  0x38
c000a658: lw16       $s1, ($a1)
c000a65a: beq        $a1, $s1, 0x130
c000a65e: nop        
c000a660: lw16       $s1, 4($a1)
c000a662: move       $s5, $s1
c000a664: beq        $a1, $s1, 0x74
c000a668: lw         $t9, 4($s1)
c000a66c: move       $s7, $zero
c000a66e: b16        4
c000a670: move       $s1, $zero
c000a672: move       $t9, $s6
c000a674: lw         $s3, -0x70($s5)
c000a678: lw         $s6, 4($t9)
c000a67c: move       $s5, $t9
c000a67e: and        $t9, $s3, $t1
c000a682: movz       $t9, $zero, $s3
c000a686: move       $s3, $t9
c000a688: lw         $s3, ($s3)
c000a68c: lw         $t9, 8($t9)
c000a690: xor        $s3, $t9, $s3
c000a694: movn       $s1, $a2, $s3
c000a698: bne        $s5, $a1, -0x2a
c000a69c: movn       $s7, $a2, $s3
c000a6a0: lw         $s3, 0x40($t0)
c000a6a4: andi       $s6, $s3, 3
c000a6a8: bne        $s6, $s7, 0x44
c000a6ac: lw         $s5, 0x44($t0)
c000a6b0: beqz       $s1, -0x9c
c000a6b4: addiur2    $a3, $a3, 1
c000a6b6: addiur2    $a3, $a3, -1
c000a6b8: bnezc      $a0, -0xae
c000a6bc: b16        -0xa8
c000a6be: move       $a0, $s1
c000a6c0: beqz       $t8, -0xd0
c000a6c4: and        $s1, $s1, $t5
c000a6c8: lw         $s3, 0x40($t0)
c000a6cc: andi       $s1, $s3, 3
c000a6d0: bne        $s1, $a2, 0x1ea
c000a6d4: lw         $s5, 0x44($t0)
c000a6d8: b16        -0xd0
c000a6da: li16       $s1, 2
c000a6dc: lw         $s3, 0x40($t0)
c000a6e0: andi       $s6, $s3, 3
c000a6e4: beqz       $s6, -0xd2
c000a6e8: lw         $s5, 0x44($t0)
c000a6ec: move       $s7, $zero
c000a6ee: move       $s1, $zero
c000a6f0: sltu       $t9, $s5, $v1
c000a6f4: beqzc      $t9, 0x130
c000a6f8: subu       $s3, $v0, $s3
c000a6fc: sltu       $t9, $v0, $s3
c000a700: subu       $s5, $v1, $s5
c000a704: subu       $t9, $s5, $t9
c000a708: sll        $s5, $a3, 1
c000a70c: addu       $s5, $s5, $a3
c000a710: or         $s7, $s7, $v0
c000a714: addu       $fp, $s0, $t2
c000a718: addu       $s5, $s5, $s6
c000a71c: sw         $s7, 0x40($t0)
c000a720: sw         $v1, 0x44($t0)
c000a724: addiu      $s5, $s5, 0x10
c000a728: sw         $s7, 0x2828($fp)
c000a72c: sw         $v1, 0x282c($fp)
c000a730: sll        $s5, $s5, 3
c000a734: sll        $fp, $a3, 3
c000a738: sll        $s7, $a3, 5
c000a73c: addu       $s5, $t3, $s5
c000a740: subu       $s7, $s7, $fp
c000a744: addu       $s7, $s7, $s6
c000a748: lw         $s6, 8($s5)
c000a74c: addiu      $s7, $s7, 0x54d
c000a750: sll        $s7, $s7, 3
c000a754: addu       $fp, $s3, $s6
c000a758: lw         $s6, 0xc($s5)
c000a75c: sltu       $s3, $fp, $s3
c000a760: sw         $fp, 8($s5)
c000a764: addu       $t9, $t9, $s6
c000a768: addu       $s3, $s3, $t9
c000a76c: addu       $s6, $s0, $s7
c000a770: sw         $s3, 0xc($s5)
c000a774: sw         $fp, ($s6)
c000a778: beqz       $s1, -0x166
c000a77c: sw         $s3, 4($s6)
c000a780: b16        -0xca
c000a782: nop        
c000a784: xori       $s1, $s1, 1
c000a788: b16        -0x174
c000a78a: movz       $a0, $t4, $s1
c000a78e: lw         $s5, 4($a1)
c000a792: beq        $a1, $s5, -0xba
c000a796: nop        
c000a798: b16        -0x12e
c000a79a: lw         $t9, 4($s5)
c000a79e: sltu       $s5, $s6, $v1
c000a7a2: beqzc      $s5, 0x96
c000a7a6: subu16     $s1, $v0, $s1
c000a7a8: sltu       $s5, $v0, $s1
c000a7ac: subu       $s6, $v1, $s6
c000a7b0: subu       $s5, $s6, $s5
c000a7b4: sll        $s6, $a3, 1
c000a7b8: addu       $s6, $s6, $a3
c000a7bc: addu       $s7, $s0, $t2
c000a7c0: addu       $s6, $s6, $s3
c000a7c4: sw         $s2, 0x40($t0)
c000a7c8: sw         $v1, 0x44($t0)
c000a7cc: addiu      $s6, $s6, 0x10
c000a7d0: sw         $s2, 0x2828($s7)
c000a7d4: sw         $v1, 0x282c($s7)
c000a7d8: sll        $s6, $s6, 3
c000a7dc: addu       $s6, $t3, $s6
c000a7e0: sll        $fp, $a3, 3
c000a7e4: sll        $s7, $a3, 5
c000a7e8: lw         $t9, 8($s6)
c000a7ec: subu       $s7, $s7, $fp
c000a7f0: addu       $s3, $s7, $s3
c000a7f4: lw         $s7, 0xc($s6)
c000a7f8: addu       $t9, $s1, $t9
c000a7fc: addiu      $s3, $s3, 0x54d
c000a800: sltu       $s1, $t9, $s1
c000a804: addu       $s5, $s5, $s7
c000a808: sll        $s3, $s3, 3
c000a80c: addu       $s1, $s1, $s5
c000a810: addu       $s3, $s0, $s3
c000a814: sw         $s1, 0xc($s6)
c000a818: sw         $s1, 4($s3)
c000a81c: sw         $t9, 8($s6)
c000a820: sw         $t9, ($s3)
c000a824: b16        -0x21c
c000a826: li16       $s1, 1
c000a828: bne        $v1, $s5, 0xa
c000a82c: nop        
c000a82e: sltu       $t9, $s3, $v0
c000a832: bnezc      $t9, -0x13e
c000a836: move       $s3, $zero
c000a838: b16        -0x132
c000a83a: move       $t9, $zero
c000a83c: bne        $v1, $s6, 0xa
c000a840: nop        
c000a842: sltu       $s5, $s1, $v0
c000a846: bnezc      $s5, -0xa4
c000a84a: move       $s1, $zero
c000a84c: b16        -0x9a
c000a84e: move       $s5, $zero
c000a850: sltu       $t0, $a3, $v1
c000a854: bne        $t0, $zero, 0xf2
c000a858: lw         $t4, 0x1c($t3)
c000a85c: beq        $v1, $a3, 0xe6
c000a860: sltu       $t0, $a1, $v0
c000a864: movep      $a1, $a2, $zero, $zero
c000a866: sll        $t0, $a2, 3
c000a86a: addu       $t0, $t3, $t0
c000a86e: lwp        $t1, 0x28($t0)
c000a872: addiu      $a2, $a2, 0x502
c000a876: sll16      $a2, $a2, 3
c000a878: addu       $a3, $a3, $t2
c000a87c: lw         $t2, -0x153c($gp)
c000a880: addu       $t1, $a1, $t1
c000a884: sltu       $a1, $t1, $a1
c000a888: or16       $v0, $a0
c000a88a: ext        $t2, $t2, 0x1b, 1
c000a88e: addu16     $a1, $a1, $a3
c000a890: addu       $a2, $t4, $a2
c000a894: sw         $v0, 0x2808($t4)
c000a898: sw         $v1, 0x280c($t4)
c000a89c: swp        $v0, 0x20($t3)
c000a8a0: sw         $t1, 0x28($t0)
c000a8a4: sw         $a1, 0x2c($t0)
c000a8a8: sw         $t1, ($a2)
c000a8ac: beqz       $t2, -0x27a
c000a8b0: sw16       $a1, 4($a2)
c000a8b2: jals       0x414c
c000a8b6: nop        
c000a8b8: b16        -0x280
c000a8ba: lui        $v0, 0xbfc0
c000a8be: sltu       $s6, $s5, $v1
c000a8c2: beqzc      $s6, 0x92
c000a8c6: subu       $t9, $v0, $s3
c000a8ca: sltu       $s3, $v0, $t9
c000a8ce: subu       $s5, $v1, $s5
c000a8d2: subu       $s3, $s5, $s3
c000a8d6: sll        $s5, $a3, 1
c000a8da: addu       $s5, $s5, $a3
c000a8de: addu       $s6, $s0, $t2
c000a8e2: addu       $s5, $s5, $s1
c000a8e6: sw         $s4, 0x40($t0)
c000a8ea: sw         $v1, 0x44($t0)
c000a8ee: addiu      $s5, $s5, 0x10
c000a8f2: sw         $s4, 0x2828($s6)
c000a8f6: sw         $v1, 0x282c($s6)
c000a8fa: sll        $s7, $a3, 3
c000a8fe: sll        $s5, $s5, 3
c000a902: sll        $s6, $a3, 5
c000a906: addu       $s5, $t3, $s5
c000a90a: subu       $s6, $s6, $s7
c000a90e: addu       $s1, $s6, $s1
c000a912: lw         $s6, 8($s5)
c000a916: lw         $s7, 0xc($s5)
c000a91a: addiu      $s1, $s1, 0x54d
c000a91e: sll16      $s1, $s1, 3
c000a920: addu       $s6, $t9, $s6
c000a924: sltu       $t9, $s6, $t9
c000a928: addu       $s3, $s3, $s7
c000a92c: addu16     $s1, $s0, $s1
c000a92e: addu       $s3, $t9, $s3
c000a932: sw         $s6, ($s1)
c000a936: sw         $s3, 4($s1)
c000a93a: sw         $s6, 8($s5)
c000a93e: sw         $s3, 0xc($s5)
c000a942: b16        -0x33a
c000a944: li16       $s1, 2
c000a946: beqzc      $t0, -0xe6
c000a94a: subu16     $a1, $v0, $a1
c000a94c: sltu       $t0, $v0, $a1
c000a950: subu16     $a3, $v1, $a3
c000a952: b16        -0xee
c000a954: subu       $a3, $a3, $t0
c000a958: bne        $v1, $s5, 0xa
c000a95c: move       $t9, $zero
c000a95e: sltu       $s6, $s3, $v0
c000a962: bnezc      $s6, -0xa0
c000a966: b16        -0x92
c000a968: move       $s3, $zero
c000a96a: nop        
c000a96c: addiu      $v0, $gp, -0x1034
c000a970: addiu      $v1, $gp, -0xf6c
c000a974: move       $a0, $zero
c000a976: lui        $a1, 0xffff
c000a97a: swp        $a0, ($v0)
c000a97e: addiur2    $v0, $v0, 8
c000a980: bne        $v0, $v1, -0xa
c000a984: nop        
c000a986: lw         $v0, -0xef0($gp)
c000a98a: lui        $a0, 0x1062
c000a98e: addiu      $a0, $a0, 0x4dd3
c000a992: lui        $v1, 0xc001
c000a996: multu      $v0, $a0
c000a99a: lui        $v0, 0xc001
c000a99e: addiu      $v0, $v0, -0x294f
c000a9a2: sw         $v0, -0xf48($gp)
c000a9a6: sw         $v0, -0xf44($gp)
c000a9aa: sw         $v0, -0xf40($gp)
c000a9ae: sw         $v0, -0xf3c($gp)
c000a9b2: sw         $v0, -0xf38($gp)
c000a9b6: sw         $v0, -0xf34($gp)
c000a9ba: sw         $v0, -0xf30($gp)
c000a9be: sw         $v0, -0xf2c($gp)
c000a9c2: sw         $v0, -0xf28($gp)
c000a9c6: lui        $v0, 0xc001
c000a9ca: addiu      $v0, $v0, -0x6243
c000a9ce: sw         $v0, -0xf20($gp)
c000a9d2: lui        $v0, 0xc000
c000a9d6: addiu      $v1, $v1, -0x395b
c000a9da: addiu      $v0, $v0, 0x4769
c000a9de: mfhi       $a0
c000a9e0: srl        $a0, $a0, 0xe
c000a9e4: sw         $v1, -0xf6c($gp)
c000a9e8: sw         $v1, -0xf68($gp)
c000a9ec: sw         $v1, -0xf64($gp)
c000a9f0: sw         $v1, -0xf60($gp)
c000a9f4: sw         $v1, -0xf5c($gp)
c000a9f8: sw         $v1, -0xf58($gp)
c000a9fc: sw         $v1, -0xf54($gp)
c000aa00: sw         $v1, -0xf50($gp)
c000aa04: sw         $v1, -0xf4c($gp)
c000aa08: sw         $v0, -0xf1c($gp)
c000aa0c: lui        $v1, 0xffff
c000aa10: move       $v0, $zero
c000aa12: sb         $zero, -0xefc($gp)
c000aa16: sw         $v0, -0xf04($gp)
c000aa1a: sw         $v1, -0xf00($gp)
c000aa1e: jr16       $ra
c000aa20: sw         $a0, -0xef8($gp)
c000aa24: addiu      $v0, $gp, -0x1034
c000aa28: addiu      $v1, $gp, -0xf6c
c000aa2c: move       $a0, $zero
c000aa2e: lui        $a1, 0xffff
c000aa32: swp        $a0, ($v0)
c000aa36: addiur2    $v0, $v0, 8
c000aa38: bne        $v0, $v1, -0xa
c000aa3c: nop        
c000aa3e: move       $v0, $zero
c000aa40: lui        $v1, 0xffff
c000aa44: sw         $v0, -0xf04($gp)
c000aa48: jr16       $ra
c000aa4a: sw         $v1, -0xf00($gp)
c000aa4e: nop        
c000aa50: lui        $a0, 0xcf80
c000aa54: lw         $v0, 0x160($a0)
c000aa58: lw         $v1, 0x164($a0)
c000aa5c: addiusp    -0x40
c000aa5e: swm32      $s0, $s1, $s2, $s3, $s4, $s5, $s6, $fp, $ra, 0x18($sp)
c000aa62: xor        $a1, $v0, $v1
c000aa66: bgez       $a1, 0x10
c000aa6a: andi       $t4, $v1, 0xffff
c000aa6e: lw         $v0, 0x160($a0)
c000aa72: lw         $v1, 0x164($a0)
c000aa76: andi       $t4, $v1, 0xffff
c000aa7a: move       $t7, $v0
c000aa7c: sw         $v0, -0xf04($gp)
c000aa80: sw         $t4, -0xf00($gp)
c000aa84: sb         $zero, -0xefc($gp)
c000aa88: move       $t2, $zero
c000aa8a: lui        $s2, 0xffff
c000aa8e: addiu      $t6, $zero, 1
c000aa92: addiu      $t5, $zero, 0x19
c000aa96: lui        $t9, 0xcf80
c000aa9a: addiu      $s1, $gp, -0x1034
c000aa9e: move       $a2, $s1
c000aaa0: move       $t3, $zero
c000aaa2: lui        $a3, 0xffff
c000aaa6: move       $a1, $zero
c000aaa8: lw16       $v0, 4($a2)
c000aaaa: lw         $t1, ($a2)
c000aaae: sllv       $s0, $t6, $a1
c000aab2: or         $s0, $s0, $t2
c000aab6: sltu       $t0, $a3, $v0
c000aaba: move       $v1, $t1
c000aabc: bne        $t0, $zero, 0x12a
c000aac0: move       $a0, $v0
c000aac2: beq        $v0, $a3, 0x11c
c000aac6: sltu       $t0, $t3, $t1
c000aaca: sltu       $t0, $t4, $v0
c000aace: bnezc      $t0, 0x124
c000aad2: beq        $v0, $t4, 0x124
c000aad6: sltu       $t8, $t7, $t1
c000aada: bne        $t0, $zero, 0xc
c000aade: move       $t2, $s0
c000aae0: beq        $v0, $t4, 0xf2
c000aae4: nop        
c000aae6: move       $v1, $t3
c000aae8: move       $a0, $a3
c000aaea: addiur2    $a1, $a1, 1
c000aaec: move       $t3, $v1
c000aaee: move       $a3, $a0
c000aaf0: bne        $a1, $t5, -0x4c
c000aaf4: addiur2    $a2, $a2, 8
c000aaf6: sw         $v1, -0xf04($gp)
c000aafa: beqz       $v1, 0x11a
c000aafe: sw         $a0, -0xf00($gp)
c000ab02: lw         $a2, 0x160($t9)
c000ab06: lw         $a3, 0x164($t9)
c000ab0a: xor        $v0, $a2, $a3
c000ab0e: bgez       $v0, 0x10
c000ab12: andi       $t4, $a3, 0xffff
c000ab16: lw         $a2, 0x160($t9)
c000ab1a: lw         $a3, 0x164($t9)
c000ab1e: andi       $t4, $a3, 0xffff
c000ab22: sltu       $v0, $t4, $a0
c000ab26: beqz       $v0, 0xd8
c000ab2a: move       $t7, $a2
c000ab2c: subu       $v1, $v1, $t7
c000ab30: sll16      $v1, $v1, 7
c000ab32: .word 6b00fc02
c000ab36: ehb        
c000ab3a: .word 0900fc02
c000ab3e: ehb        
c000ab42: beqz       $s0, 0x8a
c000ab46: addiu      $s3, $gp, -0xf6c
c000ab4a: move       $s2, $zero
c000ab4c: addiu      $s5, $zero, 1
c000ab50: addiu      $a1, $zero, -2
c000ab54: move       $s6, $zero
c000ab56: lui        $s7, 0xffff
c000ab5a: lui        $t0, 0xffff
c000ab5e: b16        0xc
c000ab60: addiu      $s4, $zero, 0x19
c000ab64: addiur2    $s1, $s1, 8
c000ab66: beq        $s2, $s4, 0x66
c000ab6a: addius5    $s3, 4
c000ab6c: sllv       $v0, $s5, $s2
c000ab70: and        $v1, $v0, $s0
c000ab74: bne        $v0, $v1, -0x14
c000ab78: addius5    $s2, 1
c000ab7a: addius5    $s2, -1
c000ab7c: .word cc03fc00
c000ab80: and        $v0, $fp, $a1
c000ab84: .word 4c00fc02
c000ab88: ehb        
c000ab8c: lw16       $v0, ($s1)
c000ab8e: move       $a0, $s2
c000ab90: lw16       $a3, 4($s1)
c000ab92: bnez16     $v0, 8
c000ab94: move       $a2, $v0
c000ab96: beq        $a3, $t0, 0x16
c000ab9a: nop        
c000ab9c: lw         $v0, ($s3)
c000aba0: swp        $s6, ($s1)
c000aba4: sw         $t0, 0x14($sp)
c000aba6: jalr       $v0
c000aba8: sw         $a1, 0x10($sp)
c000abac: lw         $t0, 0x14($sp)
c000abae: lw         $a1, 0x10($sp)
c000abb0: .word 4c00fc00
c000abb4: and16      $v0, $a1
c000abb6: andi       $fp, $fp, 1
c000abba: or         $v0, $v0, $fp
c000abbe: .word 4c00fc02
c000abc2: ehb        
c000abc6: addius5    $s2, 1
c000abc8: addiur2    $s1, $s1, 8
c000abca: bne        $s2, $s4, -0x62
c000abce: addius5    $s3, 4
c000abd0: lwm32      $s0, $s1, $s2, $s3, $s4, $s5, $s6, $fp, $ra, 0x18($sp)
c000abd4: jraddiusp  0x40
c000abd6: sltu       $t1, $t7, $t1
c000abda: bnezc      $t1, -0xf4
c000abde: b16        -0xf8
c000abe0: move       $v1, $t3
c000abe2: beqz       $t0, -0x118
c000abe6: sltu       $t0, $t4, $v0
c000abea: sltu       $t0, $t4, $v0
c000abee: move       $v1, $t3
c000abf0: beqz       $t0, -0x122
c000abf4: move       $a0, $a3
c000abf6: b16        -0x11e
c000abf8: move       $s0, $t2
c000abfa: beqzc      $t8, -0x124
c000abfe: b16        -0x126
c000ac00: move       $s0, $t2
c000ac02: bne        $a0, $t4, -0x16c
c000ac06: sltu       $v0, $a2, $v1
c000ac0a: bne        $v0, $zero, -0xde
c000ac0e: subu       $v1, $v1, $t7
c000ac12: b16        -0x176
c000ac14: addiu      $s1, $gp, -0x1034
c000ac18: bne        $a0, $s2, -0x11a
c000ac1c: nop        
c000ac1e: b16        -0xde
c000ac20: nop        
c000ac22: nop        
c000ac24: lbu        $v1, -0xefc($gp)
c000ac28: addiu      $a0, $a0, 0xa0
c000ac2c: sll16      $a0, $a0, 3
c000ac2e: addiu      $v0, $gp, -0x1544
c000ac32: addu16     $a0, $v0, $a0
c000ac34: swp        $a2, 0x10($a0)
c000ac38: bnez16     $v1, 0x2a
c000ac3a: lw         $v0, -0xf00($gp)
c000ac3e: sltu       $v1, $a3, $v0
c000ac42: bnezc      $v1, 0x10
c000ac46: bne        $v0, $a3, 0x1a
c000ac4a: lw         $v0, -0xf04($gp)
c000ac4e: sltu       $a2, $a2, $v0
c000ac52: beqzc      $a2, 0xe
c000ac56: li16       $v0, 1
c000ac58: sb         $v0, -0xefc($gp)
c000ac5c: lui        $v0, 0xcf80
c000ac60: sw         $zero, 0xb00($v0)
c000ac64: jrc        $ra
c000ac66: nop        
c000ac68: addiusp    -0x38
c000ac6a: swm32      $s0, $s1, $s2, $s3, $s4, $s5, $s6, $fp, $ra, 0x10($sp)
c000ac6e: lw16       $s1, 4($a0)
c000ac70: bne        $s1, $zero, 0x1c0
c000ac74: lw         $s6, ($a0)
c000ac78: bnezc      $s6, 0x15e
c000ac7c: move       $s3, $zero
c000ac7e: lw         $s5, -0xec4($gp)
c000ac82: lui        $a1, 0xcf80
c000ac86: move       $s7, $a0
c000ac88: lw         $a0, 0x12b0($a1)
c000ac8c: lw         $v1, 0x884($s5)
c000ac90: li16       $v0, 0xf
c000ac92: andi16     $a2, $a0, 1
c000ac94: sltiu      $s4, $v1, 0x10
c000ac98: movn       $v0, $v1, $s4
c000ac9c: sll        $s2, $v0, 3
c000aca0: sll        $fp, $v0, 7
c000aca4: move       $s4, $v0
c000aca6: addu       $v0, $s2, $fp
c000acaa: bne        $a2, $zero, 0x1d4
c000acae: addu       $v0, $s5, $v0
c000acb2: lui        $s0, 0xbfc0
c000acb6: lw         $v1, 0x1814($s0)
c000acba: beqz       $v1, 0x122
c000acbe: addiu      $s0, $s0, 0x1810
c000acc2: li16       $a0, 8
c000acc4: sw         $a0, 0x48($v0)
c000acc8: sw16       $v1, ($v0)
c000acca: andi       $v1, $v1, 0x1000
c000acce: move       $a0, $zero
c000acd0: lw16       $a2, 8($s0)
c000acd2: lw16       $a1, 0xc($s0)
c000acd4: movz       $a1, $a2, $v1
c000acd8: jals       0x8b48
c000acdc: sw16       $a1, 4($v0)
c000acde: lw16       $a0, 4($s0)
c000ace0: lui        $v1, 0x2abc
c000ace4: addiu      $v1, $v1, 0x70
c000ace8: sw16       $v1, ($v0)
c000acea: sw16       $a0, 8($v0)
c000acec: sw16       $zero, 0xc($v0)
c000acee: jals       0x8bc8
c000acf2: move       $a0, $zero
c000acf4: addu       $s0, $s2, $fp
c000acf8: addiu      $a0, $s0, 0x20
c000acfc: jal        0x84a0
c000ad00: addu       $a0, $s5, $a0
c000ad04: addu       $a1, $s5, $s0
c000ad08: swp        $v0, 0x28($a1)
c000ad0c: lwp        $a2, 0x30($s7)
c000ad10: move       $v0, $zero
c000ad12: move       $v1, $zero
c000ad14: swp        $v0, 0x60($a1)
c000ad18: swp        $v0, 0x68($a1)
c000ad1c: swp        $v0, 0x70($a1)
c000ad20: swp        $a2, 0x58($a1)
c000ad24: lui        $v0, 0xcf80
c000ad28: lw         $v0, 0x130($v0)
c000ad2c: sw         $v0, 0x40($a1)
c000ad30: lw         $v0, 0xc($s7)
c000ad34: beqz       $s1, 0xf4
c000ad38: sw16       $v0, 0x30($a1)
c000ad3a: lw         $a0, 0x90($s1)
c000ad3e: addiu      $v1, $s1, 0x95
c000ad42: addiu      $v0, $s0, 0x78
c000ad46: addu       $v0, $s5, $v0
c000ad4a: sw16       $a0, 0x34($a1)
c000ad4c: lwl        $a3, 3($v1)
c000ad50: lwl        $a2, 7($v1)
c000ad54: lwl        $a1, 0xb($v1)
c000ad58: lwl        $a0, 0xf($v1)
c000ad5c: lwr        $a3, ($v1)
c000ad60: lwr        $a2, 4($v1)
c000ad64: lwr        $a1, 8($v1)
c000ad68: lwr        $a0, 0xc($v1)
c000ad6c: swl        $a3, 3($v0)
c000ad70: swr        $a3, ($v0)
c000ad74: swl        $a2, 7($v0)
c000ad78: swr        $a2, 4($v0)
c000ad7c: swl        $a1, 0xb($v0)
c000ad80: swr        $a1, 8($v0)
c000ad84: swl        $a0, 0xf($v0)
c000ad88: swr        $a0, 0xc($v0)
c000ad8c: addu       $v1, $s2, $fp
c000ad90: addu       $v1, $s5, $v1
c000ad94: sw         $s3, 0x38($v1)
c000ad98: lui        $v0, 0x8888
c000ad9c: ori        $v0, $v0, 0x8889
c000ada0: lw         $a1, -0xec4($gp)
c000ada4: addiu      $a0, $s6, 0x37a
c000ada8: multu      $s4, $v0
c000adac: sll16      $a2, $a0, 2
c000adae: lw         $a1, 0x880($a1)
c000adb2: lw         $a0, -0x1518($gp)
c000adb6: addius5    $s4, 1
c000adb8: mfhi       $v0
c000adba: addiur2    $a1, $a1, 1
c000adbc: sw16       $a1, 0x3c($v1)
c000adbe: addu16     $a0, $a0, $a2
c000adc0: srl16      $v0, $v0, 3
c000adc2: lw16       $a0, 4($a0)
c000adc4: sll16      $v0, $v0, 3
c000adc6: subu       $v0, $s4, $v0
c000adca: sw         $s6, 0x4c($v1)
c000adce: sw         $zero, 0x50($v1)
c000add2: sw         $a0, 0x44($v1)
c000add6: sw         $v0, 0x884($s5)
c000adda: lwm32      $s0, $s1, $s2, $s3, $s4, $s5, $s6, $fp, $ra, 0x10($sp)
c000adde: jraddiusp  0x38
c000ade0: lw         $v1, -0xeb8($gp)
c000ade4: beqz16     $v1, 0x2e
c000ade6: li16       $v1, 2
c000ade8: sw         $v1, 0x48($v0)
c000adec: lw         $a3, -0xeb8($gp)
c000adf0: lw         $a2, -0xeb4($gp)
c000adf4: lw         $a1, -0xeb0($gp)
c000adf8: lw         $a0, -0xeac($gp)
c000adfc: lw         $v1, -0xea8($gp)
c000ae00: lw         $t0, -0xebc($gp)
c000ae04: sw16       $a3, 4($v0)
c000ae06: sw16       $a2, 8($v0)
c000ae08: sw16       $a1, 0xc($v0)
c000ae0a: sw         $t0, ($v0)
c000ae0e: sw16       $a0, 0x10($v0)
c000ae10: b16        -0x11e
c000ae12: sw16       $v1, 0x14($v0)
c000ae14: lw         $v1, 0x3c($s7)
c000ae18: andi       $v1, $v1, 0x380
c000ae1c: beqz16     $v1, 8
c000ae1e: li16       $v1, 1
c000ae20: b16        -0x12e
c000ae22: sw         $v1, 0x48($v0)
c000ae26: b16        -0x134
c000ae28: sw         $zero, 0x48($v0)
c000ae2c: sw16       $zero, 0x34($a1)
c000ae2e: b16        -0xa4
c000ae30: sb         $zero, 0x78($a1)
c000ae34: lw16       $v0, 4($s1)
c000ae36: lw16       $v1, 8($a0)
c000ae38: lui        $a1, 0xc1ff
c000ae3c: ori        $a1, $a1, 0xfffc
c000ae40: and        $a2, $v0, $a1
c000ae44: movz       $a2, $zero, $v0
c000ae48: addu16     $v0, $a2, $v1
c000ae4a: lw16       $a2, ($v0)
c000ae4c: lui        $v1, 0x2abc
c000ae50: ori        $v1, $v1, 0x80c9
c000ae54: beq        $a2, $v1, 0x62
c000ae58: nop        
c000ae5a: addiu      $a1, $v1, 2
c000ae5e: beq        $a2, $a1, 0xa
c000ae62: addiu      $v1, $v1, -0x7ff2
c000ae66: bne        $a2, $v1, -0x1ee
c000ae6a: nop        
c000ae6c: lw         $s3, 0x14($v0)
c000ae70: lui        $v0, 0xc1ff
c000ae74: ori        $v0, $v0, 0xfffc
c000ae78: and        $v0, $s3, $v0
c000ae7c: b16        -0x200
c000ae7e: movn       $s3, $v0, $s3
c000ae82: li16       $v1, 3
c000ae84: sw         $v1, 0x48($v0)
c000ae88: sw16       $a0, 8($v0)
c000ae8a: sw16       $zero, 0xc($v0)
c000ae8c: ext        $a0, $a0, 0xc, 4
c000ae90: lw         $a2, 0x12b8($a1)
c000ae94: lw         $a3, 0x12bc($a1)
c000ae98: sltiu      $v1, $a0, 8
c000ae9c: swp        $a2, ($v0)
c000aea0: beqzc      $v1, 0x24
c000aea4: addiu      $a0, $a0, 0x240
c000aea8: sll16      $a0, $a0, 3
c000aeaa: or16       $a0, $a1
c000aeac: lw16       $a1, 4($a0)
c000aeae: lw16       $a0, ($a0)
c000aeb0: swp        $a0, 0x10($v0)
c000aeb4: b16        -0x1be
c000aeb6: addu       $s0, $s2, $fp
c000aeba: lw         $s3, 0x14($v0)
c000aebe: and        $a1, $s3, $a1
c000aec2: b16        -0x246
c000aec4: movn       $s3, $a1, $s3
c000aec8: addius5    $a0, -8
c000aeca: sltiu      $v1, $a0, 8
c000aece: beqz16     $v1, 0x6e
c000aed0: lui        $v1, 0xc003
c000aed4: addiu      $v1, $v1, 0x3650
c000aed8: lwxs       $a0, $a0($v1)
c000aedc: jrc        $a0
c000aede: lui        $a0, 0xcf80
c000aee2: addiu      $a0, $a0, 0x1260
c000aee6: lw16       $a1, 4($a0)
c000aee8: lw16       $a0, ($a0)
c000aeea: b16        -0x3c
c000aeec: nop        
c000aeee: lui        $a0, 0xcf80
c000aef2: addiu      $a0, $a0, 0x1250
c000aef6: lw16       $a1, 4($a0)
c000aef8: lw16       $a0, ($a0)
c000aefa: b16        -0x4c
c000aefc: nop        
c000aefe: lui        $a0, 0xcf80
c000af02: addiu      $a0, $a0, 0x1248
c000af06: lw16       $a1, 4($a0)
c000af08: lw16       $a0, ($a0)
c000af0a: b16        -0x5c
c000af0c: nop        
c000af0e: lui        $a0, 0xcf80
c000af12: addiu      $a0, $a0, 0x1280
c000af16: lw16       $a1, 4($a0)
c000af18: lw16       $a0, ($a0)
c000af1a: b16        -0x6c
c000af1c: nop        
c000af1e: lui        $a0, 0xcf80
c000af22: addiu      $a0, $a0, 0x1270
c000af26: lw16       $a1, 4($a0)
c000af28: lw16       $a0, ($a0)
c000af2a: b16        -0x7c
c000af2c: nop        
c000af2e: lui        $a0, 0xcf80
c000af32: addiu      $a0, $a0, 0x1268
c000af36: lw16       $a1, 4($a0)
c000af38: lw16       $a0, ($a0)
c000af3a: b16        -0x8c
c000af3c: nop        
c000af3e: li16       $a0, -1
c000af40: li16       $a1, -1
c000af42: swp        $a0, 0x10($v0)
c000af46: b16        -0x250
c000af48: addu       $s0, $s2, $fp
c000af4c: addiusp    -0x60
c000af4e: swm32      $s0, $s1, $s2, $s3, $s4, $s5, $s6, $fp, $ra, 0x38($sp)
c000af52: lui        $s3, 0xc1ff
c000af56: addiu      $fp, $gp, -0x134c
c000af5a: addiu      $s7, $zero, 2
c000af5e: li16       $a0, 1
c000af60: ori        $s3, $s3, 0xfffc
c000af64: addiu      $s6, $zero, 0xf
c000af68: addiu      $s5, $zero, 4
c000af6c: lw         $s4, 4($fp)
c000af70: beqzc      $s4, 0x7e
c000af74: lw         $s0, -0xec4($gp)
c000af78: lw         $a2, 4($s4)
c000af7c: lw         $v0, 8($fp)
c000af80: move       $a0, $fp
c000af82: lw         $v1, 0x884($s0)
c000af86: and        $s2, $a2, $s3
c000af8a: sw         $v0, 0x30($sp)
c000af8c: movz       $s2, $zero, $a2
c000af90: sltiu      $s1, $v1, 0x10
c000af94: movz       $v1, $s6, $s1
c000af98: jals       0xac68
c000af9c: move       $s1, $v1
c000af9e: lw         $v1, 0x3c($fp)
c000afa2: andi16     $a0, $v1, 0x20
c000afa4: beqz16     $a0, 0x76
c000afa6: andi16     $a0, $v1, 0x40
c000afa8: sll        $v1, $s7, 2
c000afac: addu16     $v1, $s0, $v1
c000afae: lw         $a0, 0x890($v1)
c000afb2: li16       $a2, 1
c000afb4: addiur2    $a0, $a0, 1
c000afb6: sw         $a0, 0x890($v1)
c000afba: sll16      $v1, $s1, 3
c000afbc: sll16      $s1, $s1, 7
c000afbe: addu16     $a0, $v1, $s1
c000afc0: addu16     $a0, $s0, $a0
c000afc2: lw         $a3, 0x48($a0)
c000afc6: addiu      $a0, $a3, -3
c000afca: sltiu      $a0, $a0, 6
c000afce: bnez16     $a0, 0xc
c000afd0: addiu      $t3, $zero, 1
c000afd4: xori       $a3, $a3, 0xa
c000afd8: sltiu      $t3, $a3, 1
c000afdc: addu16     $s1, $v1, $s1
c000afde: addu16     $s0, $s0, $s1
c000afe0: lwp        $t0, 0x10($s0)
c000afe4: lw16       $v1, ($s0)
c000afe6: beq        $s7, $s5, 0x4a
c000afea: lw         $t2, 4($s0)
c000afee: bnez16     $a2, 0x5a
c000aff0: move       $a0, $zero
c000aff2: addius5    $s7, 1
c000aff4: li16       $v1, 5
c000aff6: bne        $s7, $v1, -0x8e
c000affa: addiu      $fp, $fp, 0x50
c000affe: bne        $a0, $zero, 0xb4
c000b002: lw         $a1, -0xec4($gp)
c000b006: lw         $v0, -0x1544($gp)
c000b00a: andi       $v0, $v0, 0x400
c000b00e: bne        $v0, $zero, 0x124
c000b012: lui        $a0, 0xc003
c000b016: lwm32      $s0, $s1, $s2, $s3, $s4, $s5, $s6, $fp, $ra, 0x38($sp)
c000b01a: jraddiusp  0x60
c000b01c: beqz16     $a0, 0x58
c000b01e: andi16     $a0, $v1, 0x80
c000b020: sll        $v1, $s7, 2
c000b024: addu16     $v1, $s0, $v1
c000b026: lw         $a0, 0x890($v1)
c000b02a: li16       $a2, 2
c000b02c: addiur2    $a0, $a0, 1
c000b02e: b16        -0x76
c000b030: sw         $a0, 0x890($v1)
c000b034: lw         $a0, -0x129c($gp)
c000b038: andi       $a0, $a0, 0x100
c000b03c: beqzc      $a0, 4
c000b040: sw         $s4, -0xe84($gp)
c000b044: beqz16     $a2, -0x3c
c000b046: lw         $v0, -0x1544($gp)
c000b04a: lw         $v0, 0x30($sp)
c000b04c: andi       $t2, $t2, 0xff
c000b050: movep      $a1, $a2, $zero, $s4
c000b052: addu       $s2, $s2, $v0
c000b056: addiu      $v0, $zero, -0x10
c000b05a: lw         $a3, 8($s2)
c000b05e: and16      $v1, $v0
c000b060: sw         $t3, 0x10($sp)
c000b062: sw         $v1, 0x20($sp)
c000b064: sw         $t2, 0x24($sp)
c000b066: sw         $s7, 0x28($sp)
c000b068: swp        $t0, 0x18($sp)
c000b06c: jals       0x79cc
c000b070: addius5    $s7, 1
c000b072: b16        -0x80
c000b074: move       $a0, $zero
c000b076: beqz16     $a0, 0x18
c000b078: andi       $a0, $v1, 0x100
c000b07c: sll        $v1, $s7, 2
c000b080: addu16     $v1, $s0, $v1
c000b082: lw         $a0, 0x8b4($v1)
c000b086: li16       $a2, 3
c000b088: addiur2    $a0, $a0, 1
c000b08a: b16        -0xd2
c000b08c: sw         $a0, 0x8b4($v1)
c000b090: bne        $a0, $zero, 0x90
c000b094: li16       $a2, 4
c000b096: andi       $a0, $v1, 0x200
c000b09a: beqz       $a0, 0xb2
c000b09e: andi       $v1, $v1, 0x400
c000b0a2: sll        $v1, $s7, 2
c000b0a6: addu16     $v1, $s0, $v1
c000b0a8: lw         $a0, 0x8b4($v1)
c000b0ac: li16       $a2, 5
c000b0ae: addiur2    $a0, $a0, 1
c000b0b0: b16        -0xf8
c000b0b2: sw         $a0, 0x8b4($v1)
c000b0b6: lw         $v0, -0x1520($gp)
c000b0ba: lw         $a2, -0x1518($gp)
c000b0be: addiu      $a0, $gp, -0x13ec
c000b0c2: lw         $v1, 0x890($a1)
c000b0c6: ori        $v0, $v0, 8
c000b0ca: sw         $v0, 0xde8($a2)
c000b0ce: sw         $v0, -0x1520($gp)
c000b0d2: addiur2    $v0, $v1, 1
c000b0d4: jal        0xac68
c000b0d8: sw         $v0, 0x890($a1)
c000b0dc: jals       0x848c
c000b0e0: move       $a0, $zero
c000b0e2: lw         $s0, -0xec4($gp)
c000b0e6: lw16       $v1, 0x20($v0)
c000b0e8: lw         $v0, 0x888($s0)
c000b0ec: sltu       $v0, $v0, $v1
c000b0f0: bnez16     $v0, 0x10
c000b0f2: lui        $v0, 1
c000b0f6: ori        $v0, $v0, 0x869f
c000b0fa: bne        $v1, $v0, -0xf4
c000b0fe: lw         $v0, -0x1544($gp)
c000b102: jals       0x8b48
c000b106: move       $a0, $zero
c000b108: lui        $v1, 0x2abc
c000b10c: addiu      $v1, $v1, 0x6a
c000b110: sw16       $v1, ($v0)
c000b112: jals       0x8bc8
c000b116: move       $a0, $zero
c000b118: lw         $v0, 0x888($s0)
c000b11c: addiur2    $v0, $v0, 1
c000b11e: b16        -0x11a
c000b120: sw         $v0, 0x888($s0)
c000b124: sll        $v1, $s7, 2
c000b128: addu16     $v1, $s0, $v1
c000b12a: lw         $a0, 0x8b4($v1)
c000b12e: addiur2    $a0, $a0, 1
c000b130: b16        -0x178
c000b132: sw         $a0, 0x8b4($v1)
c000b136: lui        $a2, 0xc003
c000b13a: lwm32      $s0, $s1, $s2, $s3, $s4, $s5, $s6, $fp, $ra, 0x38($sp)
c000b13e: addiu      $a0, $a0, 0x3dac
c000b142: addiu      $a1, $zero, 0xc2f
c000b146: addiu      $a2, $a2, 0x3dc8
c000b14a: j          0x7d74
c000b14e: addiusp    0x60
c000b150: beqz       $v1, -0x19a
c000b154: move       $a2, $zero
c000b156: sll        $v1, $s7, 2
c000b15a: addu16     $v1, $s0, $v1
c000b15c: lw         $a0, 0x890($v1)
c000b160: li16       $a2, 9
c000b162: addiur2    $a0, $a0, 1
c000b164: b16        -0x1ac
c000b166: sw         $a0, 0x890($v1)
c000b16a: nop        
c000b16c: addiusp    -0x40
c000b16e: swm32      $s0, $s1, $s2, $s3, $s4, $s5, $ra, 0x24($sp)
c000b172: beqz       $a1, 0x15c
c000b176: move       $s5, $a1
c000b178: lui        $s0, 0x7006
c000b17c: move       $s2, $a2
c000b17e: move       $s1, $a0
c000b180: move       $s3, $zero
c000b182: ori        $s0, $s0, 0x901d
c000b186: lui        $s4, 0xcf80
c000b18a: lw         $v0, -0x1540($gp)
c000b18e: andi       $v0, $v0, 0x4000
c000b192: bnezc      $v0, 0x8a
c000b196: lhu        $t5, 2($s1)
c000b19a: lw         $a1, ($s2)
c000b19e: beqz       $t5, 0x6a
c000b1a2: lw         $a0, 4($s2)
c000b1a6: lhu16      $v0, 4($s1)
c000b1a8: lhu        $t7, 6($s1)
c000b1ac: sltu       $v1, $t7, $v0
c000b1b0: bne        $v1, $zero, 0xee
c000b1b4: move       $t0, $zero
c000b1b6: lhu        $t6, ($s1)
c000b1ba: or         $t5, $t5, $s4
c000b1be: move       $t1, $zero
c000b1c0: or         $t6, $t6, $s4
c000b1c4: sw         $v0, ($t5)
c000b1c8: addiur2    $v0, $v0, 1
c000b1ca: sltu       $a3, $t7, $v0
c000b1ce: lw         $t2, ($t6)
c000b1d2: lw         $t3, 4($t6)
c000b1d6: addu       $v1, $t0, $t2
c000b1da: sltu       $t4, $v1, $t0
c000b1de: addu       $t2, $t1, $t3
c000b1e2: move       $t0, $v1
c000b1e4: beqz16     $a3, -0x22
c000b1e6: addu       $t1, $t4, $t2
c000b1ea: xor        $v1, $a1, $t0
c000b1ee: xor        $v0, $a0, $t1
c000b1f2: or16       $v0, $v1
c000b1f4: addius5    $s3, 1
c000b1f6: sltiu      $v0, $v0, 1
c000b1fa: beq        $s3, $s5, 8
c000b1fe: addiu      $s2, $s2, 8
c000b202: bnez16     $v0, -0x7a
c000b204: addiur2    $s1, $s1, 8
c000b206: lwm32      $s0, $s1, $s2, $s3, $s4, $s5, $ra, 0x24($sp)
c000b20a: jraddiusp  0x40
c000b20c: lhu16      $v0, ($s1)
c000b20e: or         $v0, $v0, $s4
c000b212: lw         $t0, ($v0)
c000b216: lw         $t1, 4($v0)
c000b21a: b16        -0x2e
c000b21c: xor        $v1, $a1, $t0
c000b220: lhu        $t2, 2($s1)
c000b224: lhu16      $a2, ($s1)
c000b226: lw         $t4, ($s2)
c000b22a: beqz       $t2, 0x78
c000b22e: lw         $a3, 4($s2)
c000b232: lhu16      $v1, 4($s1)
c000b234: lhu        $t3, 6($s1)
c000b238: sltu       $v0, $t3, $v1
c000b23c: bne        $v0, $zero, 0x8c
c000b240: or         $t2, $t2, $s4
c000b244: or         $t5, $a2, $s4
c000b248: movep      $a1, $a2, $v1, $zero
c000b24a: move       $v0, $zero
c000b24c: sw         $a0, ($t2)
c000b250: addiur2    $a0, $a0, 1
c000b252: sltu       $t6, $t3, $a0
c000b256: lw         $t0, ($t5)
c000b25a: lw         $t1, 4($t5)
c000b25e: addu       $t0, $a1, $t0
c000b262: sltu       $t7, $t0, $a1
c000b266: addu       $v0, $v0, $t1
c000b26a: move       $a1, $t0
c000b26c: beqz       $t6, -0x24
c000b270: addu       $v0, $t7, $v0
c000b274: move       $a0, $zero
c000b276: sw         $v1, ($t2)
c000b27a: addiur2    $v1, $v1, 1
c000b27c: sltu       $a1, $t3, $v1
c000b280: lw         $t0, ($t5)
c000b284: lw         $t1, 4($t5)
c000b288: beqz16     $a1, -0x14
c000b28a: addu       $a0, $a0, $t0
c000b28e: sw         $a0, 0x18($sp)
c000b290: sw         $t4, 0x10($sp)
c000b292: movep      $a1, $a2, $s0, $zero
c000b294: jal        0x2748
c000b298: sw         $v0, 0x14($sp)
c000b29c: b16        -0x104
c000b29e: lhu        $t5, 2($s1)
c000b2a2: b16        -0xba
c000b2a4: move       $t1, $zero
c000b2a6: or         $v0, $a2, $s4
c000b2aa: lw         $t0, ($v0)
c000b2ae: lw         $t1, 4($v0)
c000b2b2: lw16       $a0, ($v0)
c000b2b4: lw16       $a1, 4($v0)
c000b2b6: sw         $t4, 0x10($sp)
c000b2b8: move       $v0, $t1
c000b2ba: sw         $a0, 0x18($sp)
c000b2bc: movep      $a1, $a2, $s0, $zero
c000b2be: jal        0x2748
c000b2c2: sw         $v0, 0x14($sp)
c000b2c6: b16        -0x12e
c000b2c8: lhu        $t5, 2($s1)
c000b2cc: move       $a0, $zero
c000b2ce: b16        -0x42
c000b2d0: move       $v0, $zero
c000b2d2: b16        -0xce
c000b2d4: li16       $v0, 1
c000b2d6: nop        
c000b2d8: addiusp    -0x50
c000b2da: swm32      $s0, $s1, $s2, $s3, $s4, $s5, $s6, $fp, $ra, 0x28($sp)
c000b2de: .word ac02fc00
c000b2e2: addiu      $v0, $zero, -2
c000b2e6: and        $v0, $s5, $v0
c000b2ea: .word 4c00fc02
c000b2ee: ehb        
c000b2f2: lui        $v0, 0xcf80
c000b2f6: lw         $s2, 0x160($v0)
c000b2fa: lw         $s3, 0x164($v0)
c000b2fe: xor        $v1, $s2, $s3
c000b302: bgez       $v1, 0xa
c000b306: nop        
c000b308: lw         $s2, 0x160($v0)
c000b30c: lw         $s3, 0x164($v0)
c000b310: sb         $zero, -0xef4($gp)
c000b314: addiu      $s4, $gp, -0x1544
c000b318: move       $s0, $s4
c000b31a: lw         $v0, 0x1fc($s0)
c000b31e: lw         $a1, -0x1520($gp)
c000b322: li16       $s1, 2
c000b324: addiu      $s3, $zero, 3
c000b328: move       $t3, $zero
c000b32a: move       $fp, $zero
c000b32c: addiu      $t0, $zero, 5
c000b330: move       $s6, $zero
c000b332: lui        $s7, 0xffff
c000b336: lui        $t4, 0xffff
c000b33a: addiu      $t1, $zero, 2
c000b33e: beqz16     $v0, 0x7a
c000b340: addiu      $t2, $zero, 1
c000b344: beq        $s1, $t1, 0x144
c000b348: lw         $v1, -0x10c4($gp)
c000b34c: lbu        $v1, 0x224($s0)
c000b350: beqz16     $v1, 0x26
c000b352: lw         $v1, -0xef8($gp)
c000b356: lw         $v0, 0x68($v0)
c000b35a: li16       $a0, 4
c000b35c: sw         $a0, 0x220($s0)
c000b360: sw         $zero, 0x20c($s0)
c000b364: mul        $v0, $v0, $v1
c000b368: sb         $zero, 0x224($s0)
c000b36c: sw         $v0, 0x230($s0)
c000b370: lw         $v0, 0x520($s4)
c000b374: beqzc      $v0, 0xb8
c000b378: lw         $v0, 0x220($s0)
c000b37c: sltiu      $v0, $v0, 2
c000b380: bne        $v0, $zero, 0x94
c000b384: sllv       $v0, $t2, $s1
c000b388: lw         $v0, 0x228($s0)
c000b38c: lw         $v1, 0x230($s0)
c000b390: subu       $v0, $s2, $v0
c000b394: sltu       $v0, $v0, $v1
c000b398: beqz16     $v0, 8
c000b39a: sllv       $v0, $t2, $s1
c000b39e: or         $fp, $fp, $v0
c000b3a2: beq        $s3, $t0, 0x26
c000b3a6: nop        
c000b3a8: addiu      $s0, $s0, 0x50
c000b3ac: lw         $v0, 0x1fc($s0)
c000b3b0: addius5    $s3, 1
c000b3b2: addiu      $s4, $s4, 8
c000b3b6: bnez16     $v0, -0x74
c000b3b8: addiur2    $s1, $s1, 1
c000b3ba: lw         $v0, 0x520($s4)
c000b3be: beqzc      $v0, 0x5c
c000b3c2: swp        $s6, 0x520($s4)
c000b3c6: bne        $s3, $t0, -0x22
c000b3ca: nop        
c000b3cc: bnezc      $t3, 0xb6
c000b3d0: addiu      $v0, $zero, -0x21
c000b3d4: and16      $a1, $v0
c000b3d6: bne        $fp, $zero, 0xa
c000b3da: ori        $v0, $a1, 0x10
c000b3de: addiu      $v0, $zero, -0x11
c000b3e2: and16      $v0, $a1
c000b3e4: lw         $v1, -0x1520($gp)
c000b3e8: beq        $v1, $v0, 0xc
c000b3ec: lw         $v1, -0x1518($gp)
c000b3f0: sw         $v0, -0x1520($gp)
c000b3f4: sw         $v0, 0xde8($v1)
c000b3f8: .word 4c00fc00
c000b3fc: addiu      $v1, $zero, -2
c000b400: and16      $v0, $v1
c000b402: andi       $s5, $s5, 1
c000b406: or         $s5, $v0, $s5
c000b40a: .word ac02fc02
c000b40e: ehb        
c000b412: lwm32      $s0, $s1, $s2, $s3, $s4, $s5, $s6, $fp, $ra, 0x28($sp)
c000b416: jraddiusp  0x50
c000b418: b16        -0x78
c000b41a: or         $t3, $t3, $v0
c000b41e: lw         $v0, 0x524($s4)
c000b422: beq        $v0, $t4, -0x84
c000b426: nop        
c000b428: swp        $s6, 0x520($s4)
c000b42c: b16        -0x68
c000b42e: nop        
c000b430: lw         $v0, 0x524($s4)
c000b434: bne        $v0, $t4, -0xc0
c000b438: lui        $a0, 0xcf80
c000b43c: lw         $v0, 0x160($a0)
c000b440: lw         $v1, 0x164($a0)
c000b444: xor        $a2, $v0, $v1
c000b448: bgez       $a2, 0x10
c000b44c: addiu      $a2, $v0, 0x7a12
c000b450: lw         $v0, 0x160($a0)
c000b454: lw         $v1, 0x164($a0)
c000b458: addiu      $a2, $v0, 0x7a12
c000b45c: andi16     $a3, $v1, 0xffff
c000b45e: sltu       $v0, $a2, $v0
c000b462: move       $a0, $s1
c000b464: addu16     $a3, $v0, $a3
c000b466: swp        $t1, 0x20($sp)
c000b46a: sw         $t4, 0x1c($sp)
c000b46c: sw         $t0, 0x18($sp)
c000b46e: sw         $a1, 0x14($sp)
c000b470: jal        0xac24
c000b474: sw         $t3, 0x10($sp)
c000b478: lwp        $t1, 0x20($sp)
c000b47c: lw         $t4, 0x1c($sp)
c000b47e: lw         $t0, 0x18($sp)
c000b480: lw         $a1, 0x14($sp)
c000b482: b16        -0x10c
c000b484: lw         $t3, 0x10($sp)
c000b486: b16        -0xb2
c000b488: ori        $a1, $a1, 0x20
c000b48c: beqzc      $v1, -0x144
c000b490: lw         $v0, 0x520($s4)
c000b494: bnezc      $v0, -0xd6
c000b498: lw         $v0, 0x524($s4)
c000b49c: beq        $v0, $t4, -0xf8
c000b4a0: nop        
c000b4a2: swp        $s6, 0x520($s4)
c000b4a6: b16        -0xe2
c000b4a8: nop        
c000b4aa: nop        
c000b4ac: lw16       $a1, ($a0)
c000b4ae: lw16       $v0, 0x3c($a0)
c000b4b0: lw         $a2, -0x1518($gp)
c000b4b4: addiusp    -0x38
c000b4b6: addiu      $v1, $zero, -0x7e2
c000b4ba: swm32      $s0, $s1, $s2, $s3, $s4, $s5, $ra, 0x1c($sp)
c000b4be: move       $s0, $a0
c000b4c0: sll16      $a0, $a1, 2
c000b4c2: and16      $v1, $v0
c000b4c4: addu16     $a0, $a2, $a0
c000b4c6: andi16     $a2, $v0, 4
c000b4c8: lw16       $s1, 4($s0)
c000b4ca: sw16       $v1, 0x3c($s0)
c000b4cc: beqz       $a2, 0xdc
c000b4d0: sw         $v1, 0xdec($a0)
c000b4d4: beqz       $s1, 0x86
c000b4d8: lui        $v1, 0xc1ff
c000b4dc: lw         $t1, 4($s1)
c000b4e0: lw         $t0, 0x1c($s1)
c000b4e4: ori        $v1, $v1, 0xfffc
c000b4e8: and        $s2, $t1, $v1
c000b4ec: lw16       $a2, ($s1)
c000b4ee: movz       $s2, $zero, $t1
c000b4f2: addiu      $t1, $zero, -2
c000b4f6: and        $t1, $t0, $t1
c000b4fa: lw         $t0, -0x1540($gp)
c000b4fe: lw         $t2, 8($s0)
c000b502: addiu      $a3, $zero, -0x7e6
c000b506: and16      $v1, $a2
c000b508: and16      $v0, $a3
c000b50a: movz       $v1, $zero, $a2
c000b50e: andi       $t0, $t0, 0x400
c000b512: sw         $t1, 0x1c($s1)
c000b516: move       $s3, $v1
c000b518: sb         $zero, 0x44($s0)
c000b51c: sw16       $v0, 0x3c($s0)
c000b51e: addu       $s4, $s2, $t2
c000b522: bne        $t0, $zero, 0x1a2
c000b526: sw         $v0, 0xdec($a0)
c000b52a: lw16       $a0, ($s0)
c000b52c: lui        $v0, 0xc003
c000b530: addiu      $v0, $v0, 0x2e40
c000b534: lui        $v1, 0xcf80
c000b538: lwxs       $v0, $a0($v0)
c000b53c: sw         $v0, 0x138($v1)
c000b540: li16       $v0, 4
c000b542: sw16       $zero, 4($s0)
c000b544: lw16       $v1, ($s0)
c000b546: beq        $v1, $v0, 0xee
c000b54a: lw         $v0, -0xe84($gp)
c000b54e: lw16       $v0, 8($s0)
c000b550: movep      $a1, $a2, $s1, $s2
c000b552: move       $a2, $s3
c000b554: move       $a3, $s4
c000b556: jal        0x6028
c000b55a: sw         $v0, 0x10($sp)
c000b55e: lw16       $v0, 0x3c($s0)
c000b560: andi16     $v1, $v0, 8
c000b562: bne        $v1, $zero, 0x12e
c000b566: move       $s1, $zero
c000b568: li16       $v1, 0x10
c000b56a: beq        $v0, $v1, 0x82
c000b56e: nop        
c000b570: bnez16     $v0, 0x34
c000b572: lw         $v0, -0x1540($gp)
c000b576: andi       $v0, $v0, 0x400
c000b57a: bne        $v0, $zero, 0x106
c000b57e: lui        $a0, 0x7001
c000b582: lw         $v0, -0x1538($gp)
c000b586: ext        $v0, $v0, 0x19, 1
c000b58a: bnezc      $v0, 0xe8
c000b58e: jals       0xb2d8
c000b592: nop        
c000b594: lw16       $v1, ($s0)
c000b596: li16       $v0, 1
c000b598: sllv       $v1, $v0, $v1
c000b59c: lw         $v0, -0xe44($gp)
c000b5a0: or16       $v0, $v1
c000b5a2: sw         $v0, -0xe44($gp)
c000b5a6: lwm32      $s0, $s1, $s2, $s3, $s4, $s5, $ra, 0x1c($sp)
c000b5aa: jraddiusp  0x38
c000b5ac: andi16     $v1, $v0, 8
c000b5ae: beqz16     $v1, 0x36
c000b5b0: addiu      $v1, $zero, -0x7ea
c000b5b4: and16      $v0, $v1
c000b5b6: sw16       $v0, 0x3c($s0)
c000b5b8: beqz16     $s1, 0x2c
c000b5ba: sw         $v0, 0xdec($a0)
c000b5be: lw         $v1, -0x1540($gp)
c000b5c2: andi       $v1, $v1, 0x400
c000b5c6: bne        $v1, $zero, 0xe6
c000b5ca: li16       $v1, 1
c000b5cc: lw16       $v1, ($s0)
c000b5ce: lui        $v0, 0xc003
c000b5d2: addiu      $v0, $v0, 0x2e40
c000b5d6: move       $s1, $zero
c000b5d8: lwxs       $v0, $v1($v0)
c000b5dc: lui        $v1, 0xcf80
c000b5e0: sw         $v0, 0x138($v1)
c000b5e4: sw16       $zero, 4($s0)
c000b5e6: lw16       $v0, 0x3c($s0)
c000b5e8: li16       $v1, 0x10
c000b5ea: bne        $v0, $v1, -0x7e
c000b5ee: nop        
c000b5f0: lw         $v0, -0xec4($gp)
c000b5f4: beqz16     $v0, 0x14
c000b5f6: lw16       $a1, ($s0)
c000b5f8: sll16      $v1, $a1, 2
c000b5fa: addu16     $v0, $v0, $v1
c000b5fc: lw         $v1, 0x8b4($v0)
c000b600: lw         $a0, 0x890($v0)
c000b604: addu16     $v1, $v1, $a0
c000b606: sw         $v1, 0x8d8($v0)
c000b60a: lw         $v0, -0x1518($gp)
c000b60e: addiu      $v1, $a1, 0x37a
c000b612: sll16      $v1, $v1, 2
c000b614: sw16       $zero, 0x3c($s0)
c000b616: addu16     $v1, $v0, $v1
c000b618: lw         $v0, -0x1540($gp)
c000b61c: andi       $v0, $v0, 0x400
c000b620: beqz       $v0, -0xa2
c000b624: sw16       $zero, 4($v1)
c000b626: lui        $a0, 0x7002
c000b62a: ori        $a0, $a0, 0xb021
c000b62e: jals       0x2088
c000b632: move       $a2, $zero
c000b634: b16        -0xc6
c000b636: lw16       $v0, 0x3c($s0)
c000b638: beqz16     $v0, 0x36
c000b63a: sw         $v0, -0x12a8($gp)
c000b63e: lw         $v0, 0x88($v0)
c000b642: lui        $s5, 0xc1ff
c000b646: ori        $s5, $s5, 0xfffc
c000b64a: li16       $a1, 4
c000b64c: and        $s5, $v0, $s5
c000b650: movz       $s5, $zero, $v0
c000b654: move       $a2, $zero
c000b656: jals       0x50b0
c000b65a: move       $a0, $s5
c000b65c: jal        0x14800
c000b660: addiu      $a0, $gp, -0x12ac
c000b664: move       $a0, $s5
c000b666: jals       0x5344
c000b66a: li16       $a1, 4
c000b66c: sw         $zero, -0xe84($gp)
c000b670: b16        -0x124
c000b672: sw         $zero, -0x12a8($gp)
c000b676: lw16       $a2, ($s0)
c000b678: movep      $a1, $a2, $s1, $zero
c000b67a: jals       0x3a94
c000b67e: li16       $a0, 4
c000b680: b16        -0xf4
c000b682: nop        
c000b684: lw16       $a1, ($s0)
c000b686: jal        0x1e90
c000b68a: ori        $a0, $a0, 0xb019
c000b68e: b16        -0x10a
c000b690: lw         $v0, -0x1538($gp)
c000b694: lw16       $a0, ($s0)
c000b696: addiu      $v1, $zero, -9
c000b69a: and16      $v1, $v0
c000b69c: sw16       $v1, 0x3c($s0)
c000b69e: addiu      $v0, $a0, 0x37a
c000b6a2: lw         $a0, -0x1518($gp)
c000b6a6: sll16      $v0, $v0, 2
c000b6a8: addu16     $a0, $a0, $v0
c000b6aa: sw16       $v1, 4($a0)
c000b6ac: b16        -0x146
c000b6ae: move       $v0, $v1
c000b6b0: lw16       $a3, 8($s0)
c000b6b2: sw         $v1, 0x10($sp)
c000b6b4: sw         $v0, 0x14($sp)
c000b6b6: lui        $a0, 0x7005
c000b6ba: ori        $a0, $a0, 0xb018
c000b6be: jals       0x2704
c000b6c2: move       $a2, $s1
c000b6c4: b16        -0xf8
c000b6c6: lw16       $v1, ($s0)
c000b6c8: sw         $zero, 0x10($sp)
c000b6ca: sw         $v0, 0x14($sp)
c000b6cc: lui        $a0, 0x7005
c000b6d0: ori        $a0, $a0, 0xb018
c000b6d4: move       $a2, $s1
c000b6d6: jals       0x2704
c000b6da: move       $a3, $t2
c000b6dc: b16        -0x1b2
c000b6de: lw16       $a0, ($s0)
c000b6e0: lw         $v0, -0x1310($gp)
c000b6e4: addiusp    -0x58
c000b6e6: swm32      $s0, $s1, $s2, $s3, $s4, $s5, $s6, $fp, $ra, 0x30($sp)
c000b6ea: andi16     $v1, $v0, 1
c000b6ec: bnez16     $v1, 0x18
c000b6ee: li16       $s0, 1
c000b6f0: lw         $s1, -0x1348($gp)
c000b6f4: beqz       $s1, 0x6d6
c000b6f8: lw         $v1, -0x1024($gp)
c000b6fc: beqz       $v1, 0x60c
c000b700: lw         $a0, -0x1020($gp)
c000b704: move       $s0, $zero
c000b706: lw         $v0, -0x12c0($gp)
c000b70a: andi16     $v1, $v0, 1
c000b70c: bnez16     $v1, 0x7c
c000b70e: lw         $s1, -0x12f8($gp)
c000b712: beqz       $s1, 0x6f4
c000b716: lw         $v1, -0x101c($gp)
c000b71a: beqz16     $v1, 0x26
c000b71c: lw         $a0, -0x1018($gp)
c000b720: lw         $v0, -0x1270($gp)
c000b724: andi16     $v1, $v0, 1
c000b726: bnez16     $v1, 0x14
c000b728: lw         $s1, -0x12a8($gp)
c000b72c: beqz16     $s1, 0x70
c000b72e: move       $s0, $zero
c000b730: lw         $v1, -0x1014($gp)
c000b734: beqz       $v1, 0x626
c000b738: lw         $a0, -0x1010($gp)
c000b73c: lwm32      $s0, $s1, $s2, $s3, $s4, $s5, $s6, $fp, $ra, 0x30($sp)
c000b740: jraddiusp  0x58
c000b742: lui        $v1, 0xffff
c000b746: bne        $a0, $v1, -0x2a
c000b74a: lw         $v1, -0x12fc($gp)
c000b74e: lw         $a0, -0x1518($gp)
c000b752: ori        $v0, $v0, 1
c000b756: sw         $v0, -0x12c0($gp)
c000b75a: addiu      $v1, $v1, 0x37a
c000b75e: sll16      $v1, $v1, 2
c000b760: addu16     $v1, $a0, $v1
c000b762: lw         $a0, -0x1540($gp)
c000b766: andi       $a0, $a0, 0x400
c000b76a: bne        $a0, $zero, 0xa22
c000b76e: sw16       $v0, 4($v1)
c000b770: lw         $v0, -0x1538($gp)
c000b774: ext        $v0, $v0, 0x19, 1
c000b778: beqz16     $v0, 0x14
c000b77a: lw         $v0, -0x1270($gp)
c000b77e: li16       $a0, 3
c000b780: move       $a1, $s1
c000b782: li16       $a2, 3
c000b784: jals       0x3a94
c000b788: move       $a3, $zero
c000b78a: lw         $v0, -0x1270($gp)
c000b78e: andi16     $v1, $v0, 1
c000b790: bnezc      $v1, 0x30
c000b794: lw         $s1, -0x12a8($gp)
c000b798: bnez16     $s1, -0x66
c000b79a: lw         $v1, -0x1014($gp)
c000b79e: lw         $v1, -0x12ac($gp)
c000b7a2: lw         $a0, -0x1518($gp)
c000b7a6: ori        $v0, $v0, 1
c000b7aa: sw         $v0, -0x1270($gp)
c000b7ae: addiu      $v1, $v1, 0x37a
c000b7b2: sll16      $v1, $v1, 2
c000b7b4: addu16     $v1, $a0, $v1
c000b7b6: lw         $a0, -0x1540($gp)
c000b7ba: andi       $a0, $a0, 0x400
c000b7be: bne        $a0, $zero, 0x954
c000b7c2: sw16       $v0, 4($v1)
c000b7c4: beqzc      $s0, -0x8c
c000b7c8: jal        0x12540
c000b7cc: lw         $fp, -0xec4($gp)
c000b7d0: beqz16     $v0, 0x50
c000b7d2: lw         $a1, -0x1540($gp)
c000b7d6: lw         $v0, -0xdc4($gp)
c000b7da: ext        $v1, $v0, 0x12, 1
c000b7de: beqz16     $v1, 0x2c
c000b7e0: andi       $a1, $a1, 0x400
c000b7e4: lw         $v1, -0x1044($gp)
c000b7e8: beqz16     $v1, 0x1e
c000b7ea: lw         $a1, -0x1540($gp)
c000b7ee: lui        $v1, 0xfffb
c000b7f2: ori        $v1, $v1, 0xffff
c000b7f6: and16      $v0, $v1
c000b7f8: sw         $v0, -0xdc4($gp)
c000b7fc: lw         $v0, -0xdc0($gp)
c000b800: li16       $v1, 1
c000b802: sw16       $v1, ($v0)
c000b804: lw         $a1, -0x1540($gp)
c000b808: andi       $a1, $a1, 0x400
c000b80c: beqz16     $a1, 0x1c
c000b80e: lui        $s6, 0x7002
c000b812: lui        $a0, 0x7000
c000b816: jal        0x1c98
c000b81a: ori        $a0, $a0, 0xb01b
c000b81e: lw         $a1, -0x1540($gp)
c000b822: andi       $a1, $a1, 0x400
c000b826: lui        $s6, 0x7002
c000b82a: ori        $s5, $s6, 0xb01c
c000b82e: addiu      $s0, $gp, -0x1544
c000b832: move       $s2, $zero
c000b834: li16       $s1, 2
c000b836: addiu      $s4, $zero, 3
c000b83a: addiu      $s3, $zero, 2
c000b83e: addiu      $s7, $s5, 1
c000b842: lw         $a2, 0x1fc($s0)
c000b846: beqz16     $a2, 0x3e
c000b848: lw         $v0, -0xec4($gp)
c000b84c: beq        $s1, $s4, 0x9bc
c000b850: lw         $v1, -0x10c4($gp)
c000b854: beq        $s1, $s3, 0x97a
c000b858: lw         $v0, -0x10c4($gp)
c000b85c: lw         $v1, 0x234($s0)
c000b860: lw         $v0, 0x1f8($s0)
c000b864: ori        $v1, $v1, 4
c000b868: sw         $v1, 0x234($s0)
c000b86c: addiu      $v0, $v0, 0x37a
c000b870: sll16      $v0, $v0, 2
c000b872: lw         $a0, -0x1518($gp)
c000b876: addu16     $v0, $a0, $v0
c000b878: bne        $a1, $zero, 0x532
c000b87c: sw16       $v1, 4($v0)
c000b87e: addiu      $s2, $zero, 1
c000b882: lw         $v0, -0xec4($gp)
c000b886: beqz16     $v0, 0x36
c000b888: sll16      $v1, $s1, 2
c000b88a: addu16     $v0, $v0, $v1
c000b88c: lw         $v1, 0x8b4($v0)
c000b890: lw         $a2, 0x890($v0)
c000b894: lw         $a0, 0x8d8($v0)
c000b898: addu16     $v0, $v1, $a2
c000b89a: beq        $a0, $v0, 0x20
c000b89e: nop        
c000b8a0: lw         $v1, 0x234($s0)
c000b8a4: lw         $v0, 0x1f8($s0)
c000b8a8: ori        $v1, $v1, 0x10
c000b8ac: sw         $v1, 0x234($s0)
c000b8b0: addiu      $v0, $v0, 0x37a
c000b8b4: sll16      $v0, $v0, 2
c000b8b6: lw         $a0, -0x1518($gp)
c000b8ba: addu16     $v0, $a0, $v0
c000b8bc: sw16       $v1, 4($v0)
c000b8be: addiur2    $s1, $s1, 1
c000b8c0: li16       $v0, 5
c000b8c2: bne        $s1, $v0, -0x84
c000b8c6: addiu      $s0, $s0, 0x50
c000b8ca: bne        $a1, $zero, 0x88c
c000b8ce: lw         $a1, -0xec0($gp)
c000b8d2: lui        $a0, 0xcf80
c000b8d6: lw         $v0, 0x160($a0)
c000b8da: lw         $v1, 0x164($a0)
c000b8de: xor        $a1, $v0, $v1
c000b8e2: bgez       $a1, 0xc
c000b8e6: move       $s7, $v0
c000b8e8: lw         $v0, 0x160($a0)
c000b8ec: lw         $v1, 0x164($a0)
c000b8f0: move       $s7, $v0
c000b8f2: lui        $s6, 8
c000b8f6: andi16     $v0, $v1, 0xffff
c000b8f8: sw         $v0, 0x20($sp)
c000b8fa: addiu      $v0, $s6, 4
c000b8fe: sw         $v0, 0x28($sp)
c000b900: lui        $v1, 0x8000
c000b904: move       $s5, $zero
c000b906: addiu      $s1, $v1, 0x800
c000b90a: lui        $s3, 0xcf80
c000b90e: lw         $v0, 0x1340($s3)
c000b912: addiu      $a0, $zero, 0x1350
c000b916: move       $a1, $zero
c000b918: addiu      $a2, $zero, 0xff
c000b91c: ori        $v0, $v0, 1
c000b920: sw         $v0, 0x1340($s3)
c000b924: jals       0x8860
c000b928: nop        
c000b92a: addiu      $a0, $zero, 0x1338
c000b92e: move       $a1, $zero
c000b930: ori        $a2, $zero, 0xffff
c000b934: jal        0x8860
c000b938: sw         $v0, 0x24($sp)
c000b93c: li16       $a0, 0x1c
c000b93e: jals       0x3360
c000b942: move       $s0, $v0
c000b944: beqz       $v0, 0x762
c000b948: lui        $v0, 0x8000
c000b94c: cache      1, ($v0)
c000b950: addiur2    $v0, $v0, 0x10
c000b952: bne        $v0, $s1, -0xa
c000b956: li16       $a0, 1
c000b958: lui        $v0, 0xbfc0
c000b95c: sw         $a0, 0x1800($v0)
c000b960: ehb        
c000b964: sync       0
c000b968: addiu      $a0, $zero, 0x3c8
c000b96c: li16       $a1, 0x20
c000b96e: li16       $a2, 0x20
c000b970: lui        $s4, 0xcf80
c000b974: lw         $v0, 0x1800($v0)
c000b978: lw         $v0, 0x20($s4)
c000b97c: jals       0x8860
c000b980: nop        
c000b982: addiu      $a0, $zero, 0x3898
c000b986: addiu      $a1, $zero, 0xff
c000b98a: addiu      $a2, $zero, 0xff
c000b98e: jals       0x8860
c000b992: move       $s3, $v0
c000b994: beqzc      $v0, 0x736
c000b998: jals       0x158c
c000b99c: nop        
c000b99e: lw         $a0, 0x100($s4)
c000b9a2: lui        $a2, 0x1061
c000b9a6: lw         $a1, 0x104($s4)
c000b9aa: lui        $v0, 0x8000
c000b9ae: or         $v1, $a0, $a2
c000b9b2: sw         $v1, 0x18($sp)
c000b9b4: lw         $v1, 0x28($sp)
c000b9b6: or16       $v1, $a1
c000b9b8: sw         $v1, 0x1c($sp)
c000b9ba: cache      1, ($v0)
c000b9be: addiur2    $v0, $v0, 0x10
c000b9c0: bne        $v0, $s1, -0xa
c000b9c4: li16       $a0, 1
c000b9c6: lui        $v0, 0xbfc0
c000b9ca: sw         $a0, 0x1800($v0)
c000b9ce: ehb        
c000b9d2: sync       0
c000b9d6: lui        $s6, 0xcf80
c000b9da: lw         $v0, 0x1800($v0)
c000b9de: lw         $v0, 0x20($s6)
c000b9e2: lwp        $v0, 0x18($sp)
c000b9e6: sw         $v0, 0x100($s6)
c000b9ea: sw         $v1, 0x104($s6)
c000b9ee: lw         $v0, 0x100($s6)
c000b9f2: jals       0x15b0
c000b9f6: nop        
c000b9f8: jal        0x15e0
c000b9fc: lw         $a0, -0x1040($gp)
c000ba00: lw         $v0, 0x1340($s6)
c000ba04: addiu      $a0, $zero, -2
c000ba08: move       $v1, $zero
c000ba0a: move       $a1, $zero
c000ba0c: and16      $v0, $a0
c000ba0e: sw         $v0, 0x1340($s6)
c000ba12: move       $v0, $zero
c000ba14: sw         $v0, 0x1610($s6)
c000ba18: sw         $v1, 0x1614($s6)
c000ba1c: sw         $v0, 0x1618($s6)
c000ba20: lui        $v0, 7
c000ba24: ori        $v0, $v0, 0xbce9
c000ba28: sw         $v1, 0x161c($s6)
c000ba2c: sw         $v0, 0x1608($s6)
c000ba30: addiu      $a0, $zero, 0x1608
c000ba34: jals       0x8860
c000ba38: li16       $a2, 9
c000ba3a: li16       $a0, 1
c000ba3c: jals       0x2d04
c000ba40: move       $s4, $v0
c000ba42: beqz       $v0, 0x6ac
c000ba46: lw         $v0, 0x24($sp)
c000ba48: li16       $a0, 2
c000ba4a: movn       $a0, $zero, $s0
c000ba4e: li16       $s0, 4
c000ba50: xori       $v0, $v0, 1
c000ba54: andi16     $v0, $v0, 0xff
c000ba56: addu16     $v0, $a0, $v0
c000ba58: movn       $s0, $zero, $s3
c000ba5c: bne        $s4, $zero, 0x282
c000ba60: addu16     $s0, $v0, $s0
c000ba62: lw         $v0, -0x1540($gp)
c000ba66: andi       $v0, $v0, 0x400
c000ba6a: bne        $v0, $zero, 0x3d8
c000ba6e: addiu      $s0, $s0, 0x20
c000ba72: addius5    $s5, 1
c000ba74: li16       $v0, 3
c000ba76: bne        $s5, $v0, -0x16c
c000ba7a: lui        $s3, 0xcf80
c000ba7e: lui        $a0, 0xc003
c000ba82: lui        $a2, 0xc003
c000ba86: addiu      $a0, $a0, 0x3dac
c000ba8a: addiu      $a1, $zero, 0x55c
c000ba8e: addiu      $a2, $a2, 0x3e8c
c000ba92: jals       0x7eb0
c000ba96: move       $a3, $s0
c000ba98: lui        $a0, 0xcf80
c000ba9c: lw         $v0, 0x160($a0)
c000baa0: lw         $v1, 0x164($a0)
c000baa4: xor        $a1, $v0, $v1
c000baa8: bgez       $a1, 0xc
c000baac: move       $s0, $v0
c000baae: lw         $v0, 0x160($a0)
c000bab2: lw         $v1, 0x164($a0)
c000bab6: move       $s0, $v0
c000bab8: lw         $v0, -0x1540($gp)
c000babc: andi       $v0, $v0, 0x400
c000bac0: bne        $v0, $zero, 0x66a
c000bac4: andi16     $s1, $v1, 0xffff
c000bac6: lw         $v0, -0xec0($gp)
c000baca: lw         $v1, 0x3c($fp)
c000bace: addiur2    $v0, $v0, 1
c000bad0: beq        $v1, $v0, 0x5c6
c000bad4: lw         $v0, 0x20($sp)
c000bad6: lw         $v0, -0xec0($gp)
c000bada: lw         $v1, 0xc4($fp)
c000bade: addiur2    $v0, $v0, 1
c000bae0: beq        $v1, $v0, 0x5a6
c000bae4: lw         $v0, 0x20($sp)
c000bae6: lw         $v0, -0xec0($gp)
c000baea: lw         $v1, 0x14c($fp)
c000baee: addiur2    $v0, $v0, 1
c000baf0: beq        $v1, $v0, 0x586
c000baf4: lw         $v0, 0x20($sp)
c000baf6: lw         $v0, -0xec0($gp)
c000bafa: lw         $v1, 0x1d4($fp)
c000bafe: addiur2    $v0, $v0, 1
c000bb00: beq        $v1, $v0, 0x566
c000bb04: lw         $v0, 0x20($sp)
c000bb06: lw         $v0, -0xec0($gp)
c000bb0a: lw         $v1, 0x25c($fp)
c000bb0e: addiur2    $v0, $v0, 1
c000bb10: beq        $v1, $v0, 0x546
c000bb14: lw         $v0, 0x20($sp)
c000bb16: lw         $v0, -0xec0($gp)
c000bb1a: lw         $v1, 0x2e4($fp)
c000bb1e: addiur2    $v0, $v0, 1
c000bb20: beq        $v1, $v0, 0x526
c000bb24: lw         $v0, 0x20($sp)
c000bb26: lw         $v0, -0xec0($gp)
c000bb2a: lw         $v1, 0x36c($fp)
c000bb2e: addiur2    $v0, $v0, 1
c000bb30: beq        $v1, $v0, 0x506
c000bb34: lw         $v0, 0x20($sp)
c000bb36: lw         $v0, -0xec0($gp)
c000bb3a: lw         $v1, 0x3f4($fp)
c000bb3e: addiur2    $v0, $v0, 1
c000bb40: beq        $v1, $v0, 0x3e4
c000bb44: lw         $v0, -0xec0($gp)
c000bb48: lw         $v1, 0x47c($fp)
c000bb4c: addiur2    $v0, $v0, 1
c000bb4e: beq        $v1, $v0, 0x3f8
c000bb52: lw         $v0, 0x20($sp)
c000bb54: lw         $v0, -0xec0($gp)
c000bb58: lw         $v1, 0x504($fp)
c000bb5c: addiur2    $v0, $v0, 1
c000bb5e: beq        $v1, $v0, 0x408
c000bb62: lw         $v0, 0x20($sp)
c000bb64: lw         $v0, -0xec0($gp)
c000bb68: lw         $v1, 0x58c($fp)
c000bb6c: addiur2    $v0, $v0, 1
c000bb6e: beq        $v1, $v0, 0x418
c000bb72: lw         $v0, 0x20($sp)
c000bb74: lw         $v0, -0xec0($gp)
c000bb78: lw         $v1, 0x614($fp)
c000bb7c: addiur2    $v0, $v0, 1
c000bb7e: beq        $v1, $v0, 0x428
c000bb82: lw         $v0, 0x20($sp)
c000bb84: lw         $v0, -0xec0($gp)
c000bb88: lw         $v1, 0x69c($fp)
c000bb8c: addiur2    $v0, $v0, 1
c000bb8e: beq        $v1, $v0, 0x438
c000bb92: lw         $v0, 0x20($sp)
c000bb94: lw         $v0, -0xec0($gp)
c000bb98: lw         $v1, 0x724($fp)
c000bb9c: addiur2    $v0, $v0, 1
c000bb9e: beq        $v1, $v0, 0x448
c000bba2: lw         $v0, 0x20($sp)
c000bba4: lw         $v0, -0xec0($gp)
c000bba8: lw         $v1, 0x7ac($fp)
c000bbac: addiur2    $v0, $v0, 1
c000bbae: beq        $v1, $v0, 0x458
c000bbb2: lw         $v0, 0x20($sp)
c000bbb4: lw         $v0, -0xec0($gp)
c000bbb8: lw         $v1, 0x834($fp)
c000bbbc: addiur2    $v0, $v0, 1
c000bbbe: beq        $v1, $v0, 0x464
c000bbc2: lw         $v0, 0x20($sp)
c000bbc4: jals       0x541c
c000bbc8: nop        
c000bbca: lui        $v1, 0xcf80
c000bbce: lw         $a0, 0x2a0($v1)
c000bbd2: addiu      $a1, $zero, -4
c000bbd6: lui        $v0, 0x8000
c000bbda: sw         $zero, -0x10c4($gp)
c000bbde: and16      $a0, $a1
c000bbe0: sw         $a0, 0x2a0($v1)
c000bbe4: sw         $zero, 0x338($v1)
c000bbe8: addiu      $v1, $v0, 0x800
c000bbec: cache      1, ($v0)
c000bbf0: addiur2    $v0, $v0, 0x10
c000bbf2: bne        $v0, $v1, -0xa
c000bbf6: nop        
c000bbf8: lui        $v0, 0xbfc0
c000bbfc: li16       $v1, 1
c000bbfe: sw         $v1, 0x1800($v0)
c000bc02: ehb        
c000bc06: sync       0
c000bc0a: lui        $s0, 0xcf80
c000bc0e: move       $a0, $zero
c000bc10: lw         $v0, 0x1800($v0)
c000bc14: lw16       $v0, 0x20($s0)
c000bc16: jals       0x32fc
c000bc1a: nop        
c000bc1c: beqzc      $v0, 0x2d4
c000bc20: lw         $v0, -0xec0($gp)
c000bc24: addiur2    $v0, $v0, 1
c000bc26: sw         $v0, -0xec0($gp)
c000bc2a: lw         $v0, -0x1044($gp)
c000bc2e: beqz16     $v0, 0x1e
c000bc30: lw         $v0, -0x1520($gp)
c000bc34: lw         $v0, -0xea0($gp)
c000bc38: lw         $v1, -0x1518($gp)
c000bc3c: addiu      $s2, $zero, 1
c000bc40: ins        $v0, $zero, 3, 1
c000bc44: sw         $v0, -0xea0($gp)
c000bc48: sw16       $v0, 0x2c($v1)
c000bc4a: lw         $v0, -0x1520($gp)
c000bc4e: li16       $v1, 0x40
c000bc50: andi       $a0, $v0, 0x41
c000bc54: beq        $a0, $v1, 0x2be
c000bc58: sw         $zero, -0xeb8($gp)
c000bc5c: andi16     $v1, $v0, 8
c000bc5e: beqzc      $v1, 0x28
c000bc62: lw         $v1, -0xec4($gp)
c000bc66: beqzc      $v1, 0xe
c000bc6a: lw         $a0, 0x8b4($v1)
c000bc6e: lw         $a1, 0x890($v1)
c000bc72: addu16     $a0, $a0, $a1
c000bc74: sw         $a0, 0x8d8($v1)
c000bc78: addiu      $v1, $zero, -9
c000bc7c: and16      $v0, $v1
c000bc7e: lw         $v1, -0x1518($gp)
c000bc82: sw         $v0, -0x1520($gp)
c000bc86: sw         $v0, 0xde8($v1)
c000bc8a: bne        $s2, $zero, 0x220
c000bc8e: andi16     $v0, $v0, 1
c000bc90: beqzc      $v0, 0x1d2
c000bc94: addiu      $s0, $gp, -0x134c
c000bc98: addiu      $s1, $gp, -0x125c
c000bc9c: lw16       $v0, 0x3c($s0)
c000bc9e: move       $a0, $s0
c000bca0: beqz16     $v0, 0xa
c000bca2: addiu      $s0, $s0, 0x50
c000bca6: jals       0xb4ac
c000bcaa: nop        
c000bcac: bne        $s0, $s1, -0x14
c000bcb0: nop        
c000bcb2: beqzc      $s2, 0x1b0
c000bcb6: lw         $v0, -0x1044($gp)
c000bcba: beqz16     $v0, 0xc
c000bcbc: lw         $v0, -0xea0($gp)
c000bcc0: ext        $v0, $v0, 4, 1
c000bcc4: beqzc      $v0, 0xfa
c000bcc8: lw         $v0, -0x1540($gp)
c000bccc: andi16     $v0, $v0, 4
c000bcce: bnezc      $v0, 0x474
c000bcd2: li16       $v1, 0x20
c000bcd4: lui        $v0, 0xcf80
c000bcd8: sw         $v1, 0xb00($v0)
c000bcdc: lwm32      $s0, $s1, $s2, $s3, $s4, $s5, $s6, $fp, $ra, 0x30($sp)
c000bce0: jraddiusp  0x58
c000bce2: lw         $v0, -0x1540($gp)
c000bce6: andi       $v0, $v0, 0x400
c000bcea: bnezc      $v0, 0x158
c000bcee: bne        $s0, $zero, -0x27e
c000bcf2: addius5    $s5, 1
c000bcf4: addius5    $s5, -1
c000bcf6: lw         $v0, -0x1520($gp)
c000bcfa: lw         $v1, -0x1518($gp)
c000bcfe: ori        $v0, $v0, 1
c000bd02: sw         $v0, -0x1520($gp)
c000bd06: b16        -0x270
c000bd08: sw         $v0, 0xde8($v1)
c000bd0c: lui        $v1, 0xffff
c000bd10: bne        $a0, $v1, -0x60e
c000bd14: move       $s0, $zero
c000bd16: lw         $v1, -0x134c($gp)
c000bd1a: lw         $a0, -0x1518($gp)
c000bd1e: ori        $v0, $v0, 1
c000bd22: sw         $v0, -0x1310($gp)
c000bd26: addiu      $v1, $v1, 0x37a
c000bd2a: sll16      $v1, $v1, 2
c000bd2c: addu16     $v1, $a0, $v1
c000bd2e: lw         $a0, -0x1540($gp)
c000bd32: andi       $a0, $a0, 0x400
c000bd36: bne        $a0, $zero, 0x482
c000bd3a: sw16       $v0, 4($v1)
c000bd3c: lw         $v0, -0x1538($gp)
c000bd40: ext        $v0, $v0, 0x19, 1
c000bd44: beqz       $v0, -0x642
c000bd48: li16       $s0, 1
c000bd4a: li16       $a0, 3
c000bd4c: move       $a1, $s1
c000bd4e: li16       $a2, 2
c000bd50: jals       0x3a94
c000bd54: move       $a3, $zero
c000bd56: b          -0x650
c000bd5a: lw         $v0, -0x12c0($gp)
c000bd5e: lui        $v1, 0xffff
c000bd62: bne        $a0, $v1, -0x62a
c000bd66: lw         $v1, -0x12ac($gp)
c000bd6a: lw         $a0, -0x1518($gp)
c000bd6e: ori        $v0, $v0, 1
c000bd72: sw         $v0, -0x1270($gp)
c000bd76: addiu      $v1, $v1, 0x37a
c000bd7a: sll16      $v1, $v1, 2
c000bd7c: addu16     $v1, $a0, $v1
c000bd7e: lw         $a0, -0x1540($gp)
c000bd82: andi       $a0, $a0, 0x400
c000bd86: bne        $a0, $zero, 0x41c
c000bd8a: sw16       $v0, 4($v1)
c000bd8c: lw         $v0, -0x1538($gp)
c000bd90: ext        $v0, $v0, 0x19, 1
c000bd94: beqz       $v0, -0x5d4
c000bd98: li16       $a0, 3
c000bd9a: move       $a1, $s1
c000bd9c: li16       $a2, 4
c000bd9e: jals       0x3a94
c000bda2: move       $a3, $zero
c000bda4: bnezc      $s0, -0x5e0
c000bda8: b          -0x670
c000bdac: nop        
c000bdae: move       $a1, $s1
c000bdb0: jals       0x2088
c000bdb4: move       $a0, $s5
c000bdb6: lw         $a1, -0x1540($gp)
c000bdba: b          -0x540
c000bdbe: andi       $a1, $a1, 0x400
c000bdc2: jals       0x12878
c000bdc6: move       $a0, $zero
c000bdc8: b16        -0xfe
c000bdca: lw         $v0, -0x1540($gp)
c000bdce: lw         $v1, -0x134c($gp)
c000bdd2: lw         $a0, -0x1518($gp)
c000bdd6: ori        $v0, $v0, 1
c000bdda: sw         $v0, -0x1310($gp)
c000bdde: addiu      $v1, $v1, 0x37a
c000bde2: sll16      $v1, $v1, 2
c000bde4: addu16     $v1, $a0, $v1
c000bde6: lw         $a0, -0x1540($gp)
c000bdea: andi       $a0, $a0, 0x400
c000bdee: beqz       $a0, -0x6ec
c000bdf2: sw16       $v0, 4($v1)
c000bdf4: lui        $a0, 0x7001
c000bdf8: ori        $a0, $a0, 0xb020
c000bdfc: jals       0x1e90
c000be00: li16       $a1, 2
c000be02: b          -0x6fc
c000be06: lw         $v0, -0x12c0($gp)
c000be0a: lw         $v1, -0x12fc($gp)
c000be0e: lw         $a0, -0x1518($gp)
c000be12: ori        $v0, $v0, 1
c000be16: sw         $v0, -0x12c0($gp)
c000be1a: addiu      $v1, $v1, 0x37a
c000be1e: sll16      $v1, $v1, 2
c000be20: addu16     $v1, $a0, $v1
c000be22: lw         $a0, -0x1540($gp)
c000be26: andi       $a0, $a0, 0x400
c000be2a: beqz       $a0, -0x6a4
c000be2e: sw16       $v0, 4($v1)
c000be30: lui        $a0, 0x7001
c000be34: ori        $a0, $a0, 0xb020
c000be38: jals       0x1e90
c000be3c: li16       $a1, 3
c000be3e: b          -0x6b4
c000be42: lw         $v0, -0x1270($gp)
c000be46: sw         $s0, 0x10($sp)
c000be48: lui        $a0, 0x7004
c000be4c: ori        $a0, $a0, 0xb053
c000be50: movep      $a1, $a2, $zero, $zero
c000be52: jals       0x24d8
c000be56: move       $a3, $s5
c000be58: bne        $s0, $zero, -0x3e8
c000be5c: addius5    $s5, 1
c000be5e: addius5    $s5, -1
c000be60: b16        -0x168
c000be62: lw         $v0, -0x1520($gp)
c000be66: jals       0x848c
c000be6a: move       $a0, $zero
c000be6c: lw         $s0, -0xec4($gp)
c000be70: lw16       $v1, 0x20($v0)
c000be72: lw         $v0, 0x888($s0)
c000be76: sltu       $v0, $v0, $v1
c000be7a: bnez16     $v0, 0x10
c000be7c: lui        $v0, 1
c000be80: ori        $v0, $v0, 0x869f
c000be84: bne        $v1, $v0, -0x1ce
c000be88: lw         $v0, -0x1044($gp)
c000be8c: jals       0x8b48
c000be90: move       $a0, $zero
c000be92: lui        $v1, 0x2abc
c000be96: addiu      $v1, $v1, 0x6a
c000be9a: sw16       $v1, ($v0)
c000be9c: jals       0x8bc8
c000bea0: move       $a0, $zero
c000bea2: lw         $v0, 0x888($s0)
c000bea6: addiur2    $v0, $v0, 1
c000bea8: b16        -0x1f4
c000beaa: sw         $v0, 0x888($s0)
c000beae: lw         $v1, -0xec4($gp)
c000beb2: move       $a0, $zero
c000beb4: lw         $v0, 0x880($v1)
c000beb8: addiur2    $v0, $v0, 1
c000beba: jal        0x848c
c000bebe: sw         $v0, 0x880($v1)
c000bec2: lw         $s0, -0xec4($gp)
c000bec6: lw16       $v1, 0x20($v0)
c000bec8: lw         $v0, 0x888($s0)
c000becc: sltu       $v0, $v0, $v1
c000bed0: bne        $v0, $zero, 0x29a
c000bed4: lui        $v0, 1
c000bed8: ori        $v0, $v0, 0x869f
c000bedc: beq        $v1, $v0, 0x28e
c000bee0: nop        
c000bee2: lw         $v0, -0x1520($gp)
c000bee6: andi16     $v0, $v0, 1
c000bee8: bne        $v0, $zero, -0x258
c000beec: lw         $v0, -0x1044($gp)
c000bef0: b16        -0x238
c000bef2: nop        
c000bef4: lw         $a3, 0x3820($s0)
c000bef8: lui        $a0, 0xc003
c000befc: lui        $a2, 0xc003
c000bf00: addiu      $a0, $a0, 0x3dac
c000bf04: addiu      $a1, $zero, 0x6ec
c000bf08: jal        0x7eb0
c000bf0c: addiu      $a2, $a2, 0x3e6c
c000bf10: b16        -0x2ee
c000bf12: lw         $v0, -0xec0($gp)
c000bf16: lw         $v1, -0x1518($gp)
c000bf1a: ori        $v0, $v0, 1
c000bf1e: sw         $v0, -0x1520($gp)
c000bf22: b16        -0x2c8
c000bf24: sw         $v0, 0xde8($v1)
c000bf28: lw         $v0, 0x20($sp)
c000bf2a: sw         $s7, 0x418($fp)
c000bf2e: swm32      $s0, $s1, 0x420($fp)
c000bf32: lw         $v1, 0x47c($fp)
c000bf36: sw         $v0, 0x41c($fp)
c000bf3a: lw         $v0, -0xec0($gp)
c000bf3e: addiur2    $v0, $v0, 1
c000bf40: bne        $v1, $v0, -0x3ec
c000bf44: lw         $v0, -0xec0($gp)
c000bf48: lw         $v0, 0x20($sp)
c000bf4a: sw         $s7, 0x4a0($fp)
c000bf4e: swm32      $s0, $s1, 0x4a8($fp)
c000bf52: lw         $v1, 0x504($fp)
c000bf56: sw         $v0, 0x4a4($fp)
c000bf5a: lw         $v0, -0xec0($gp)
c000bf5e: addiur2    $v0, $v0, 1
c000bf60: bne        $v1, $v0, -0x3fc
c000bf64: lw         $v0, -0xec0($gp)
c000bf68: lw         $v0, 0x20($sp)
c000bf6a: sw         $s7, 0x528($fp)
c000bf6e: swm32      $s0, $s1, 0x530($fp)
c000bf72: lw         $v1, 0x58c($fp)
c000bf76: sw         $v0, 0x52c($fp)
c000bf7a: lw         $v0, -0xec0($gp)
c000bf7e: addiur2    $v0, $v0, 1
c000bf80: bne        $v1, $v0, -0x40c
c000bf84: lw         $v0, -0xec0($gp)
c000bf88: lw         $v0, 0x20($sp)
c000bf8a: sw         $s7, 0x5b0($fp)
c000bf8e: swm32      $s0, $s1, 0x5b8($fp)
c000bf92: lw         $v1, 0x614($fp)
c000bf96: sw         $v0, 0x5b4($fp)
c000bf9a: lw         $v0, -0xec0($gp)
c000bf9e: addiur2    $v0, $v0, 1
c000bfa0: bne        $v1, $v0, -0x41c
c000bfa4: lw         $v0, -0xec0($gp)
c000bfa8: lw         $v0, 0x20($sp)
c000bfaa: sw         $s7, 0x638($fp)
c000bfae: swm32      $s0, $s1, 0x640($fp)
c000bfb2: lw         $v1, 0x69c($fp)
c000bfb6: sw         $v0, 0x63c($fp)
c000bfba: lw         $v0, -0xec0($gp)
c000bfbe: addiur2    $v0, $v0, 1
c000bfc0: bne        $v1, $v0, -0x42c
c000bfc4: lw         $v0, -0xec0($gp)
c000bfc8: lw         $v0, 0x20($sp)
c000bfca: lw         $v1, 0x724($fp)
c000bfce: sw         $s7, 0x6c0($fp)
c000bfd2: swm32      $s0, $s1, 0x6c8($fp)
c000bfd6: sw         $v0, 0x6c4($fp)
c000bfda: lw         $v0, -0xec0($gp)
c000bfde: addiur2    $v0, $v0, 1
c000bfe0: bne        $v1, $v0, -0x43c
c000bfe4: lw         $v0, -0xec0($gp)
c000bfe8: lw         $v0, 0x20($sp)
c000bfea: lw         $v1, 0x7ac($fp)
c000bfee: sw         $s7, 0x748($fp)
c000bff2: swm32      $s0, $s1, 0x750($fp)
c000bff6: sw         $v0, 0x74c($fp)
c000bffa: lw         $v0, -0xec0($gp)
c000bffe: addiur2    $v0, $v0, 1
c000c000: bne        $v1, $v0, -0x44c
c000c004: lw         $v0, -0xec0($gp)
c000c008: lw         $v0, 0x20($sp)
c000c00a: lw         $v1, 0x834($fp)
c000c00e: sw         $s7, 0x7d0($fp)
c000c012: swm32      $s0, $s1, 0x7d8($fp)
c000c016: sw         $v0, 0x7d4($fp)
c000c01a: lw         $v0, -0xec0($gp)
c000c01e: addiur2    $v0, $v0, 1
c000c020: bne        $v1, $v0, -0x460
c000c024: lw         $v0, 0x20($sp)
c000c026: sw         $s7, 0x858($fp)
c000c02a: sw         $s0, 0x860($fp)
c000c02e: sw         $s1, 0x864($fp)
c000c032: b          -0x472
c000c036: sw         $v0, 0x85c($fp)
c000c03a: sw         $s7, 0x390($fp)
c000c03e: swm32      $s0, $s1, 0x398($fp)
c000c042: b          -0x510
c000c046: sw         $v0, 0x394($fp)
c000c04a: sw         $s7, 0x308($fp)
c000c04e: swm32      $s0, $s1, 0x310($fp)
c000c052: b          -0x530
c000c056: sw         $v0, 0x30c($fp)
c000c05a: sw         $s7, 0x280($fp)
c000c05e: swm32      $s0, $s1, 0x288($fp)
c000c062: b          -0x550
c000c066: sw         $v0, 0x284($fp)
c000c06a: sw         $s7, 0x1f8($fp)
c000c06e: swm32      $s0, $s1, 0x200($fp)
c000c072: b          -0x570
c000c076: sw         $v0, 0x1fc($fp)
c000c07a: sw         $s7, 0x170($fp)
c000c07e: swm32      $s0, $s1, 0x178($fp)
c000c082: b          -0x590
c000c086: sw         $v0, 0x174($fp)
c000c08a: sw         $s7, 0xe8($fp)
c000c08e: swm32      $s0, $s1, 0xf0($fp)
c000c092: b          -0x5b0
c000c096: sw         $v0, 0xec($fp)
c000c09a: sw         $s7, 0x60($fp)
c000c09e: swm32      $s0, $s1, 0x68($fp)
c000c0a2: b          -0x5d0
c000c0a6: sw         $v0, 0x64($fp)
c000c0aa: lw         $a3, 0x12a0($s3)
c000c0ae: lui        $a0, 0xc003
c000c0b2: lui        $a2, 0xc003
c000c0b6: addiu      $a0, $a0, 0x3dac
c000c0ba: addiu      $a1, $zero, 0x4f9
c000c0be: jal        0x7eb0
c000c0c2: addiu      $a2, $a2, 0x3e10
c000c0c6: b          -0x62e
c000c0ca: lui        $a0, 0xcf80
c000c0ce: lw         $a3, 0x3898($s4)
c000c0d2: lui        $a0, 0xc003
c000c0d6: lui        $a2, 0xc003
c000c0da: addiu      $a0, $a0, 0x3dac
c000c0de: addiu      $a1, $zero, 0x52b
c000c0e2: jal        0x7eb0
c000c0e6: addiu      $a2, $a2, 0x3e30
c000c0ea: b          -0x652
c000c0ee: lui        $a0, 0xcf80
c000c0f2: lw         $a3, 0x3820($s6)
c000c0f6: lui        $a0, 0xc003
c000c0fa: lui        $a2, 0xc003
c000c0fe: addiu      $a0, $a0, 0x3dac
c000c102: addiu      $a1, $zero, 0x540
c000c106: jal        0x7eb0
c000c10a: addiu      $a2, $a2, 0x3e48
c000c10e: b          -0x676
c000c112: lui        $a0, 0xcf80
c000c116: lui        $a0, 0x7001
c000c11a: ori        $a0, $a0, 0xb020
c000c11e: jals       0x1e90
c000c122: li16       $a1, 4
c000c124: bnezc      $s0, -0x960
c000c128: b          -0x9f0
c000c12c: nop        
c000c12e: lw         $a1, -0xec0($gp)
c000c132: lui        $a0, 0x7001
c000c136: jal        0x1e90
c000c13a: ori        $a0, $a0, 0xb03e
c000c13e: b          -0x678
c000c142: lw         $v0, -0xec0($gp)
c000c146: lui        $a0, 0x7001
c000c14a: addiu      $a0, $a0, 0x7006
c000c14e: jals       0x1e90
c000c152: move       $a1, $zero
c000c154: b          -0x484
c000c158: li16       $v1, 0x20
c000c15a: lui        $a0, 0x7001
c000c15e: jal        0x1e90
c000c162: ori        $a0, $a0, 0xb03d
c000c166: b          -0x894
c000c16a: lui        $a0, 0xcf80
c000c16e: jals       0x8b48
c000c172: move       $a0, $zero
c000c174: lui        $v1, 0x2abc
c000c178: addiu      $v1, $v1, 0x6a
c000c17c: sw16       $v1, ($v0)
c000c17e: jals       0x8bc8
c000c182: move       $a0, $zero
c000c184: lw         $v0, 0x888($s0)
c000c188: addiur2    $v0, $v0, 1
c000c18a: b16        -0x2aa
c000c18c: sw         $v0, 0x888($s0)
c000c190: lui        $a0, 0x7001
c000c194: ori        $a0, $a0, 0xb020
c000c198: jals       0x1e90
c000c19c: li16       $a1, 3
c000c19e: b          -0xa2e
c000c1a2: lw         $v0, -0x1538($gp)
c000c1a6: lui        $a0, 0x7001
c000c1aa: ori        $a0, $a0, 0xb020
c000c1ae: jals       0x1e90
c000c1b2: li16       $a1, 4
c000c1b4: b          -0x428
c000c1b8: lw         $v0, -0x1538($gp)
c000c1bc: lui        $a0, 0x7001
c000c1c0: ori        $a0, $a0, 0xb020
c000c1c4: jals       0x1e90
c000c1c8: li16       $a1, 2
c000c1ca: b          -0x48e
c000c1ce: lw         $v0, -0x1538($gp)
c000c1d2: beqz       $v0, -0x97a
c000c1d6: lw         $v0, -0x134c($gp)
c000c1da: lw         $v1, -0x1310($gp)
c000c1de: lw         $a0, -0x1518($gp)
c000c1e2: addiu      $v0, $v0, 0x37a
c000c1e6: sll16      $v0, $v0, 2
c000c1e8: ori        $v1, $v1, 4
c000c1ec: addu16     $v0, $a0, $v0
c000c1ee: sw         $v1, -0x1310($gp)
c000c1f2: beqz       $a1, -0x978
c000c1f6: sw16       $v1, 4($v0)
c000c1f8: li16       $a1, 2
c000c1fa: jals       0x2088
c000c1fe: move       $a0, $s7
c000c200: lw         $a1, -0x1540($gp)
c000c204: b          -0x98a
c000c208: andi       $a1, $a1, 0x400
c000c20c: li16       $v0, 4
c000c20e: bne        $v1, $v0, -0x9b6
c000c212: lw         $v0, -0x12fc($gp)
c000c216: lw         $v1, -0x12c0($gp)
c000c21a: lw         $a0, -0x1518($gp)
c000c21e: addiu      $v0, $v0, 0x37a
c000c222: sll16      $v0, $v0, 2
c000c224: ori        $v1, $v1, 8
c000c228: addu16     $v0, $a0, $v0
c000c22a: sw         $v1, -0x12c0($gp)
c000c22e: beqz       $a1, -0x9b4
c000c232: sw16       $v1, 4($v0)
c000c234: li16       $a1, 3
c000c236: jal        0x2088
c000c23a: ori        $a0, $s6, 0xb01e
c000c23e: lw         $a1, -0x1540($gp)
c000c242: b          -0x9c8
c000c246: andi       $a1, $a1, 0x400
c000c24a: nop        
c000c24c: lw         $v0, -0x1540($gp)
c000c250: addiusp    -0x28
c000c252: swm16      $s0, $s1, $ra, 0x1c($sp)
c000c254: andi       $v0, $v0, 0x400
c000c258: bne        $v0, $zero, 0x298
c000c25c: lui        $v0, 0xcf80
c000c260: addiu      $v1, $zero, 0x200
c000c264: sw         $v1, 0x138($v0)
c000c268: lw         $a3, 0x12b0($v0)
c000c26c: andi16     $v1, $a3, 1
c000c26e: beqzc      $v1, 0x186
c000c272: lw         $a0, 0x12b8($v0)
c000c276: lw         $a1, 0x12bc($v0)
c000c27a: lw         $v0, -0x1540($gp)
c000c27e: andi       $v0, $v0, 0x400
c000c282: bnezc      $v0, 0x2a6
c000c286: lw         $v0, -0x1520($gp)
c000c28a: andi16     $v1, $v0, 1
c000c28c: bne        $v1, $zero, 0x128
c000c290: lw         $v1, -0x1540($gp)
c000c294: lw         $v0, -0x1348($gp)
c000c298: beqz16     $v0, 0x16
c000c29a: move       $v0, $zero
c000c29c: lui        $v1, 0xffff
c000c2a0: sw         $v0, -0x1024($gp)
c000c2a4: sw         $v1, -0x1020($gp)
c000c2a8: sw         $v0, -0xfdc($gp)
c000c2ac: sw         $v1, -0xfd8($gp)
c000c2b0: lw         $v0, -0x12f8($gp)
c000c2b4: beqz16     $v0, 0x16
c000c2b6: move       $v0, $zero
c000c2b8: lui        $v1, 0xffff
c000c2bc: sw         $v0, -0x101c($gp)
c000c2c0: sw         $v1, -0x1018($gp)
c000c2c4: sw         $v0, -0xfd4($gp)
c000c2c8: sw         $v1, -0xfd0($gp)
c000c2cc: lw         $v0, -0x12a8($gp)
c000c2d0: beqz16     $v0, 0x16
c000c2d2: move       $v0, $zero
c000c2d4: lui        $v1, 0xffff
c000c2d8: sw         $v0, -0x1014($gp)
c000c2dc: sw         $v1, -0x1010($gp)
c000c2e0: sw         $v0, -0xfcc($gp)
c000c2e4: sw         $v1, -0xfc8($gp)
c000c2e8: lw         $a1, -0x1348($gp)
c000c2ec: beqz       $a1, 0x1ba
c000c2f0: lw         $v0, -0x1538($gp)
c000c2f4: ext        $v0, $v0, 0x19, 1
c000c2f8: bne        $v0, $zero, 0x1a6
c000c2fc: li16       $a2, 2
c000c2fe: lw         $a1, -0x12a8($gp)
c000c302: beqz16     $a1, 0xe
c000c304: lw         $v0, -0x1538($gp)
c000c308: ext        $v0, $v0, 0x19, 1
c000c30c: bne        $v0, $zero, 0x242
c000c310: li16       $a2, 4
c000c312: lw         $a1, -0x1348($gp)
c000c316: lw         $a0, -0x12f8($gp)
c000c31a: sltu       $v0, $zero, $a1
c000c31e: addiur2    $v1, $v0, 1
c000c320: movn       $v0, $v1, $a0
c000c324: lw         $a0, -0x12a8($gp)
c000c328: addiur2    $v1, $v0, 1
c000c32a: movn       $v0, $v1, $a0
c000c32e: xori       $v1, $v0, 1
c000c332: li16       $a0, 0x20
c000c334: li16       $v0, 0x40
c000c336: movz       $v0, $a0, $v1
c000c33a: beqz16     $a1, 0x1c
c000c33c: lw         $a0, -0x1518($gp)
c000c340: lw         $v1, -0x134c($gp)
c000c344: lw         $a1, -0x1310($gp)
c000c348: addiu      $v1, $v1, 0x37a
c000c34c: sll16      $v1, $v1, 2
c000c34e: or16       $a1, $v0
c000c350: addu16     $v1, $a0, $v1
c000c352: sw         $a1, -0x1310($gp)
c000c356: sw16       $a1, 4($v1)
c000c358: lw         $v1, -0x12f8($gp)
c000c35c: beqz16     $v1, 0x18
c000c35e: lw         $v1, -0x12fc($gp)
c000c362: lw         $a1, -0x12c0($gp)
c000c366: addiu      $v1, $v1, 0x37a
c000c36a: sll16      $v1, $v1, 2
c000c36c: or16       $a1, $v0
c000c36e: addu16     $v1, $a0, $v1
c000c370: sw         $a1, -0x12c0($gp)
c000c374: sw16       $a1, 4($v1)
c000c376: lw         $v1, -0x12a8($gp)
c000c37a: beqz16     $v1, 0x18
c000c37c: lw         $v1, -0x12ac($gp)
c000c380: lw         $a1, -0x1270($gp)
c000c384: addiu      $v1, $v1, 0x37a
c000c388: sll16      $v1, $v1, 2
c000c38a: or16       $v0, $a1
c000c38c: addu16     $a0, $a0, $v1
c000c38e: sw         $v0, -0x1270($gp)
c000c392: sw16       $v0, 4($a0)
c000c394: jals       0xaf4c
c000c398: nop        
c000c39a: lw         $v0, -0x1540($gp)
c000c39e: andi16     $v0, $v0, 4
c000c3a0: bne        $v0, $zero, 0x1a0
c000c3a4: lui        $a0, 0x7001
c000c3a8: li16       $v1, 0x20
c000c3aa: lui        $v0, 0xcf80
c000c3ae: sw         $v1, 0xb00($v0)
c000c3b2: b16        0x52
c000c3b4: lui        $v0, 0xbfc0
c000c3b8: lw         $a1, -0x1518($gp)
c000c3bc: addiu      $a0, $zero, -2
c000c3c0: and16      $v0, $a0
c000c3c2: andi       $a0, $v1, 0x400
c000c3c6: sw         $v0, -0x1520($gp)
c000c3ca: beqz16     $a0, 0x16
c000c3cc: sw         $v0, 0xde8($a1)
c000c3d0: lui        $a0, 0x7001
c000c3d4: ori        $a0, $a0, 0xb04c
c000c3d8: jals       0x1e90
c000c3dc: move       $a1, $zero
c000c3de: lw         $v1, -0x1540($gp)
c000c3e2: andi16     $v1, $v1, 2
c000c3e4: beqz16     $v1, 0x16
c000c3e6: lw         $v0, -0x1520($gp)
c000c3ea: lui        $a0, 0x7001
c000c3ee: addiu      $a0, $a0, 0x10c5
c000c3f2: jals       0x1e90
c000c3f6: move       $a1, $zero
c000c3f8: lw         $v0, -0x1520($gp)
c000c3fc: andi16     $v0, $v0, 1
c000c3fe: beqz       $v0, -0x16e
c000c402: lui        $v0, 0xbfc0
c000c406: lw         $a1, 0x1814($v0)
c000c40a: beqz       $a1, 0x90
c000c40e: addiu      $v0, $v0, 0x1810
c000c412: lw         $v1, -0x1540($gp)
c000c416: andi       $v1, $v1, 0x400
c000c41a: bne        $v1, $zero, 0xfc
c000c41e: lui        $a0, 0x7003
c000c422: lw         $v0, -0x1538($gp)
c000c426: ext        $v0, $v0, 0x19, 1
c000c42a: bnezc      $v0, 0xdc
c000c42e: lw         $s0, -0xec4($gp)
c000c432: addiu      $a0, $gp, -0x13ec
c000c436: lw         $v0, 0x890($s0)
c000c43a: addiur2    $v0, $v0, 1
c000c43c: jal        0xac68
c000c440: sw         $v0, 0x890($s0)
c000c444: jals       0x848c
c000c448: move       $a0, $zero
c000c44a: lw         $s1, -0xec4($gp)
c000c44e: lw16       $v1, 0x20($v0)
c000c450: lw         $v0, 0x888($s1)
c000c454: sltu       $v0, $v0, $v1
c000c458: bnez16     $v0, 0x74
c000c45a: lui        $v0, 1
c000c45e: ori        $v0, $v0, 0x869f
c000c462: beq        $v1, $v0, 0x68
c000c466: move       $a2, $s1
c000c468: lw         $a0, 0x8b4($s0)
c000c46c: lw         $a1, 0x890($s0)
c000c470: lw         $v1, 0x880($a2)
c000c474: lui        $v0, 0xbfc0
c000c478: addu16     $a1, $a0, $a1
c000c47a: lw         $a0, -0xec0($gp)
c000c47e: addiur2    $v1, $v1, 1
c000c480: sw         $a1, 0x8d8($s0)
c000c484: sw         $v1, 0x880($a2)
c000c488: addiur2    $a0, $a0, 1
c000c48a: sw         $a0, -0xec0($gp)
c000c48e: sw         $zero, 0x1814($v0)
c000c492: sw         $zero, 0x1818($v0)
c000c496: sw         $zero, 0x181c($v0)
c000c49a: sw         $zero, 0x1820($v0)
c000c49e: lwm16      $s0, $s1, $ra, 0x1c($sp)
c000c4a0: jraddiusp  0x28
c000c4a2: li16       $a0, 2
c000c4a4: jals       0x3a94
c000c4a8: li16       $a3, 2
c000c4aa: lw         $a1, -0x12f8($gp)
c000c4ae: beqz       $a1, -0x1b4
c000c4b2: lw         $v0, -0x1538($gp)
c000c4b6: ext        $v0, $v0, 0x19, 1
c000c4ba: beqz       $v0, -0x1ac
c000c4be: li16       $a2, 3
c000c4c0: li16       $a0, 2
c000c4c2: jals       0x3a94
c000c4c6: li16       $a3, 2
c000c4c8: b16        -0x1c8
c000c4ca: lw         $a1, -0x12a8($gp)
c000c4ce: jals       0x8b48
c000c4d2: move       $a0, $zero
c000c4d4: lui        $v1, 0x2abc
c000c4d8: addiu      $v1, $v1, 0x6a
c000c4dc: sw16       $v1, ($v0)
c000c4de: jals       0x8bc8
c000c4e2: move       $a0, $zero
c000c4e4: lw         $v0, 0x888($s1)
c000c4e8: lw         $a2, -0xec4($gp)
c000c4ec: addiur2    $v0, $v0, 1
c000c4ee: b16        -0x88
c000c4f0: sw         $v0, 0x888($s1)
c000c4f4: lw         $a1, 0x130($v0)
c000c4f8: lui        $a0, 0x7001
c000c4fc: jal        0x1e90
c000c500: ori        $a0, $a0, 0xb02a
c000c504: b16        -0x2a6
c000c506: lui        $v0, 0xcf80
c000c50a: li16       $a0, 2
c000c50c: movep      $a1, $a2, $zero, $zero
c000c50e: jals       0x3a94
c000c512: li16       $a3, 2
c000c514: b16        -0xe4
c000c516: lw         $s0, -0xec4($gp)
c000c51a: lwp        $a2, 8($v0)
c000c51e: jal        0x22b0
c000c522: ori        $a0, $a0, 0xb042
c000c526: b16        -0x102
c000c528: lw         $v0, -0x1538($gp)
c000c52c: sw         $a1, 0x10($sp)
c000c52e: sw         $a0, 0x14($sp)
c000c530: lui        $a0, 0x7005
c000c534: movep      $a1, $a2, $zero, $zero
c000c536: jal        0x2704
c000c53a: ori        $a0, $a0, 0xb050
c000c53e: b16        -0x2b6
c000c540: lw         $v0, -0x1520($gp)
c000c544: addiu      $a0, $a0, 0x7006
c000c548: jals       0x1e90
c000c54c: move       $a1, $zero
c000c54e: b16        -0x1a6
c000c550: li16       $v1, 0x20
c000c552: li16       $a0, 2
c000c554: jals       0x3a94
c000c558: li16       $a3, 2
c000c55a: b16        -0x246
c000c55c: lw         $a1, -0x1348($gp)
c000c560: lw         $v0, -0x1520($gp)
c000c564: addiusp    -0x20
c000c566: swm16      $s0, $s1, $ra, 0x14($sp)
c000c568: andi16     $v1, $v0, 1
c000c56a: beqz       $v1, 0xd0
c000c56e: sll16      $v1, $a0, 4
c000c570: move       $s0, $a0
c000c572: sll16      $a0, $a0, 6
c000c574: addu16     $v1, $v1, $a0
c000c576: addiu      $t0, $gp, -0x1544
c000c57a: addu       $v1, $t0, $v1
c000c57e: lw         $a3, -0x1540($gp)
c000c582: lw         $s1, 0x15c($v1)
c000c586: lw         $v1, -0x1518($gp)
c000c58a: addiu      $a0, $zero, -2
c000c58e: and16      $v0, $a0
c000c590: andi       $a0, $a3, 0x400
c000c594: sw         $v0, -0x1520($gp)
c000c598: bne        $a0, $zero, 0xd4
c000c59c: sw         $v0, 0xde8($v1)
c000c5a0: andi16     $a3, $a3, 2
c000c5a2: bne        $a3, $zero, 0xde
c000c5a6: lui        $a0, 0x7000
c000c5aa: lw         $v0, -0x1538($gp)
c000c5ae: ext        $v0, $v0, 0x19, 1
c000c5b2: bnezc      $v0, 0xdc
c000c5b6: lw         $a1, -0x1348($gp)
c000c5ba: lw         $a0, -0x12f8($gp)
c000c5be: sltu       $v0, $zero, $a1
c000c5c2: addiur2    $v1, $v0, 1
c000c5c4: movn       $v0, $v1, $a0
c000c5c8: lw         $a0, -0x12a8($gp)
c000c5cc: addiur2    $v1, $v0, 1
c000c5ce: movn       $v0, $v1, $a0
c000c5d2: xori       $v1, $v0, 1
c000c5d6: li16       $a0, 0x20
c000c5d8: li16       $v0, 0x40
c000c5da: movz       $v0, $a0, $v1
c000c5de: beqz16     $a1, 0x1c
c000c5e0: lw         $a0, -0x1518($gp)
c000c5e4: lw         $v1, -0x134c($gp)
c000c5e8: lw         $a1, -0x1310($gp)
c000c5ec: addiu      $v1, $v1, 0x37a
c000c5f0: sll16      $v1, $v1, 2
c000c5f2: or16       $a1, $v0
c000c5f4: addu16     $v1, $a0, $v1
c000c5f6: sw         $a1, -0x1310($gp)
c000c5fa: sw16       $a1, 4($v1)
c000c5fc: lw         $v1, -0x12f8($gp)
c000c600: beqz16     $v1, 0x18
c000c602: lw         $v1, -0x12fc($gp)
c000c606: lw         $a1, -0x12c0($gp)
c000c60a: addiu      $v1, $v1, 0x37a
c000c60e: sll16      $v1, $v1, 2
c000c610: or16       $a1, $v0
c000c612: addu16     $v1, $a0, $v1
c000c614: sw         $a1, -0x12c0($gp)
c000c618: sw16       $a1, 4($v1)
c000c61a: lw         $v1, -0x12a8($gp)
c000c61e: beqz16     $v1, 0x18
c000c620: lw         $v1, -0x12ac($gp)
c000c624: lw         $a1, -0x1270($gp)
c000c628: addiu      $v1, $v1, 0x37a
c000c62c: sll16      $v1, $v1, 2
c000c62e: or16       $v0, $a1
c000c630: addu16     $a0, $a0, $v1
c000c632: sw         $v0, -0x1270($gp)
c000c636: sw16       $v0, 4($a0)
c000c638: jals       0xaf4c
c000c63c: nop        
c000c63e: lw         $v0, -0x1540($gp)
c000c642: andi16     $v0, $v0, 4
c000c644: bnez16     $v0, 0xe
c000c646: li16       $v1, 0x20
c000c648: lui        $v0, 0xcf80
c000c64c: sw         $v1, 0xb00($v0)
c000c650: lwm16      $s0, $s1, $ra, 0x14($sp)
c000c652: jraddiusp  0x20
c000c654: lui        $a0, 0x7001
c000c658: addiu      $a0, $a0, 0x7006
c000c65c: jals       0x1e90
c000c660: move       $a1, $zero
c000c662: li16       $v1, 0x20
c000c664: lui        $v0, 0xcf80
c000c668: sw         $v1, 0xb00($v0)
c000c66c: lwm16      $s0, $s1, $ra, 0x14($sp)
c000c66e: jraddiusp  0x20
c000c670: lui        $a0, 0x7001
c000c674: ori        $a0, $a0, 0xb04d
c000c678: jals       0x1e90
c000c67c: move       $a1, $s0
c000c67e: b16        -0xe0
c000c680: lw         $a3, -0x1540($gp)
c000c684: jal        0x1c98
c000c688: addiu      $a0, $a0, 0x10c7
c000c68c: b16        -0xe0
c000c68e: lw         $v0, -0x1538($gp)
c000c692: li16       $a0, 2
c000c694: movep      $a1, $a2, $s1, $s0
c000c696: jals       0x3a94
c000c69a: li16       $a3, 1
c000c69c: b16        -0xe4
c000c69e: lw         $a1, -0x1348($gp)
c000c6a2: nop        
c000c6a4: lbu        $v1, -0xef4($gp)
c000c6a8: sll        $t1, $a0, 4
c000c6ac: sll        $t3, $a0, 6
c000c6b0: addiu      $t4, $gp, -0x1544
c000c6b4: addu       $v0, $t1, $t3
c000c6b8: addiusp    -0xc8
c000c6ba: addu       $v0, $t4, $v0
c000c6be: move       $t5, $a0
c000c6c0: swm32      $s0, $s1, $s2, $s3, $s4, $s5, $s6, $fp, $ra, 0xa0($sp)
c000c6c4: bne        $v1, $zero, 0x264
c000c6c8: lw         $s0, 0x15c($v0)
c000c6cc: beqz       $s0, 0x254
c000c6d0: addu       $v0, $t1, $t3
c000c6d4: addu       $v0, $t4, $v0
c000c6d8: lw         $v0, 0x180($v0)
c000c6dc: beqz       $v0, 0x244
c000c6e0: li16       $v0, 2
c000c6e2: beq        $t5, $v0, 0x29a
c000c6e6: lw         $v0, -0x10c4($gp)
c000c6ea: lui        $s3, 0xc003
c000c6ee: lw         $v0, 0x2e00($s3)
c000c6f2: bne        $v0, $zero, 0x296
c000c6f6: lui        $a0, 0xcf80
c000c6fa: lw         $v0, 0x160($a0)
c000c6fe: lw         $v1, 0x164($a0)
c000c702: xor        $a1, $v0, $v1
c000c706: bgez       $a1, 0x10
c000c70a: addu       $v1, $t1, $t3
c000c70e: lw         $v0, 0x160($a0)
c000c712: lw         $v1, 0x164($a0)
c000c716: addu       $v1, $t1, $t3
c000c71a: addu       $v1, $t4, $v1
c000c71e: lw         $a0, -0x1540($gp)
c000c722: lw         $s0, 0x188($v1)
c000c726: andi       $a0, $a0, 0x400
c000c72a: bne        $a0, $zero, 0x292
c000c72e: subu16     $s0, $v0, $s0
c000c730: addu       $s1, $t1, $t3
c000c734: addu       $s1, $t4, $s1
c000c738: lw         $v0, 0x190($s1)
c000c73c: sltu       $v0, $s0, $v0
c000c740: beqz       $v0, 0xf8
c000c744: lw         $v1, -0x1520($gp)
c000c748: lw         $v1, 0x16c($s1)
c000c74c: andi16     $v0, $v1, 1
c000c74e: bnezc      $v0, 0x296
c000c752: lw         $v0, 0x178($s1)
c000c756: beqz       $v0, 0x824
c000c75a: lw         $s4, 0x174($s1)
c000c75e: sll16      $v0, $v0, 3
c000c760: addius5    $v0, 2
c000c762: addiu      $s1, $s4, 2
c000c766: move       $s0, $zero
c000c768: addu       $s4, $s4, $v0
c000c76c: lui        $s2, 0xcf80
c000c770: lhu        $t2, ($s1)
c000c774: beqzc      $t2, 0x1cc
c000c778: lhu16      $v1, 2($s1)
c000c77a: lhu        $t7, 4($s1)
c000c77e: sltu       $v0, $t7, $v1
c000c782: bne        $v0, $zero, 0x1e2
c000c786: or         $t2, $t2, $s2
c000c78a: lhu        $t6, -2($s1)
c000c78e: move       $a0, $zero
c000c790: move       $v0, $zero
c000c792: or         $t6, $t6, $s2
c000c796: sw         $v1, ($t2)
c000c79a: addiur2    $v1, $v1, 1
c000c79c: sltu       $t0, $t7, $v1
c000c7a0: lw         $a2, ($t6)
c000c7a4: lw         $a3, 4($t6)
c000c7a8: addu16     $a1, $a0, $a2
c000c7aa: sltu       $a2, $a1, $a0
c000c7ae: addu16     $v0, $v0, $a3
c000c7b0: move       $a0, $a1
c000c7b2: beqz       $t0, -0x20
c000c7b6: addu16     $v0, $a2, $v0
c000c7b8: sll16      $s0, $s0, 5
c000c7ba: xor16      $a0, $s0
c000c7bc: sll16      $s0, $a0, 5
c000c7be: addiur2    $s1, $s1, 8
c000c7c0: bne        $s1, $s4, -0x54
c000c7c4: xor16      $s0, $v0
c000c7c6: addu       $v0, $t1, $t3
c000c7ca: addu       $v0, $t4, $v0
c000c7ce: lw         $v1, 0x170($v0)
c000c7d2: beq        $v1, $s0, 0x6b0
c000c7d6: nop        
c000c7d8: addu       $v0, $t1, $t3
c000c7dc: addu       $v0, $t4, $v0
c000c7e0: sw         $s0, 0x170($v0)
c000c7e4: lw         $v0, -0x1540($gp)
c000c7e8: andi       $v0, $v0, 0x400
c000c7ec: bne        $v0, $zero, 0x766
c000c7f0: move       $a3, $zero
c000c7f2: addu       $t1, $t1, $t3
c000c7f6: addu       $t4, $t4, $t1
c000c7fa: li16       $v0, 3
c000c7fc: sw         $v0, 0x180($t4)
c000c800: lui        $a0, 0xcf80
c000c804: lw         $v0, 0x160($a0)
c000c808: lw         $v1, 0x164($a0)
c000c80c: xor        $a1, $v0, $v1
c000c810: bgez       $a1, 0x10
c000c814: addiu      $a2, $v0, 0x7a12
c000c818: lw         $v0, 0x160($a0)
c000c81c: lw         $v1, 0x164($a0)
c000c820: addiu      $a2, $v0, 0x7a12
c000c824: andi16     $a3, $v1, 0xffff
c000c826: sltu       $v0, $a2, $v0
c000c82a: move       $a0, $t5
c000c82c: jals       0xac24
c000c830: addu16     $a3, $v0, $a3
c000c832: lwm32      $s0, $s1, $s2, $s3, $s4, $s5, $s6, $fp, $ra, 0xa0($sp)
c000c836: j          0xb2d8
c000c83a: addiusp    0xc8
c000c83c: andi16     $v0, $v1, 1
c000c83e: beqz       $v0, 0xca
c000c842: lw         $v0, -0x1540($gp)
c000c846: lw         $a1, -0x1518($gp)
c000c84a: addiu      $a0, $zero, -2
c000c84e: and16      $v1, $a0
c000c850: andi       $a0, $v0, 0x400
c000c854: lw         $s0, 0x15c($s1)
c000c858: sw         $v1, -0x1520($gp)
c000c85c: bne        $a0, $zero, 0x76c
c000c860: sw         $v1, 0xde8($a1)
c000c864: andi16     $v0, $v0, 2
c000c866: bne        $v0, $zero, 0x9ae
c000c86a: lui        $a0, 0x7000
c000c86e: lw         $v0, -0x1538($gp)
c000c872: ext        $v0, $v0, 0x19, 1
c000c876: bne        $v0, $zero, 0x982
c000c87a: li16       $a0, 2
c000c87c: lw         $v0, -0x1348($gp)
c000c880: beqz16     $v0, 0x1e
c000c882: lw         $v1, -0x1518($gp)
c000c886: lw         $v0, -0x134c($gp)
c000c88a: lw         $a0, -0x1310($gp)
c000c88e: addiu      $v0, $v0, 0x37a
c000c892: sll16      $v0, $v0, 2
c000c894: ori        $a0, $a0, 0x100
c000c898: addu16     $v0, $v1, $v0
c000c89a: sw         $a0, -0x1310($gp)
c000c89e: sw16       $a0, 4($v0)
c000c8a0: lw         $v0, -0x12f8($gp)
c000c8a4: beqz16     $v0, 0x1a
c000c8a6: lw         $v0, -0x12fc($gp)
c000c8aa: lw         $a0, -0x12c0($gp)
c000c8ae: addiu      $v0, $v0, 0x37a
c000c8b2: sll16      $v0, $v0, 2
c000c8b4: ori        $a0, $a0, 0x100
c000c8b8: addu16     $v0, $v1, $v0
c000c8ba: sw         $a0, -0x12c0($gp)
c000c8be: sw16       $a0, 4($v0)
c000c8c0: lw         $v0, -0x12a8($gp)
c000c8c4: beqz16     $v0, 0x1a
c000c8c6: lw         $v0, -0x12ac($gp)
c000c8ca: lw         $a0, -0x1270($gp)
c000c8ce: addiu      $v0, $v0, 0x37a
c000c8d2: sll16      $v0, $v0, 2
c000c8d4: ori        $a0, $a0, 0x100
c000c8d8: addu16     $v0, $v1, $v0
c000c8da: sw         $a0, -0x1270($gp)
c000c8de: sw16       $a0, 4($v0)
c000c8e0: addu       $t1, $t1, $t3
c000c8e4: addu       $t4, $t4, $t1
c000c8e8: lw         $a0, 0x158($t4)
c000c8ec: lw         $v0, 0x194($t4)
c000c8f0: addiu      $a1, $zero, -0x101
c000c8f4: addiu      $a0, $a0, 0x37a
c000c8f8: and16      $v0, $a1
c000c8fa: sll16      $a0, $a0, 2
c000c8fc: ori        $v0, $v0, 0x80
c000c900: addu16     $v1, $v1, $a0
c000c902: sw16       $v0, 4($v1)
c000c904: jal        0xaf4c
c000c908: sw         $v0, 0x194($t4)
c000c90c: lw         $v0, -0x1540($gp)
c000c910: andi16     $v0, $v0, 4
c000c912: bne        $v0, $zero, 0x8a4
c000c916: lui        $a0, 0x7001
c000c91a: li16       $v1, 0x20
c000c91c: lui        $v0, 0xcf80
c000c920: sw         $v1, 0xb00($v0)
c000c924: lwm32      $s0, $s1, $s2, $s3, $s4, $s5, $s6, $fp, $ra, 0xa0($sp)
c000c928: jr16       $ra
c000c92a: addiusp    0xc8
c000c92c: sw         $t3, 0x7c($sp)
c000c92e: sw         $t1, 0x78($sp)
c000c930: sw         $t4, 0x74($sp)
c000c932: jal        0xb2d8
c000c936: sw         $a0, 0x70($sp)
c000c93a: lw         $t3, 0x7c($sp)
c000c93c: lw         $t1, 0x78($sp)
c000c93e: lw         $t4, 0x74($sp)
c000c940: b16        -0x276
c000c942: lw         $t5, 0x70($sp)
c000c944: lhu        $v0, -2($s1)
c000c948: sll16      $s0, $s0, 5
c000c94a: addiur2    $s1, $s1, 8
c000c94c: or         $v0, $v0, $s2
c000c950: lw16       $v1, 4($v0)
c000c952: lw16       $v0, ($v0)
c000c954: move       $a0, $v0
c000c956: xor16      $a0, $s0
c000c958: move       $v0, $v1
c000c95a: sll16      $s0, $a0, 5
c000c95c: bne        $s1, $s4, -0x1f0
c000c960: xor16      $s0, $v0
c000c962: b16        -0x19a
c000c964: addu       $v0, $t1, $t3
c000c968: sll16      $s0, $s0, 5
c000c96a: move       $a0, $zero
c000c96c: xor16      $a0, $s0
c000c96e: move       $v0, $zero
c000c970: sll16      $s0, $a0, 5
c000c972: addiur2    $s1, $s1, 8
c000c974: bne        $s1, $s4, -0x208
c000c978: xor16      $s0, $v0
c000c97a: b16        -0x1b2
c000c97c: addu       $v0, $t1, $t3
c000c980: beqz       $v0, -0x296
c000c984: lui        $s3, 0xc003
c000c988: b16        -0x66
c000c98a: nop        
c000c98c: lw         $v0, 0x160($a0)
c000c990: lw         $v1, 0x164($a0)
c000c994: xor        $a1, $v0, $v1
c000c998: bgez       $a1, 0x10
c000c99c: addiu      $a2, $v0, 0x7a12
c000c9a0: lw         $v0, 0x160($a0)
c000c9a4: lw         $v1, 0x164($a0)
c000c9a8: addiu      $a2, $v0, 0x7a12
c000c9ac: andi16     $a3, $v1, 0xffff
c000c9ae: sltu       $v0, $a2, $v0
c000c9b2: lwm32      $s0, $s1, $s2, $s3, $s4, $s5, $s6, $fp, $ra, 0xa0($sp)
c000c9b6: move       $a0, $t5
c000c9b8: addu16     $a3, $v0, $a3
c000c9ba: j          0xac24
c000c9be: addiusp    0xc8
c000c9c0: lw         $a3, 0x190($v1)
c000c9c4: lui        $a0, 0x7003
c000c9c8: move       $a1, $t5
c000c9ca: ori        $a0, $a0, 0xb049
c000c9ce: move       $a2, $s0
c000c9d0: sw         $t3, 0x7c($sp)
c000c9d2: sw         $t1, 0x78($sp)
c000c9d4: sw         $t4, 0x74($sp)
c000c9d6: jal        0x22b0
c000c9da: sw         $t5, 0x70($sp)
c000c9de: lw         $t3, 0x7c($sp)
c000c9e0: lw         $t1, 0x78($sp)
c000c9e2: lw         $t4, 0x74($sp)
c000c9e4: b16        -0x2b6
c000c9e6: lw         $t5, 0x70($sp)
c000c9e8: lw         $a2, 0x17c($s1)
c000c9ec: lwp        $a0, 0x174($s1)
c000c9f0: sw         $t3, 0x7c($sp)
c000c9f2: sw         $t1, 0x78($sp)
c000c9f4: sw         $t4, 0x74($sp)
c000c9f6: jal        0xb16c
c000c9fa: sw         $t5, 0x70($sp)
c000c9fe: lw         $t5, 0x70($sp)
c000ca00: move       $s4, $v0
c000ca02: lw         $t4, 0x74($sp)
c000ca04: lw         $t1, 0x78($sp)
c000ca06: bne        $v0, $zero, 0x588
c000ca0a: lw         $t3, 0x7c($sp)
c000ca0c: lw         $v0, 0x16c($s1)
c000ca10: addiu      $v1, $zero, -2
c000ca14: and16      $v1, $v0
c000ca16: lw         $v0, -0x1540($gp)
c000ca1a: andi       $v0, $v0, 0x400
c000ca1e: beqz       $v0, -0x230
c000ca22: sw         $v1, 0x16c($s1)
c000ca26: lui        $a0, 0x7003
c000ca2a: move       $a2, $t5
c000ca2c: ori        $a0, $a0, 0xb055
c000ca30: move       $a1, $zero
c000ca32: move       $a3, $s4
c000ca34: sw         $t3, 0x7c($sp)
c000ca36: sw         $t1, 0x78($sp)
c000ca38: sw         $t4, 0x74($sp)
c000ca3a: jal        0x22b0
c000ca3e: sw         $t5, 0x70($sp)
c000ca42: lw         $t3, 0x7c($sp)
c000ca44: lw         $t1, 0x78($sp)
c000ca46: lw         $t4, 0x74($sp)
c000ca48: lw         $t5, 0x70($sp)
c000ca4a: bne        $s4, $zero, 0x46
c000ca4e: addu       $v1, $t1, $t3
c000ca52: addu       $v1, $t1, $t3
c000ca56: addu       $v1, $t4, $v1
c000ca5a: lw         $a3, 0x180($v1)
c000ca5e: lw         $v0, -0x1540($gp)
c000ca62: addiur2    $a3, $a3, -1
c000ca64: andi       $v0, $v0, 0x400
c000ca68: beqz       $v0, -0x27a
c000ca6c: sw         $a3, 0x180($v1)
c000ca70: lui        $a0, 0x7003
c000ca74: move       $a1, $t5
c000ca76: ori        $a0, $a0, 0xb030
c000ca7a: move       $a2, $zero
c000ca7c: sw         $t3, 0x7c($sp)
c000ca7e: sw         $t1, 0x78($sp)
c000ca80: sw         $t4, 0x74($sp)
c000ca82: jal        0x22b0
c000ca86: sw         $t5, 0x70($sp)
c000ca8a: lw         $t5, 0x70($sp)
c000ca8c: lw         $t4, 0x74($sp)
c000ca8e: lw         $t1, 0x78($sp)
c000ca90: b16        -0x2a0
c000ca92: lw         $t3, 0x7c($sp)
c000ca94: addiu      $v1, $v1, 0x140
c000ca98: addu       $v1, $t4, $v1
c000ca9c: lw16       $v0, 0x18($v1)
c000ca9e: addiur2    $v1, $v1, 0x18
c000caa0: sw         $v1, 0x70($sp)
c000caa2: addius5    $v0, -2
c000caa4: sltiu      $v1, $v0, 3
c000caa8: beqz       $v1, 0x4fc
c000caac: lw         $t8, -0x1540($gp)
c000cab0: addiu      $s2, $gp, -0x1874
c000cab4: lwxs       $s2, $v0($s2)
c000cab8: li16       $v0, 0xf
c000caba: beq        $s2, $v0, 0x9b0
c000cabe: addiu      $t0, $zero, -0x40
c000cac2: move       $s0, $zero
c000cac4: move       $v1, $zero
c000cac6: addiur1sp  $s1, 0x20
c000cac8: lui        $t6, 0xcf80
c000cacc: b16        0x38
c000cace: addiu      $t2, $zero, 0x40
c000cad2: lw         $a0, 0x4180($t6)
c000cad6: lw         $a1, 0x4184($t6)
c000cada: sll16      $v0, $a1, 1
c000cadc: sllv       $a2, $v0, $a2
c000cae0: srlv       $v0, $a0, $t0
c000cae4: or16       $v0, $a2
c000cae6: srlv       $a0, $a1, $t0
c000caea: movn       $v0, $a0, $a3
c000caee: andi16     $v0, $v0, 0xf
c000caf0: xor        $a0, $v0, $s2
c000caf4: addu16     $a1, $s1, $v1
c000caf6: sltiu      $a0, $a0, 1
c000cafa: addiur2    $v1, $v1, 1
c000cafc: addu16     $s0, $s0, $a0
c000cafe: sb16       $v0, ($a1)
c000cb00: beq        $v1, $t2, 0x5e
c000cb04: addius5    $t0, 4
c000cb06: sltiu      $v0, $v1, 0x10
c000cb0a: bne        $v0, $zero, 0x2a8
c000cb0e: sltiu      $a0, $v1, 0x20
c000cb12: nor        $a2, $zero, $t0
c000cb16: sltiu      $v0, $v1, 0x30
c000cb1a: bnez16     $a0, -0x4a
c000cb1c: andi       $a3, $t0, 0x20
c000cb20: addiu      $a0, $t0, -0x40
c000cb24: not16      $a1, $a0
c000cb26: beqz       $v0, 0x29e
c000cb2a: andi       $t7, $a0, 0x20
c000cb2e: lw         $a2, 0x4188($t6)
c000cb32: lw         $a3, 0x418c($t6)
c000cb36: sll16      $v0, $a3, 1
c000cb38: sllv       $a1, $v0, $a1
c000cb3c: srlv       $v0, $a2, $a0
c000cb40: or16       $v0, $a1
c000cb42: srlv       $a0, $a3, $a0
c000cb46: movn       $v0, $a0, $t7
c000cb4a: andi16     $v0, $v0, 0xf
c000cb4c: xor        $a0, $v0, $s2
c000cb50: addu16     $a1, $s1, $v1
c000cb52: sltiu      $a0, $a0, 1
c000cb56: addiur2    $v1, $v1, 1
c000cb58: addu16     $s0, $s0, $a0
c000cb5a: sb16       $v0, ($a1)
c000cb5c: bne        $v1, $t2, -0x5a
c000cb60: addius5    $t0, 4
c000cb62: andi       $a0, $t8, 0x4000
c000cb66: beqz       $s0, 0x1ce
c000cb6a: addiu      $s4, $zero, 1
c000cb6e: addiu      $s3, $s3, 0x2e00
c000cb72: lw         $fp, 8($s3)
c000cb76: lw         $s7, 0xc($s3)
c000cb7a: addiu      $s3, $zero, 1
c000cb7e: addu       $v0, $s1, $s3
c000cb82: lbu16      $v0, -1($v0)
c000cb84: lui        $t9, 0x7006
c000cb88: addius5    $fp, 4
c000cb8a: addiu      $s7, $s7, 8
c000cb8e: andi       $a2, $t8, 0x4000
c000cb92: addiu      $t6, $zero, 0x40
c000cb96: lui        $t7, 0xcf80
c000cb9a: beq        $s2, $v0, 0x1a
c000cb9e: ori        $t9, $t9, 0x901f
c000cba2: beq        $s3, $t6, 0x236
c000cba6: addius5    $s3, 1
c000cba8: addu       $v0, $s1, $s3
c000cbac: lbu16      $v0, -1($v0)
c000cbae: addius5    $fp, 4
c000cbb0: bne        $s2, $v0, -0x12
c000cbb4: addiu      $s7, $s7, 8
c000cbb8: lw         $a3, -4($fp)
c000cbbc: lw         $t2, -8($s7)
c000cbc0: move       $t0, $s7
c000cbc2: lw         $s6, -4($s7)
c000cbc6: or         $v0, $a3, $t7
c000cbca: lw         $s4, ($v0)
c000cbce: move       $v1, $fp
c000cbd0: lw         $s5, 4($v0)
c000cbd4: bne        $t2, $s4, 0x104
c000cbd8: nop        
c000cbda: bne        $s6, $s5, 0xfe
c000cbde: nop        
c000cbe0: lw         $s4, ($v0)
c000cbe4: lw         $s5, 4($v0)
c000cbe8: bne        $s4, $t2, 0xf0
c000cbec: nop        
c000cbee: bne        $s5, $s6, 0xea
c000cbf2: nop        
c000cbf4: lw16       $a0, ($v0)
c000cbf6: lw16       $a1, 4($v0)
c000cbf8: bne        $s4, $a0, 0x228
c000cbfc: nop        
c000cbfe: bne        $s5, $a1, 0x222
c000cc02: nop        
c000cc04: lw16       $a0, ($v0)
c000cc06: lw16       $a1, 4($v0)
c000cc08: bne        $s4, $a0, 0x218
c000cc0c: nop        
c000cc0e: bne        $s5, $a1, 0x212
c000cc12: nop        
c000cc14: lw16       $a0, ($v0)
c000cc16: lw16       $a1, 4($v0)
c000cc18: bne        $s4, $a0, 0x208
c000cc1c: nop        
c000cc1e: bne        $s5, $a1, 0x202
c000cc22: nop        
c000cc24: lw16       $a0, ($v0)
c000cc26: lw16       $a1, 4($v0)
c000cc28: bne        $s4, $a0, 0x1f8
c000cc2c: nop        
c000cc2e: bne        $s5, $a1, 0x1f2
c000cc32: nop        
c000cc34: lw16       $a0, ($v0)
c000cc36: lw16       $a1, 4($v0)
c000cc38: bne        $s4, $a0, 0x1e8
c000cc3c: nop        
c000cc3e: bne        $s5, $a1, 0x1e2
c000cc42: nop        
c000cc44: lw16       $a0, ($v0)
c000cc46: lw16       $a1, 4($v0)
c000cc48: bne        $s4, $a0, 0x1d8
c000cc4c: nop        
c000cc4e: bne        $s5, $a1, 0x1d2
c000cc52: nop        
c000cc54: lw16       $a0, ($v0)
c000cc56: lw16       $a1, 4($v0)
c000cc58: bne        $s4, $a0, 0x1c8
c000cc5c: nop        
c000cc5e: bne        $s5, $a1, 0x1c2
c000cc62: nop        
c000cc64: lw16       $a0, ($v0)
c000cc66: lw16       $a1, 4($v0)
c000cc68: bne        $s4, $a0, 0x1b8
c000cc6c: nop        
c000cc6e: bne        $s5, $a1, 0x1b2
c000cc72: nop        
c000cc74: lw16       $a0, ($v0)
c000cc76: lw16       $a1, 4($v0)
c000cc78: bne        $s4, $a0, 0x1a8
c000cc7c: nop        
c000cc7e: bne        $s5, $a1, 0x1a2
c000cc82: nop        
c000cc84: lw16       $a0, ($v0)
c000cc86: lw16       $a1, 4($v0)
c000cc88: bne        $s4, $a0, 0x198
c000cc8c: nop        
c000cc8e: bne        $s5, $a1, 0x192
c000cc92: nop        
c000cc94: lw16       $a0, ($v0)
c000cc96: lw16       $a1, 4($v0)
c000cc98: bne        $s4, $a0, 0x188
c000cc9c: nop        
c000cc9e: bne        $s5, $a1, 0x182
c000cca2: nop        
c000cca4: lw16       $a0, ($v0)
c000cca6: lw16       $a1, 4($v0)
c000cca8: bne        $s4, $a0, 0x178
c000ccac: nop        
c000ccae: bne        $s5, $a1, 0x172
c000ccb2: nop        
c000ccb4: lw16       $a0, ($v0)
c000ccb6: lw16       $a1, 4($v0)
c000ccb8: bne        $s4, $a0, 0x168
c000ccbc: nop        
c000ccbe: bne        $s5, $a1, 0x162
c000ccc2: nop        
c000ccc4: lw16       $a0, ($v0)
c000ccc6: lw16       $a1, 4($v0)
c000ccc8: bne        $s4, $a0, 0x15a
c000cccc: move       $s4, $a0
c000ccce: bne        $s5, $a1, 0xa
c000ccd2: move       $s5, $a1
c000ccd4: lw         $s4, ($v0)
c000ccd8: lw         $s5, 4($v0)
c000ccdc: swp        $s4, -8($s7)
c000cce0: bne        $a2, $zero, 0x146
c000cce4: move       $a0, $a2
c000cce6: xor        $s4, $t2, $s4
c000ccea: xor        $s6, $s6, $s5
c000ccee: or         $s4, $s4, $s6
c000ccf2: beq        $s3, $t6, 0x42
c000ccf6: sltiu      $s4, $s4, 1
c000ccfa: bne        $s4, $zero, -0x156
c000ccfe: addius5    $s3, 1
c000cd00: addius5    $s3, -1
c000cd02: addu       $s1, $s1, $s3
c000cd06: addiur1sp  $a1, 0x60
c000cd08: b16        0xe
c000cd0a: lui        $t2, 0xcf80
c000cd0e: addiur2    $v1, $v1, 4
c000cd10: beq        $s1, $a1, 0x24
c000cd14: addiu      $t0, $t0, 8
c000cd18: lbu16      $v0, ($s1)
c000cd1a: bne        $s2, $v0, -0x10
c000cd1e: addiur2    $s1, $s1, 1
c000cd20: lw16       $v0, ($v1)
c000cd22: addiur2    $v1, $v1, 4
c000cd24: or         $v0, $v0, $t2
c000cd28: lw16       $a2, ($v0)
c000cd2a: lw16       $a3, 4($v0)
c000cd2c: swp        $a2, ($t0)
c000cd30: bne        $s1, $a1, -0x1c
c000cd34: addiu      $t0, $t0, 8
c000cd38: bne        $a0, $zero, 0x48e
c000cd3c: lw         $v0, 0x70($sp)
c000cd3e: lw         $v0, 0x70($sp)
c000cd40: lw         $v0, 0x40($v0)
c000cd44: bne        $v0, $s0, 0x9c
c000cd48: andi       $t8, $t8, 0x400
c000cd4c: bne        $t8, $zero, 0xa2
c000cd50: move       $a3, $s4
c000cd52: beqz       $s4, -0x304
c000cd56: li16       $v0, 3
c000cd58: beq        $t5, $v0, 0x5f8
c000cd5c: li16       $v0, 4
c000cd5e: beq        $t5, $v0, 0x53c
c000cd62: lw         $v0, -0x1540($gp)
c000cd66: andi       $v0, $v0, 0x400
c000cd6a: bne        $v0, $zero, 0x4c8
c000cd6e: addu       $v1, $t1, $t3
c000cd72: addiu      $v0, $gp, -0x1544
c000cd76: addu16     $v0, $v0, $v1
c000cd78: lw         $a3, 0x180($v0)
c000cd7c: addiur2    $a3, $a3, -1
c000cd7e: sw         $a3, 0x180($v0)
c000cd82: bne        $a3, $zero, -0x582
c000cd86: lui        $a0, 0xcf80
c000cd8a: lw         $v0, -0x1520($gp)
c000cd8e: andi16     $v0, $v0, 0x10
c000cd90: beqz       $v0, 0x222
c000cd94: lw         $v0, -0x1540($gp)
c000cd98: andi       $v0, $v0, 0x400
c000cd9c: bne        $v0, $zero, 0x6ae
c000cda0: lui        $a0, 0x7001
c000cda4: addu       $t1, $t1, $t3
c000cda8: addu       $t4, $t4, $t1
c000cdac: li16       $v0, 1
c000cdae: b          -0x5b2
c000cdb2: sw         $v0, 0x180($t4)
c000cdb6: sll16      $a0, $v1, 2
c000cdb8: lw         $a2, 0x4178($t6)
c000cdbc: not16      $a1, $a0
c000cdbe: lw         $a3, 0x417c($t6)
c000cdc2: b16        -0x28e
c000cdc4: andi       $t7, $a0, 0x20
c000cdc8: addiu      $a0, $t0, -0x80
c000cdcc: lw         $a2, 0x4190($t6)
c000cdd0: not16      $a1, $a0
c000cdd2: lw         $a3, 0x4194($t6)
c000cdd6: b16        -0x2a2
c000cdd8: andi       $t7, $a0, 0x20
c000cddc: move       $a0, $a2
c000cdde: b16        -0xa8
c000cde0: addiu      $s4, $zero, 1
c000cde4: lw         $v0, 0x70($sp)
c000cde6: beqz       $t8, -0x5f8
c000cdea: sw         $s0, 0x40($v0)
c000cdee: move       $a3, $zero
c000cdf0: move       $s4, $zero
c000cdf2: addu       $v0, $t1, $t3
c000cdf6: addu       $v0, $t4, $v0
c000cdfa: lw         $v0, 0x198($v0)
c000cdfe: lui        $a0, 0x7004
c000ce02: move       $a2, $t5
c000ce04: ori        $a0, $a0, 0xb056
c000ce08: sw         $v0, 0x10($sp)
c000ce0a: move       $a1, $zero
c000ce0c: sw         $t3, 0x7c($sp)
c000ce0e: sw         $t1, 0x78($sp)
c000ce10: sw         $t4, 0x74($sp)
c000ce12: jal        0x24d8
c000ce16: sw         $t5, 0x70($sp)
c000ce1a: lw         $t3, 0x7c($sp)
c000ce1c: lw         $t1, 0x78($sp)
c000ce1e: lw         $t4, 0x74($sp)
c000ce20: b16        -0xd0
c000ce22: lw         $t5, 0x70($sp)
c000ce24: move       $s4, $a0
c000ce26: b16        -0x14c
c000ce28: move       $s5, $a1
c000ce2a: sw         $t2, 0x10($sp)
c000ce2c: sw         $s5, 0x14($sp)
c000ce2e: sw         $s4, 0x18($sp)
c000ce30: move       $a0, $t9
c000ce32: move       $a2, $a3
c000ce34: move       $a1, $zero
c000ce36: move       $a3, $s6
c000ce38: swp        $t6, 0x94($sp)
c000ce3c: sw         $t3, 0x90($sp)
c000ce40: sw         $t1, 0x8c($sp)
c000ce44: sw         $t4, 0x88($sp)
c000ce48: sw         $t5, 0x84($sp)
c000ce4c: sw         $t0, 0x80($sp)
c000ce50: sw         $v1, 0x7c($sp)
c000ce52: sw         $t2, 0x78($sp)
c000ce54: jal        0x2748
c000ce58: sw         $t9, 0x74($sp)
c000ce5c: lw         $t8, -0x1540($gp)
c000ce60: lwp        $t6, 0x94($sp)
c000ce64: lw         $t3, 0x90($sp)
c000ce68: lw         $t1, 0x8c($sp)
c000ce6c: andi       $a2, $t8, 0x4000
c000ce70: move       $a0, $a2
c000ce72: lw         $t4, 0x88($sp)
c000ce76: lw         $t5, 0x84($sp)
c000ce7a: lw         $t0, 0x80($sp)
c000ce7e: lw         $v1, 0x7c($sp)
c000ce80: lw         $t2, 0x78($sp)
c000ce82: b16        -0x19e
c000ce84: lw         $t9, 0x74($sp)
c000ce86: lw         $s6, 0x178($v0)
c000ce8a: lw         $s1, 0x174($v0)
c000ce8e: beqz       $s6, 0x70
c000ce92: lw         $s5, 0x17c($v0)
c000ce96: sll        $s6, $s6, 3
c000ce9a: move       $s2, $zero
c000ce9c: lui        $s4, 0xcf80
c000cea0: lhu        $t6, 2($s1)
c000cea4: beqzc      $t6, 0x9e
c000cea8: lhu16      $a0, 4($s1)
c000ceaa: lhu16      $s0, 6($s1)
c000ceac: sltu       $v0, $s0, $a0
c000ceb0: bne        $v0, $zero, 0xda
c000ceb4: move       $v0, $zero
c000ceb6: lhu        $t7, ($s1)
c000ceba: or         $t6, $t6, $s4
c000cebe: move       $v1, $zero
c000cec0: or         $t7, $t7, $s4
c000cec4: sw         $a0, ($t6)
c000cec8: addiur2    $a0, $a0, 1
c000ceca: sltu       $t0, $s0, $a0
c000cece: lw         $a2, ($t7)
c000ced2: lw         $a3, 4($t7)
c000ced6: addu16     $a1, $v0, $a2
c000ced8: sltu       $t2, $a1, $v0
c000cedc: addu16     $a2, $v1, $a3
c000cede: move       $v0, $a1
c000cee0: beqz       $t0, -0x20
c000cee4: addu       $v1, $t2, $a2
c000cee8: addu       $a0, $s5, $s2
c000ceec: addiu      $s2, $s2, 8
c000cef0: swp        $v0, ($a0)
c000cef4: bne        $s2, $s6, -0x58
c000cef8: addiur2    $s1, $s1, 8
c000cefa: addu       $v0, $t1, $t3
c000cefe: addu       $v0, $t4, $v0
c000cf02: lw         $v1, 0x16c($v0)
c000cf06: lw         $t8, -0x1540($gp)
c000cf0a: addu       $v0, $t1, $t3
c000cf0e: addu       $v0, $t4, $v0
c000cf12: ori        $v1, $v1, 1
c000cf16: andi       $a0, $t8, 0x400
c000cf1a: sw         $v1, 0x16c($v0)
c000cf1e: li16       $a3, 1
c000cf20: bnez16     $a0, 0x36
c000cf22: addiu      $s4, $zero, 1
c000cf26: addu       $v1, $t1, $t3
c000cf2a: addiu      $v1, $v1, 0x140
c000cf2e: addu       $v1, $t4, $v1
c000cf32: lw16       $v0, 0x18($v1)
c000cf34: addiur2    $v1, $v1, 0x18
c000cf36: sw         $v1, 0x70($sp)
c000cf38: addius5    $v0, -2
c000cf3a: sltiu      $v1, $v0, 3
c000cf3e: bnezc      $v1, -0x492
c000cf42: b16        -0x1ec
c000cf44: li16       $v0, 3
c000cf46: lhu16      $v0, ($s1)
c000cf48: or         $v0, $v0, $s4
c000cf4c: lw16       $v1, 4($v0)
c000cf4e: lw16       $v0, ($v0)
c000cf50: b16        -0x66
c000cf52: addu       $a0, $s5, $s2
c000cf56: move       $s4, $zero
c000cf58: lui        $a0, 0x7003
c000cf5c: move       $a2, $t5
c000cf5e: ori        $a0, $a0, 0xb054
c000cf62: move       $a1, $zero
c000cf64: sw         $t3, 0x7c($sp)
c000cf66: sw         $t1, 0x78($sp)
c000cf68: sw         $t4, 0x74($sp)
c000cf6a: jal        0x22b0
c000cf6e: sw         $t5, 0x70($sp)
c000cf72: lw         $t5, 0x70($sp)
c000cf74: lw         $t4, 0x74($sp)
c000cf76: lw         $t1, 0x78($sp)
c000cf78: b          -0x532
c000cf7c: lw         $t3, 0x7c($sp)
c000cf7e: lw         $v0, 0x170($s1)
c000cf82: bne        $v0, $zero, -0x7ae
c000cf86: move       $s0, $zero
c000cf88: b16        -0x80
c000cf8a: lw         $t8, -0x1540($gp)
c000cf8e: b16        -0xa8
c000cf90: move       $v1, $zero
c000cf92: lw         $t8, -0x1540($gp)
c000cf96: andi       $v0, $t8, 0x400
c000cf9a: beqz16     $v0, -0x72
c000cf9c: addu       $v1, $t1, $t3
c000cfa0: b          -0x57a
c000cfa4: lui        $a0, 0x7003
c000cfa8: andi       $t8, $t8, 0x400
c000cfac: beqz       $t8, -0x258
c000cfb0: li16       $v0, 3
c000cfb2: b16        -0x1c2
c000cfb4: li16       $a3, 1
c000cfb6: andi       $v0, $v0, 0x400
c000cfba: bnez16     $v0, 0x36
c000cfbc: lui        $a0, 0x7001
c000cfc0: lwm32      $s0, $s1, $s2, $s3, $s4, $s5, $s6, $fp, $ra, 0xa0($sp)
c000cfc4: move       $a0, $t5
c000cfc6: j          0xc560
c000cfca: addiusp    0xc8
c000cfcc: lui        $a0, 0x7000
c000cfd0: ori        $a0, $a0, 0xb026
c000cfd4: sw         $t3, 0x7c($sp)
c000cfd6: sw         $t1, 0x78($sp)
c000cfd8: sw         $t4, 0x74($sp)
c000cfda: jal        0x1c98
c000cfde: sw         $t5, 0x70($sp)
c000cfe2: lw         $v0, -0x1540($gp)
c000cfe6: lw         $t3, 0x7c($sp)
c000cfe8: lw         $t1, 0x78($sp)
c000cfea: lw         $t4, 0x74($sp)
c000cfec: b          -0x78c
c000cff0: lw         $t5, 0x70($sp)
c000cff2: move       $a1, $t5
c000cff4: ori        $a0, $a0, 0xb023
c000cff8: jal        0x1e90
c000cffc: sw         $t5, 0x70($sp)
c000d000: lw         $v0, -0x1540($gp)
c000d004: andi       $v0, $v0, 0x400
c000d008: beqz16     $v0, -0x4a
c000d00a: lw         $t5, 0x70($sp)
c000d00c: li16       $v0, 3
c000d00e: beq        $t5, $v0, 0x19a
c000d012: li16       $v0, 4
c000d014: beq        $t5, $v0, 0x186
c000d018: li16       $v0, 2
c000d01a: bne        $t5, $v0, 0xa
c000d01e: move       $a2, $zero
c000d020: lui        $v0, 0xcf80
c000d024: lw         $a2, 0x6008($v0)
c000d028: lui        $s0, 0x7002
c000d02c: move       $a1, $t5
c000d02e: ori        $a0, $s0, 0xb028
c000d032: jal        0x2088
c000d036: sw         $t5, 0x70($sp)
c000d03a: lw         $a3, -0x1540($gp)
c000d03e: andi       $a3, $a3, 0x400
c000d042: bne        $a3, $zero, 0x4a0
c000d046: lw         $t5, 0x70($sp)
c000d048: addiur1sp  $a2, 0x60
c000d04a: sw         $zero, 0x60($sp)
c000d04c: addiu      $a1, $zero, -0x40
c000d050: sw16       $zero, 4($a2)
c000d052: sw16       $zero, 8($a2)
c000d054: sw16       $zero, 0xc($a2)
c000d056: move       $v1, $zero
c000d058: addiur1sp  $s1, 0x20
c000d05a: lui        $t4, 0xcf80
c000d05e: b16        0x30
c000d060: addiu      $t3, $zero, 0x40
c000d064: lw         $t0, 0x4180($t4)
c000d068: lw         $t1, 0x4184($t4)
c000d06c: sll        $v0, $t1, 1
c000d070: sllv       $a0, $v0, $t6
c000d074: srlv       $v0, $t0, $a1
c000d078: or16       $v0, $a0
c000d07a: srlv       $a0, $t1, $a1
c000d07e: movn       $v0, $a0, $t2
c000d082: addu16     $a0, $s1, $v1
c000d084: andi16     $v0, $v0, 0xf
c000d086: addiur2    $v1, $v1, 1
c000d088: sb16       $v0, ($a0)
c000d08a: beq        $v1, $t3, 0x4e
c000d08e: addiur2    $a1, $a1, 4
c000d090: sltiu      $v0, $v1, 0x10
c000d094: bne        $v0, $zero, 0xdc
c000d098: sltiu      $a0, $v1, 0x20
c000d09c: nor        $t6, $zero, $a1
c000d0a0: sltiu      $v0, $v1, 0x30
c000d0a4: bnez16     $a0, -0x42
c000d0a6: andi       $t2, $a1, 0x20
c000d0aa: addiu      $a0, $a1, -0x40
c000d0ae: nor        $t2, $zero, $a0
c000d0b2: beqz       $v0, 0xd2
c000d0b6: andi       $t6, $a0, 0x20
c000d0ba: lw         $t0, 0x4188($t4)
c000d0be: lw         $t1, 0x418c($t4)
c000d0c2: sll        $v0, $t1, 1
c000d0c6: sllv       $t2, $v0, $t2
c000d0ca: srlv       $v0, $t0, $a0
c000d0ce: or         $v0, $t2, $v0
c000d0d2: srlv       $a0, $t1, $a0
c000d0d6: b16        -0x56
c000d0d8: movn       $v0, $a0, $t6
c000d0dc: lbu        $v0, 0x20($sp)
c000d0e0: li16       $a0, 1
c000d0e2: addiu      $v1, $sp, 0x21
c000d0e6: andi16     $v0, $v0, 0xf
c000d0e8: addu16     $v0, $s1, $v0
c000d0ea: sb         $a0, 0x40($v0)
c000d0ee: lbu16      $v0, ($v1)
c000d0f0: addiur2    $v1, $v1, 1
c000d0f2: andi16     $v0, $v0, 0xf
c000d0f4: addu16     $v0, $s1, $v0
c000d0f6: lbu        $a0, 0x40($v0)
c000d0fa: addiur2    $a0, $a0, 1
c000d0fc: bne        $a2, $v1, -0x12
c000d100: sb         $a0, 0x40($v0)
c000d104: beqz       $a3, -0x148
c000d108: li16       $a2, 2
c000d10a: lbu        $a1, 0x60($sp)
c000d10e: lui        $s0, 0x7002
c000d112: ori        $a0, $s0, 0xb03a
c000d116: jal        0x2088
c000d11a: sw         $t5, 0x70($sp)
c000d11e: lw         $v0, -0x1540($gp)
c000d122: andi       $v0, $v0, 0x400
c000d126: beqz       $v0, -0x16a
c000d12a: lw         $t5, 0x70($sp)
c000d12c: lbu        $a1, 0x61($sp)
c000d130: ori        $a0, $s0, 0xb03a
c000d134: jals       0x2088
c000d138: li16       $a2, 3
c000d13a: lw         $v0, -0x1540($gp)
c000d13e: andi       $v0, $v0, 0x400
c000d142: beqz       $v0, -0x186
c000d146: lw         $t5, 0x70($sp)
c000d148: lbu        $a1, 0x62($sp)
c000d14c: ori        $a0, $s0, 0xb03a
c000d150: jals       0x2088
c000d154: li16       $a2, 4
c000d156: lw         $v0, -0x1540($gp)
c000d15a: andi       $v0, $v0, 0x400
c000d15e: beqz       $v0, -0x1a2
c000d162: lw         $t5, 0x70($sp)
c000d164: lbu        $a1, 0x6f($sp)
c000d168: jal        0x1e90
c000d16c: addiu      $a0, $s0, -0x4fc5
c000d170: b16        -0x1b2
c000d172: lw         $t5, 0x70($sp)
c000d174: sll16      $a0, $v1, 2
c000d176: lw         $t0, 0x4178($t4)
c000d17a: nor        $t2, $zero, $a0
c000d17e: lw         $t1, 0x417c($t4)
c000d182: b16        -0xc2
c000d184: andi       $t6, $a0, 0x20
c000d188: addiu      $a0, $a1, -0x80
c000d18c: lw         $t0, 0x4190($t4)
c000d190: nor        $t2, $zero, $a0
c000d194: lw         $t1, 0x4194($t4)
c000d198: b16        -0xd8
c000d19a: andi       $t6, $a0, 0x20
c000d19e: lui        $v0, 0xcf80
c000d1a2: lw         $a2, 0x6018($v0)
c000d1a6: b16        -0x17c
c000d1a8: lui        $s0, 0x7002
c000d1ac: lui        $v0, 0xcf80
c000d1b0: lw         $a2, 0x6010($v0)
c000d1b4: b16        -0x18a
c000d1b6: lui        $s0, 0x7002
c000d1ba: addiu      $a0, $a0, 0x7006
c000d1be: jals       0x1e90
c000d1c2: move       $a1, $zero
c000d1c4: b          -0x8ac
c000d1c8: li16       $v1, 0x20
c000d1ca: lui        $a0, 0x7004
c000d1ce: ori        $a0, $a0, 0x901e
c000d1d2: movep      $a1, $a2, $zero, $s0
c000d1d4: lw         $a3, 0x40($v0)
c000d1d8: sw         $s4, 0x10($sp)
c000d1da: sw         $t3, 0x80($sp)
c000d1de: sw         $t1, 0x7c($sp)
c000d1e0: sw         $t4, 0x78($sp)
c000d1e2: jal        0x24d8
c000d1e6: sw         $t5, 0x74($sp)
c000d1ea: lw         $t8, -0x1540($gp)
c000d1ee: lw         $t3, 0x80($sp)
c000d1f2: lw         $t1, 0x7c($sp)
c000d1f4: lw         $t4, 0x78($sp)
c000d1f6: b          -0x4bc
c000d1fa: lw         $t5, 0x74($sp)
c000d1fc: move       $a1, $s0
c000d1fe: move       $a2, $t5
c000d200: li16       $a3, 4
c000d202: sw         $t3, 0x78($sp)
c000d204: sw         $t1, 0x74($sp)
c000d206: jal        0x3a94
c000d20a: sw         $t4, 0x70($sp)
c000d20e: lw         $t3, 0x78($sp)
c000d210: lw         $t1, 0x74($sp)
c000d212: b          -0x99a
c000d216: lw         $t4, 0x70($sp)
c000d218: addiu      $a0, $a0, 0x104b
c000d21c: sw         $t3, 0x7c($sp)
c000d21e: sw         $t1, 0x78($sp)
c000d220: sw         $t4, 0x74($sp)
c000d222: jal        0x1c98
c000d226: sw         $t5, 0x70($sp)
c000d22a: lw         $t3, 0x7c($sp)
c000d22c: lw         $t1, 0x78($sp)
c000d22e: lw         $t4, 0x74($sp)
c000d230: b          -0x9c6
c000d234: lw         $t5, 0x70($sp)
c000d236: lui        $s1, 0x7003
c000d23a: move       $a2, $t5
c000d23c: li16       $a3, 1
c000d23e: ori        $a0, $s1, 0xb060
c000d242: move       $a1, $zero
c000d244: sw         $t3, 0x7c($sp)
c000d246: sw         $t1, 0x78($sp)
c000d248: sw         $t4, 0x74($sp)
c000d24a: jal        0x22b0
c000d24e: sw         $t5, 0x70($sp)
c000d252: lw         $t1, 0x78($sp)
c000d254: lw         $t3, 0x7c($sp)
c000d256: lw         $t4, 0x74($sp)
c000d258: lw         $v0, -0x1540($gp)
c000d25c: lw         $t5, 0x70($sp)
c000d25e: addu       $s0, $t1, $t3
c000d262: addu       $s0, $t4, $s0
c000d266: lw         $a3, 0x180($s0)
c000d26a: andi       $v0, $v0, 0x400
c000d26e: addiur2    $a3, $a3, -1
c000d270: beqz       $v0, -0x4f2
c000d274: sw         $a3, 0x180($s0)
c000d278: move       $a1, $t5
c000d27a: ori        $a0, $s1, 0xb030
c000d27e: li16       $a2, 1
c000d280: sw         $t3, 0x7c($sp)
c000d282: sw         $t1, 0x78($sp)
c000d284: sw         $t4, 0x74($sp)
c000d286: jal        0x22b0
c000d28a: sw         $t5, 0x70($sp)
c000d28e: lw         $a3, 0x180($s0)
c000d292: lw         $t5, 0x70($sp)
c000d294: lw         $t4, 0x74($sp)
c000d296: lw         $t1, 0x78($sp)
c000d298: b          -0x51a
c000d29c: lw         $t3, 0x7c($sp)
c000d29e: lw         $v0, -0xdb8($gp)
c000d2a2: addiu      $v1, $zero, -0x11
c000d2a6: and16      $v0, $v1
c000d2a8: bne        $v0, $zero, 0x8e
c000d2ac: lui        $v0, 0xc003
c000d2b0: lbu        $v1, 0x317c($v0)
c000d2b4: li16       $a0, 1
c000d2b6: bne        $v1, $zero, 0x25c
c000d2ba: sb         $a0, 0x317c($v0)
c000d2be: lui        $s0, 0xc003
c000d2c2: lw         $v0, 0x31d8($s0)
c000d2c6: beqz16     $v0, 0x72
c000d2c8: lui        $a0, 0xc003
c000d2cc: lui        $a2, 0xc003
c000d2d0: addiu      $a0, $a0, 0x31dc
c000d2d4: sll        $s4, $v0, 3
c000d2d8: move       $s0, $zero
c000d2da: addiu      $t2, $a2, 0x3188
c000d2de: lui        $s5, 0xcf80
c000d2e2: lhu16      $a2, 2($a0)
c000d2e4: beqzc      $a2, 0x21e
c000d2e8: lhu16      $a1, 4($a0)
c000d2ea: lhu16      $s1, 6($a0)
c000d2ec: sltu       $v0, $s1, $a1
c000d2f0: bne        $v0, $zero, 0x1ee
c000d2f4: move       $v0, $zero
c000d2f6: lhu        $t0, ($a0)
c000d2fa: or         $a2, $a2, $s5
c000d2fe: move       $v1, $zero
c000d300: or         $t0, $t0, $s5
c000d304: sw16       $a1, ($a2)
c000d306: addiur2    $a1, $a1, 1
c000d308: sltu       $s2, $s1, $a1
c000d30c: lw         $t6, ($t0)
c000d310: lw         $t7, 4($t0)
c000d314: addu       $a3, $v0, $t6
c000d318: sltu       $s3, $a3, $v0
c000d31c: addu       $t6, $v1, $t7
c000d320: move       $v0, $a3
c000d322: beqz       $s2, -0x22
c000d326: addu       $v1, $s3, $t6
c000d32a: addu       $a1, $t2, $s0
c000d32e: addiur2    $s0, $s0, 8
c000d330: swp        $v0, ($a1)
c000d334: bne        $s0, $s4, -0x56
c000d338: addiur2    $a0, $a0, 8
c000d33a: lw         $v0, -0x1540($gp)
c000d33e: andi       $v0, $v0, 0x400
c000d342: bne        $v0, $zero, 0xbe
c000d346: lw         $v0, -0x1284($gp)
c000d34a: addiur2    $v0, $v0, -1
c000d34c: b          -0xb5e
c000d350: sw         $v0, -0x1284($gp)
c000d354: lw         $v0, -0xdb8($gp)
c000d358: addiu      $v1, $zero, -9
c000d35c: and16      $v0, $v1
c000d35e: bne        $v0, $zero, 0x8e
c000d362: lui        $v0, 0xc003
c000d366: lbu        $v1, 0x3180($v0)
c000d36a: li16       $a0, 1
c000d36c: bne        $v1, $zero, 0x116
c000d370: sb         $a0, 0x3180($v0)
c000d374: lui        $s0, 0xc003
c000d378: lw         $v0, 0x31d8($s0)
c000d37c: beqz16     $v0, 0x72
c000d37e: lui        $a0, 0xc003
c000d382: lui        $a2, 0xc003
c000d386: addiu      $a0, $a0, 0x31dc
c000d38a: sll        $s5, $v0, 3
c000d38e: move       $t7, $zero
c000d390: addiu      $t6, $a2, 0x31b0
c000d394: lui        $t2, 0xcf80
c000d398: lhu16      $a2, 2($a0)
c000d39a: beqzc      $a2, 0x134
c000d39e: lhu16      $a1, 4($a0)
c000d3a0: lhu        $s2, 6($a0)
c000d3a4: sltu       $v0, $s2, $a1
c000d3a8: bne        $v0, $zero, 0xd6
c000d3ac: move       $v0, $zero
c000d3ae: lhu        $t0, ($a0)
c000d3b2: or         $a2, $a2, $t2
c000d3b6: move       $v1, $zero
c000d3b8: or         $t0, $t0, $t2
c000d3bc: sw16       $a1, ($a2)
c000d3be: addiur2    $a1, $a1, 1
c000d3c0: sltu       $s3, $s2, $a1
c000d3c4: lw         $s0, ($t0)
c000d3c8: lw         $s1, 4($t0)
c000d3cc: addu16     $a3, $v0, $s0
c000d3ce: sltu       $s4, $a3, $v0
c000d3d2: addu16     $s0, $v1, $s1
c000d3d4: move       $v0, $a3
c000d3d6: beqz       $s3, -0x1e
c000d3da: addu       $v1, $s4, $s0
c000d3de: addu       $a1, $t6, $t7
c000d3e2: addiu      $t7, $t7, 8
c000d3e6: swp        $v0, ($a1)
c000d3ea: bne        $t7, $s5, -0x56
c000d3ee: addiur2    $a0, $a0, 8
c000d3f0: lw         $v0, -0x1540($gp)
c000d3f4: andi       $v0, $v0, 0x400
c000d3f8: beqz       $v0, -0xc06
c000d3fc: addu       $t1, $t1, $t3
c000d400: subu       $t1, $t1, $t3
c000d404: lui        $a0, 0x7003
c000d408: move       $a2, $t5
c000d40a: move       $a3, $zero
c000d40c: ori        $a0, $a0, 0xb060
c000d410: move       $a1, $zero
c000d412: sw         $t3, 0x7c($sp)
c000d414: sw         $t1, 0x78($sp)
c000d416: sw         $t4, 0x74($sp)
c000d418: jal        0x22b0
c000d41c: sw         $t5, 0x70($sp)
c000d420: lw         $t1, 0x78($sp)
c000d422: lw         $t3, 0x7c($sp)
c000d424: lw         $t4, 0x74($sp)
c000d426: lw         $v1, -0x1540($gp)
c000d42a: lw         $t5, 0x70($sp)
c000d42c: addu       $v0, $t1, $t3
c000d430: addu       $v0, $t4, $v0
c000d434: lw         $a3, 0x180($v0)
c000d438: andi       $v1, $v1, 0x400
c000d43c: addiur2    $a3, $a3, -1
c000d43e: beqz       $v1, -0xc50
c000d442: sw         $a3, 0x180($v0)
c000d446: b          -0x9d6
c000d44a: lui        $a0, 0x7003
c000d44e: move       $a1, $t5
c000d450: ori        $a0, $a0, 0xb043
c000d454: sw         $t3, 0x7c($sp)
c000d456: sw         $t1, 0x78($sp)
c000d458: sw         $t4, 0x74($sp)
c000d45a: jal        0x1e90
c000d45e: sw         $t5, 0x70($sp)
c000d462: lw         $t3, 0x7c($sp)
c000d464: lw         $t1, 0x78($sp)
c000d466: lw         $t4, 0x74($sp)
c000d468: b          -0x6c8
c000d46c: lw         $t5, 0x70($sp)
c000d46e: andi       $t8, $t8, 0x400
c000d472: beqz       $t8, -0x71e
c000d476: li16       $v0, 3
c000d478: li16       $a3, 1
c000d47a: b          -0x68c
c000d47e: addiu      $s4, $zero, 1
c000d482: b16        -0xa6
c000d484: move       $v1, $zero
c000d486: lui        $s0, 0xc003
c000d48a: lw         $a1, 0x31d8($s0)
c000d48e: lui        $a2, 0xc003
c000d492: lui        $a0, 0xc003
c000d496: addiu      $a0, $a0, 0x31dc
c000d49a: addiu      $a2, $a2, 0x31b0
c000d49e: sw         $t3, 0x7c($sp)
c000d4a0: sw         $t1, 0x78($sp)
c000d4a2: sw         $t4, 0x74($sp)
c000d4a4: jal        0xb16c
c000d4a8: sw         $t5, 0x70($sp)
c000d4ac: lw         $t5, 0x70($sp)
c000d4ae: lw         $t4, 0x74($sp)
c000d4b0: lw         $t1, 0x78($sp)
c000d4b2: beqz       $v0, -0x13e
c000d4b6: lw         $t3, 0x7c($sp)
c000d4b8: lw         $v0, -0x1540($gp)
c000d4bc: andi       $v0, $v0, 0x400
c000d4c0: bne        $v0, $zero, -0x28e
c000d4c4: lw         $a3, -0x12d4($gp)
c000d4c8: addiur2    $a3, $a3, -1
c000d4ca: b          -0x74c
c000d4ce: sw         $a3, -0x12d4($gp)
c000d4d2: lhu16      $v0, ($a0)
c000d4d4: or         $v0, $v0, $t2
c000d4d8: lw16       $v1, 4($v0)
c000d4da: lw16       $v0, ($v0)
c000d4dc: b16        -0xfc
c000d4de: addu       $a1, $t6, $t7
c000d4e2: b16        -0x1ba
c000d4e4: move       $v1, $zero
c000d4e6: lui        $v0, 0xcf80
c000d4ea: lw         $a2, 0x130($v0)
c000d4ee: ori        $a0, $s0, 0xb04e
c000d4f2: jals       0x2088
c000d4f6: move       $a1, $zero
c000d4f8: lw         $a3, -0x1540($gp)
c000d4fc: lw         $t5, 0x70($sp)
c000d4fe: b          -0x4ba
c000d502: andi       $a3, $a3, 0x400
c000d506: lhu16      $v0, ($a0)
c000d508: or         $v0, $v0, $s5
c000d50c: lw16       $v1, 4($v0)
c000d50e: lw16       $v0, ($v0)
c000d510: b16        -0x1e4
c000d512: addu       $a1, $t2, $s0
c000d516: lui        $s0, 0xc003
c000d51a: lw         $a1, 0x31d8($s0)
c000d51e: lui        $a2, 0xc003
c000d522: lui        $a0, 0xc003
c000d526: addiu      $a0, $a0, 0x31dc
c000d52a: addiu      $a2, $a2, 0x3188
c000d52e: sw         $t3, 0x7c($sp)
c000d530: sw         $t1, 0x78($sp)
c000d532: sw         $t4, 0x74($sp)
c000d534: jal        0xb16c
c000d538: sw         $t5, 0x70($sp)
c000d53c: lw         $t5, 0x70($sp)
c000d53e: lw         $t4, 0x74($sp)
c000d540: lw         $t1, 0x78($sp)
c000d542: beqz       $v0, -0x284
c000d546: lw         $t3, 0x7c($sp)
c000d548: lw         $v0, -0x1540($gp)
c000d54c: andi       $v0, $v0, 0x400
c000d550: bne        $v0, $zero, -0x31e
c000d554: lw         $a3, -0x1284($gp)
c000d558: addiur2    $a3, $a3, -1
c000d55a: b          -0x7dc
c000d55e: sw         $a3, -0x1284($gp)
c000d562: nop        
c000d564: lw         $v0, -0x1520($gp)
c000d568: addiusp    -0x18
c000d56a: andi16     $v1, $v0, 1
c000d56c: beqz       $v1, 0xb0
c000d570: sw         $ra, 0x14($sp)
c000d572: bne        $a1, $zero, 0xc0
c000d576: sw         $zero, -0xebc($gp)
c000d57a: lw         $v1, -0x1540($gp)
c000d57e: sw         $a0, -0xeb8($gp)
c000d582: lw         $a0, -0x1518($gp)
c000d586: addiu      $a1, $zero, -2
c000d58a: and16      $v0, $a1
c000d58c: andi       $a1, $v1, 0x400
c000d590: sw         $a2, -0xeb4($gp)
c000d594: sw         $a3, -0xeb0($gp)
c000d598: sw         $v0, -0x1520($gp)
c000d59c: bne        $a1, $zero, 0xba
c000d5a0: sw         $v0, 0xde8($a0)
c000d5a4: andi16     $v1, $v1, 2
c000d5a6: bnezc      $v1, 0xe2
c000d5aa: lw         $v0, -0x1538($gp)
c000d5ae: ext        $v0, $v0, 0x19, 1
c000d5b2: bnezc      $v0, 0xe8
c000d5b6: lw         $v0, -0x1348($gp)
c000d5ba: beqz16     $v0, 0x1e
c000d5bc: lw         $v1, -0x1518($gp)
c000d5c0: lw         $v0, -0x134c($gp)
c000d5c4: lw         $a0, -0x1310($gp)
c000d5c8: addiu      $v0, $v0, 0x37a
c000d5cc: sll16      $v0, $v0, 2
c000d5ce: ori        $a0, $a0, 0x40
c000d5d2: addu16     $v0, $v1, $v0
c000d5d4: sw         $a0, -0x1310($gp)
c000d5d8: sw16       $a0, 4($v0)
c000d5da: lw         $v0, -0x12f8($gp)
c000d5de: beqz16     $v0, 0x1a
c000d5e0: lw         $v0, -0x12fc($gp)
c000d5e4: lw         $a0, -0x12c0($gp)
c000d5e8: addiu      $v0, $v0, 0x37a
c000d5ec: sll16      $v0, $v0, 2
c000d5ee: ori        $a0, $a0, 0x40
c000d5f2: addu16     $v0, $v1, $v0
c000d5f4: sw         $a0, -0x12c0($gp)
c000d5f8: sw16       $a0, 4($v0)
c000d5fa: lw         $v0, -0x12a8($gp)
c000d5fe: beqz16     $v0, 0x1a
c000d600: lw         $v0, -0x12ac($gp)
c000d604: lw         $a0, -0x1270($gp)
c000d608: addiu      $v0, $v0, 0x37a
c000d60c: sll16      $v0, $v0, 2
c000d60e: ori        $a0, $a0, 0x40
c000d612: addu16     $v1, $v1, $v0
c000d614: sw         $a0, -0x1270($gp)
c000d618: sw16       $a0, 4($v1)
c000d61a: jals       0xaf4c
c000d61e: nop        
c000d620: lw         $v0, -0x1540($gp)
c000d624: andi16     $v0, $v0, 4
c000d626: bnez16     $v0, 0x16
c000d628: lw         $ra, 0x14($sp)
c000d62a: li16       $v1, 0x20
c000d62c: lui        $v0, 0xcf80
c000d630: sw         $v1, 0xb00($v0)
c000d634: jraddiusp  0x18
c000d636: lui        $v1, 0x8000
c000d63a: b16        -0xc2
c000d63c: or16       $a0, $v1
c000d63e: lui        $a0, 0x7001
c000d642: addiu      $a0, $a0, 0x7006
c000d646: jals       0x1e90
c000d64a: move       $a1, $zero
c000d64c: lw         $ra, 0x14($sp)
c000d64e: li16       $v1, 0x20
c000d650: lui        $v0, 0xcf80
c000d654: sw         $v1, 0xb00($v0)
c000d658: jraddiusp  0x18
c000d65a: lui        $a0, 0x7000
c000d65e: jal        0x1c98
c000d662: ori        $a0, $a0, 0xb027
c000d666: lw         $v1, -0x1540($gp)
c000d66a: andi       $v0, $v1, 0x400
c000d66e: beqz       $v0, -0xce
c000d672: lui        $v0, 0xcf80
c000d676: lw         $a1, 0x130($v0)
c000d67a: lui        $a0, 0x7001
c000d67e: jal        0x1e90
c000d682: ori        $a0, $a0, 0xb024
c000d686: b16        -0xe4
c000d688: lw         $v1, -0x1540($gp)
c000d68c: lui        $a0, 0x7000
c000d690: jal        0x1c98
c000d694: addiu      $a0, $a0, 0x104c
c000d698: b16        -0xec
c000d69a: lw         $v0, -0x1538($gp)
c000d69e: li16       $a0, 2
c000d6a0: movep      $a1, $a2, $zero, $zero
c000d6a2: jals       0x3a94
c000d6a6: li16       $a3, 3
c000d6a8: b16        -0xf0
c000d6aa: lw         $v0, -0x1348($gp)
c000d6ae: nop        
c000d6b0: lw         $v0, -0x1520($gp)
c000d6b4: addiusp    -0x28
c000d6b6: swm16      $s0, $s1, $ra, 0x1c($sp)
c000d6b8: andi16     $v1, $v0, 1
c000d6ba: beqz       $v1, 0x128
c000d6be: lui        $v1, 0xcf80
c000d6c2: lw         $t0, 0x160($v1)
c000d6c6: lw         $t1, 0x164($v1)
c000d6ca: xor        $a1, $t0, $t1
c000d6ce: bgez       $a1, 0x10
c000d6d2: addiu      $s0, $a0, -9
c000d6d6: lw         $t0, 0x160($v1)
c000d6da: lw         $t1, 0x164($v1)
c000d6de: addiu      $s0, $a0, -9
c000d6e2: sll16      $v1, $s0, 4
c000d6e4: sll16      $a0, $s0, 6
c000d6e6: addu16     $a0, $v1, $a0
c000d6e8: addiu      $v1, $gp, -0x1544
c000d6ec: addu16     $v1, $v1, $a0
c000d6ee: lw         $s1, 0x15c($v1)
c000d6f2: lw         $v1, -0x1348($gp)
c000d6f6: beqz16     $v1, 0x16
c000d6f8: move       $a0, $zero
c000d6fa: lui        $a1, 0xffff
c000d6fe: sw         $a0, -0x1024($gp)
c000d702: sw         $a1, -0x1020($gp)
c000d706: sw         $a0, -0xfdc($gp)
c000d70a: sw         $a1, -0xfd8($gp)
c000d70e: lw         $v1, -0x12f8($gp)
c000d712: beqz16     $v1, 0x16
c000d714: move       $a0, $zero
c000d716: lui        $a1, 0xffff
c000d71a: sw         $a0, -0x101c($gp)
c000d71e: sw         $a1, -0x1018($gp)
c000d722: sw         $a0, -0xfd4($gp)
c000d726: sw         $a1, -0xfd0($gp)
c000d72a: lw         $v1, -0x12a8($gp)
c000d72e: beqz16     $v1, 0x16
c000d730: move       $a0, $zero
c000d732: lui        $a1, 0xffff
c000d736: sw         $a0, -0x1014($gp)
c000d73a: sw         $a1, -0x1010($gp)
c000d73e: sw         $a0, -0xfcc($gp)
c000d742: sw         $a1, -0xfc8($gp)
c000d746: lw         $v1, -0x1540($gp)
c000d74a: lw         $t2, -0x1518($gp)
c000d74e: addiu      $a0, $zero, -2
c000d752: and16      $v0, $a0
c000d754: andi       $a0, $v1, 0x400
c000d758: sw         $v0, -0x1520($gp)
c000d75c: bne        $a0, $zero, 0xb8
c000d760: sw         $v0, 0xde8($t2)
c000d764: andi16     $v1, $v1, 2
c000d766: bne        $v1, $zero, 0xcc
c000d76a: lui        $a0, 0x7001
c000d76e: lw         $v0, -0x1538($gp)
c000d772: ext        $v0, $v0, 0x19, 1
c000d776: bne        $v0, $zero, 0xcc
c000d77a: li16       $a0, 2
c000d77c: lw         $v0, -0x1348($gp)
c000d780: beqz16     $v0, 0x1e
c000d782: lw         $v1, -0x1518($gp)
c000d786: lw         $v0, -0x134c($gp)
c000d78a: lw         $a0, -0x1310($gp)
c000d78e: addiu      $v0, $v0, 0x37a
c000d792: sll16      $v0, $v0, 2
c000d794: ori        $a0, $a0, 0x200
c000d798: addu16     $v0, $v1, $v0
c000d79a: sw         $a0, -0x1310($gp)
c000d79e: sw16       $a0, 4($v0)
c000d7a0: lw         $v0, -0x12f8($gp)
c000d7a4: beqz16     $v0, 0x1a
c000d7a6: lw         $v0, -0x12fc($gp)
c000d7aa: lw         $a0, -0x12c0($gp)
c000d7ae: addiu      $v0, $v0, 0x37a
c000d7b2: sll16      $v0, $v0, 2
c000d7b4: ori        $a0, $a0, 0x200
c000d7b8: addu16     $v0, $v1, $v0
c000d7ba: sw         $a0, -0x12c0($gp)
c000d7be: sw16       $a0, 4($v0)
c000d7c0: lw         $v0, -0x12a8($gp)
c000d7c4: beqz16     $v0, 0x1a
c000d7c6: lw         $v0, -0x12ac($gp)
c000d7ca: lw         $a0, -0x1270($gp)
c000d7ce: addiu      $v0, $v0, 0x37a
c000d7d2: sll16      $v0, $v0, 2
c000d7d4: ori        $a0, $a0, 0x200
c000d7d8: addu16     $v1, $v1, $v0
c000d7da: sw         $a0, -0x1270($gp)
c000d7de: sw16       $a0, 4($v1)
c000d7e0: jals       0xaf4c
c000d7e4: nop        
c000d7e6: lw         $v0, -0x1540($gp)
c000d7ea: andi16     $v0, $v0, 4
c000d7ec: bnez16     $v0, 0xe
c000d7ee: li16       $v1, 0x20
c000d7f0: lui        $v0, 0xcf80
c000d7f4: sw         $v1, 0xb00($v0)
c000d7f8: lwm16      $s0, $s1, $ra, 0x1c($sp)
c000d7fa: jraddiusp  0x28
c000d7fc: lui        $a0, 0x7001
c000d800: addiu      $a0, $a0, 0x7006
c000d804: jals       0x1e90
c000d808: move       $a1, $zero
c000d80a: li16       $v1, 0x20
c000d80c: lui        $v0, 0xcf80
c000d810: sw         $v1, 0xb00($v0)
c000d814: lwm16      $s0, $s1, $ra, 0x1c($sp)
c000d816: jraddiusp  0x28
c000d818: sw         $a3, 0x10($sp)
c000d81a: sw         $a2, 0x14($sp)
c000d81c: lui        $a0, 0x7005
c000d820: ori        $a0, $a0, 0xb03c
c000d824: move       $a1, $s0
c000d826: andi       $a2, $t1, 0xffff
c000d82a: jals       0x2704
c000d82e: move       $a3, $t0
c000d830: b16        -0xce
c000d832: lw         $v1, -0x1540($gp)
c000d836: addiu      $a0, $a0, 0x1084
c000d83a: jals       0x1e90
c000d83e: move       $a1, $s0
c000d840: b16        -0xd0
c000d842: lw         $v0, -0x1538($gp)
c000d846: movep      $a1, $a2, $s1, $s0
c000d848: jals       0x3a94
c000d84c: li16       $a3, 5
c000d84e: b16        -0xd0
c000d850: lw         $v0, -0x1348($gp)
c000d854: beqz       $a0, 0x9e
c000d858: lui        $v1, 0xc1ff
c000d85c: lw16       $v0, ($a0)
c000d85e: ori        $v1, $v1, 0xfffc
c000d862: addiusp    -0x20
c000d864: and16      $v1, $v0
c000d866: movz       $v1, $zero, $v0
c000d86a: lw16       $a2, 4($v1)
c000d86c: lw16       $a3, ($v1)
c000d86e: swm16      $s0, $ra, 0x18($sp)
c000d870: bne        $a2, $a3, 0x86
c000d874: move       $s0, $a0
c000d876: lw         $v0, 0x74($a0)
c000d87a: beqzc      $v0, 0x14
c000d87e: lw         $v1, 0x70($a0)
c000d882: sw16       $v1, ($v0)
c000d884: lw         $v1, 0x70($a0)
c000d888: sw16       $v0, 4($v1)
c000d88a: sw         $zero, 0x70($a0)
c000d88e: sw         $zero, 0x74($a0)
c000d892: lw         $v0, 0x7c($s0)
c000d896: beqzc      $v0, 0x14
c000d89a: lw         $v1, 0x78($s0)
c000d89e: sw16       $v1, ($v0)
c000d8a0: lw         $v1, 0x78($s0)
c000d8a4: sw16       $v0, 4($v1)
c000d8a6: sw         $zero, 0x78($s0)
c000d8aa: sw         $zero, 0x7c($s0)
c000d8ae: lui        $v0, 0x8000
c000d8b2: addiu      $v1, $v0, 0x800
c000d8b6: cache      1, ($v0)
c000d8ba: addiur2    $v0, $v0, 0x10
c000d8bc: bne        $v0, $v1, -0xa
c000d8c0: nop        
c000d8c2: lui        $v0, 0xbfc0
c000d8c6: li16       $v1, 1
c000d8c8: sw         $v1, 0x1800($v0)
c000d8cc: ehb        
c000d8d0: sync       0
c000d8d4: move       $a0, $zero
c000d8d6: lw         $v0, 0x1800($v0)
c000d8da: lui        $v0, 0xcf80
c000d8de: lw16       $v0, 0x20($v0)
c000d8e0: jals       0x32fc
c000d8e4: nop        
c000d8e6: beqz16     $v0, 0x32
c000d8e8: lw         $v1, -0x1540($gp)
c000d8ec: andi16     $v1, $v1, 8
c000d8ee: bnez16     $v1, 0x2e
c000d8f0: move       $v0, $zero
c000d8f2: lwm16      $s0, $ra, 0x18($sp)
c000d8f4: jraddiusp  0x20
c000d8f6: jr16       $ra
c000d8f8: li16       $v0, 3
c000d8fa: lw         $v1, -0x1540($gp)
c000d8fe: andi16     $v1, $v1, 8
c000d900: beqz16     $v1, -0x10
c000d902: li16       $v0, 1
c000d904: lui        $a0, 0x7003
c000d908: addiu      $a0, $a0, 0x2002
c000d90c: move       $a1, $s0
c000d90e: jal        0x22b0
c000d912: sw         $v0, 0x10($sp)
c000d916: b16        -0x26
c000d918: lw         $v0, 0x10($sp)
c000d91a: b16        -0x2a
c000d91c: li16       $v0, 2
c000d91e: lui        $a0, 0x7001
c000d922: addiu      $a0, $a0, 0x2001
c000d926: move       $a1, $s0
c000d928: jal        0x1e90
c000d92c: sw         $v0, 0x10($sp)
c000d930: b16        -0x40
c000d932: lw         $v0, 0x10($sp)
c000d934: lw         $v0, -0x1540($gp)
c000d938: addiusp    -0x20
c000d93a: swm16      $s0, $ra, 0x18($sp)
c000d93c: andi16     $v0, $v0, 8
c000d93e: bnez16     $v0, 0x74
c000d940: move       $s0, $a0
c000d942: beqz       $s0, 0x80
c000d946: li16       $v0, 3
c000d948: lwp        $a2, 0x68($s0)
c000d94c: sltu       $v0, $a3, $a2
c000d950: bne        $v0, $zero, 0x98
c000d954: lw         $v1, -0x1540($gp)
c000d958: lw         $v0, -0x1084($gp)
c000d95c: beq        $s0, $v0, 0xa8
c000d960: lw         $v0, -0x1540($gp)
c000d964: lw         $v0, -0x1080($gp)
c000d968: beq        $s0, $v0, 0x5e
c000d96c: lw         $v0, -0x1540($gp)
c000d970: lui        $v0, 0x8000
c000d974: addiu      $v1, $v0, 0x800
c000d978: cache      1, ($v0)
c000d97c: addiur2    $v0, $v0, 0x10
c000d97e: bne        $v0, $v1, -0xa
c000d982: nop        
c000d984: lui        $v0, 0xbfc0
c000d988: li16       $v1, 1
c000d98a: sw         $v1, 0x1800($v0)
c000d98e: ehb        
c000d992: sync       0
c000d996: move       $a0, $zero
c000d998: lw         $v0, 0x1800($v0)
c000d99c: lui        $v0, 0xcf80
c000d9a0: lw16       $v0, 0x20($v0)
c000d9a2: jals       0x32fc
c000d9a6: nop        
c000d9a8: li16       $v1, 2
c000d9aa: movn       $v1, $zero, $v0
c000d9ae: move       $v0, $v1
c000d9b0: lwm16      $s0, $ra, 0x18($sp)
c000d9b2: jraddiusp  0x20
c000d9b4: lui        $a0, 0x7001
c000d9b8: addiu      $a0, $a0, 0x2010
c000d9bc: jals       0x1e90
c000d9c0: move       $a1, $s0
c000d9c2: bnez16     $s0, -0x7c
c000d9c4: li16       $v0, 3
c000d9c6: lwm16      $s0, $ra, 0x18($sp)
c000d9c8: jraddiusp  0x20
c000d9ca: andi16     $v0, $v0, 8
c000d9cc: beqz16     $v0, -0x5e
c000d9ce: sw         $zero, -0x1080($gp)
c000d9d2: lw         $a3, 0x6c($s0)
c000d9d6: lui        $a0, 0x7003
c000d9da: addiu      $a0, $a0, 0x2012
c000d9de: move       $a1, $s0
c000d9e0: jals       0x22b0
c000d9e4: li16       $a2, 1
c000d9e6: b16        -0x74
c000d9e8: lui        $v0, 0x8000
c000d9ec: andi16     $v1, $v1, 8
c000d9ee: beqz16     $v1, -0x40
c000d9f0: li16       $v0, 1
c000d9f2: lui        $a0, 0x7003
c000d9f6: addiu      $a0, $a0, 0x2011
c000d9fa: move       $a1, $s0
c000d9fc: jal        0x22b0
c000da00: sw         $v0, 0x10($sp)
c000da04: b16        -0x56
c000da06: lw         $v0, 0x10($sp)
c000da08: andi16     $v0, $v0, 8
c000da0a: beqz       $v0, -0xaa
c000da0e: sw         $zero, -0x1084($gp)
c000da12: lw         $a3, 0x6c($s0)
c000da16: lui        $a0, 0x7003
c000da1a: movep      $a1, $a2, $s0, $zero
c000da1c: jal        0x22b0
c000da20: addiu      $a0, $a0, 0x2012
c000da24: b16        -0xbe
c000da26: lw         $v0, -0x1080($gp)
c000da2a: nop        
c000da2c: beqzc      $a0, 0x112
c000da30: lbu        $v1, 0x2c($a0)
c000da34: bne        $v1, $zero, 0x10c
c000da38: li16       $v0, 1
c000da3a: lw         $v1, -0xea0($gp)
c000da3e: addiusp    -0x20
c000da40: swm16      $s0, $ra, 0x18($sp)
c000da42: ext        $v1, $v1, 3, 1
c000da46: beqz       $v1, 0xf4
c000da4a: lw         $v1, -0x1084($gp)
c000da4e: beqz16     $v1, 0x36
c000da50: li16       $a1, 5
c000da52: lw         $a2, 0x4c($v1)
c000da56: beq        $a2, $a1, 0x2c
c000da5a: lui        $a1, 0xc1ff
c000da5e: lw         $a2, 0x50($v1)
c000da62: ori        $a1, $a1, 0xfffc
c000da66: beqz16     $a2, 8
c000da68: and16      $a1, $a2
c000da6a: beq        $a0, $a1, 0xd0
c000da6e: nop        
c000da70: lw         $v1, 0x54($v1)
c000da74: lui        $v0, 0xc1ff
c000da78: ori        $v0, $v0, 0xfffc
c000da7c: beqz16     $v1, 8
c000da7e: and16      $v0, $v1
c000da80: beq        $a0, $v0, 0xba
c000da84: li16       $v0, 1
c000da86: lw         $v0, -0x1080($gp)
c000da8a: beqz16     $v0, 0x36
c000da8c: li16       $v1, 5
c000da8e: lw         $a1, 0x4c($v0)
c000da92: beq        $a1, $v1, 0x2c
c000da96: lui        $v1, 0xc1ff
c000da9a: lw         $a1, 0x50($v0)
c000da9e: ori        $v1, $v1, 0xfffc
c000daa2: beqz16     $a1, 8
c000daa4: and16      $v1, $a1
c000daa6: beq        $a0, $v1, 0x106
c000daaa: nop        
c000daac: lw         $v1, 0x54($v0)
c000dab0: lui        $v0, 0xc1ff
c000dab4: ori        $v0, $v0, 0xfffc
c000dab8: beqz16     $v1, 8
c000daba: and16      $v0, $v1
c000dabc: beq        $a0, $v0, 0x7e
c000dac0: li16       $v0, 1
c000dac2: lw         $v0, -0x1074($gp)
c000dac6: beq        $a0, $v0, 0x96
c000daca: move       $s0, $a0
c000dacc: lw         $v0, -0x1070($gp)
c000dad0: beq        $a0, $v0, 0xd0
c000dad4: li16       $a1, 1
c000dad6: lw         $v0, -0x106c($gp)
c000dada: beq        $s0, $v0, 0xa4
c000dade: lw         $v0, -0x1068($gp)
c000dae2: beq        $s0, $v0, 0xb0
c000dae6: move       $a0, $s0
c000dae8: jals       0x33c0
c000daec: li16       $a0, 3
c000daee: beqz16     $v0, 0x56
c000daf0: addiu      $v1, $s0, 0x47
c000daf4: addiu      $v0, $zero, -0x10
c000daf8: and16      $v1, $v0
c000dafa: and16      $v0, $s0
c000dafc: beq        $v1, $v0, 0xe
c000db00: nop        
c000db02: cache      0x15, ($v0)
c000db06: addiur2    $v0, $v0, 0x10
c000db08: bne        $v1, $v0, -0xa
c000db0c: nop        
c000db0e: lui        $v0, 0xbfc0
c000db12: li16       $v1, 1
c000db14: sw         $v1, 0x1800($v0)
c000db18: ehb        
c000db1c: sync       0
c000db20: move       $a0, $zero
c000db22: lw         $v0, 0x1800($v0)
c000db26: lui        $v0, 0xcf80
c000db2a: lw16       $v0, 0x20($v0)
c000db2c: jals       0x32fc
c000db30: nop        
c000db32: beqz16     $v0, 0x12
c000db34: lw         $v1, -0x1540($gp)
c000db38: andi16     $v1, $v1, 8
c000db3a: bnez16     $v1, 0xe
c000db3c: move       $v0, $zero
c000db3e: lwm16      $s0, $ra, 0x18($sp)
c000db40: jraddiusp  0x20
c000db42: li16       $v0, 3
c000db44: jrc        $ra
c000db46: b16        -0xa
c000db48: li16       $v0, 2
c000db4a: lui        $a0, 0x7001
c000db4e: addiu      $a0, $a0, 0x2007
c000db52: move       $a1, $s0
c000db54: jal        0x1e90
c000db58: sw         $v0, 0x10($sp)
c000db5c: b16        -0x20
c000db5e: lw         $v0, 0x10($sp)
c000db60: movep      $a1, $a2, $s0, $zero
c000db62: jals       0x12cac
c000db66: move       $a2, $zero
c000db68: lw         $a0, -0x1070($gp)
c000db6c: beqz       $a0, -0x9a
c000db70: sw         $zero, -0x1074($gp)
c000db74: li16       $a1, 1
c000db76: jals       0x12cac
c000db7a: move       $a2, $zero
c000db7c: b16        -0xa8
c000db7e: sw         $zero, -0x1070($gp)
c000db82: movep      $a1, $a2, $s0, $zero
c000db84: jals       0x12cac
c000db88: li16       $a2, 1
c000db8a: lw         $a0, -0x1068($gp)
c000db8e: beqz       $a0, -0xaa
c000db92: sw         $zero, -0x106c($gp)
c000db96: li16       $a1, 1
c000db98: jals       0x12cac
c000db9c: li16       $a2, 1
c000db9e: b16        -0xb8
c000dba0: sw         $zero, -0x1068($gp)
c000dba4: jals       0x12cac
c000dba8: move       $a2, $zero
c000dbaa: b16        -0xd6
c000dbac: sw         $zero, -0x1070($gp)
c000dbb0: b16        -0x74
c000dbb2: li16       $v0, 1
c000dbb4: beqzc      $a0, 0x6c
c000dbb8: addiusp    -0x20
c000dbba: swm16      $s0, $ra, 0x18($sp)
c000dbbc: move       $s0, $a0
c000dbbe: lwp        $a2, 0x10($a0)
c000dbc2: sltu       $v0, $a3, $a2
c000dbc6: bnez16     $v0, 0x60
c000dbc8: lw         $v1, -0x1540($gp)
c000dbcc: lbu16      $v0, 4($a0)
c000dbce: bnezc      $v0, 0x72
c000dbd2: addiu      $v0, $zero, -0x10
c000dbd6: addiu      $v1, $s0, 0x2f
c000dbda: and16      $v1, $v0
c000dbdc: and16      $v0, $s0
c000dbde: beq        $v1, $v0, 0xe
c000dbe2: nop        
c000dbe4: cache      0x15, ($v0)
c000dbe8: addiur2    $v0, $v0, 0x10
c000dbea: bne        $v1, $v0, -0xa
c000dbee: nop        
c000dbf0: lui        $v0, 0xbfc0
c000dbf4: li16       $v1, 1
c000dbf6: sw         $v1, 0x1800($v0)
c000dbfa: ehb        
c000dbfe: sync       0
c000dc02: move       $a0, $zero
c000dc04: lw         $v0, 0x1800($v0)
c000dc08: lui        $v0, 0xcf80
c000dc0c: lw16       $v0, 0x20($v0)
c000dc0e: jals       0x32fc
c000dc12: nop        
c000dc14: beqz16     $v0, 0x40
c000dc16: lw         $v1, -0x1540($gp)
c000dc1a: andi16     $v1, $v1, 8
c000dc1c: bnez16     $v1, 0x3c
c000dc1e: move       $v0, $zero
c000dc20: lwm16      $s0, $ra, 0x18($sp)
c000dc22: jraddiusp  0x20
c000dc24: jr16       $ra
c000dc26: li16       $v0, 3
c000dc28: andi16     $v1, $v1, 8
c000dc2a: beqz16     $v1, -0xc
c000dc2c: li16       $v0, 1
c000dc2e: lui        $a0, 0x7003
c000dc32: addiu      $a0, $a0, 0x2009
c000dc36: move       $a1, $s0
c000dc38: jal        0x22b0
c000dc3c: sw         $v0, 0x10($sp)
c000dc40: b16        -0x22
c000dc42: lw         $v0, 0x10($sp)
c000dc44: lw16       $v0, 8($a0)
c000dc46: beqzc      $v0, -0x78
c000dc4a: move       $a0, $a1
c000dc4c: jals       0x7858
c000dc50: move       $a1, $s0
c000dc52: b16        -0x34
c000dc54: li16       $v0, 1
c000dc56: b16        -0x38
c000dc58: li16       $v0, 2
c000dc5a: lui        $a0, 0x7001
c000dc5e: addiu      $a0, $a0, 0x2008
c000dc62: move       $a1, $s0
c000dc64: jal        0x1e90
c000dc68: sw         $v0, 0x10($sp)
c000dc6c: b16        -0x4e
c000dc6e: lw         $v0, 0x10($sp)
c000dc70: lw16       $v0, 0x28($a0)
c000dc72: lui        $v1, 0xc1ff
c000dc76: addiusp    -0x38
c000dc78: ori        $v1, $v1, 0xfffc
c000dc7c: swm16      $s0, $s1, $s2, $s3, $ra, -0x1c($sp)
c000dc7e: and        $s2, $v0, $v1
c000dc82: beqz16     $v0, 0x1a
c000dc84: li16       $s0, 1
c000dc86: lw         $a2, -0x1544($gp)
c000dc8a: addiu      $v0, $zero, -0x801
c000dc8e: and16      $a2, $v0
c000dc90: bne        $s2, $zero, 0x1e
c000dc94: sw         $a2, -0x1544($gp)
c000dc98: move       $v0, $s0
c000dc9a: lwm16      $s0, $s1, $s2, $s3, $ra, -0x1c($sp)
c000dc9c: jraddiusp  0x38
c000dc9e: lw         $v0, -0x1544($gp)
c000dca2: addiu      $v1, $zero, -0x801
c000dca6: and16      $v0, $v1
c000dca8: sw         $v0, -0x1544($gp)
c000dcac: move       $v0, $s0
c000dcae: lwm16      $s0, $s1, $s2, $s3, $ra, -0x1c($sp)
c000dcb0: jraddiusp  0x38
c000dcb2: lw         $s3, 0x88($a0)
c000dcb6: move       $s1, $a0
c000dcb8: li16       $a1, 4
c000dcba: move       $a2, $zero
c000dcbc: and        $v1, $s3, $v1
c000dcc0: movz       $v1, $zero, $s3
c000dcc4: move       $a0, $v1
c000dcc6: jals       0x50b0
c000dcca: move       $s3, $v1
c000dccc: beqz16     $v0, -0x36
c000dcce: move       $s0, $zero
c000dcd0: lwp        $v0, ($s2)
c000dcd4: lui        $a0, 0xcf80
c000dcd8: sw         $v0, 0x480($a0)
c000dcdc: lw         $v0, -0x1540($gp)
c000dce0: sw         $v1, 0x484($a0)
c000dce4: andi16     $v0, $v0, 2
c000dce6: bnez16     $v0, 0x46
c000dce8: li16       $v0, -1
c000dcea: li16       $v1, 1
c000dcec: lui        $v0, 0xcf80
c000dcf0: sw         $v1, 0x478($v0)
c000dcf4: addiu      $a0, $zero, 0x130
c000dcf8: li16       $a1, 4
c000dcfa: jals       0x8860
c000dcfe: li16       $a2, 4
c000dd00: beqz16     $v0, 0x28
c000dd02: move       $s0, $v0
c000dd04: lw         $v0, -0x1540($gp)
c000dd08: andi16     $v0, $v0, 2
c000dd0a: bnezc      $v0, 0x3c
c000dd0e: li16       $v1, 4
c000dd10: lui        $v0, 0xcf80
c000dd14: sw         $v1, 0x138($v0)
c000dd18: move       $a0, $s3
c000dd1a: jals       0x5344
c000dd1e: li16       $a1, 4
c000dd20: jals       0x2fe8
c000dd24: move       $a0, $s1
c000dd26: b16        -0x8e
c000dd28: move       $v0, $s0
c000dd2a: b16        -0x94
c000dd2c: move       $s0, $zero
c000dd2e: sw         $v0, 0x10($sp)
c000dd30: sw         $zero, 0x14($sp)
c000dd32: sw         $zero, 0x18($sp)
c000dd34: lui        $a0, 0x7006
c000dd38: addiu      $a0, $a0, 0x107a
c000dd3c: move       $a1, $s1
c000dd3e: li16       $a2, -1
c000dd40: jals       0x2748
c000dd44: li16       $a3, -1
c000dd46: b16        -0x5c
c000dd48: li16       $v1, 1
c000dd4a: lui        $a0, 0x7000
c000dd4e: jal        0x1c98
c000dd52: addiu      $a0, $a0, 0x1006
c000dd56: b16        -0x48
c000dd58: li16       $v1, 4
c000dd5a: nop        
c000dd5c: lw         $v0, -0x1540($gp)
c000dd60: addiusp    -0x40
c000dd62: swm32      $s0, $s1, $s2, $s3, $s4, $s5, $s6, $fp, $ra, 0x1c($sp)
c000dd66: move       $s2, $a0
c000dd68: andi16     $v0, $v0, 0x20
c000dd6a: move       $s1, $a1
c000dd6c: move       $s4, $a3
c000dd6e: lw         $s0, 0x54($sp)
c000dd70: lbu        $s3, 0x58($sp)
c000dd74: lwp        $s6, ($a2)
c000dd78: bne        $v0, $zero, 0x9a
c000dd7c: lbu        $s5, 0x5c($sp)
c000dd80: sltiu      $v0, $s1, 0x100
c000dd84: beqzc      $v0, 0x64
c000dd88: beqz       $s5, 0x46
c000dd8c: addu       $v1, $s0, $s2
c000dd90: bnezc      $s4, 0x60
c000dd94: lui        $v0, 0x3f
c000dd98: ori        $v0, $v0, 0xa001
c000dd9c: sltu       $v0, $s0, $v0
c000dda0: beqz16     $v0, 0x4c
c000dda2: move       $v0, $zero
c000dda4: jals       0x506c
c000dda8: move       $a0, $s4
c000ddaa: sw         $s0, 0x10($sp)
c000ddac: movep      $a1, $a2, $v0, $v1
c000ddae: movep      $a1, $a2, $s2, $s1
c000ddb0: jal        0x1c
c000ddb4: sw         $s3, 0x14($sp)
c000ddb8: lui        $v1, 0xcf80
c000ddbc: lw         $v1, 0x130($v1)
c000ddc0: sw         $s0, -0xecc($gp)
c000ddc4: sw         $v0, -0xed0($gp)
c000ddc8: lwm32      $s0, $s1, $s2, $s3, $s4, $s5, $s6, $fp, $ra, 0x1c($sp)
c000ddcc: sw         $v1, -0xec8($gp)
c000ddd0: jraddiusp  0x40
c000ddd2: sltu       $v0, $v1, $s0
c000ddd6: addu16     $v0, $v0, $s1
c000ddd8: sltiu      $a0, $v0, 0xfb
c000dddc: beqz16     $a0, 0xe
c000ddde: addiu      $a0, $zero, 0xfa
c000dde2: bne        $v0, $a0, -0x56
c000dde6: nop        
c000dde8: beqzc      $v1, -0x5c
c000ddec: move       $v0, $zero
c000ddee: lwm32      $s0, $s1, $s2, $s3, $s4, $s5, $s6, $fp, $ra, 0x1c($sp)
c000ddf2: jraddiusp  0x40
c000ddf4: jal        0x5094
c000ddf8: addiu      $a0, $s4, -1
c000ddfc: beqz16     $v0, -0x10
c000ddfe: move       $v0, $zero
c000de00: jals       0x506c
c000de04: move       $a0, $s4
c000de06: bne        $v0, $s6, -0x1e
c000de0a: nop        
c000de0c: beq        $v1, $s7, -0x7c
c000de10: move       $v0, $zero
c000de12: b16        -0x26
c000de14: nop        
c000de16: lw         $v0, 0x50($sp)
c000de18: sw         $a3, 0x10($sp)
c000de1a: lui        $a0, 0x7005
c000de1e: ori        $a0, $a0, 0x8012
c000de22: movep      $a1, $a2, $s2, $s0
c000de24: jal        0x2704
c000de28: sw         $v0, 0x14($sp)
c000de2c: b16        -0xaa
c000de2e: sltiu      $v0, $s1, 0x100
c000de32: nop        
c000de34: lw         $v1, -0xecc($gp)
c000de38: addiusp    -0x20
c000de3a: lui        $v0, 0xcf80
c000de3e: swm16      $s0, $s1, $ra, 0x14($sp)
c000de40: lw         $s0, 0x130($v0)
c000de44: sltiu      $v0, $v1, 0x801
c000de48: beqz16     $v0, 0x7a
c000de4a: lui        $v0, 0x8000
c000de4e: lw         $v0, -0xed0($gp)
c000de52: addiu      $v1, $v1, 0xf
c000de56: addiu      $a0, $zero, -0x10
c000de5a: addu16     $v1, $v1, $v0
c000de5c: and16      $v1, $a0
c000de5e: and16      $v0, $a0
c000de60: beq        $v1, $v0, 0xe
c000de64: nop        
c000de66: cache      0x15, ($v0)
c000de6a: addiur2    $v0, $v0, 0x10
c000de6c: bne        $v1, $v0, -0xa
c000de70: nop        
c000de72: lui        $v0, 0xbfc0
c000de76: li16       $v1, 1
c000de78: sw         $v1, 0x1800($v0)
c000de7c: ehb        
c000de80: sync       0
c000de84: lw         $v0, 0x1800($v0)
c000de88: lui        $v0, 0xcf80
c000de8c: lw16       $v0, 0x20($v0)
c000de8e: lw         $v0, -0x1540($gp)
c000de92: andi16     $v0, $v0, 0x20
c000de94: bnezc      $v0, 0x62
c000de98: lw         $a0, -0xecc($gp)
c000de9c: jals       0x4a0
c000dea0: li16       $s1, 1
c000dea2: lui        $v0, 0x9fc0
c000dea6: addiu      $v0, $v0, 0x2c31
c000deaa: jalrs16    $v0
c000deac: move       $a0, $zero
c000deae: lw         $v1, -0xec8($gp)
c000deb2: xor16      $v1, $s0
c000deb4: andi       $v1, $v1, 0x200
c000deb8: bnez16     $v1, 0x74
c000deba: sw         $zero, -0xed0($gp)
c000debe: move       $v0, $s1
c000dec0: lwm16      $s0, $s1, $ra, 0x14($sp)
c000dec2: jraddiusp  0x20
c000dec4: addiu      $v1, $v0, 0x800
c000dec8: cache      1, ($v0)
c000decc: addiur2    $v0, $v0, 0x10
c000dece: bne        $v0, $v1, -0xa
c000ded2: nop        
c000ded4: lui        $v0, 0xbfc0
c000ded8: li16       $v1, 1
c000deda: sw         $v1, 0x1800($v0)
c000dede: ehb        
c000dee2: sync       0
c000dee6: lw         $v0, 0x1800($v0)
c000deea: lui        $v0, 0xcf80
c000deee: lw16       $v0, 0x20($v0)
c000def0: lw         $v0, -0x1540($gp)
c000def4: andi16     $v0, $v0, 0x20
c000def6: beqzc      $v0, -0x62
c000defa: lui        $a0, 0x7001
c000defe: move       $a1, $s0
c000df00: jal        0x1e90
c000df04: ori        $a0, $a0, 0x800d
c000df08: lw         $a0, -0xecc($gp)
c000df0c: jals       0x4a0
c000df10: li16       $s1, 1
c000df12: lui        $v0, 0x9fc0
c000df16: addiu      $v0, $v0, 0x2c31
c000df1a: jalrs16    $v0
c000df1c: move       $a0, $zero
c000df1e: lw         $v1, -0xec8($gp)
c000df22: xor16      $v1, $s0
c000df24: andi       $v1, $v1, 0x200
c000df28: beqz16     $v1, -0x6c
c000df2a: sw         $zero, -0xed0($gp)
c000df2e: jals       0xc24c
c000df32: move       $s1, $zero
c000df34: lw         $v0, -0x1544($gp)
c000df38: andi       $v0, $v0, 0x400
c000df3c: beqz16     $v0, -0x80
c000df3e: lui        $a2, 0xc003
c000df42: lui        $a0, 0xc003
c000df46: addiu      $a0, $a0, 0x3ea4
c000df4a: addiu      $a1, $zero, 0x159
c000df4e: jal        0x7d74
c000df52: addiu      $a2, $a2, 0x3dc8
c000df56: b16        -0x98
c000df58: move       $v0, $s1
c000df5a: nop        
c000df5c: addiusp    -0x58
c000df5e: lw         $v1, 0x6c($sp)
c000df60: swm32      $s0, $s1, $s2, $s3, $s4, $s5, $s6, $fp, $ra, 0x30($sp)
c000df64: lui        $s5, 0x3f
c000df68: ori        $s5, $s5, 0xa001
c000df6c: sltu       $v0, $a2, $s5
c000df70: move       $s2, $a2
c000df72: move       $s7, $a0
c000df74: move       $fp, $a1
c000df76: move       $s3, $a3
c000df78: lw         $s4, 0x68($sp)
c000df7a: bne        $v0, $zero, 0x10c
c000df7e: sw         $v1, 0x28($sp)
c000df80: lui        $v0, 0x7005
c000df84: ori        $v0, $v0, 0x8012
c000df88: sw         $v0, 0x2c($sp)
c000df8a: lw         $v0, -0x1540($gp)
c000df8e: sw         $s5, 0x18($sp)
c000df90: lwp        $t3, ($s3)
c000df94: andi16     $v0, $v0, 0x20
c000df96: bne        $v0, $zero, 0x8e
c000df9a: addiu      $s0, $s5, -1
c000df9e: sltiu      $v0, $fp, 0x100
c000dfa2: beqz       $v0, 0xaa
c000dfa6: move       $v0, $zero
c000dfa8: addu       $s1, $s7, $s0
c000dfac: sltu       $t0, $s1, $s7
c000dfb0: addu       $s5, $t0, $fp
c000dfb4: sltiu      $v0, $s5, 0xfb
c000dfb8: sw         $s1, 0x1c($sp)
c000dfba: beqz       $v0, 0x90
c000dfbe: move       $s6, $s5
c000dfc0: addiu      $v0, $zero, 0xfa
c000dfc4: beq        $s5, $v0, 0x8e
c000dfc8: nop        
c000dfca: bnezc      $s4, 0x90
c000dfce: jals       0x506c
c000dfd2: move       $a0, $s4
c000dfd4: li16       $a0, 1
c000dfd6: sw         $a0, 0x14($sp)
c000dfd8: sw         $s0, 0x10($sp)
c000dfda: movep      $a1, $a2, $v0, $v1
c000dfdc: move       $a2, $s7
c000dfde: jals       0x1c
c000dfe2: move       $a3, $fp
c000dfe4: move       $a0, $v0
c000dfe6: lui        $v0, 0xcf80
c000dfea: lw         $v0, 0x130($v0)
c000dfee: sw         $a0, -0xed0($gp)
c000dff2: sw         $s0, -0xecc($gp)
c000dff6: beqz16     $a0, 0x56
c000dff8: sw         $v0, -0xec8($gp)
c000dffc: movep      $a1, $a2, $zero, $s0
c000dffe: jal        0x15db4
c000e002: subu       $s2, $s2, $s0
c000e006: jals       0xde34
c000e00a: nop        
c000e00c: lw         $v0, 0x18($sp)
c000e00e: sltu       $v0, $s2, $v0
c000e012: bne        $v0, $zero, 0xf0
c000e016: lw         $v0, -0x1540($gp)
c000e01a: move       $s7, $s1
c000e01c: lwp        $t3, ($s3)
c000e020: andi16     $v0, $v0, 0x20
c000e022: beqz       $v0, -0x88
c000e026: move       $fp, $s5
c000e028: lw         $v0, 0x28($sp)
c000e02a: lw         $a0, 0x2c($sp)
c000e02c: sw         $s4, 0x10($sp)
c000e02e: move       $a1, $fp
c000e030: sw         $v0, 0x14($sp)
c000e032: move       $a2, $s7
c000e034: swp        $t3, 0x1c($sp)
c000e038: jals       0x2704
c000e03c: move       $a3, $s0
c000e03e: sltiu      $v0, $fp, 0x100
c000e042: lwp        $t3, 0x1c($sp)
c000e046: bne        $v0, $zero, -0x9e
c000e04a: addu       $s1, $s7, $s0
c000e04e: move       $v0, $zero
c000e050: lwm32      $s0, $s1, $s2, $s3, $s4, $s5, $s6, $fp, $ra, 0x30($sp)
c000e054: jraddiusp  0x58
c000e056: bnez16     $s1, -8
c000e058: move       $v0, $zero
c000e05a: beqzc      $s4, -0x90
c000e05e: swp        $t3, 0x20($sp)
c000e062: jal        0x5094
c000e066: addiu      $a0, $s4, -1
c000e06a: beqz16     $v0, -0x1c
c000e06c: move       $v0, $zero
c000e06e: jals       0x506c
c000e072: move       $a0, $s4
c000e074: lw         $t3, 0x20($sp)
c000e076: bne        $t3, $v0, -0x2a
c000e07a: move       $v0, $zero
c000e07c: lw         $t4, 0x24($sp)
c000e07e: beq        $t4, $v1, -0xb4
c000e082: nop        
c000e084: lwm32      $s0, $s1, $s2, $s3, $s4, $s5, $s6, $fp, $ra, 0x30($sp)
c000e088: jraddiusp  0x58
c000e08a: lw         $v0, -0x1540($gp)
c000e08e: sw         $a0, 0x1c($sp)
c000e090: move       $s6, $a1
c000e092: lw16       $s0, ($a3)
c000e094: andi16     $v0, $v0, 0x20
c000e096: bnez16     $v0, 0x78
c000e098: lw16       $s1, 4($a3)
c000e09a: sltiu      $v0, $s6, 0x100
c000e09e: beqz16     $v0, -0x50
c000e0a0: move       $v0, $zero
c000e0a2: lw         $v0, 0x1c($sp)
c000e0a4: addu       $v1, $s2, $v0
c000e0a8: sltu       $v0, $v1, $s2
c000e0ac: addu       $v0, $v0, $s6
c000e0b0: sltiu      $a0, $v0, 0xfb
c000e0b4: beqz16     $a0, -0x68
c000e0b6: addiu      $a0, $zero, 0xfa
c000e0ba: beq        $v0, $a0, 0x94
c000e0be: nop        
c000e0c0: bnezc      $s4, 0x6a
c000e0c4: jals       0x506c
c000e0c8: move       $a0, $s4
c000e0ca: li16       $a0, 1
c000e0cc: lw         $a2, 0x1c($sp)
c000e0ce: sw         $a0, 0x14($sp)
c000e0d0: sw         $s2, 0x10($sp)
c000e0d2: movep      $a1, $a2, $v0, $v1
c000e0d4: jals       0x1c
c000e0d8: move       $a3, $s6
c000e0da: move       $a0, $v0
c000e0dc: lui        $v0, 0xcf80
c000e0e0: lw         $v0, 0x130($v0)
c000e0e4: sw         $a0, -0xed0($gp)
c000e0e8: sw         $s2, -0xecc($gp)
c000e0ec: beqz       $a0, -0xa2
c000e0f0: sw         $v0, -0xec8($gp)
c000e0f4: movep      $a1, $a2, $zero, $s2
c000e0f6: jals       0x15db4
c000e0fa: nop        
c000e0fc: lwm32      $s0, $s1, $s2, $s3, $s4, $s5, $s6, $fp, $ra, 0x30($sp)
c000e100: j          0xde34
c000e104: addiusp    0x58
c000e106: lwm32      $s0, $s1, ($s3)
c000e10a: andi16     $v0, $v0, 0x20
c000e10c: beqzc      $v0, -0x6e
c000e110: lw         $v0, 0x28($sp)
c000e112: lw         $a2, 0x1c($sp)
c000e114: sw         $s4, 0x10($sp)
c000e116: lui        $a0, 0x7005
c000e11a: sw         $v0, 0x14($sp)
c000e11c: ori        $a0, $a0, 0x8012
c000e120: move       $a1, $s6
c000e122: jals       0x2704
c000e126: move       $a3, $s2
c000e128: b16        -0x8c
c000e12a: sltiu      $v0, $s6, 0x100
c000e12e: jal        0x5094
c000e132: addiu      $a0, $s4, -1
c000e136: beqz       $v0, -0xea
c000e13a: move       $v0, $zero
c000e13c: jals       0x506c
c000e140: move       $a0, $s4
c000e142: bne        $s0, $v0, -0xf6
c000e146: move       $v0, $zero
c000e148: beq        $s1, $v1, -0x88
c000e14c: nop        
c000e14e: b16        -0x100
c000e150: nop        
c000e152: beqz       $v1, -0x96
c000e156: move       $v0, $zero
c000e158: b16        -0x10a
c000e15a: nop        
c000e15c: lw         $v0, -0xdbc($gp)
c000e160: jr16       $ra
c000e162: ext        $v0, $v0, 1, 1
c000e166: nop        
c000e168: jr16       $ra
c000e16a: li16       $v0, 1
c000e16c: jr16       $ra
c000e16e: li16       $v0, 1
c000e170: jr16       $ra
c000e172: li16       $v0, 1
c000e174: jr16       $ra
c000e176: li16       $v0, 1
c000e178: jr16       $ra
c000e17a: move       $v0, $zero
c000e17c: addiusp    -0x18
c000e17e: sw         $ra, 0x14($sp)
c000e180: jals       0x9a30
c000e184: nop        
c000e186: lw         $ra, 0x14($sp)
c000e188: sltu       $v1, $zero, $v0
c000e18c: lw         $v0, -0xdbc($gp)
c000e190: andi16     $v0, $v0, 2
c000e192: movz       $v1, $zero, $v0
c000e196: move       $v0, $v1
c000e198: jraddiusp  0x18
c000e19a: nop        
c000e19c: addiu      $v0, $gp, 4
c000e1a0: sw16       $v0, ($a0)
c000e1a2: jr16       $ra
c000e1a4: li16       $v0, 0xb
c000e1a6: nop        
c000e1a8: lw         $v0, -0x1540($gp)
c000e1ac: addiusp    -0x30
c000e1ae: swm16      $s0, $s1, $s2, $ra, -0x20($sp)
c000e1b0: andi16     $v0, $v0, 2
c000e1b2: bne        $v0, $zero, 0x12c
c000e1b6: move       $s0, $a0
c000e1b8: lw16       $v0, 0x10($s0)
c000e1ba: andi16     $v1, $v0, 8
c000e1bc: bnez16     $v1, 0x5c
c000e1be: lui        $v1, 0xc1ff
c000e1c2: lw         $s2, ($s0)
c000e1c6: ori        $v1, $v1, 0xfffc
c000e1ca: beqz       $s2, 0x142
c000e1ce: and        $v1, $s2, $v1
c000e1d2: sll        $a1, $a1, 0x19
c000e1d6: addu       $s2, $a1, $v1
c000e1da: move       $s1, $s2
c000e1dc: andi16     $v1, $v0, 2
c000e1de: beqz16     $v1, 0xc
c000e1e0: andi16     $v1, $v0, 4
c000e1e2: lw16       $a0, 4($s0)
c000e1e4: lw16       $v1, 8($s0)
c000e1e6: sw16       $a0, 0xc($s1)
c000e1e8: sw16       $v1, 0x10($s1)
c000e1ea: andi16     $v1, $v0, 4
c000e1ec: bnezc      $v1, 0x24
c000e1f0: lw16       $v1, 0xc($s0)
c000e1f2: andi16     $v0, $v0, 1
c000e1f4: beqzc      $v0, 4
c000e1f8: ori        $v1, $v1, 8
c000e1fc: lw16       $a0, 8($s1)
c000e1fe: li16       $v0, -1
c000e200: beq        $a0, $v0, 0xc
c000e204: sw16       $v1, 0x14($s1)
c000e206: jals       0x5094
c000e20a: nop        
c000e20c: bnezc      $v0, 0x5a
c000e210: lwm16      $s0, $s1, $s2, $ra, -0x20($sp)
c000e212: jraddiusp  0x30
c000e214: lw16       $v1, 0x14($s1)
c000e216: b16        -0x26
c000e218: andi16     $v1, $v1, 7
c000e21a: .word 2c02fc00
c000e21e: addiu      $v0, $zero, -2
c000e222: and16      $v0, $s1
c000e224: .word 4c00fc02
c000e228: ehb        
c000e22c: lw         $v0, -0x1540($gp)
c000e230: lw         $s2, 0x14($s0)
c000e234: andi16     $v0, $v0, 2
c000e236: bne        $v0, $zero, 0xda
c000e23a: lw16       $s0, 0x18($s0)
c000e23c: lui        $v0, 0xcf80
c000e240: sw         $s2, 0x4050($v0)
c000e244: sw         $s2, -0xe9c($gp)
c000e248: sw         $s0, -0xe98($gp)
c000e24c: sw         $s0, 0x6d8($v0)
c000e250: .word 4c00fc00
c000e254: addiu      $v1, $zero, -2
c000e258: and16      $v0, $v1
c000e25a: andi16     $s1, $s1, 1
c000e25c: or16       $s1, $v0
c000e25e: .word 2c02fc02
c000e262: ehb        
c000e266: lwm16      $s0, $s1, $s2, $ra, -0x20($sp)
c000e268: jraddiusp  0x30
c000e26a: .word 0c02fc00
c000e26e: addiu      $v0, $zero, -2
c000e272: and16      $v0, $s0
c000e274: .word 4c00fc02
c000e278: ehb        
c000e27c: lw16       $a3, 0x14($s1)
c000e27e: andi16     $a3, $a3, 7
c000e280: sltiu      $v0, $a3, 3
c000e284: beqz16     $v0, 0x70
c000e286: lw         $v0, -0x1540($gp)
c000e28a: addiu      $s2, $gp, -0x1868
c000e28e: andi16     $v0, $v0, 2
c000e290: bne        $v0, $zero, 0x94
c000e294: lwxs       $s2, $a3($s2)
c000e298: lw         $a1, -0xc04($gp)
c000e29c: lw16       $a0, 0xc($s1)
c000e29e: li16       $v0, 1
c000e2a0: addiu      $a2, $zero, -2
c000e2a4: sllv       $s2, $v0, $s2
c000e2a8: or         $s2, $s2, $a1
c000e2ac: lui        $v0, 0xcf80
c000e2b0: and16      $a0, $a2
c000e2b2: sw         $s2, -0xc04($gp)
c000e2b6: sw         $a0, 0x4030($v0)
c000e2ba: lw16       $v1, 0x10($s1)
c000e2bc: and16      $v1, $a2
c000e2be: sw         $v1, 0x4038($v0)
c000e2c2: lw16       $v1, 0x14($s1)
c000e2c4: sw         $v1, 0x4040($v0)
c000e2c8: .word 4c00fc00
c000e2cc: addiu      $v1, $zero, -2
c000e2d0: and16      $v0, $v1
c000e2d2: andi16     $s0, $s0, 1
c000e2d4: or16       $s0, $v0
c000e2d6: .word 0c02fc02
c000e2da: ehb        
c000e2de: lwm16      $s0, $s1, $s2, $ra, -0x20($sp)
c000e2e0: jraddiusp  0x30
c000e2e2: lui        $a0, 0x7000
c000e2e6: addiu      $a0, $a0, 0x1022
c000e2ea: jal        0x1c98
c000e2ee: sw         $a1, 0x18($sp)
c000e2f2: b16        -0x13c
c000e2f4: lw         $a1, 0x18($sp)
c000e2f6: andi16     $v0, $v0, 2
c000e2f8: beqz16     $v0, -0x32
c000e2fa: lui        $a0, 0x7004
c000e2fe: lw16       $a2, 0xc($s1)
c000e300: sw         $a3, 0x10($sp)
c000e302: movep      $a1, $a2, $s2, $zero
c000e304: jal        0x24d8
c000e308: addiu      $a0, $a0, 0x10a0
c000e30c: b16        -0x46
c000e30e: nop        
c000e310: b16        -0x136
c000e312: move       $s1, $zero
c000e314: lui        $a0, 0x7002
c000e318: movep      $a1, $a2, $s2, $s0
c000e31a: jal        0x2088
c000e31e: addiu      $a0, $a0, 0x1020
c000e322: b16        -0xe4
c000e324: lui        $v0, 0xcf80
c000e328: lw16       $a1, 0xc($s1)
c000e32a: lui        $a0, 0x7003
c000e32e: addiu      $a0, $a0, 0x109c
c000e332: jals       0x22b0
c000e336: move       $a2, $s2
c000e338: b16        -0x9e
c000e33a: lw         $a1, -0xc04($gp)
c000e33e: nop        
c000e340: lw16       $a3, 0x14($a0)
c000e342: addiusp    -0x28
c000e344: swm16      $s0, $s1, $ra, 0x1c($sp)
c000e346: andi16     $a3, $a3, 7
c000e348: sltiu      $v0, $a3, 3
c000e34c: beqz16     $v0, 0x44
c000e34e: move       $s0, $a0
c000e350: lw         $v0, -0x1540($gp)
c000e354: addiu      $s1, $gp, -0x1868
c000e358: andi16     $v0, $v0, 2
c000e35a: bnez16     $v0, 0x54
c000e35c: lwxs       $s1, $a3($s1)
c000e360: lw         $a1, -0xc04($gp)
c000e364: lw16       $a0, 0xc($s0)
c000e366: li16       $v0, 1
c000e368: addiu      $a2, $zero, -2
c000e36c: sllv       $s1, $v0, $s1
c000e370: or16       $s1, $a1
c000e372: lui        $v0, 0xcf80
c000e376: and16      $a0, $a2
c000e378: sw         $s1, -0xc04($gp)
c000e37c: sw         $a0, 0x4030($v0)
c000e380: lw16       $v1, 0x10($s0)
c000e382: and16      $v1, $a2
c000e384: sw         $v1, 0x4038($v0)
c000e388: lw16       $v1, 0x14($s0)
c000e38a: sw         $v1, 0x4040($v0)
c000e38e: lwm16      $s0, $s1, $ra, 0x1c($sp)
c000e390: jraddiusp  0x28
c000e392: lw         $v0, -0x1540($gp)
c000e396: andi16     $v0, $v0, 2
c000e398: beqz16     $v0, -0xc
c000e39a: lui        $a0, 0x7004
c000e39e: lw16       $a2, 0xc($s0)
c000e3a0: sw         $a3, 0x10($sp)
c000e3a2: movep      $a1, $a2, $s0, $zero
c000e3a4: jal        0x24d8
c000e3a8: addiu      $a0, $a0, 0x10a0
c000e3ac: b16        -0x20
c000e3ae: nop        
c000e3b0: lw16       $a1, 0xc($a0)
c000e3b2: lui        $a0, 0x7003
c000e3b6: addiu      $a0, $a0, 0x109c
c000e3ba: jals       0x22b0
c000e3be: move       $a2, $s1
c000e3c0: b16        -0x5e
c000e3c2: lw         $a1, -0xc04($gp)
c000e3c6: nop        
c000e3c8: lw         $v0, -0x1540($gp)
c000e3cc: addiusp    -0x18
c000e3ce: andi16     $v0, $v0, 2
c000e3d0: bnez16     $v0, 0x1e
c000e3d2: sw         $ra, 0x14($sp)
c000e3d4: lw         $ra, 0x14($sp)
c000e3d6: lui        $v0, 0xcf80
c000e3da: sw         $zero, 0x4030($v0)
c000e3de: sw         $zero, -0xc00($gp)
c000e3e2: sw         $zero, 0x4038($v0)
c000e3e6: sw         $zero, 0x4040($v0)
c000e3ea: sw         $zero, -0xc04($gp)
c000e3ee: jraddiusp  0x18
c000e3f0: lui        $a0, 0x7000
c000e3f4: jal        0x1c98
c000e3f8: addiu      $a0, $a0, 0x1023
c000e3fc: lw         $ra, 0x14($sp)
c000e3fe: lui        $v0, 0xcf80
c000e402: sw         $zero, 0x4030($v0)
c000e406: sw         $zero, -0xc00($gp)
c000e40a: sw         $zero, 0x4038($v0)
c000e40e: sw         $zero, 0x4040($v0)
c000e412: sw         $zero, -0xc04($gp)
c000e416: jraddiusp  0x18
c000e418: addiusp    -0x18
c000e41a: lw         $v0, -0x1540($gp)
c000e41e: swm16      $s0, $ra, 0x10($sp)
c000e420: move       $s0, $a0
c000e422: lw16       $a0, ($a0)
c000e424: lui        $v1, 0xcf80
c000e428: andi16     $v0, $v0, 0x10
c000e42a: sw         $a0, 0x1020($v1)
c000e42e: bne        $v0, $zero, 0x90
c000e432: lw         $v0, -0x1540($gp)
c000e436: lw16       $a0, 4($s0)
c000e438: lui        $v1, 0xcf80
c000e43c: andi16     $v0, $v0, 0x10
c000e43e: sw         $a0, 0x1028($v1)
c000e442: bne        $v0, $zero, 0xa4
c000e446: lw         $v0, -0x1540($gp)
c000e44a: lw16       $a0, 8($s0)
c000e44c: lui        $v1, 0xcf80
c000e450: andi16     $v0, $v0, 0x10
c000e452: sw         $a0, 0x1030($v1)
c000e456: bne        $v0, $zero, 0xba
c000e45a: lw         $v0, -0x1540($gp)
c000e45e: lw16       $a0, 0xc($s0)
c000e460: lui        $v1, 0xcf80
c000e464: andi16     $v0, $v0, 0x10
c000e466: sw         $a0, 0x1078($v1)
c000e46a: bne        $v0, $zero, 0xd0
c000e46e: lw         $v0, -0x1540($gp)
c000e472: lw16       $a0, 0x10($s0)
c000e474: lui        $v1, 0xcf80
c000e478: andi16     $v0, $v0, 0x10
c000e47a: sw         $a0, 0x1080($v1)
c000e47e: bne        $v0, $zero, 0xe6
c000e482: lw         $v0, -0x1540($gp)
c000e486: lw16       $a0, 0x14($s0)
c000e488: lui        $v1, 0xcf80
c000e48c: andi16     $v0, $v0, 0x10
c000e48e: sw         $a0, 0x1088($v1)
c000e492: bnezc      $v0, 0xf8
c000e496: lw         $v0, -0x1540($gp)
c000e49a: lw16       $a0, 0x18($s0)
c000e49c: lui        $v1, 0xcf80
c000e4a0: andi16     $v0, $v0, 0x10
c000e4a2: sw         $a0, 0x10b0($v1)
c000e4a6: bnez16     $v0, 6
c000e4a8: li16       $a1, 6
c000e4aa: lwm16      $s0, $ra, 0x10($sp)
c000e4ac: jraddiusp  0x18
c000e4ae: lw16       $a3, 0x18($s0)
c000e4b0: lui        $a0, 0x7003
c000e4b4: lwm16      $s0, $ra, 0x10($sp)
c000e4b6: addiu      $a0, $a0, 0x3028
c000e4ba: li16       $a2, 6
c000e4bc: j          0x22b0
c000e4c0: addiusp    0x18
c000e4c2: lw16       $a3, ($s0)
c000e4c4: lui        $a0, 0x7003
c000e4c8: movep      $a1, $a2, $zero, $zero
c000e4ca: jal        0x22b0
c000e4ce: addiu      $a0, $a0, 0x3028
c000e4d2: lw         $v0, -0x1540($gp)
c000e4d6: lw16       $a0, 4($s0)
c000e4d8: lui        $v1, 0xcf80
c000e4dc: andi16     $v0, $v0, 0x10
c000e4de: sw         $a0, 0x1028($v1)
c000e4e2: beqz       $v0, -0x9c
c000e4e6: lw         $v0, -0x1540($gp)
c000e4ea: lw16       $a3, 4($s0)
c000e4ec: lui        $a0, 0x7003
c000e4f0: addiu      $a0, $a0, 0x3028
c000e4f4: li16       $a1, 1
c000e4f6: jals       0x22b0
c000e4fa: li16       $a2, 1
c000e4fc: lw         $v0, -0x1540($gp)
c000e500: lw16       $a0, 8($s0)
c000e502: lui        $v1, 0xcf80
c000e506: andi16     $v0, $v0, 0x10
c000e508: sw         $a0, 0x1030($v1)
c000e50c: beqz       $v0, -0xb2
c000e510: lw         $v0, -0x1540($gp)
c000e514: lw16       $a3, 8($s0)
c000e516: lui        $a0, 0x7003
c000e51a: addiu      $a0, $a0, 0x3028
c000e51e: li16       $a1, 2
c000e520: jals       0x22b0
c000e524: li16       $a2, 2
c000e526: lw         $v0, -0x1540($gp)
c000e52a: lw16       $a0, 0xc($s0)
c000e52c: lui        $v1, 0xcf80
c000e530: andi16     $v0, $v0, 0x10
c000e532: sw         $a0, 0x1078($v1)
c000e536: beqz       $v0, -0xc8
c000e53a: lw         $v0, -0x1540($gp)
c000e53e: lw16       $a3, 0xc($s0)
c000e540: lui        $a0, 0x7003
c000e544: addiu      $a0, $a0, 0x3028
c000e548: li16       $a1, 3
c000e54a: jals       0x22b0
c000e54e: li16       $a2, 3
c000e550: lw         $v0, -0x1540($gp)
c000e554: lw16       $a0, 0x10($s0)
c000e556: lui        $v1, 0xcf80
c000e55a: andi16     $v0, $v0, 0x10
c000e55c: sw         $a0, 0x1080($v1)
c000e560: beqz       $v0, -0xde
c000e564: lw         $v0, -0x1540($gp)
c000e568: lw16       $a3, 0x10($s0)
c000e56a: lui        $a0, 0x7003
c000e56e: addiu      $a0, $a0, 0x3028
c000e572: li16       $a1, 4
c000e574: jals       0x22b0
c000e578: li16       $a2, 4
c000e57a: lw         $v0, -0x1540($gp)
c000e57e: lw16       $a0, 0x14($s0)
c000e580: lui        $v1, 0xcf80
c000e584: andi16     $v0, $v0, 0x10
c000e586: sw         $a0, 0x1088($v1)
c000e58a: beqzc      $v0, -0xf8
c000e58e: lw16       $a3, 0x14($s0)
c000e590: lui        $a0, 0x7003
c000e594: addiu      $a0, $a0, 0x3028
c000e598: li16       $a1, 5
c000e59a: jals       0x22b0
c000e59e: li16       $a2, 5
c000e5a0: b16        -0x108
c000e5a2: lw         $v0, -0x1540($gp)
c000e5a6: nop        
c000e5a8: beqzc      $a1, 0x71e
c000e5ac: addiusp    -0xa8
c000e5ae: swm32      $s0, $s1, $s2, $s3, $s4, $s5, $s6, $fp, $ra, 0x80($sp)
c000e5b2: lw         $s5, 0x88($a1)
c000e5b6: lui        $s1, 0xc1ff
c000e5ba: ori        $s1, $s1, 0xfffc
c000e5be: beqz       $s5, 0x732
c000e5c2: and        $s1, $s5, $s1
c000e5c6: move       $s5, $s1
c000e5c8: move       $s2, $a1
c000e5ca: lw16       $a1, 0x18($a1)
c000e5cc: move       $s7, $a2
c000e5ce: move       $s3, $a0
c000e5d0: lw16       $a2, 0x10($a2)
c000e5d2: lw         $a0, 0x14($s7)
c000e5d6: lw         $v0, 0x160($s7)
c000e5da: lui        $s0, 0xc1ff
c000e5de: ori        $s0, $s0, 0xfffc
c000e5e2: and        $s4, $a1, $s0
c000e5e6: movz       $s4, $zero, $a1
c000e5ea: sw         $s4, 0x38($sp)
c000e5ec: sw         $a3, 0x34($sp)
c000e5ee: sw         $a2, 0xc($s3)
c000e5f2: sw         $v0, 0x10($s3)
c000e5f6: beqz       $a0, 0x6d4
c000e5fa: and        $s4, $a0, $s0
c000e5fe: beqz       $s4, 0x6cc
c000e602: ext        $v0, $v0, 0xd, 1
c000e606: lw         $s6, 0x84($s4)
c000e60a: sb         $v0, -0xe88($gp)
c000e60e: beqz       $s6, 0x714
c000e612: and        $s0, $s6, $s0
c000e616: lw         $v0, 0x48($s4)
c000e61a: move       $s6, $s0
c000e61c: andi16     $v0, $v0, 8
c000e61e: bne        $v0, $zero, 0x6d8
c000e622: sw         $zero, 0x30($sp)
c000e624: lw         $v0, -0xdbc($gp)
c000e628: andi16     $v0, $v0, 1
c000e62a: bnezc      $v0, 0x6ea
c000e62e: lw         $v0, -0x1544($gp)
c000e632: andi       $v0, $v0, 0x800
c000e636: bne        $v0, $zero, 0x6fc
c000e63a: lbu        $a2, -0xe88($gp)
c000e63e: beqz16     $a2, 0x10
c000e640: move       $a0, $s1
c000e642: jals       0x11fbc
c000e646: li16       $a0, 1
c000e648: beqz16     $v0, 0x30
c000e64a: lbu        $a2, -0xe88($gp)
c000e64e: move       $a0, $s1
c000e650: jals       0x50b0
c000e654: li16       $a1, 3
c000e656: beqz16     $v0, 0x22
c000e658: addiu      $fp, $zero, 1
c000e65c: sw         $fp, 0x10($sp)
c000e65e: movep      $a1, $a2, $s3, $s4
c000e660: li16       $a2, 4
c000e662: jals       0x12d7c
c000e666: move       $a3, $zero
c000e668: beq        $v0, $fp, 0x5e
c000e66c: move       $a0, $s1
c000e66e: beqz       $v0, 0xc2
c000e672: li16       $v1, 3
c000e674: beq        $v0, $v1, 0x86
c000e678: li16       $v1, 5
c000e67a: move       $v0, $zero
c000e67c: lwm32      $s0, $s1, $s2, $s3, $s4, $s5, $s6, $fp, $ra, 0x80($sp)
c000e680: jr16       $ra
c000e682: addiusp    0xa8
c000e684: jals       0x12290
c000e688: move       $a0, $s2
c000e68a: movep      $a1, $a2, $s2, $v0
c000e68c: jals       0x122f8
c000e690: move       $a2, $s4
c000e692: li16       $v0, 5
c000e694: sw         $v0, 0x4c($s4)
c000e698: jals       0x2e80
c000e69c: move       $a0, $s2
c000e69e: lw         $v0, -0x1540($gp)
c000e6a2: andi16     $v1, $v0, 0x40
c000e6a4: bne        $v1, $zero, 0xec2
c000e6a8: move       $a2, $zero
c000e6aa: andi16     $v1, $v0, 0x80
c000e6ac: beqz16     $v1, 0x1a
c000e6ae: li16       $v0, 3
c000e6b0: lw         $a2, -0x1078($gp)
c000e6b4: lui        $a0, 0x7002
c000e6b8: addiu      $a0, $a0, 0x5001
c000e6bc: move       $a1, $s4
c000e6be: jal        0x2088
c000e6c2: sw         $v0, 0x30($sp)
c000e6c6: lw         $v0, 0x30($sp)
c000e6c8: move       $a0, $s1
c000e6ca: li16       $a1, 3
c000e6cc: jal        0x5344
c000e6d0: sw         $v0, 0x30($sp)
c000e6d4: lw         $v1, 0x1c($s2)
c000e6d8: addiu      $a0, $zero, -0x100
c000e6dc: lw         $v0, 0x30($sp)
c000e6de: and16      $a0, $v1
c000e6e0: lw         $v1, -0x1540($gp)
c000e6e4: sw         $a0, 0x1c($s2)
c000e6e8: andi       $v1, $v1, 0x400
c000e6ec: bne        $v1, $zero, 0x71c
c000e6f0: sb         $zero, 0x44($s3)
c000e6f4: li16       $v0, 1
c000e6f6: lwm32      $s0, $s1, $s2, $s3, $s4, $s5, $s6, $fp, $ra, 0x80($sp)
c000e6fa: jr16       $ra
c000e6fc: addiusp    0xa8
c000e6fe: sw         $v1, 0x4c($s4)
c000e702: move       $a0, $s1
c000e704: li16       $a1, 3
c000e706: jal        0x5344
c000e70a: sw         $v0, 0x30($sp)
c000e70e: lw         $v1, 0x1c($s2)
c000e712: addiu      $a0, $zero, -0x100
c000e716: lw         $v0, 0x30($sp)
c000e718: and16      $a0, $v1
c000e71a: lw         $v1, -0x1540($gp)
c000e71e: sw         $a0, 0x1c($s2)
c000e722: andi       $v1, $v1, 0x400
c000e726: beqz16     $v1, -0x34
c000e728: sb         $zero, 0x44($s3)
c000e72c: b          0x6e0
c000e730: lw         $v1, 0x4c($s4)
c000e734: lbu        $v0, 0x1c($s2)
c000e738: bnez16     $v0, 0x20
c000e73a: lw         $v0, -0x1540($gp)
c000e73e: lw         $v0, 0x160($s7)
c000e742: andi16     $v0, $v0, 4
c000e744: beqz16     $v0, 0x14
c000e746: lw         $v0, -0x1540($gp)
c000e74a: lw         $v0, 0x48($s4)
c000e74e: ori        $v0, $v0, 4
c000e752: sw         $v0, 0x48($s4)
c000e756: lw         $v0, -0x1540($gp)
c000e75a: andi16     $v0, $v0, 0x80
c000e75c: bne        $v0, $zero, 0x766
c000e760: lw         $a3, -0x1078($gp)
c000e764: lw         $v0, 0x160($s7)
c000e768: andi16     $a0, $v0, 2
c000e76a: bnezc      $a0, -0xea
c000e76e: lw         $a0, -0x1544($gp)
c000e772: andi16     $a0, $a0, 0x10
c000e774: bnez16     $a0, 0x32
c000e776: lui        $t1, 0xcf80
c000e77a: lw         $a2, ($t1)
c000e77e: lui        $a0, 0x3f0f
c000e782: lw         $a3, 4($t1)
c000e786: ori        $a0, $a0, 0xfcff
c000e78a: lui        $a1, 0x10
c000e78e: and16      $a0, $a2
c000e790: addiu      $a1, $a1, 0x100
c000e794: or         $t2, $a0, $a1
c000e798: addiu      $a0, $zero, -0x100
c000e79c: and        $t3, $a0, $a3
c000e7a0: sw         $t2, ($t1)
c000e7a4: sw         $t3, 4($t1)
c000e7a8: lw         $a1, 0x110($s7)
c000e7ac: lw         $a0, 0x140($s7)
c000e7b0: ext        $v0, $v0, 0x1a, 1
c000e7b4: beq        $a1, $a0, 0x5e8
c000e7b8: sb         $v0, -0xedf($gp)
c000e7bc: addiu      $t1, $zero, 1
c000e7c0: lw         $a0, 0x20($s7)
c000e7c4: lui        $v0, 0xcf80
c000e7c8: addiu      $t3, $zero, -0x1000
c000e7cc: sw         $a0, 0x4070($v0)
c000e7d0: lw         $a0, 0x24($s7)
c000e7d4: sw         $a0, 0x4078($v0)
c000e7d8: lw         $a0, 0x28($s7)
c000e7dc: sw         $a0, 0x4080($v0)
c000e7e0: lw         $a0, 0x2c($s7)
c000e7e4: sw         $a0, 0x4088($v0)
c000e7e8: lw         $a0, 0x30($s7)
c000e7ec: sw         $a0, 0x4090($v0)
c000e7f0: lbu        $a0, 0x4c($s7)
c000e7f4: sb         $a0, 0x40a0($v0)
c000e7f8: lui        $v0, 0xc1ff
c000e7fc: ori        $v0, $v0, 0xfffc
c000e800: lw         $a1, 0x44($s4)
c000e804: lw         $a3, 0x160($s7)
c000e808: and16      $v0, $a1
c000e80a: move       $t2, $v0
c000e80c: movz       $t2, $zero, $a1
c000e810: lw         $a2, 0x4c($t2)
c000e814: ext        $t4, $a3, 0x16, 1
c000e818: sll16      $a0, $a2, 2
c000e81a: addu16     $a0, $a0, $a2
c000e81c: addiu      $a0, $a0, 0xfff
c000e820: bne        $t4, $zero, 0xa10
c000e824: and        $t3, $a0, $t3
c000e828: lw         $a2, 0xa0($s4)
c000e82c: lw         $a3, 0xa4($s4)
c000e830: lw         $v0, 0x74($s4)
c000e834: mtlo       $a2
c000e838: mthi       $a3
c000e83c: maddu      $t3, $v0
c000e840: lui        $v0, 0xcf80
c000e844: mflo       $a2
c000e846: mfhi       $a3
c000e848: sw         $a2, 0xf20($v0)
c000e84c: sw         $a3, 0xf24($v0)
c000e850: lw         $a0, 0x50($t2)
c000e854: lui        $v0, 0xcf80
c000e858: sw         $a0, 0xf18($v0)
c000e85c: lw         $a0, 0x3c($s7)
c000e860: bnezc      $a0, 0x9b4
c000e864: lwp        $a0, 8($t2)
c000e868: lui        $v0, 0xcf80
c000e86c: sw         $a0, 0xfa8($v0)
c000e870: sw         $a1, 0xfac($v0)
c000e874: lwp        $a0, 0x58($s7)
c000e878: lui        $v0, 0xcf80
c000e87c: lw         $a2, 0x34($s7)
c000e880: sw         $a0, 0xfb0($v0)
c000e884: sw         $a1, 0xfb4($v0)
c000e888: lwp        $a0, 0x60($s7)
c000e88c: sw         $a0, 0xfb8($v0)
c000e890: sw         $a1, 0xfbc($v0)
c000e894: sw         $a2, 0xf80($v0)
c000e898: lw         $a0, 0x3c($s7)
c000e89c: sw         $a0, 0xf30($v0)
c000e8a0: lw         $a0, 0x160($s7)
c000e8a4: andi16     $a0, $a0, 0x20
c000e8a6: beqzc      $a0, 0xc
c000e8aa: lwp        $a0, 0x68($s7)
c000e8ae: sw         $a0, 0xfc0($v0)
c000e8b2: sw         $a1, 0xfc4($v0)
c000e8b6: lw         $v0, 0x4c($t2)
c000e8ba: lui        $a0, 0xcf80
c000e8be: addiu      $a2, $zero, -0x21
c000e8c2: sw         $v0, 0xf28($a0)
c000e8c6: addiu      $v0, $zero, 0x80
c000e8ca: sw         $zero, 0xf08($a0)
c000e8ce: sw         $v0, 0x618($a0)
c000e8d2: lw         $a1, 0x48($s4)
c000e8d6: lw         $v0, 0xb8($sp)
c000e8da: and16      $a1, $a2
c000e8dc: andi16     $v0, $v0, 1
c000e8de: bnez16     $v0, 0x10
c000e8e0: sw         $a1, 0x48($s4)
c000e8e4: lw         $a1, 0x160($s7)
c000e8e8: ext        $a1, $a1, 0x15, 1
c000e8ec: bnezc      $a1, 0x504
c000e8f0: lw         $a1, 0x50($s7)
c000e8f4: lui        $a0, 0xcf80
c000e8f8: sw         $a1, 0x620($a0)
c000e8fc: lw         $a0, 0x48($s7)
c000e900: lui        $a2, 0xcf80
c000e904: sw         $a0, 0x628($a2)
c000e908: movep      $a1, $a2, $zero, $zero
c000e90a: sw         $zero, 0xf10($a2)
c000e90e: sw         $a0, 0xfc8($a2)
c000e912: sw         $a1, 0xfcc($a2)
c000e916: lwp        $a0, 0x88($s7)
c000e91a: sw         $a0, 0x1510($a2)
c000e91e: sw         $a1, 0x1514($a2)
c000e922: lwp        $a0, 0x90($s7)
c000e926: sw         $a0, 0x1550($a2)
c000e92a: sw         $a1, 0x1554($a2)
c000e92e: lwp        $a0, 0x98($s7)
c000e932: sw         $a0, 0x1518($a2)
c000e936: sw         $a1, 0x151c($a2)
c000e93a: lwp        $a0, 0xa0($s7)
c000e93e: sw         $a0, 0x1558($a2)
c000e942: sw         $a1, 0x155c($a2)
c000e946: lwp        $a0, 0xa8($s7)
c000e94a: sw         $a0, 0x1520($a2)
c000e94e: sw         $a1, 0x1524($a2)
c000e952: lwp        $a0, 0xb0($s7)
c000e956: sw         $a0, 0x1560($a2)
c000e95a: sw         $a1, 0x1564($a2)
c000e95e: lwp        $a0, 0xb8($s7)
c000e962: sw         $a0, 0x1528($a2)
c000e966: sw         $a1, 0x152c($a2)
c000e96a: lwp        $a0, 0xc0($s7)
c000e96e: lw         $a3, 0x88($s4)
c000e972: sw         $a0, 0x1568($a2)
c000e976: sw         $a1, 0x156c($a2)
c000e97a: sltiu      $a3, $a3, 2
c000e97e: lwp        $a0, 0xc8($s7)
c000e982: sw         $a0, 0x1530($a2)
c000e986: sw         $a1, 0x1534($a2)
c000e98a: lwp        $a0, 0xd0($s7)
c000e98e: sw         $a0, 0x1570($a2)
c000e992: sw         $a1, 0x1574($a2)
c000e996: lwp        $a0, 0xd8($s7)
c000e99a: sw         $a0, 0x1538($a2)
c000e99e: sw         $a1, 0x153c($a2)
c000e9a2: lwp        $a0, 0xe0($s7)
c000e9a6: sw         $a0, 0x1578($a2)
c000e9aa: sw         $a1, 0x157c($a2)
c000e9ae: lwp        $a0, 0xe8($s7)
c000e9b2: sw         $a0, 0x1540($a2)
c000e9b6: sw         $a1, 0x1544($a2)
c000e9ba: lwp        $a0, 0xf0($s7)
c000e9be: sw         $a0, 0x1580($a2)
c000e9c2: sw         $a1, 0x1584($a2)
c000e9c6: lwp        $a0, 0xf8($s7)
c000e9ca: sw         $a0, 0x1548($a2)
c000e9ce: sw         $a1, 0x154c($a2)
c000e9d2: lwp        $a0, 0x100($s7)
c000e9d6: sw         $a0, 0x1588($a2)
c000e9da: sw         $a1, 0x158c($a2)
c000e9de: beqz       $a3, 0x526
c000e9e2: li16       $a1, 2
c000e9e4: lwp        $a0, 0x108($s7)
c000e9e8: lui        $a2, 0xcf80
c000e9ec: lw         $a3, 0x44($s7)
c000e9f0: sw         $a0, 0x1790($a2)
c000e9f4: sw         $a1, 0x1794($a2)
c000e9f8: lw         $a0, 0x1780($a2)
c000e9fc: lwp        $t8, 0x70($s7)
c000ea00: lwp        $t2, 0x78($s7)
c000ea04: lwp        $t4, 0x80($s7)
c000ea08: andi16     $a0, $a0, 0x10
c000ea0a: or16       $a0, $a3
c000ea0c: sw         $a0, 0x1780($a2)
c000ea10: lwp        $a0, 0x110($s7)
c000ea14: lwp        $a2, 0x120($s7)
c000ea18: lw         $t6, 0x40($s7)
c000ea1c: swp        $a0, 0x40($sp)
c000ea20: lwp        $a0, 0x118($s7)
c000ea24: lw         $t7, 0x38($s7)
c000ea28: swp        $a2, 0x50($sp)
c000ea2c: swp        $a0, 0x48($sp)
c000ea30: lw         $a0, 0x74($s4)
c000ea34: bnezc      $a0, 0x408
c000ea38: bne        $v0, $zero, 0x77e
c000ea3c: lw         $v1, 0x30($sp)
c000ea3e: lw         $a0, 0x48($s4)
c000ea42: andi16     $a0, $a0, 0x20
c000ea44: bne        $a0, $zero, 0x348
c000ea48: lw         $a1, -0x1540($gp)
c000ea4c: lw         $a0, 0x160($s7)
c000ea50: move       $s5, $zero
c000ea52: lw         $a2, 0x30($sp)
c000ea54: bne        $a2, $zero, 0x618
c000ea58: andi16     $v1, $a1, 2
c000ea5a: lw         $a2, 0x20($s7)
c000ea5e: ori        $s5, $s5, 0x1f
c000ea62: andi16     $a0, $a0, 0x8000
c000ea64: addiu      $a1, $zero, 0x7f
c000ea68: movz       $a1, $s5, $a0
c000ea6c: move       $t1, $a1
c000ea6e: ext        $a2, $a2, 3, 0x12
c000ea72: move       $s5, $zero
c000ea74: b16        8
c000ea76: li16       $a1, 0x20
c000ea78: beq        $s5, $a1, 0xe
c000ea7c: nop        
c000ea7e: srlv       $a0, $a2, $s5
c000ea82: andi16     $a0, $a0, 1
c000ea84: bnez16     $a0, -0xe
c000ea86: addius5    $s5, 1
c000ea88: addius5    $s5, -1
c000ea8a: bne        $v1, $zero, 0x556
c000ea8e: lui        $a0, 0x7003
c000ea92: sltiu      $a0, $s5, 8
c000ea96: li16       $a1, 7
c000ea98: movn       $a1, $s5, $a0
c000ea9c: lw         $a0, -0x1540($gp)
c000eaa0: lui        $a2, 0xcf80
c000eaa4: sw         $a1, 0xfd8($a2)
c000eaa8: andi16     $a0, $a0, 2
c000eaaa: bne        $a0, $zero, 0x58a
c000eaae: lui        $a0, 0x7002
c000eab2: lwp        $a2, 0x40($sp)
c000eab6: lui        $a0, 0xcf80
c000eaba: sw         $t8, 0xf48($a0)
c000eabe: sw         $t9, 0xf4c($a0)
c000eac2: sw         $t6, 0xf38($a0)
c000eac6: sw         $t7, 0xf88($a0)
c000eaca: sw         $t2, 0xf50($a0)
c000eace: sw         $t3, 0xf54($a0)
c000ead2: sw         $t2, 0xf58($a0)
c000ead6: sw         $t3, 0xf5c($a0)
c000eada: sw         $t4, 0xf60($a0)
c000eade: sw         $t5, 0xf64($a0)
c000eae2: sw         $t4, 0xf68($a0)
c000eae6: sw         $t5, 0xf6c($a0)
c000eaea: sw         $t1, 0x6d0($a0)
c000eaee: sw         $a2, 0x6a0($a0)
c000eaf2: sw         $a3, 0x6a4($a0)
c000eaf6: lwp        $a2, 0x48($sp)
c000eafa: sw         $a2, 0x6a8($a0)
c000eafe: sw         $a3, 0x6ac($a0)
c000eb02: lwp        $a2, 0x50($sp)
c000eb06: sw         $a2, 0x6b8($a0)
c000eb0a: sw         $a3, 0x6bc($a0)
c000eb0e: bne        $v0, $zero, 0x50c
c000eb12: li16       $a1, 1
c000eb14: lw         $a0, 0x160($s7)
c000eb18: ext        $a1, $a0, 0x16, 1
c000eb1c: bnezc      $a1, 0x372
c000eb20: lbu        $a0, -0xe88($gp)
c000eb24: xori       $a0, $a0, 1
c000eb28: lw         $v1, 0xb8($sp)
c000eb2c: lui        $a1, 0xcf80
c000eb30: andi16     $a2, $v1, 2
c000eb32: movn       $a0, $zero, $a2
c000eb36: sw         $a0, 0x388($a1)
c000eb3a: lw         $a0, 0x74($s4)
c000eb3e: sw         $a0, 0x3d8($a1)
c000eb42: lw         $a0, 0x78($s4)
c000eb46: sltiu      $a1, $a0, 2
c000eb4a: beqz       $a1, 0x322
c000eb4e: lw         $a1, -0x1540($gp)
c000eb52: beqz       $a0, 0x168
c000eb56: li16       $a1, 1
c000eb58: lw         $a1, 0x70($s4)
c000eb5c: addiur2    $a2, $a0, -1
c000eb5e: bne        $a1, $a2, 0x12
c000eb62: sltiu      $a0, $a0, 2
c000eb66: bnezc      $a0, 0x14e
c000eb6a: lw         $a0, 0x48($s4)
c000eb6e: andi16     $a0, $a0, 8
c000eb70: beqzc      $a0, 0x148
c000eb74: lui        $a0, 0xcf80
c000eb78: sw         $zero, 0x3e0($a0)
c000eb7c: bne        $v0, $zero, 0x40a
c000eb80: lui        $a0, 0xcf80
c000eb84: sw         $zero, 0x1c0($a0)
c000eb88: lbu        $a0, 0x1c($s2)
c000eb8c: bne        $a0, $zero, 0x41a
c000eb90: lui        $a0, 0xcf80
c000eb94: sw         $zero, 0x298($a0)
c000eb98: sw         $zero, 0x1c8($a0)
c000eb9c: lw         $a0, -0x1540($gp)
c000eba0: andi16     $a0, $a0, 0x40
c000eba2: bne        $a0, $zero, 0x3f2
c000eba6: lw         $a3, -0x1078($gp)
c000ebaa: lw         $a0, -0x1544($gp)
c000ebae: andi16     $a0, $a0, 8
c000ebb0: bne        $a0, $zero, 0x27c
c000ebb4: lw         $a2, -0x1078($gp)
c000ebb8: beqzc      $v0, 0x582
c000ebbc: lui        $a1, 0xcf80
c000ebc0: lw         $a0, 0x300($a1)
c000ebc4: lui        $a2, 8
c000ebc8: sltu       $a0, $a0, $a2
c000ebcc: bnez16     $a0, 0x2e
c000ebce: lw         $a0, -0x1078($gp)
c000ebd2: beqzc      $a0, 0x20c
c000ebd6: lw         $a2, 0x1270($a1)
c000ebda: lw         $a3, 0x1274($a1)
c000ebde: addiu      $a0, $zero, -0x1000
c000ebe2: and16      $a0, $a2
c000ebe4: andi16     $a1, $a3, 0xff
c000ebe6: or         $a2, $a0, $a1
c000ebea: beqzc      $a2, 0xa
c000ebee: jal        0x4f8
c000ebf2: sw         $v0, 0x30($sp)
c000ebf6: lw         $v0, 0x30($sp)
c000ebf8: lui        $a1, 0xcf80
c000ebfc: lw         $a0, 0x2f8($a1)
c000ec00: lui        $a2, 8
c000ec04: sltu       $a0, $a0, $a2
c000ec08: bnez16     $a0, 0x32
c000ec0a: lw         $a0, -0x1540($gp)
c000ec0e: lw         $a0, -0x1078($gp)
c000ec12: beqzc      $a0, 0x1ba
c000ec16: lw         $a2, 0x1268($a1)
c000ec1a: lw         $a3, 0x126c($a1)
c000ec1e: addiu      $a0, $zero, -0x1000
c000ec22: and16      $a0, $a2
c000ec24: andi16     $a1, $a3, 0xff
c000ec26: or         $a2, $a0, $a1
c000ec2a: beqzc      $a2, 0xa
c000ec2e: jal        0x4f8
c000ec32: sw         $v0, 0x30($sp)
c000ec36: lw         $v0, 0x30($sp)
c000ec38: lw         $a0, -0x1540($gp)
c000ec3c: andi16     $a0, $a0, 2
c000ec3e: bnezc      $a0, 0x532
c000ec42: beqz       $v0, 0x104
c000ec46: lw         $a0, -0x153c($gp)
c000ec4a: ext        $a1, $a0, 0x11, 1
c000ec4e: bnezc      $a1, 0x6a6
c000ec52: ext        $a0, $a0, 0x12, 1
c000ec56: bne        $a0, $zero, 0x480
c000ec5a: lw         $v1, -0xf94($gp)
c000ec5e: lui        $v1, 0xcf80
c000ec62: li16       $a0, 1
c000ec64: sw         $a0, 0xf00($v1)
c000ec68: lw         $t0, 0x160($v1)
c000ec6c: lw         $t1, 0x164($v1)
c000ec70: xor        $a2, $t0, $t1
c000ec74: bgez       $a2, 0xa
c000ec78: nop        
c000ec7a: lw         $t0, 0x160($v1)
c000ec7e: lw         $t1, 0x164($v1)
c000ec82: li16       $v1, 1
c000ec84: andi       $a1, $t1, 0xffff
c000ec88: lui        $a0, 0xcf80
c000ec8c: sw         $t0, 0x30($s3)
c000ec90: sw         $a1, 0x34($s3)
c000ec94: sb         $v1, 0x2c($s3)
c000ec98: sb         $v1, -0xef4($gp)
c000ec9c: sw         $zero, 0xb00($a0)
c000eca0: beqz       $v0, -0x62a
c000eca4: move       $v0, $zero
c000eca6: lw         $a0, 0x38($s2)
c000ecaa: sb         $v1, 0x2c($s2)
c000ecae: addiur2    $v1, $a0, 1
c000ecb0: b          -0x638
c000ecb4: sw         $v1, 0x38($s2)
c000ecb8: bnezc      $a1, -0x152
c000ecbc: li16       $a1, 1
c000ecbe: lui        $a0, 0xcf80
c000ecc2: sw         $a1, 0x3e0($a0)
c000ecc6: b16        -0x14c
c000ecc8: nop        
c000ecca: jr16       $ra
c000eccc: li16       $v0, 1
c000ecce: lw         $v0, 0x1c($s2)
c000ecd2: addiu      $v1, $zero, -0x100
c000ecd6: and16      $v1, $v0
c000ecd8: lw         $v0, -0x1540($gp)
c000ecdc: sw         $v1, 0x1c($s2)
c000ece0: andi       $v0, $v0, 0x400
c000ece4: beqz       $v0, -0x5f4
c000ece8: sb         $zero, 0x44($s3)
c000ecec: move       $a3, $zero
c000ecee: move       $v0, $zero
c000ecf0: b16        0x120
c000ecf2: move       $v1, $zero
c000ecf4: b          -0x730
c000ecf8: move       $s1, $zero
c000ecfa: li16       $v0, 1
c000ecfc: move       $s6, $zero
c000ecfe: beqz       $s0, -0x6de
c000ed02: sw         $v0, 0x30($sp)
c000ed04: lw         $fp, 0x74($s4)
c000ed08: move       $s6, $s0
c000ed0a: lwxs       $fp, $fp($s0)
c000ed0e: sltu       $v0, $zero, $fp
c000ed12: b          -0x6f2
c000ed16: sw         $v0, 0x30($sp)
c000ed18: jals       0xa28c
c000ed1c: nop        
c000ed1e: b          -0x6f0
c000ed22: lw         $v0, -0x1544($gp)
c000ed26: lw         $fp, 0x48($s4)
c000ed2a: move       $s0, $zero
c000ed2c: ext        $v0, $fp, 3, 1
c000ed30: b          -0x710
c000ed34: sw         $v0, 0x30($sp)
c000ed36: jals       0xdc70
c000ed3a: move       $a0, $s2
c000ed3c: bne        $v0, $zero, -0x702
c000ed40: lbu        $a2, -0xe88($gp)
c000ed44: b          -0x6cc
c000ed48: move       $v0, $zero
c000ed4a: andi       $a1, $a0, 0x800
c000ed4e: beqzc      $a1, -0x100
c000ed52: li16       $a0, 0xb
c000ed54: lw         $t3, 8($s7)
c000ed58: lw         $t2, 0xc($s7)
c000ed5c: lw         $v1, 0x20($s2)
c000ed60: lui        $a1, 0xcf80
c000ed64: lw         $a1, 0x6028($a1)
c000ed68: lw         $a2, 0xc($s3)
c000ed6c: lw         $a3, 0x90($s2)
c000ed70: addiu      $t1, $s2, -0xa8
c000ed74: sw         $t3, 0x10($sp)
c000ed76: sw         $t2, 0x14($sp)
c000ed78: sw         $s2, 0x18($sp)
c000ed7a: sw         $s4, 0x1c($sp)
c000ed7c: sw         $t1, 0x20($sp)
c000ed7e: sw         $v1, 0x24($sp)
c000ed80: jal        0x3b18
c000ed84: sw         $v0, 0x30($sp)
c000ed88: lw         $a0, -0x153c($gp)
c000ed8c: b16        -0x13c
c000ed8e: lw         $v0, 0x30($sp)
c000ed90: lui        $a2, 2
c000ed94: lw         $a0, 0x160($s7)
c000ed98: or         $t6, $t6, $a2
c000ed9c: b16        -0x34c
c000ed9e: move       $s5, $zero
c000eda0: lw         $a0, 0x114($s7)
c000eda4: lw         $v0, 0x144($s7)
c000eda8: bne        $a0, $v0, -0x5f0
c000edac: nop        
c000edae: lw         $t1, 0x118($s7)
c000edb2: lw         $a0, 0x148($s7)
c000edb6: lw         $a1, 0x11c($s7)
c000edba: lw         $v0, 0x14c($s7)
c000edbe: xor        $t1, $t1, $a0
c000edc2: xor16      $v0, $a1
c000edc4: or         $t1, $t1, $v0
c000edc8: b          -0x60c
c000edcc: sltu       $t1, $zero, $t1
c000edd0: lw         $a2, 0x1248($a1)
c000edd4: lw         $a3, 0x124c($a1)
c000edd8: addiu      $a0, $zero, -0x1000
c000eddc: and16      $a0, $a2
c000edde: b16        -0x1ba
c000ede0: andi16     $a1, $a3, 0xff
c000ede2: lw         $a2, 0x1250($a1)
c000ede6: lw         $a3, 0x1254($a1)
c000edea: addiu      $a0, $zero, -0x1000
c000edee: and16      $a0, $a2
c000edf0: b16        -0x20c
c000edf2: andi16     $a1, $a3, 0xff
c000edf4: lw         $a1, 0x54($s7)
c000edf8: sw         $a1, 0x620($a0)
c000edfc: lw         $a0, 0x48($s4)
c000ee00: ori        $a0, $a0, 0x20
c000ee04: b          -0x50c
c000ee08: sw         $a0, 0x48($s4)
c000ee0c: lw         $v1, 0x4c($s4)
c000ee10: move       $a3, $s4
c000ee12: sw         $v1, 0x10($sp)
c000ee14: lw         $v1, 0x34($sp)
c000ee16: sw         $s2, 0x14($sp)
c000ee18: lui        $a0, 0x7006
c000ee1c: move       $a2, $v0
c000ee1e: sw         $v1, 0x18($sp)
c000ee20: ori        $a0, $a0, 0xb00f
c000ee24: jals       0x2748
c000ee28: li16       $a1, 3
c000ee2a: b          -0x738
c000ee2e: li16       $v0, 1
c000ee30: movep      $a1, $a2, $s1, $s4
c000ee32: move       $a3, $zero
c000ee34: jal        0x14238
c000ee38: sw         $v0, 0x30($sp)
c000ee3c: b16        -0x286
c000ee3e: lw         $v0, 0x30($sp)
c000ee40: lwp        $a1, 0x164($s7)
c000ee44: mul        $v1, $a0, $a1
c000ee48: addu       $a1, $v1, $t2
c000ee4c: mul        $v1, $a0, $a2
c000ee50: sltu       $a3, $a1, $t2
c000ee54: addu       $a3, $a3, $t3
c000ee58: move       $t2, $a1
c000ee5a: move       $t3, $a3
c000ee5c: addu       $a0, $v1, $t4
c000ee60: sltu       $a2, $a0, $t4
c000ee64: addu       $a2, $a2, $t5
c000ee68: move       $t4, $a0
c000ee6a: b          -0x436
c000ee6e: move       $t5, $a2
c000ee70: andi16     $a1, $a1, 2
c000ee72: beqzc      $a1, -0x31e
c000ee76: lw         $a1, 0x74($s4)
c000ee7a: lui        $a0, 0x7001
c000ee7e: addiu      $a0, $a0, 0x1027
c000ee82: jal        0x1e90
c000ee86: sw         $v0, 0x30($sp)
c000ee8a: lw         $a0, 0x78($s4)
c000ee8e: b16        -0x33e
c000ee90: lw         $v0, 0x30($sp)
c000ee92: lw         $a1, 0x48($s4)
c000ee96: andi16     $a1, $a1, 0x40
c000ee98: beqz       $a1, -0x37c
c000ee9c: lw         $v1, 0x30($sp)
c000ee9e: bne        $v1, $zero, 0x4f8
c000eea2: ext        $a0, $a0, 0x13, 1
c000eea6: lw         $a0, 0x40($s7)
c000eeaa: ext        $a0, $a0, 0x11, 1
c000eeae: bnezc      $a0, -0x392
c000eeb2: lw         $a1, 0x38($s7)
c000eeb6: andi       $a1, $a1, 0x200
c000eeba: beqz       $a1, -0x39e
c000eebe: move       $a0, $zero
c000eec0: b16        -0x396
c000eec2: lw         $v1, 0xb8($sp)
c000eec6: sw         $s5, 0x10($sp)
c000eec8: lui        $a0, 0x7004
c000eecc: movep      $a1, $a2, $s2, $s4
c000eece: jal        0x24d8
c000eed2: addiu      $a0, $a0, 0x5022
c000eed6: lw         $v0, 0x160($s7)
c000eeda: andi16     $a0, $v0, 2
c000eedc: bnezc      $a0, -0x85c
c000eee0: lw         $a0, -0x1540($gp)
c000eee4: andi16     $a0, $a0, 0x80
c000eee6: beqz       $a0, -0x778
c000eeea: lw         $a0, -0x1544($gp)
c000eeee: lw         $a2, -0x1078($gp)
c000eef2: lui        $a0, 0x7002
c000eef6: addiu      $a0, $a0, 0x5002
c000eefa: jals       0x2088
c000eefe: move       $a1, $s4
c000ef00: b          -0x796
c000ef04: lw         $v0, 0x160($s7)
c000ef08: lw         $a0, 0x8c($s7)
c000ef0c: andi16     $a0, $a0, 3
c000ef0e: bne        $a0, $a1, -0x52e
c000ef12: nop        
c000ef14: lw         $a3, 0x1550($a2)
c000ef18: lw         $a0, 0x74($s4)
c000ef1c: lui        $a1, 0xf000
c000ef20: addiu      $a1, $a1, 0x3fff
c000ef24: and16      $a3, $a1
c000ef26: sll        $a0, $a0, 0xe
c000ef2a: or16       $a3, $a0
c000ef2c: sw         $a3, 0x1550($a2)
c000ef30: lw         $a3, 0x1558($a2)
c000ef34: and16      $a3, $a1
c000ef36: or16       $a3, $a0
c000ef38: sw         $a3, 0x1558($a2)
c000ef3c: lw         $a3, 0x1560($a2)
c000ef40: and16      $a3, $a1
c000ef42: or16       $a3, $a0
c000ef44: sw         $a3, 0x1560($a2)
c000ef48: lw         $a3, 0x1568($a2)
c000ef4c: and16      $a3, $a1
c000ef4e: or16       $a3, $a0
c000ef50: sw         $a3, 0x1568($a2)
c000ef54: lw         $a3, 0x1570($a2)
c000ef58: and16      $a3, $a1
c000ef5a: or16       $a3, $a0
c000ef5c: sw         $a3, 0x1570($a2)
c000ef60: lw         $a3, 0x1578($a2)
c000ef64: and16      $a3, $a1
c000ef66: or16       $a3, $a0
c000ef68: sw         $a3, 0x1578($a2)
c000ef6c: lw         $a3, 0x1580($a2)
c000ef70: and16      $a3, $a1
c000ef72: or16       $a3, $a0
c000ef74: sw         $a3, 0x1580($a2)
c000ef78: lw         $a3, 0x1588($a2)
c000ef7c: and16      $a1, $a3
c000ef7e: or16       $a0, $a1
c000ef80: sw         $a0, 0x1588($a2)
c000ef84: b          -0x5a4
c000ef88: nop        
c000ef8a: li16       $a1, 1
c000ef8c: sw         $a1, 0x1c0($a0)
c000ef90: b          -0x408
c000ef94: lbu        $a0, 0x1c($s2)
c000ef98: movep      $a1, $a2, $s1, $s4
c000ef9a: move       $a2, $zero
c000ef9c: sw         $v0, 0x30($sp)
c000ef9e: sw         $a3, 0x10($sp)
c000efa0: jals       0x12368
c000efa4: move       $a3, $zero
c000efa6: b16        -0x3fe
c000efa8: lw         $v0, 0x30($sp)
c000efaa: lw         $a0, -0x1540($gp)
c000efae: andi16     $a0, $a0, 0x10
c000efb0: bnezc      $a0, 0x5ce
c000efb4: lw         $s0, 0x38($sp)
c000efb6: sw         $v0, 0x30($sp)
c000efb8: jals       0xe418
c000efbc: addiur2    $a0, $s0, 0xc
c000efbe: lui        $a0, 0xcf80
c000efc2: lw         $a1, 0xf08($a0)
c000efc6: lw         $v0, 0x30($sp)
c000efc8: ori        $a1, $a1, 0x10
c000efcc: sw         $a1, 0xf08($a0)
c000efd0: lw16       $a1, ($s0)
c000efd2: sw         $a1, 0x298($a0)
c000efd6: lw16       $a1, 4($s0)
c000efd8: sw         $a1, 0x1c8($a0)
c000efdc: b          -0x440
c000efe0: lw         $a0, -0x1540($gp)
c000efe4: move       $a3, $t6
c000efe6: addiu      $a0, $a0, 0x10c6
c000efea: li16       $a1, 1
c000efec: sw         $t1, 0x7c($sp)
c000efee: sw         $v0, 0x78($sp)
c000eff0: sw         $t7, 0x3c($sp)
c000eff2: swp        $t4, 0x70($sp)
c000eff6: swp        $t2, 0x68($sp)
c000effa: swp        $t8, 0x60($sp)
c000effe: jal        0x22b0
c000f002: sw         $t6, 0x58($sp)
c000f006: lw         $t1, 0x7c($sp)
c000f008: lw         $v0, 0x78($sp)
c000f00a: lw         $t7, 0x3c($sp)
c000f00c: lwp        $t4, 0x70($sp)
c000f010: lwp        $t2, 0x68($sp)
c000f014: lwp        $t8, 0x60($sp)
c000f018: b          -0x58a
c000f01c: lw         $t6, 0x58($sp)
c000f01e: sw         $a1, 0x338($a0)
c000f022: beqzc      $s6, -0x512
c000f026: lw         $a0, 0x74($s4)
c000f02a: sll16      $a0, $a0, 2
c000f02c: addu16     $s0, $s0, $a0
c000f02e: lw16       $a0, ($s0)
c000f030: addiur2    $a0, $a0, 1
c000f032: b          -0x522
c000f036: sw16       $a0, ($s0)
c000f038: addiu      $a0, $a0, 0x1087
c000f03c: move       $a1, $zero
c000f03e: sw         $t1, 0x7c($sp)
c000f040: sw         $v0, 0x78($sp)
c000f042: sw         $t7, 0x3c($sp)
c000f044: sw         $t6, 0x70($sp)
c000f046: swp        $t4, 0x68($sp)
c000f04a: swp        $t2, 0x60($sp)
c000f04e: swp        $t8, 0x58($sp)
c000f052: jals       0x2088
c000f056: move       $a2, $s5
c000f058: lw         $t1, 0x7c($sp)
c000f05a: lw         $v0, 0x78($sp)
c000f05c: lw         $t7, 0x3c($sp)
c000f05e: lwp        $t4, 0x68($sp)
c000f062: lwp        $t2, 0x60($sp)
c000f066: lwp        $t8, 0x58($sp)
c000f06a: b          -0x5bc
c000f06e: lw         $t6, 0x70($sp)
c000f070: andi16     $a2, $a0, 0x80
c000f072: beqz       $a2, 0x236
c000f076: andi       $a2, $a0, 0x100
c000f07a: andi       $a2, $a1, 0x100
c000f07e: ori        $t1, $t8, 0x8002
c000f082: bne        $a2, $zero, 0x324
c000f086: move       $a3, $t9
c000f088: andi       $a2, $a0, 0x100
c000f08c: beqzc      $a2, 0x62c
c000f090: ori        $a1, $t8, 0xc002
c000f094: move       $t8, $a1
c000f096: move       $t9, $a3
c000f098: ext        $a1, $a0, 0x13, 1
c000f09c: beqzc      $a1, 0x1e2
c000f0a0: bne        $v0, $zero, 0x1e2
c000f0a4: lui        $a1, 0xfffd
c000f0a8: lw         $a1, 0x48($s4)
c000f0ac: andi16     $a1, $a1, 8
c000f0ae: beqzc      $a1, 0x1d0
c000f0b2: lui        $a1, 2
c000f0b6: or         $t6, $t6, $a1
c000f0ba: lwp        $a2, 0x140($s7)
c000f0be: swp        $a2, 0x40($sp)
c000f0c2: lwp        $a2, 0x148($s7)
c000f0c6: swp        $a2, 0x48($sp)
c000f0ca: lwp        $a2, 0x150($s7)
c000f0ce: swp        $a2, 0x50($sp)
c000f0d2: b          -0x67c
c000f0d6: ori        $t7, $t7, 0x200
c000f0da: beqz16     $v1, 0xc
c000f0dc: lw         $a0, -0xf90($gp)
c000f0e0: b          -0x486
c000f0e4: sb         $zero, -0xee8($gp)
c000f0e8: lui        $v1, 0xffff
c000f0ec: bne        $a0, $v1, -0x10
c000f0f0: lui        $v1, 0xcf80
c000f0f4: lw         $t0, 0x160($v1)
c000f0f8: lw         $t1, 0x164($v1)
c000f0fc: xor        $a0, $t0, $t1
c000f100: bgez       $a0, 0xa
c000f104: nop        
c000f106: lw         $t0, 0x160($v1)
c000f10a: lw         $t1, 0x164($v1)
c000f10e: lw         $v1, -0xef8($gp)
c000f112: andi       $a3, $t1, 0xffff
c000f116: li16       $a0, 0x14
c000f118: sw         $v0, 0x30($sp)
c000f11a: addiu      $a1, $v1, -2
c000f11e: sltu       $v1, $a1, $v1
c000f122: addu       $a2, $a1, $t0
c000f126: addiur2    $v1, $v1, -1
c000f128: sltu       $a1, $a2, $a1
c000f12c: addu16     $a3, $v1, $a3
c000f12e: jals       0xac24
c000f132: addu16     $a3, $a1, $a3
c000f134: lw         $v0, 0x30($sp)
c000f136: b          -0x4dc
c000f13a: sb         $zero, -0xee8($gp)
c000f13e: lw         $a0, 0x48($s4)
c000f142: andi16     $a0, $a0, 4
c000f144: bne        $a0, $zero, -0x588
c000f148: lui        $a1, 0xcf80
c000f14c: lw         $a0, -0x1540($gp)
c000f150: andi       $a0, $a0, 0x400
c000f154: beqz       $a0, -0x598
c000f158: lw         $a2, 0x34($sp)
c000f15a: lui        $a0, 0x7003
c000f15e: ori        $a0, $a0, 0xb014
c000f162: move       $a1, $s2
c000f164: move       $a3, $s4
c000f166: jal        0x22b0
c000f16a: sw         $v0, 0x30($sp)
c000f16e: b          -0x5b6
c000f172: lw         $v0, 0x30($sp)
c000f174: lbu        $a0, 0x1c($s2)
c000f178: lw         $a2, 8($s7)
c000f17c: lw         $a3, 0xc($s3)
c000f180: lw         $a1, 0xc($s7)
c000f184: lw         $t2, 0x90($s2)
c000f188: lw         $t1, 0x20($s2)
c000f18c: sltu       $a0, $zero, $a0
c000f190: sw         $a2, 0x24($sp)
c000f192: lw         $a2, 0x34($sp)
c000f194: sw         $v0, 0x10($sp)
c000f196: sw         $a0, 0x14($sp)
c000f198: sw         $a3, 0x20($sp)
c000f19a: sw         $a1, 0x28($sp)
c000f19c: sw         $t2, 0x18($sp)
c000f19e: sw         $t1, 0x1c($sp)
c000f1a0: lui        $a0, 0x700a
c000f1a4: addiu      $a0, $a0, 0x1078
c000f1a8: move       $a1, $s2
c000f1aa: move       $a3, $s4
c000f1ac: jal        0x2880
c000f1b0: sw         $v0, 0x30($sp)
c000f1b4: b          -0x576
c000f1b8: lw         $v0, 0x30($sp)
c000f1ba: bnez16     $v1, 0x16
c000f1bc: lw         $a0, 0x160($s7)
c000f1c0: bne        $t1, $zero, 0x4e
c000f1c4: lui        $a1, 2
c000f1c8: ext        $a1, $a0, 0x13, 1
c000f1cc: bnez16     $a1, 0x44
c000f1ce: lui        $a1, 2
c000f1d2: andi16     $a1, $a0, 0x80
c000f1d4: beqz       $a1, 0xb8
c000f1d8: andi       $a1, $a0, 0x100
c000f1dc: lw         $a1, -0x1540($gp)
c000f1e0: lui        $a3, 8
c000f1e4: addiur2    $a3, $a3, 4
c000f1e6: or         $a3, $t8, $a3
c000f1ea: andi       $a2, $a1, 0x100
c000f1ee: bne        $a2, $zero, 0x10c
c000f1f2: move       $s5, $t9
c000f1f4: andi       $a2, $a0, 0x100
c000f1f8: beqz       $a2, 0x4b0
c000f1fc: lui        $a2, 0xc
c000f200: addiur2    $a2, $a2, 4
c000f202: or         $a2, $t8, $a2
c000f206: move       $t8, $a2
c000f208: move       $t9, $s5
c000f20a: b          -0x7bc
c000f20e: addiu      $s5, $zero, 0x20
c000f212: b16        -0x42
c000f214: or         $t6, $t6, $a1
c000f218: lw         $a0, 0x160($s7)
c000f21c: andi16     $a0, $a0, 1
c000f21e: beqzc      $a0, -0x9be
c000f222: lwp        $a0, 0x10($t2)
c000f226: sw         $a0, 0xfa8($v0)
c000f22a: sw         $a1, 0xfac($v0)
c000f22e: b          -0x9be
c000f232: nop        
c000f234: lw         $v1, 0x30($sp)
c000f236: bnezc      $v1, 0x360
c000f23a: lw         $a0, 0x40($s7)
c000f23e: ext        $a0, $a0, 0x11, 1
c000f242: bnezc      $a0, -0xa1e
c000f246: lw         $a0, 0x38($s7)
c000f24a: andi       $a0, $a0, 0x200
c000f24e: beqzc      $a0, -0xa2a
c000f252: lw         $a0, 0x48($s4)
c000f256: andi16     $a0, $a0, 0x40
c000f258: bnezc      $a0, 0x1e8
c000f25c: lw         $v0, 0xa0($s4)
c000f260: lw         $a1, 0xa4($s4)
c000f264: subu       $a0, $v0, $t3
c000f268: sltu       $v0, $v0, $a0
c000f26c: subu16     $a3, $a1, $v0
c000f26e: lui        $v0, 0xcf80
c000f272: sw         $a0, 0xf20($v0)
c000f276: sw         $a3, 0xf24($v0)
c000f27a: b          -0xa2a
c000f27e: lw         $a0, 0x50($t2)
c000f282: lui        $a1, 0xfffd
c000f286: ori        $a1, $a1, 0xffff
c000f28a: b16        -0x1d2
c000f28c: and        $t6, $t6, $a1
c000f290: bne        $a1, $zero, 0xae
c000f294: lw         $a1, -0x1540($gp)
c000f298: andi16     $v1, $a1, 2
c000f29a: bnezc      $v1, 0x3ca
c000f29e: lw         $a1, 0x30($sp)
c000f2a0: beqz       $a1, -0x84a
c000f2a4: move       $s5, $zero
c000f2a6: b16        -0x20c
c000f2a8: ext        $a1, $a0, 0x13, 1
c000f2ac: bne        $a2, $zero, 0x148
c000f2b0: ori        $t1, $t8, 0x4002
c000f2b4: beqz       $v1, -0x21c
c000f2b8: ext        $a1, $a0, 0x13, 1
c000f2bc: lui        $a0, 0x7000
c000f2c0: sw         $v0, 0x68($sp)
c000f2c2: sw         $t7, 0x60($sp)
c000f2c4: sw         $t6, 0x58($sp)
c000f2c6: swp        $t4, 0x50($sp)
c000f2ca: swp        $t2, 0x48($sp)
c000f2ce: swp        $t8, 0x40($sp)
c000f2d2: jal        0x1c98
c000f2d6: addiu      $a0, $a0, 0x1030
c000f2da: lw         $a1, -0x1540($gp)
c000f2de: lw         $a0, 0x160($s7)
c000f2e2: lw         $v0, 0x68($sp)
c000f2e4: lw         $t7, 0x60($sp)
c000f2e6: andi16     $v1, $a1, 2
c000f2e8: lwp        $t4, 0x50($sp)
c000f2ec: lwp        $t2, 0x48($sp)
c000f2f0: lwp        $t8, 0x40($sp)
c000f2f4: b16        -0x25e
c000f2f6: lw         $t6, 0x58($sp)
c000f2f8: b          -0x5a8
c000f2fc: li16       $a0, 0x11
c000f2fe: lui        $a0, 0x7002
c000f302: move       $a1, $t3
c000f304: addiu      $a0, $a0, 0x6011
c000f308: sw         $a3, 0x78($sp)
c000f30a: sw         $v0, 0x3c($sp)
c000f30c: sw         $t7, 0x70($sp)
c000f30e: sw         $t6, 0x68($sp)
c000f310: swp        $t4, 0x60($sp)
c000f314: swp        $t2, 0x58($sp)
c000f318: jals       0x2088
c000f31c: move       $a2, $t2
c000f31e: lw         $a0, 0x160($s7)
c000f322: lwp        $t2, 0x58($sp)
c000f326: lwp        $t4, 0x60($sp)
c000f32a: lw         $t6, 0x68($sp)
c000f32c: andi       $a1, $a0, 0x100
c000f330: lw         $t7, 0x70($sp)
c000f332: lw         $v0, 0x3c($sp)
c000f334: beqz       $a1, 0x370
c000f338: lw         $a3, 0x78($sp)
c000f33a: move       $t8, $a3
c000f33c: move       $t9, $s5
c000f33e: lw         $a1, -0x1540($gp)
c000f342: lui        $a2, 4
c000f346: addiur2    $a2, $a2, 4
c000f348: or         $a2, $t8, $a2
c000f34c: andi       $a3, $a1, 0x100
c000f350: beqz       $a3, -0x14a
c000f354: move       $t8, $a2
c000f356: lui        $a0, 0x7002
c000f35a: move       $a1, $t5
c000f35c: addiu      $a0, $a0, 0x6012
c000f360: move       $a2, $t4
c000f362: sw         $v0, 0x78($sp)
c000f364: sw         $t7, 0x3c($sp)
c000f366: sw         $t6, 0x70($sp)
c000f368: swp        $t2, 0x68($sp)
c000f36c: swp        $t8, 0x60($sp)
c000f370: swp        $t4, 0x58($sp)
c000f374: jal        0x2088
c000f378: addiu      $s5, $zero, 0x20
c000f37c: lw         $a1, -0x1540($gp)
c000f380: lw         $a0, 0x160($s7)
c000f384: lwp        $t4, 0x58($sp)
c000f388: lwp        $t8, 0x60($sp)
c000f38c: lwp        $t2, 0x68($sp)
c000f390: lw         $t6, 0x70($sp)
c000f392: lw         $t7, 0x3c($sp)
c000f394: b          -0x946
c000f398: lw         $v0, 0x78($sp)
c000f39a: bne        $a0, $zero, -0x4f8
c000f39e: lw         $v1, 0xb8($sp)
c000f3a2: b          -0x876
c000f3a6: lui        $a1, 0xcf80
c000f3aa: lui        $a0, 0x7002
c000f3ae: move       $a1, $t3
c000f3b0: addiu      $a0, $a0, 0x6013
c000f3b4: move       $a2, $t2
c000f3b6: sw         $t1, 0x68($sp)
c000f3b8: sw         $v0, 0x60($sp)
c000f3ba: sw         $t7, 0x58($sp)
c000f3bc: sw         $t6, 0x50($sp)
c000f3be: swp        $t4, 0x48($sp)
c000f3c2: swp        $t2, 0x40($sp)
c000f3c6: jal        0x2088
c000f3ca: sw         $t9, 0x70($sp)
c000f3ce: lw         $a0, 0x160($s7)
c000f3d2: lwp        $t2, 0x40($sp)
c000f3d6: lwp        $t4, 0x48($sp)
c000f3da: lw         $t6, 0x50($sp)
c000f3dc: andi       $a1, $a0, 0x100
c000f3e0: lw         $t7, 0x58($sp)
c000f3e2: lw         $v0, 0x60($sp)
c000f3e4: lw         $t1, 0x68($sp)
c000f3e6: beqz       $a1, 0x2ce
c000f3ea: lw         $a3, 0x70($sp)
c000f3ec: lw         $a1, -0x1540($gp)
c000f3f0: move       $t8, $t1
c000f3f2: move       $t9, $a3
c000f3f4: ori        $t1, $t8, 0x4002
c000f3f8: andi       $a2, $a1, 0x100
c000f3fc: move       $t8, $t1
c000f3fe: beqz       $a2, -0x36a
c000f402: andi16     $v1, $a1, 2
c000f404: lui        $a0, 0x7002
c000f408: move       $a1, $t5
c000f40a: addiu      $a0, $a0, 0x6014
c000f40e: sw         $v0, 0x68($sp)
c000f410: sw         $t7, 0x60($sp)
c000f412: sw         $t6, 0x58($sp)
c000f414: swp        $t2, 0x50($sp)
c000f418: swp        $t8, 0x48($sp)
c000f41c: swp        $t4, 0x40($sp)
c000f420: jals       0x2088
c000f424: move       $a2, $t4
c000f426: lw         $a1, -0x1540($gp)
c000f42a: lw         $a0, 0x160($s7)
c000f42e: lwp        $t4, 0x40($sp)
c000f432: lwp        $t8, 0x48($sp)
c000f436: andi16     $v1, $a1, 2
c000f438: lwp        $t2, 0x50($sp)
c000f43c: lw         $t6, 0x58($sp)
c000f43e: lw         $t7, 0x60($sp)
c000f440: b16        -0x3aa
c000f442: lw         $v0, 0x68($sp)
c000f444: movn       $a1, $v0, $a1
c000f448: lw16       $v0, 0x2c($a1)
c000f44a: lw         $t6, 0xa0($s4)
c000f44e: lw         $a1, 0xa4($s4)
c000f452: lw16       $a3, 8($s1)
c000f454: ext        $a0, $v0, 0x12, 9
c000f458: li16       $v0, 3
c000f45a: divu       $zero, $a2, $a0
c000f45e: teq        $a0, $zero, 7
c000f462: sw         $v0, 0x10($sp)
c000f464: sll16      $v0, $a0, 2
c000f466: addu16     $v0, $v0, $a0
c000f468: lw         $t5, 0x74($s4)
c000f46c: sll        $s5, $t3, 1
c000f470: subu       $a0, $t6, $s5
c000f474: sw         $zero, 0x1c($sp)
c000f476: addius5    $t5, 3
c000f478: mflo       $t4
c000f47a: mul        $t5, $t5, $t3
c000f47e: mul        $t4, $v0, $t4
c000f482: li16       $v0, 1
c000f484: sw         $v0, 0x18($sp)
c000f486: sltu       $t6, $t6, $a0
c000f48a: sw         $t5, 0x14($sp)
c000f48c: addius5    $t4, 3
c000f48e: srl        $t4, $t4, 2
c000f492: subu       $a1, $a1, $t6
c000f496: move       $a2, $s1
c000f498: addiur2    $a3, $a3, 1
c000f49a: sw         $t2, 0x58($sp)
c000f49c: sw         $t1, 0x50($sp)
c000f49e: sw         $t3, 0x48($sp)
c000f4a0: jal        0xdd5c
c000f4a4: sw         $t4, 0x40($sp)
c000f4a8: lw         $t1, 0x50($sp)
c000f4aa: beqz       $v0, 0x96
c000f4ae: lw         $t2, 0x58($sp)
c000f4b0: lw         $a0, 0x74($s4)
c000f4b4: lw         $t3, 0x48($sp)
c000f4b6: lw         $a2, 0x160($s7)
c000f4ba: lw         $t4, 0x40($sp)
c000f4bc: addius5    $a0, 2
c000f4be: mul        $v1, $a0, $t3
c000f4c2: ext        $a2, $a2, 0x17, 1
c000f4c6: addu       $a1, $v0, $t3
c000f4ca: bne        $a2, $zero, 0xda
c000f4ce: addu16     $a0, $v1, $v0
c000f4d0: beqz       $t4, 0x62
c000f4d4: move       $a2, $zero
c000f4d6: lui        $t6, 1
c000f4da: lui        $t5, 0x100
c000f4de: lw16       $v1, ($a0)
c000f4e0: addiur2    $a0, $a0, 0x14
c000f4e2: addiur2    $v0, $v0, 0x14
c000f4e4: addiur2    $a1, $a1, 0x14
c000f4e6: ori        $t0, $v1, 1
c000f4ea: sw         $t0, -0x14($v0)
c000f4ee: sw         $v1, -0x14($a1)
c000f4f2: addius5    $a2, 5
c000f4f4: sltu       $a3, $a2, $t4
c000f4f8: lw         $v1, -0x10($a0)
c000f4fc: ori        $t0, $v1, 0x100
c000f500: sw         $v1, -0x10($v0)
c000f504: sw         $t0, -0x10($a1)
c000f508: lw         $v1, -0xc($a0)
c000f50c: or         $t0, $v1, $t6
c000f510: sw         $t0, -0xc($v0)
c000f514: sw         $v1, -0xc($a1)
c000f518: lw         $v1, -8($a0)
c000f51c: or         $t0, $v1, $t5
c000f520: sw         $v1, -8($v0)
c000f524: sw         $t0, -8($a1)
c000f528: lw         $v1, -4($a0)
c000f52c: sw         $v1, -4($v0)
c000f530: bnez16     $a3, -0x54
c000f532: sw         $v1, -4($a1)
c000f536: sw         $t2, 0x48($sp)
c000f538: jal        0xde34
c000f53c: sw         $t1, 0x40($sp)
c000f540: lw         $t1, 0x40($sp)
c000f542: lw         $t2, 0x48($sp)
c000f544: lw         $v0, 0xa0($s4)
c000f548: lw         $a2, 0xa4($s4)
c000f54c: subu       $s5, $v0, $s5
c000f550: sltu       $v0, $v0, $s5
c000f554: subu16     $a1, $a2, $v0
c000f556: lui        $v0, 0xcf80
c000f55a: sw         $s5, 0xf20($v0)
c000f55e: sw         $a1, 0xf24($v0)
c000f562: b          -0xd12
c000f566: lw         $a0, 0x50($t2)
c000f56a: lw         $v0, -0x1078($gp)
c000f56e: movep      $a1, $a2, $s1, $s4
c000f570: li16       $a3, 1
c000f572: jal        0x12368
c000f576: sw         $v0, 0x10($sp)
c000f57a: b          -0xed4
c000f57e: lw         $v0, -0x1540($gp)
c000f582: lui        $a0, 0x7001
c000f586: addiu      $a0, $a0, 0x3008
c000f58a: move       $a1, $s2
c000f58c: jal        0x1e90
c000f590: sw         $v0, 0x30($sp)
c000f594: b          -0x5e4
c000f598: lw         $v0, 0x30($sp)
c000f59a: ext        $a3, $a3, 0x13, 1
c000f59e: bnezc      $a3, -0x368
c000f5a2: b16        -0x34e
c000f5a4: lw         $a0, 0x48($s4)
c000f5a8: beqz       $t4, -0x76
c000f5ac: move       $a2, $zero
c000f5ae: lui        $t5, 1
c000f5b2: lui        $t3, 0x100
c000f5b6: lw16       $v1, ($a0)
c000f5b8: addiu      $a0, $a0, 0x28
c000f5bc: addiu      $v0, $v0, 0x28
c000f5c0: addiu      $a1, $a1, 0x28
c000f5c4: ori        $t0, $v1, 1
c000f5c8: sw         $t0, -0x28($v0)
c000f5cc: sw         $v1, -0x28($a1)
c000f5d0: addiu      $a2, $a2, 0xa
c000f5d4: sltu       $a3, $a2, $t4
c000f5d8: lw         $v1, -0x24($a0)
c000f5dc: ori        $t0, $v1, 0x100
c000f5e0: sw         $t0, -0x24($v0)
c000f5e4: sw         $v1, -0x24($a1)
c000f5e8: lw         $v1, -0x20($a0)
c000f5ec: or         $t0, $v1, $t5
c000f5f0: sw         $t0, -0x20($v0)
c000f5f4: sw         $v1, -0x20($a1)
c000f5f8: lw         $v1, -0x1c($a0)
c000f5fc: or         $t0, $v1, $t3
c000f600: sw         $t0, -0x1c($v0)
c000f604: sw         $v1, -0x1c($a1)
c000f608: lw         $v1, -0x18($a0)
c000f60c: sw         $v1, -0x18($v0)
c000f610: sw         $v1, -0x18($a1)
c000f614: lw         $v1, -0x14($a0)
c000f618: ori        $t0, $v1, 1
c000f61c: sw         $v1, -0x14($v0)
c000f620: sw         $t0, -0x14($a1)
c000f624: lw         $v1, -0x10($a0)
c000f628: ori        $t0, $v1, 0x100
c000f62c: sw         $v1, -0x10($v0)
c000f630: sw         $t0, -0x10($a1)
c000f634: lw         $v1, -0xc($a0)
c000f638: or         $t0, $v1, $t5
c000f63c: sw         $v1, -0xc($v0)
c000f640: sw         $t0, -0xc($a1)
c000f644: lw         $v1, -8($a0)
c000f648: or         $t0, $v1, $t3
c000f64c: sw         $v1, -8($v0)
c000f650: sw         $t0, -8($a1)
c000f654: lw         $v1, -4($a0)
c000f658: sw         $v1, -4($v0)
c000f65c: bne        $a3, $zero, -0xaa
c000f660: sw         $v1, -4($a1)
c000f664: b16        -0x12e
c000f666: sw         $t2, 0x48($sp)
c000f668: lui        $a0, 0x7000
c000f66c: addiu      $a0, $a0, 0x102f
c000f670: sw         $v0, 0x78($sp)
c000f672: sw         $t7, 0x3c($sp)
c000f674: sw         $t6, 0x70($sp)
c000f676: swp        $t4, 0x68($sp)
c000f67a: swp        $t2, 0x60($sp)
c000f67e: swp        $t8, 0x58($sp)
c000f682: jal        0x1c98
c000f686: addu       $s5, $zero, $zero
c000f68a: lw         $a1, -0x1540($gp)
c000f68e: lw         $a0, 0x160($s7)
c000f692: lwp        $t8, 0x58($sp)
c000f696: lwp        $t2, 0x60($sp)
c000f69a: lwp        $t4, 0x68($sp)
c000f69e: lw         $t6, 0x70($sp)
c000f6a0: lw         $t7, 0x3c($sp)
c000f6a2: b          -0xc54
c000f6a6: lw         $v0, 0x78($sp)
c000f6a8: lw         $a1, -0x1540($gp)
c000f6ac: move       $t9, $s5
c000f6ae: move       $t8, $a3
c000f6b0: b          -0xc62
c000f6b4: addiu      $s5, $zero, 0x20
c000f6b8: lw         $a1, -0x1540($gp)
c000f6bc: move       $t8, $t1
c000f6be: move       $t9, $a3
c000f6c0: b          -0x62c
c000f6c4: andi16     $v1, $a1, 2
c000f6c6: nop        
c000f6c8: lw         $v0, -0x1494($gp)
c000f6cc: addiusp    -0x18
c000f6ce: swm16      $s0, $ra, 0x10($sp)
c000f6d0: andi16     $v0, $v0, 1
c000f6d2: beqz16     $v0, 0x4c
c000f6d4: lw         $s0, -0x12f8($gp)
c000f6d8: lui        $v0, 0xcf80
c000f6dc: lw         $v0, 0xf08($v0)
c000f6e0: li16       $v1, 3
c000f6e2: andi16     $v0, $v0, 3
c000f6e4: beq        $v0, $v1, 0x38
c000f6e8: lbu        $v0, -0x12b8($gp)
c000f6ec: bnez16     $v0, 0x32
c000f6ee: lw         $v1, -0x10c4($gp)
c000f6f2: li16       $v0, 4
c000f6f4: beq        $v1, $v0, 0x28
c000f6f8: lw         $v0, -0x1540($gp)
c000f6fc: andi16     $v0, $v0, 0x10
c000f6fe: bnez16     $v0, 0x24
c000f700: lui        $a0, 0x7000
c000f704: lw         $v0, -0x1538($gp)
c000f708: ext        $v0, $v0, 0x10, 1
c000f70c: bnez16     $v0, 0x24
c000f70e: lw         $a1, -0x12fc($gp)
c000f712: li16       $v0, 1
c000f714: lui        $v1, 0xcf80
c000f718: sw         $v0, 0x1000($v1)
c000f71c: sb         $v0, -0x12b8($gp)
c000f720: lwm16      $s0, $ra, 0x10($sp)
c000f722: jraddiusp  0x18
c000f724: jal        0x1c98
c000f728: addiu      $a0, $a0, 0x300b
c000f72c: b16        -0x26
c000f72e: lw         $v0, -0x1538($gp)
c000f732: lw         $a3, -0x12f0($gp)
c000f736: li16       $a0, 0x30
c000f738: jals       0x3fe4
c000f73c: move       $a2, $s0
c000f73e: b16        -0x2c
c000f740: li16       $v0, 1
c000f742: nop        
c000f744: beqzc      $a1, 0x25e
c000f748: addiusp    -0x48
c000f74a: lw         $v1, 0x88($a1)
c000f74e: swm32      $s0, $s1, $s2, $s3, $s4, $s5, $s6, $ra, 0x28($sp)
c000f752: lw         $s3, 0x18($a1)
c000f756: move       $s0, $a2
c000f758: move       $s2, $a0
c000f75a: lw         $a0, -0xdbc($gp)
c000f75e: lw16       $a2, 0x10($a2)
c000f760: move       $s5, $a1
c000f762: lui        $v0, 0xc1ff
c000f766: lw         $a1, 0xa8($s0)
c000f76a: ori        $v0, $v0, 0xfffc
c000f76e: and        $s1, $v1, $v0
c000f772: and        $v0, $s3, $v0
c000f776: movz       $v0, $zero, $s3
c000f77a: andi16     $a0, $a0, 1
c000f77c: move       $s4, $a3
c000f77e: movz       $s1, $zero, $v1
c000f782: move       $s3, $v0
c000f784: sw         $a2, 0xc($s2)
c000f788: sw         $a1, 0x10($s2)
c000f78c: bne        $a0, $zero, 0x228
c000f790: lw         $s6, 0x4c($s0)
c000f794: lw         $v0, -0x1544($gp)
c000f798: andi       $v1, $v0, 0x800
c000f79c: bne        $v1, $zero, 0x208
c000f7a0: andi16     $v0, $v0, 0x10
c000f7a2: bnez16     $v0, 0x1a
c000f7a4: lui        $a1, 0xcf80
c000f7a8: lw16       $a0, ($a1)
c000f7aa: lui        $v0, 0xffcf
c000f7ae: ori        $v0, $v0, 0xffff
c000f7b2: and        $v1, $a0, $v0
c000f7b6: lui        $v0, 0x10
c000f7ba: or16       $v0, $v1
c000f7bc: sw16       $v0, ($a1)
c000f7be: lw         $a2, 0xa8($s0)
c000f7c2: move       $a0, $s1
c000f7c4: li16       $a1, 3
c000f7c6: jals       0x50b0
c000f7ca: andi16     $a2, $a2, 1
c000f7cc: beqz       $v0, 0x1b6
c000f7d0: lui        $a0, 0xcf80
c000f7d4: lw16       $a2, 0x18($s0)
c000f7d6: lwp        $v0, 0x58($s0)
c000f7da: andi       $a1, $s6, 3
c000f7de: sw         $a2, 0xf88($a0)
c000f7e2: sw         $v0, 0x6a0($a0)
c000f7e6: sw         $v1, 0x6a4($a0)
c000f7ea: lwp        $v0, 0x60($s0)
c000f7ee: sw         $v0, 0x6a8($a0)
c000f7f2: sw         $v1, 0x6ac($a0)
c000f7f6: lwp        $v0, 0x68($s0)
c000f7fa: sw         $v0, 0x6b8($a0)
c000f7fe: li16       $v0, 2
c000f800: sw         $v1, 0x6bc($a0)
c000f804: sw         $s6, 0xf08($a0)
c000f808: beq        $a1, $v0, 0x1f0
c000f80c: nop        
c000f80e: lw16       $v1, 0x1c($s0)
c000f810: lui        $v0, 0xcf80
c000f814: move       $s1, $zero
c000f816: li16       $a0, 0x20
c000f818: sw         $v1, 0x4070($v0)
c000f81c: lw16       $v1, 0x20($s0)
c000f81e: sw         $v1, 0x4078($v0)
c000f822: lw16       $v1, 0x24($s0)
c000f824: sw         $v1, 0x4080($v0)
c000f828: lw16       $v1, 0x28($s0)
c000f82a: sw         $v1, 0x4088($v0)
c000f82e: lw16       $v1, 0x2c($s0)
c000f830: sw         $v1, 0x4090($v0)
c000f834: lw16       $v1, 0x30($s0)
c000f836: sw         $v1, 0xf18($v0)
c000f83a: lw16       $v1, 0x34($s0)
c000f83c: sw         $v1, 0xf10($v0)
c000f840: lw16       $v1, 0x1c($s0)
c000f842: lw         $s6, 0x38($s0)
c000f846: b16        0xc
c000f848: ext        $a2, $v1, 3, 0x12
c000f84c: beq        $s1, $a0, 0x14
c000f850: lw         $v0, -0x1540($gp)
c000f854: srlv       $v0, $a2, $s1
c000f858: andi16     $v0, $v0, 1
c000f85a: bnez16     $v0, -0x10
c000f85c: addiur2    $s1, $s1, 1
c000f85e: addiur2    $s1, $s1, -1
c000f860: lw         $v0, -0x1540($gp)
c000f864: andi16     $v0, $v0, 2
c000f866: bne        $v0, $zero, 0x226
c000f86a: lui        $a0, 0x7003
c000f86e: sltiu      $v0, $s1, 8
c000f872: li16       $v1, 7
c000f874: movn       $v1, $s1, $v0
c000f878: lw         $v0, -0x1540($gp)
c000f87c: lui        $a0, 0xcf80
c000f880: sw         $v1, 0xfd8($a0)
c000f884: andi16     $v0, $v0, 2
c000f886: bne        $v0, $zero, 0x162
c000f88a: lui        $a0, 0x7002
c000f88e: lui        $v1, 0xcf80
c000f892: sw         $s6, 0xf38($v1)
c000f896: lw16       $v0, 0x3c($s0)
c000f898: sw         $v0, 0xf30($v1)
c000f89c: lw16       $v0, 0x3c($s0)
c000f89e: andi16     $v0, $v0, 3
c000f8a0: bne        $v0, $zero, 0xe8
c000f8a4: lui        $a0, 0x8888
c000f8a8: lw         $v1, 0x40($s0)
c000f8ac: lui        $v0, 0xcf80
c000f8b0: movep      $a1, $a2, $zero, $zero
c000f8b2: sw         $a0, 0xf48($v0)
c000f8b6: sw         $a1, 0xf4c($v0)
c000f8ba: lwp        $a0, 0x78($s0)
c000f8be: sw         $v1, 0x628($v0)
c000f8c2: lw         $v1, 0x44($s0)
c000f8c6: sw         $v1, 0x618($v0)
c000f8ca: lw         $v1, 0x48($s0)
c000f8ce: sw         $v1, 0x620($v0)
c000f8d2: sw         $a0, 0x1510($v0)
c000f8d6: sw         $a1, 0x1514($v0)
c000f8da: lwp        $a2, 0x80($s0)
c000f8de: sw         $a2, 0x1550($v0)
c000f8e2: sw         $a3, 0x1554($v0)
c000f8e6: lwp        $a2, 0x88($s0)
c000f8ea: sw         $a2, 0x1518($v0)
c000f8ee: sw         $a3, 0x151c($v0)
c000f8f2: lwp        $a2, 0x90($s0)
c000f8f6: sw         $a2, 0x1558($v0)
c000f8fa: sw         $a3, 0x155c($v0)
c000f8fe: lwp        $a2, 0x98($s0)
c000f902: sw         $a2, 0x1520($v0)
c000f906: sw         $a3, 0x1524($v0)
c000f90a: lwp        $a2, 0xa0($s0)
c000f90e: sw         $a2, 0x1560($v0)
c000f912: sw         $a3, 0x1564($v0)
c000f916: sw         $zero, 0x388($v0)
c000f91a: lw         $v0, 0x1c($s5)
c000f91e: andi16     $v0, $v0, 1
c000f920: bne        $v0, $zero, 0xa0
c000f924: lw         $v0, -0x1540($gp)
c000f928: andi16     $v0, $v0, 2
c000f92a: bnezc      $v0, 0xf4
c000f92e: lw         $v0, -0x153c($gp)
c000f932: andi       $v1, $v0, 0x400
c000f936: bne        $v1, $zero, 0x11e
c000f93a: lui        $a1, 0xcf80
c000f93e: ext        $v0, $v0, 0x12, 1
c000f942: bne        $v0, $zero, 0x13e
c000f946: lw         $v0, -0xf94($gp)
c000f94a: lui        $a0, 0xcf80
c000f94e: li16       $v0, 1
c000f950: sw         $v0, 0xf00($a0)
c000f954: lw         $v0, 0x160($a0)
c000f958: lw         $v1, 0x164($a0)
c000f95c: xor        $a1, $v0, $v1
c000f960: bgez       $a1, 0xc
c000f964: andi16     $v1, $v1, 0xffff
c000f966: lw         $v0, 0x160($a0)
c000f96a: lw         $v1, 0x164($a0)
c000f96e: andi16     $v1, $v1, 0xffff
c000f970: swp        $v0, 0x30($s2)
c000f974: li16       $a0, 1
c000f976: lui        $v0, 0xcf80
c000f97a: sb         $a0, 0x2c($s2)
c000f97e: sb         $a0, -0xef4($gp)
c000f982: sw         $zero, 0xb00($v0)
c000f986: lwm32      $s0, $s1, $s2, $s3, $s4, $s5, $s6, $ra, 0x28($sp)
c000f98a: jraddiusp  0x48
c000f98c: lui        $a1, 0x8888
c000f990: ori        $a0, $a0, 0x8888
c000f994: ori        $a1, $a1, 0x8888
c000f998: sw         $a0, 0xfa8($v1)
c000f99c: sw         $a1, 0xfac($v1)
c000f9a0: b16        -0xf6
c000f9a2: lw         $v1, 0x40($s0)
c000f9a6: jrc        $ra
c000f9a8: jals       0xdc70
c000f9ac: move       $a0, $s5
c000f9ae: beqz16     $v0, -0x2a
c000f9b0: lw         $v0, -0x1544($gp)
c000f9b4: b16        -0x214
c000f9b6: andi16     $v0, $v0, 0x10
c000f9b8: jals       0xa28c
c000f9bc: nop        
c000f9be: b16        -0x228
c000f9c0: lw         $v0, -0x1544($gp)
c000f9c4: andi16     $v0, $v0, 0x10
c000f9c6: bne        $v0, $zero, 0x124
c000f9ca: lui        $a0, 0x7001
c000f9ce: jal        0xe418
c000f9d2: addiu      $a0, $s3, 0xc
c000f9d6: lui        $v1, 0xcf80
c000f9da: lw         $v0, 0xf08($v1)
c000f9de: ori        $v0, $v0, 0x10
c000f9e2: sw         $v0, 0xf08($v1)
c000f9e6: b16        -0xc0
c000f9e8: lw         $v0, -0x1540($gp)
c000f9ec: movep      $a1, $a2, $zero, $s1
c000f9ee: jal        0x2088
c000f9f2: addiu      $a0, $a0, 0x1087
c000f9f6: b16        -0x166
c000f9f8: lui        $v1, 0xcf80
c000f9fc: lwp        $v0, 0x70($s0)
c000fa00: lw         $a1, 0x50($s0)
c000fa04: sw         $v0, 0xf20($a0)
c000fa08: sw         $v1, 0xf24($a0)
c000fa0c: move       $v0, $zero
c000fa0e: addiu      $v1, $zero, 0xe4
c000fa12: sw         $a1, 0xf28($a0)
c000fa16: sw         $v0, 0xfc8($a0)
c000fa1a: sw         $v1, 0xfcc($a0)
c000fa1e: b16        -0x210
c000fa20: lw16       $v1, 0x1c($s0)
c000fa22: lw         $a2, 0x90($s5)
c000fa26: lw         $a1, 0x20($s5)
c000fa2a: lw         $a0, 0xc($s2)
c000fa2e: lw16       $v1, 8($s0)
c000fa30: lw16       $v0, 0xc($s0)
c000fa32: lw         $a3, 0x1c($s5)
c000fa36: sw         $a2, 0x10($sp)
c000fa38: sw         $a1, 0x14($sp)
c000fa3a: sw         $a0, 0x18($sp)
c000fa3c: sw         $v1, 0x1c($sp)
c000fa3e: sw         $v0, 0x20($sp)
c000fa40: lui        $a0, 0x7008
c000fa44: addiu      $a0, $a0, 0x1079
c000fa48: move       $a1, $s5
c000fa4a: move       $a2, $s4
c000fa4c: jals       0x27dc
c000fa50: andi16     $a3, $a3, 1
c000fa52: b16        -0x122
c000fa54: lw         $v0, -0x153c($gp)
c000fa58: lw16       $a0, 8($s0)
c000fa5a: lw         $v0, 0x20($s5)
c000fa5e: lw16       $v1, 0xc($s0)
c000fa60: lw         $a1, 0x6028($a1)
c000fa64: lw         $a2, 0xc($s2)
c000fa68: lw         $a3, 0x90($s5)
c000fa6c: sw         $a0, 0x10($sp)
c000fa6e: sw         $v0, 0x24($sp)
c000fa70: sw         $v1, 0x14($sp)
c000fa72: sw         $s5, 0x18($sp)
c000fa74: sw         $zero, 0x1c($sp)
c000fa76: sw         $zero, 0x20($sp)
c000fa78: jals       0x3b18
c000fa7c: li16       $a0, 0xa
c000fa7e: b16        -0x142
c000fa80: lw         $v0, -0x153c($gp)
c000fa84: beqz16     $v0, 0x1c
c000fa86: lw         $v1, -0xf90($gp)
c000fa8a: b16        -0x142
c000fa8c: sb         $zero, -0xee8($gp)
c000fa90: addiu      $a0, $a0, 0x10c6
c000fa94: li16       $a1, 1
c000fa96: jals       0x22b0
c000fa9a: move       $a3, $s6
c000fa9c: b16        -0x22c
c000fa9e: sltiu      $v0, $s1, 8
c000faa2: lui        $v0, 0xffff
c000faa6: bne        $v1, $v0, -0x20
c000faaa: lui        $v0, 0xcf80
c000faae: lw         $a2, 0x160($v0)
c000fab2: lw         $a3, 0x164($v0)
c000fab6: xor        $v1, $a2, $a3
c000faba: bgez       $v1, 0xa
c000fabe: nop        
c000fac0: lw         $a2, 0x160($v0)
c000fac4: lw         $a3, 0x164($v0)
c000fac8: lw         $v0, -0xef8($gp)
c000facc: andi16     $a1, $a3, 0xffff
c000face: li16       $a0, 0x14
c000fad0: addiu      $v1, $v0, -2
c000fad4: sltu       $v0, $v1, $v0
c000fad8: addu16     $a2, $v1, $a2
c000fada: addiur2    $v0, $v0, -1
c000fadc: sltu       $v1, $a2, $v1
c000fae0: addu16     $a3, $v0, $a1
c000fae2: jals       0xac24
c000fae6: addu16     $a3, $v1, $a3
c000fae8: b16        -0x1a0
c000faea: sb         $zero, -0xee8($gp)
c000faee: addiu      $a0, $a0, 0x300c
c000faf2: jals       0x1e90
c000faf6: move       $a1, $s5
c000faf8: b16        -0x12c
c000fafa: nop        
c000fafc: addiusp    -0x98
c000fafe: lui        $v0, 0xcf80
c000fb02: swm32      $s0, $s1, $s2, $s3, $s4, $s5, $s6, $fp, $ra, 0x70($sp)
c000fb06: lw         $s0, -0x10c4($gp)
c000fb0a: lw         $s1, 0xf08($v0)
c000fb0e: lw         $s6, -0x12f8($gp)
c000fb12: xori       $s0, $s0, 4
c000fb16: andi16     $s1, $s1, 3
c000fb18: beqz       $s6, 0x4de
c000fb1c: sltiu      $s0, $s0, 1
c000fb20: lw         $s7, 4($s6)
c000fb24: lw         $a1, 0x88($s6)
c000fb28: lw         $a0, ($s6)
c000fb2c: lw         $v1, -0x1544($gp)
c000fb30: lui        $v0, 0xc1ff
c000fb34: ori        $v0, $v0, 0xfffc
c000fb38: and        $s2, $a1, $v0
c000fb3c: and        $a2, $a0, $v0
c000fb40: and        $v0, $s7, $v0
c000fb44: movz       $a2, $zero, $a0
c000fb48: movz       $v0, $zero, $s7
c000fb4c: andi16     $v1, $v1, 0x10
c000fb4e: movz       $s2, $zero, $a1
c000fb52: sw         $a2, 0x48($sp)
c000fb54: bnez16     $v1, 0x30
c000fb56: move       $s7, $v0
c000fb58: lw         $v0, -0x1348($gp)
c000fb5c: beqz       $v0, 0x6f8
c000fb60: lui        $t0, 0x20
c000fb64: lui        $v0, 0x3f0f
c000fb68: ori        $v0, $v0, 0xffff
c000fb6c: addiu      $t1, $zero, -0x100
c000fb70: lui        $v1, 0xcf80
c000fb74: lw16       $a2, ($v1)
c000fb76: lw16       $a3, 4($v1)
c000fb78: and16      $v0, $a2
c000fb7a: or         $a0, $v0, $t0
c000fb7e: and        $a1, $t1, $a3
c000fb82: sw16       $a0, ($v1)
c000fb84: sw16       $a1, 4($v1)
c000fb86: lw         $v0, -0x1494($gp)
c000fb8a: andi16     $v0, $v0, 1
c000fb8c: bne        $v0, $zero, 0x606
c000fb90: move       $s3, $zero
c000fb92: bne        $s1, $zero, 0x6d6
c000fb96: lui        $s5, 0xc1ff
c000fb9a: lw         $s1, -0x12f4($gp)
c000fb9e: ori        $s5, $s5, 0xfffc
c000fba2: addu       $s1, $s7, $s1
c000fba6: lw         $s4, 0x14($s1)
c000fbaa: beqz       $s4, 0x72e
c000fbae: and        $s5, $s4, $s5
c000fbb2: move       $s4, $s5
c000fbb4: lw         $v0, 0x160($s1)
c000fbb8: ext        $v1, $v0, 0x16, 1
c000fbbc: bnezc      $v1, 0x722
c000fbc0: bne        $s3, $zero, 0x12
c000fbc4: move       $t1, $zero
c000fbc6: lui        $a0, 0xcf80
c000fbca: lw         $v1, 0x388($a0)
c000fbce: andi16     $v1, $v1, 1
c000fbd0: beqz       $v1, 0x42e
c000fbd4: move       $t1, $zero
c000fbd6: addiu      $t0, $zero, 1
c000fbda: andi16     $v1, $v0, 0x20
c000fbdc: bne        $v1, $zero, 0x804
c000fbe0: li16       $a1, 0x1f
c000fbe2: beqz       $s0, 0x466
c000fbe6: lw         $v1, -0x153c($gp)
c000fbea: ext        $v1, $v1, 0x18, 1
c000fbee: bne        $v1, $zero, 0xc3e
c000fbf2: lui        $v0, 0xcf80
c000fbf6: lw         $v1, -0x1540($gp)
c000fbfa: andi16     $v1, $v1, 2
c000fbfc: bne        $v1, $zero, 0x7ae
c000fc00: lw         $v0, -0x1084($gp)
c000fc04: lui        $v0, 0xcf80
c000fc08: lw         $a0, 0xf48($v0)
c000fc0c: lw         $a1, 0xf4c($v0)
c000fc10: andi16     $a0, $a0, 4
c000fc12: bne        $a0, $zero, 0x5f8
c000fc16: li16       $a0, 1
c000fc18: addiu      $fp, $zero, 8
c000fc1c: bne        $s3, $zero, 0x16
c000fc20: lui        $a3, 0xcf80
c000fc24: bne        $t0, $zero, 0x4c0
c000fc28: addiu      $a0, $zero, 0x1040
c000fc2c: bne        $t1, $zero, 0x60e
c000fc30: move       $a0, $s6
c000fc32: lui        $a3, 0xcf80
c000fc36: lw         $v0, 0xf48($a3)
c000fc3a: lw         $v1, 0xf4c($a3)
c000fc3e: andi16     $v0, $v0, 4
c000fc40: beqzc      $v0, 0x248
c000fc44: lw         $v0, 0xf48($a3)
c000fc48: lw         $v1, 0xf4c($a3)
c000fc4c: lui        $v1, 0x40
c000fc50: and16      $v0, $v1
c000fc52: beqz       $v0, 0x236
c000fc56: lui        $v0, 1
c000fc5a: addiur2    $v0, $v0, 1
c000fc5c: lwp        $a0, 0x158($s1)
c000fc60: sw         $v0, 0xf18($a3)
c000fc64: lui        $v0, 2
c000fc68: sw         $zero, 0xf10($a3)
c000fc6c: sw         $v0, 0xf38($a3)
c000fc70: li16       $v0, 3
c000fc72: sw         $zero, 0xf30($a3)
c000fc76: sw         $v0, 0xf08($a3)
c000fc7a: lui        $v0, 0x48
c000fc7e: ori        $v0, $v0, 5
c000fc82: move       $v1, $zero
c000fc84: sw         $zero, 0xf88($a3)
c000fc88: sw         $a0, 0xf58($a3)
c000fc8c: sw         $a1, 0xf5c($a3)
c000fc90: sw         $v0, 0xf48($a3)
c000fc94: sw         $v1, 0xf4c($a3)
c000fc98: lui        $t8, 0xfff0
c000fc9c: addiu      $t8, $t8, 0x3f
c000fca0: lw         $a0, 0x1510($a3)
c000fca4: addiu      $t9, $zero, -0x4000
c000fca8: lui        $ra, 0xf000
c000fcac: move       $t2, $zero
c000fcae: and        $a0, $a0, $t8
c000fcb2: ori        $a0, $a0, 0x2000
c000fcb6: sw         $a0, 0x1510($a3)
c000fcba: lui        $a0, 0x20
c000fcbe: addiu      $t1, $a0, 0x81
c000fcc2: lw         $a0, 0x1550($a3)
c000fcc6: lw         $a1, 0x1554($a3)
c000fcca: move       $t3, $zero
c000fccc: swp        $t2, 0x50($sp)
c000fcd0: and        $a2, $a0, $t9
c000fcd4: and        $a0, $a1, $ra
c000fcd8: ori        $v0, $a2, 0x81
c000fcdc: or         $v1, $a0, $t1
c000fce0: swp        $t2, 0x58($sp)
c000fce4: swp        $t2, 0x60($sp)
c000fce8: sw         $v0, 0x1550($a3)
c000fcec: sw         $v1, 0x1554($a3)
c000fcf0: move       $v0, $zero
c000fcf2: move       $v1, $zero
c000fcf4: lw         $a0, 0x1518($a3)
c000fcf8: swp        $v0, 0x68($sp)
c000fcfc: addiu      $a1, $zero, 0x4008
c000fd00: addiu      $a2, $zero, 0x4008
c000fd04: and        $a0, $a0, $t8
c000fd08: ori        $a0, $a0, 0x2000
c000fd0c: sw         $a0, 0x1518($a3)
c000fd10: addiu      $a0, $zero, 0x130
c000fd14: lw         $t6, 0x1558($a3)
c000fd18: lw         $t7, 0x155c($a3)
c000fd1c: and        $t0, $t6, $t9
c000fd20: ori        $t0, $t0, 0x81
c000fd24: and        $t6, $t7, $ra
c000fd28: sw         $t0, 0x50($sp)
c000fd2a: or         $t0, $t6, $t1
c000fd2e: sw         $t0, 0x54($sp)
c000fd30: lwp        $t6, 0x50($sp)
c000fd34: sw         $t6, 0x1558($a3)
c000fd38: sw         $t7, 0x155c($a3)
c000fd3c: lw         $t6, 0x1520($a3)
c000fd40: and        $t6, $t6, $t8
c000fd44: ori        $t6, $t6, 0x2000
c000fd48: sw         $t6, 0x1520($a3)
c000fd4c: lw         $t6, 0x1560($a3)
c000fd50: lw         $t7, 0x1564($a3)
c000fd54: and        $t6, $t6, $t9
c000fd58: and        $t7, $t7, $ra
c000fd5c: ori        $t0, $t6, 0x81
c000fd60: sw         $t0, 0x58($sp)
c000fd62: or         $t0, $t7, $t1
c000fd66: sw         $t0, 0x5c($sp)
c000fd68: lwp        $t6, 0x58($sp)
c000fd6c: sw         $t6, 0x1560($a3)
c000fd70: sw         $t7, 0x1564($a3)
c000fd74: lw         $t6, 0x1528($a3)
c000fd78: and        $t6, $t6, $t8
c000fd7c: ori        $t6, $t6, 0x2000
c000fd80: sw         $t6, 0x1528($a3)
c000fd84: lw         $t6, 0x1568($a3)
c000fd88: lw         $t7, 0x156c($a3)
c000fd8c: and        $t6, $t6, $t9
c000fd90: and        $t7, $t7, $ra
c000fd94: ori        $t0, $t6, 0x81
c000fd98: sw         $t0, 0x60($sp)
c000fd9a: or         $t0, $t7, $t1
c000fd9e: sw         $t0, 0x64($sp)
c000fda0: lwp        $t6, 0x60($sp)
c000fda4: sw         $t6, 0x1568($a3)
c000fda8: sw         $t7, 0x156c($a3)
c000fdac: lw         $t6, 0x1530($a3)
c000fdb0: and        $t6, $t6, $t8
c000fdb4: ori        $t6, $t6, 0x2000
c000fdb8: sw         $t6, 0x1530($a3)
c000fdbc: lw         $t6, 0x1570($a3)
c000fdc0: lw         $t7, 0x1574($a3)
c000fdc4: and        $t6, $t6, $t9
c000fdc8: and        $t7, $t7, $ra
c000fdcc: ori        $t4, $t6, 0x81
c000fdd0: or         $t5, $t7, $t1
c000fdd4: sw         $t4, 0x1570($a3)
c000fdd8: sw         $t5, 0x1574($a3)
c000fddc: lw         $t4, 0x1538($a3)
c000fde0: and        $t4, $t4, $t8
c000fde4: ori        $t4, $t4, 0x2000
c000fde8: sw         $t4, 0x1538($a3)
c000fdec: lw         $t4, 0x1578($a3)
c000fdf0: lw         $t5, 0x157c($a3)
c000fdf4: and        $t4, $t4, $t9
c000fdf8: and        $t5, $t5, $ra
c000fdfc: ori        $t2, $t4, 0x81
c000fe00: or         $t3, $t5, $t1
c000fe04: sw         $t2, 0x1578($a3)
c000fe08: sw         $t3, 0x157c($a3)
c000fe0c: lw         $t2, 0x1540($a3)
c000fe10: and        $t2, $t2, $t8
c000fe14: ori        $t2, $t2, 0x2000
c000fe18: sw         $t2, 0x1540($a3)
c000fe1c: lw         $t2, 0x1580($a3)
c000fe20: lw         $t3, 0x1584($a3)
c000fe24: and        $t4, $t2, $t9
c000fe28: ori        $t0, $t4, 0x81
c000fe2c: and        $t2, $t3, $ra
c000fe30: sw         $t0, 0x68($sp)
c000fe32: or         $t0, $t2, $t1
c000fe36: sw         $t0, 0x6c($sp)
c000fe38: lwp        $t2, 0x68($sp)
c000fe3c: sw         $t2, 0x1580($a3)
c000fe40: sw         $t3, 0x1584($a3)
c000fe44: lw         $t0, 0x1548($a3)
c000fe48: and        $t8, $t0, $t8
c000fe4c: ori        $t8, $t8, 0x2000
c000fe50: sw         $t8, 0x1548($a3)
c000fe54: lw         $t2, 0x1588($a3)
c000fe58: lw         $t3, 0x158c($a3)
c000fe5c: and        $t9, $t2, $t9
c000fe60: ori        $v0, $t9, 0x81
c000fe64: and        $ra, $t3, $ra
c000fe68: sw         $v0, 0x1588($a3)
c000fe6c: or         $v1, $ra, $t1
c000fe70: addiu      $v0, $zero, 0x4008
c000fe74: sw         $v1, 0x158c($a3)
c000fe78: sw         $zero, 0x388($a3)
c000fe7c: sw         $v0, 0x138($a3)
c000fe80: li16       $v0, 1
c000fe82: sw         $v0, 0xf00($a3)
c000fe86: jals       0x8860
c000fe8a: nop        
c000fe8c: lw         $v0, 0x48($s5)
c000fe90: andi16     $v0, $v0, 0x20
c000fe92: beqz       $v0, 0xc6
c000fe96: move       $a0, $s5
c000fe98: lw         $v1, -0x10c4($gp)
c000fe9c: li16       $v0, 4
c000fe9e: beq        $v1, $v0, 0xba
c000fea2: lui        $a3, 0xcf80
c000fea6: lw         $t0, 0x1550($a3)
c000feaa: lw         $t1, 0x1554($a3)
c000feae: lw         $v0, 0x1550($a3)
c000feb2: lw         $v1, 0x1554($a3)
c000feb6: lw         $a2, 0x50($s1)
c000feba: andi       $v1, $t1, 0x3fff
c000febe: addiu      $v1, $v1, 0xf
c000fec2: andi       $v0, $v0, 0x3fff
c000fec6: srl16      $v1, $v1, 4
c000fec8: addiu      $v0, $v0, 0xf
c000fecc: sll        $v1, $v1, 0x10
c000fed0: srl16      $v0, $v0, 4
c000fed2: or16       $v0, $v1
c000fed4: lwp        $a0, 0x128($s1)
c000fed8: sw         $a2, 0x620($a3)
c000fedc: sw         $v0, 0xf18($a3)
c000fee0: lui        $v0, 0xfeff
c000fee4: ori        $v0, $v0, 0xffff
c000fee8: lw         $v1, 0x1514($a3)
c000feec: li16       $a2, 8
c000feee: and16      $v0, $v1
c000fef0: sw         $v0, 0x1514($a3)
c000fef4: lui        $v0, 2
c000fef8: sw         $zero, 0xf10($a3)
c000fefc: sw         $v0, 0xf38($a3)
c000ff00: li16       $v0, 3
c000ff02: sw         $zero, 0xf30($a3)
c000ff06: sw         $v0, 0xf08($a3)
c000ff0a: addiu      $v0, $zero, 0x200
c000ff0e: sw         $v0, 0xf88($a3)
c000ff12: sw         $a0, 0x6a0($a3)
c000ff16: sw         $a1, 0x6a4($a3)
c000ff1a: addiu      $a0, $zero, 0x130
c000ff1e: li16       $a1, 8
c000ff20: lwp        $v0, 0x130($s1)
c000ff24: sw         $v0, 0x6a8($a3)
c000ff28: sw         $v1, 0x6ac($a3)
c000ff2c: lwp        $v0, 0x138($s1)
c000ff30: sw         $v0, 0x6b8($a3)
c000ff34: move       $v0, $zero
c000ff36: sw         $v1, 0x6bc($a3)
c000ff3a: sw         $v0, 0xf48($a3)
c000ff3e: move       $v1, $zero
c000ff40: li16       $v0, 8
c000ff42: sw         $v1, 0xf4c($a3)
c000ff46: sw         $zero, 0x388($a3)
c000ff4a: sw         $v0, 0x138($a3)
c000ff4e: li16       $v0, 1
c000ff50: sw         $v0, 0xf00($a3)
c000ff54: jals       0x8860
c000ff58: nop        
c000ff5a: move       $a0, $s5
c000ff5c: jals       0x140c4
c000ff60: move       $a1, $s3
c000ff62: lw         $v0, -0x1540($gp)
c000ff66: andi16     $v1, $v0, 0x40
c000ff68: bne        $v1, $zero, 0x4a6
c000ff6c: move       $a0, $s2
c000ff6e: andi16     $v0, $v0, 0x80
c000ff70: bne        $v0, $zero, 0x488
c000ff74: lw         $a2, -0x1078($gp)
c000ff78: lui        $v0, 0xcf80
c000ff7c: sw         $fp, 0x138($v0)
c000ff80: bnezc      $s3, 0x34e
c000ff84: lw         $v1, 0x80($s5)
c000ff88: lw         $a2, 0x78($s5)
c000ff8c: lui        $v0, 0xc1ff
c000ff90: ori        $v0, $v0, 0xfffc
c000ff94: and16      $v0, $v1
c000ff96: beqz       $a2, 0xfa
c000ff9a: movz       $v0, $zero, $v1
c000ff9e: lw         $a1, 0x70($s5)
c000ffa2: addiur2    $v1, $a2, -1
c000ffa4: sltu       $v1, $a1, $v1
c000ffa8: bnezc      $v1, 0x47e
c000ffac: sltiu      $a2, $a2, 2
c000ffb0: bnezc      $a2, 0x280
c000ffb4: lw         $v0, 0x48($s5)
c000ffb8: andi16     $v0, $v0, 8
c000ffba: bne        $v0, $zero, 0x184
c000ffbe: lw         $v0, -0x1540($gp)
c000ffc2: beqzc      $s0, 0xd2
c000ffc6: sw         $zero, 0x70($s5)
c000ffca: jals       0x2e80
c000ffce: move       $a0, $s6
c000ffd0: jals       0x13c50
c000ffd4: nop        
c000ffd6: lw         $v0, 0x48($s5)
c000ffda: ori        $v0, $v0, 8
c000ffde: sw         $v0, 0x48($s5)
c000ffe2: jal        0x97b4
c000ffe6: addiu      $a0, $gp, -0x12fc
c000ffea: move       $a0, $s2
c000ffec: jals       0x5344
c000fff0: li16       $a1, 3
c000fff2: lbu        $v0, 0x2c($s6)
c000fff6: bnezc      $v0, 0x204
c000fffa: lwm32      $s0, $s1, $s2, $s3, $s4, $s5, $s6, $fp, $ra, 0x70($sp)
c000fffe: jr16       $ra
c0010000: addiusp    0x98
c0010002: lw         $v1, 0x3e0($a0)
c0010006: beqz       $v1, 0x132
c001000a: move       $t1, $zero
c001000c: lbu        $v0, -0xe88($gp)
c0010010: beqz16     $v0, 0x28
c0010012: li16       $a1, 3
c0010014: jals       0x5344
c0010018: move       $a0, $s2
c001001a: move       $a0, $s2
c001001c: li16       $a1, 3
c001001e: jals       0x50b0
c0010022: move       $a2, $zero
c0010024: beqz       $v0, 0x45e
c0010028: addiu      $fp, $zero, 8
c001002c: jals       0x11fbc
c0010030: move       $a0, $zero
c0010032: beqz       $v0, 0x450
c0010036: addiu      $fp, $zero, 8
c001003a: jals       0x12290
c001003e: move       $a0, $s6
c0010040: move       $t0, $zero
c0010042: move       $t1, $v0
c0010044: b          -0x46e
c0010048: lw         $v0, 0x160($s1)
c001004c: andi       $v1, $v1, 0x1000
c0010050: beqz       $v1, -0x45a
c0010054: lw         $v1, -0x1540($gp)
c0010058: lui        $v0, 0xcf80
c001005c: lw         $a3, 0x90($s6)
c0010060: lw         $a1, 0x6028($v0)
c0010064: li16       $a0, 0xc
c0010066: lw16       $v1, 8($s1)
c0010068: addiu      $v0, $s6, -0xa8
c001006c: lw         $a2, -0x12f0($gp)
c0010070: sw         $t1, 0x58($sp)
c0010072: sw         $v1, 0x10($sp)
c0010074: sw         $t0, 0x50($sp)
c0010076: lw16       $v1, 0xc($s1)
c0010078: sw         $s6, 0x18($sp)
c001007a: sw         $s5, 0x1c($sp)
c001007c: sw         $v0, 0x20($sp)
c001007e: sw         $v1, 0x14($sp)
c0010080: lw         $v0, 0x20($s6)
c0010084: jal        0x3b18
c0010088: sw         $v0, 0x24($sp)
c001008c: lw         $t0, 0x50($sp)
c001008e: b          -0x49c
c0010092: lw         $t1, 0x58($sp)
c0010094: bnezc      $s0, -0xce
c0010098: lw         $v0, 0x48($s5)
c001009c: addiu      $v1, $zero, -5
c00100a0: move       $a0, $s6
c00100a2: and16      $v0, $v1
c00100a4: jal        0x2e80
c00100a8: sw         $v0, 0x48($s5)
c00100ac: lw         $v0, -0x12b4($gp)
c00100b0: bne        $v0, $zero, 0x3ae
c00100b4: addiu      $a0, $gp, -0x12b4
c00100b8: lw         $v0, -0x12f4($gp)
c00100bc: lw         $a2, 0x48($sp)
c00100be: move       $a0, $s6
c00100c0: move       $a1, $s7
c00100c2: sw         $v0, 0x10($sp)
c00100c4: jals       0x6028
c00100c8: move       $a3, $s1
c00100ca: lw         $v0, -0xe44($gp)
c00100ce: ori        $v0, $v0, 4
c00100d2: sw         $v0, -0xe44($gp)
c00100d6: lw         $v0, -0x10c4($gp)
c00100da: beqzc      $v0, -0xfc
c00100de: jals       0x13ce0
c00100e2: nop        
c00100e4: b16        -0x104
c00100e6: nop        
c00100e8: li16       $a1, 8
c00100ea: jals       0x8860
c00100ee: li16       $a2, 8
c00100f0: addiu      $a0, $zero, 0x130
c00100f4: addiu      $a1, $zero, 0x100
c00100f8: jal        0x8860
c00100fc: addiu      $a2, $zero, 0x100
c0010100: beqz       $v0, -0x4d2
c0010104: addiu      $v1, $zero, 0x100
c0010108: lui        $v0, 0xcf80
c001010c: sw         $v1, 0x138($v0)
c0010110: lw         $v0, -0x153c($gp)
c0010114: ext        $v0, $v0, 0x12, 1
c0010118: beqz       $v0, -0x4ea
c001011c: li16       $v0, -1
c001011e: sw         $zero, 0x10($sp)
c0010120: sw         $v0, 0x14($sp)
c0010122: sw         $zero, 0x18($sp)
c0010124: sw         $zero, 0x1c($sp)
c0010126: sw         $zero, 0x20($sp)
c0010128: sw         $zero, 0x24($sp)
c001012a: li16       $a0, 0x12
c001012c: movep      $a1, $a2, $zero, $zero
c001012e: jals       0x3b18
c0010132: move       $a3, $zero
c0010134: b          -0x502
c0010138: lui        $a3, 0xcf80
c001013c: b          -0x566
c0010140: move       $t0, $zero
c0010142: lui        $v1, 0xcf80
c0010146: li16       $a0, 1
c0010148: lw         $s3, 0x3e0($v1)
c001014c: andi16     $v0, $v0, 0x40
c001014e: sw         $zero, 0x3e0($v1)
c0010152: sw         $a0, 0x388($v1)
c0010156: bne        $v0, $zero, 0x33c
c001015a: lui        $a0, 0x7001
c001015e: lui        $s4, 0xcf80
c0010162: addiu      $fp, $zero, 0x100
c0010166: li16       $v0, 1
c0010168: sw         $fp, 0x138($s4)
c001016c: sw         $v0, 0x380($s4)
c0010170: addiu      $a0, $zero, 0x130
c0010174: addiu      $a1, $zero, 0x100
c0010178: jal        0x8860
c001017c: addiu      $a2, $zero, 0x100
c0010180: beqz16     $v0, 0xc
c0010182: lui        $v0, 0xcf80
c0010186: sw         $fp, 0x138($s4)
c001018a: lui        $v0, 0xcf80
c001018e: sw         $s3, 0x3e0($v0)
c0010192: b16        -0x1d2
c0010194: nop        
c0010196: lw         $a0, 0x18($s6)
c001019a: lw         $v1, 0x1c($s6)
c001019e: lbu        $a1, -0x12b8($gp)
c00101a2: lui        $v0, 0xc1ff
c00101a6: ori        $v0, $v0, 0xfffc
c00101aa: and16      $v0, $a0
c00101ac: addiu      $a2, $zero, -0x100
c00101b0: and16      $v1, $a2
c00101b2: movz       $v0, $zero, $a0
c00101b6: move       $s4, $v0
c00101b8: beqz       $a1, -0x62a
c00101bc: sw         $v1, 0x1c($s6)
c00101c0: lw         $v0, -0x1540($gp)
c00101c4: andi16     $v0, $v0, 0x10
c00101c6: bne        $v0, $zero, 0x5f8
c00101ca: lui        $a0, 0x7000
c00101ce: lw         $v0, -0x1538($gp)
c00101d2: ext        $v0, $v0, 0x11, 1
c00101d6: bne        $v0, $zero, 0x5d4
c00101da: lw         $a1, -0x12fc($gp)
c00101de: lui        $v1, 0xcf80
c00101e2: lw         $v0, 0x1038($v1)
c00101e6: andi16     $v0, $v0, 1
c00101e8: beqz       $v0, 0x314
c00101ec: sb         $zero, -0x12b8($gp)
c00101f0: sw         $zero, ($s4)
c00101f4: sw         $zero, 4($s4)
c00101f8: b          -0x66a
c00101fc: move       $s3, $zero
c00101fe: move       $a1, $s6
c0010200: addiu      $a0, $gp, -0x14ac
c0010204: lwm32      $s0, $s1, $s2, $s3, $s4, $s5, $s6, $fp, $ra, 0x70($sp)
c0010208: j          0x814c
c001020c: addiusp    0x98
c001020e: addiu      $a1, $zero, 0x130
c0010212: addiu      $a2, $zero, 0x4000
c0010216: addiu      $a3, $zero, 0x4000
c001021a: sw         $t1, 0x58($sp)
c001021c: jal        0x889c
c0010220: sw         $t0, 0x50($sp)
c0010224: lw         $t0, 0x50($sp)
c0010226: beqz       $v0, -0x612
c001022a: lw         $t1, 0x58($sp)
c001022c: b          -0x614
c0010230: addiu      $fp, $zero, 0x4008
c0010234: beqzc      $a1, -0x276
c0010238: b16        -0x282
c001023a: lw         $v0, 0x48($s5)
c001023e: move       $a1, $t1
c0010240: jals       0x122f8
c0010244: move       $a2, $s5
c0010246: bne        $v0, $zero, -0x13a
c001024a: lui        $v0, 0xcf80
c001024e: sw         $fp, 0x138($v0)
c0010252: b16        -0x2cc
c0010254: lw         $v1, 0x80($s5)
c0010258: lui        $v0, 0x3f0f
c001025c: addiu      $t0, $t0, 0x200
c0010260: ori        $v0, $v0, 0xfcff
c0010264: b          -0x6f8
c0010268: addiu      $t1, $zero, -0x100
c001026c: lw         $v0, -0x153c($gp)
c0010270: lw         $v1, -0x12f4($gp)
c0010274: lw         $a3, 0x90($s6)
c0010278: ext        $v0, $v0, 0x17, 1
c001027c: bne        $v0, $zero, 0x232
c0010280: addu       $s1, $s7, $v1
c0010284: lw         $v0, -0x1540($gp)
c0010288: andi16     $v0, $v0, 2
c001028a: bne        $v0, $zero, 0x252
c001028e: lui        $a0, 0x7000
c0010292: li16       $v1, 8
c0010294: lui        $v0, 0xcf80
c0010298: sw         $v1, 0x138($v0)
c001029c: bnezc      $s3, 0x32
c00102a0: jals       0x2e80
c00102a4: move       $a0, $s6
c00102a6: bne        $s0, $zero, 0x594
c00102aa: lw         $v0, -0x12b4($gp)
c00102ae: bnezc      $v0, 0x1c0
c00102b2: lw         $v0, -0x12f4($gp)
c00102b6: lw         $a2, 0x48($sp)
c00102b8: move       $a0, $s6
c00102ba: move       $a1, $s7
c00102bc: sw         $v0, 0x10($sp)
c00102be: jals       0x6028
c00102c2: move       $a3, $s1
c00102c4: lw         $v0, -0xe44($gp)
c00102c8: ori        $v0, $v0, 4
c00102cc: b16        -0x2ec
c00102ce: sw         $v0, -0xe44($gp)
c00102d2: jals       0x2e80
c00102d6: move       $a0, $s6
c00102d8: b16        -0x2f8
c00102da: nop        
c00102dc: b          -0x72c
c00102e0: move       $s5, $zero
c00102e2: bne        $s3, $zero, -0x710
c00102e6: move       $t1, $zero
c00102e8: lw         $v1, 0x44($s5)
c00102ec: lui        $a0, 0xc1ff
c00102f0: ori        $a0, $a0, 0xfffc
c00102f4: lw         $a2, 0xa0($s5)
c00102f8: and16      $a0, $v1
c00102fa: movn       $v1, $a0, $v1
c00102fe: lw         $a0, 0x4c($v1)
c0010302: lui        $a3, 0xcf80
c0010306: addiu      $fp, $zero, -0x1000
c001030a: lw         $t0, 0xa4($s5)
c001030e: sll16      $v1, $a0, 2
c0010310: addu16     $v1, $v1, $a0
c0010312: addiu      $v1, $v1, 0xfff
c0010316: and        $fp, $v1, $fp
c001031a: lw         $a0, 0xf20($a3)
c001031e: sll        $v1, $fp, 1
c0010322: subu16     $v1, $a2, $v1
c0010324: sltu       $a2, $a2, $v1
c0010328: lw         $a1, 0xf24($a3)
c001032c: bne        $a0, $v1, -0x76a
c0010330: subu       $a2, $t0, $a2
c0010334: bne        $a1, $a2, -0x772
c0010338: nop        
c001033a: lw         $v0, 0xf48($a3)
c001033e: addiu      $a0, $zero, 0x1040
c0010342: lw         $v1, 0xf4c($a3)
c0010346: li16       $a1, 8
c0010348: addiu      $v1, $zero, 0x4008
c001034c: andi16     $v0, $v0, 4
c001034e: li16       $a2, 8
c0010350: li16       $s0, 8
c0010352: movn       $s0, $v1, $v0
c0010356: jal        0x8860
c001035a: sw         $a3, 0x48($sp)
c001035e: lw         $a3, 0x48($sp)
c0010360: move       $a0, $s6
c0010362: sw         $s0, 0x138($a3)
c0010366: li16       $s0, 1
c0010368: lwp        $v0, 0xa0($s5)
c001036c: subu       $fp, $v0, $fp
c0010370: sltu       $v0, $v0, $fp
c0010374: subu       $t1, $v1, $v0
c0010378: sw         $fp, 0xf20($a3)
c001037c: sw         $t1, 0xf24($a3)
c0010380: sw         $s0, 0x388($a3)
c0010384: jal        0x2e80
c0010388: sw         $a3, 0x48($sp)
c001038c: lw         $a3, 0x48($sp)
c001038e: addiu      $v1, $zero, -0x41
c0010392: sw         $zero, 0xf08($a3)
c0010396: sw         $zero, 0x298($a3)
c001039a: sw         $zero, 0x1c8($a3)
c001039e: sw         $s0, 0xf00($a3)
c00103a2: lw         $v0, 0x48($s5)
c00103a6: and16      $v0, $v1
c00103a8: b16        -0x3b0
c00103aa: sw         $v0, 0x48($s5)
c00103ae: beqz       $v0, 0xfa
c00103b2: lui        $a1, 0x7fff
c00103b6: lw         $a1, 0x4c($v0)
c00103ba: lw         $v0, -0x1080($gp)
c00103be: beqz       $v0, 0xe4
c00103c2: lui        $a2, 0x7fff
c00103c6: lw         $a2, 0x4c($v0)
c00103ca: lui        $a0, 0x7002
c00103ce: addiu      $a0, $a0, 0x1002
c00103d2: sw         $t1, 0x58($sp)
c00103d4: jal        0x2088
c00103d8: sw         $t0, 0x50($sp)
c00103dc: lw         $t1, 0x58($sp)
c00103de: b          -0x7de
c00103e2: lw         $t0, 0x50($sp)
c00103e4: addiu      $a0, $zero, 0x1040
c00103e8: li16       $a2, 0x1f
c00103ea: sw         $t1, 0x58($sp)
c00103ec: jal        0x8860
c00103f0: sw         $t0, 0x50($sp)
c00103f4: lw         $t1, 0x58($sp)
c00103f6: b          -0x818
c00103fa: lw         $t0, 0x50($sp)
c00103fc: lui        $a0, 0x7002
c0010400: addiu      $a0, $a0, 0x5001
c0010404: jals       0x2088
c0010408: move       $a1, $s4
c001040a: b          -0x492
c001040e: lui        $v0, 0xcf80
c0010412: lw         $v0, -0x1078($gp)
c0010416: move       $a1, $s5
c0010418: move       $a2, $zero
c001041a: sw         $v0, 0x10($sp)
c001041c: jals       0x12368
c0010420: li16       $a3, 1
c0010422: b          -0x4b8
c0010426: lw         $v0, -0x1540($gp)
c001042a: addiur2    $v1, $a1, 1
c001042c: sw         $v1, 0x70($s5)
c0010430: lwxs       $v0, $v1($v0)
c0010434: lw         $v1, -0x1540($gp)
c0010438: andi16     $v1, $v1, 2
c001043a: bne        $v1, $zero, 0xae
c001043e: sw         $v0, 0x74($s5)
c0010442: lw         $a3, -0x12f4($gp)
c0010446: sw         $s0, 0x10($sp)
c0010448: move       $a1, $s6
c001044a: addiu      $a0, $gp, -0x12fc
c001044e: jals       0xe5a8
c0010452: move       $a2, $s1
c0010454: move       $a0, $s2
c0010456: li16       $a1, 3
c0010458: lwm32      $s0, $s1, $s2, $s3, $s4, $s5, $s6, $fp, $ra, 0x70($sp)
c001045c: j          0x5344
c0010460: addiusp    0x98
c0010462: addiu      $a1, $gp, -0x185c
c0010466: jals       0x7ba0
c001046a: li16       $a2, 6
c001046c: b16        -0x3b2
c001046e: lw         $v0, -0x12f4($gp)
c0010472: addiu      $a0, $gp, -0x12b4
c0010476: addiu      $a1, $gp, -0x185c
c001047a: jals       0x7ba0
c001047e: li16       $a2, 6
c0010480: b16        -0x1cc
c0010482: lw         $v0, -0x12f4($gp)
c0010486: lui        $v0, 0xcf80
c001048a: sw         $fp, 0x138($v0)
c001048e: b          -0x50a
c0010492: lw         $v1, 0x80($s5)
c0010496: addiu      $a0, $a0, 0x401c
c001049a: jals       0x1e90
c001049e: move       $a1, $s6
c00104a0: b16        -0x340
c00104a2: lui        $s4, 0xcf80
c00104a6: b16        -0xde
c00104a8: ori        $a2, $a2, 0xffff
c00104ac: b16        -0xf4
c00104ae: ori        $a1, $a1, 0xffff
c00104b2: lw16       $v0, 8($s1)
c00104b4: lui        $v1, 0xcf80
c00104b8: lw         $a1, 0x6028($v1)
c00104bc: lw         $a2, -0x12f0($gp)
c00104c0: sw         $v0, 0x10($sp)
c00104c2: li16       $a0, 0x17
c00104c4: lw16       $v0, 0xc($s1)
c00104c6: sw         $s6, 0x18($sp)
c00104c8: sw         $zero, 0x1c($sp)
c00104ca: sw         $zero, 0x20($sp)
c00104cc: sw         $v0, 0x14($sp)
c00104ce: lw         $v0, 0x20($s6)
c00104d2: jal        0x3b18
c00104d6: sw         $v0, 0x24($sp)
c00104da: b16        -0x254
c00104dc: lw         $v0, -0x1540($gp)
c00104e0: jal        0x1c98
c00104e4: addiu      $a0, $a0, 0x1004
c00104e8: b16        -0x256
c00104ea: li16       $v1, 8
c00104ec: lui        $a0, 0x7002
c00104f0: addiu      $a0, $a0, 0x1028
c00104f4: jals       0x2088
c00104f8: addius5    $a1, 2
c00104fa: b16        -0xb6
c00104fc: lw         $a3, -0x12f4($gp)
c0010500: lw         $a3, 0x1008($v1)
c0010504: ext        $v0, $a3, 0x1e, 1
c0010508: beqz       $v0, 0x248
c001050c: addiu      $s5, $s4, 0xc
c0010510: lui        $s3, 0x3f
c0010514: ori        $s3, $s3, 0xf3ff
c0010518: and        $s3, $a3, $s3
c001051c: sw         $s3, 0xc($s4)
c0010520: move       $fp, $zero
c0010522: lw         $v0, -0x1540($gp)
c0010526: andi16     $v0, $v0, 0x10
c0010528: bne        $v0, $zero, 0x2c6
c001052c: lui        $a0, 0x7003
c0010530: sw         $fp, 0x28($sp)
c0010532: lui        $v0, 0xcf80
c0010536: addiu      $fp, $zero, -2
c001053a: lw         $a3, 0x1010($v0)
c001053e: ext        $v0, $a3, 0x1e, 1
c0010542: beqz16     $v0, 0x1c
c0010544: lw         $v0, -0x1540($gp)
c0010548: lui        $s3, 0x3f
c001054c: ori        $s3, $s3, 0xf3ff
c0010550: and        $s3, $a3, $s3
c0010554: sw         $s3, 0x10($s4)
c0010558: addiu      $fp, $zero, 1
c001055c: lw         $v0, -0x1540($gp)
c0010560: andi16     $v0, $v0, 0x10
c0010562: bne        $v0, $zero, 0x27c
c0010566: lui        $a0, 0x7003
c001056a: sw         $fp, 0x2c($sp)
c001056c: lui        $v0, 0xcf80
c0010570: addiu      $fp, $zero, -3
c0010574: lw         $a3, 0x1018($v0)
c0010578: ext        $v0, $a3, 0x1e, 1
c001057c: beqz16     $v0, 0x1c
c001057e: lw         $v0, -0x1540($gp)
c0010582: lui        $s3, 0x3f
c0010586: ori        $s3, $s3, 0xf3ff
c001058a: and        $s3, $a3, $s3
c001058e: sw         $s3, 0x14($s4)
c0010592: addiu      $fp, $zero, 2
c0010596: lw         $v0, -0x1540($gp)
c001059a: andi16     $v0, $v0, 0x10
c001059c: bne        $v0, $zero, 0x232
c00105a0: lui        $a0, 0x7003
c00105a4: sw         $fp, 0x30($sp)
c00105a6: lui        $v0, 0xcf80
c00105aa: addiu      $fp, $zero, -4
c00105ae: lw         $a3, 0x1060($v0)
c00105b2: ext        $v0, $a3, 0x1e, 1
c00105b6: beqz16     $v0, 0x1c
c00105b8: lw         $v0, -0x1540($gp)
c00105bc: lui        $s3, 0x3f
c00105c0: ori        $s3, $s3, 0xf3ff
c00105c4: and        $s3, $a3, $s3
c00105c8: sw         $s3, 0x18($s4)
c00105cc: addiu      $fp, $zero, 3
c00105d0: lw         $v0, -0x1540($gp)
c00105d4: andi16     $v0, $v0, 0x10
c00105d6: bne        $v0, $zero, 0x246
c00105da: lui        $a0, 0x7003
c00105de: sw         $fp, 0x34($sp)
c00105e0: lui        $v0, 0xcf80
c00105e4: addiu      $fp, $zero, -5
c00105e8: lw         $a3, 0x1068($v0)
c00105ec: ext        $v0, $a3, 0x1e, 1
c00105f0: beqz16     $v0, 0x1c
c00105f2: lw         $v0, -0x1540($gp)
c00105f6: lui        $s3, 0x3f
c00105fa: ori        $s3, $s3, 0xf3ff
c00105fe: and        $s3, $a3, $s3
c0010602: sw         $s3, 0x1c($s4)
c0010606: addiu      $fp, $zero, 4
c001060a: lw         $v0, -0x1540($gp)
c001060e: andi16     $v0, $v0, 0x10
c0010610: bne        $v0, $zero, 0x1fc
c0010614: lui        $a0, 0x7003
c0010618: sw         $fp, 0x38($sp)
c001061a: lui        $v0, 0xcf80
c001061e: addiu      $fp, $zero, -6
c0010622: lw         $a3, 0x1070($v0)
c0010626: ext        $v0, $a3, 0x1e, 1
c001062a: beqz16     $v0, 0x1c
c001062c: lw         $v0, -0x1540($gp)
c0010630: lui        $s3, 0x3f
c0010634: ori        $s3, $s3, 0xf3ff
c0010638: and        $s3, $a3, $s3
c001063c: sw         $s3, 0x20($s4)
c0010640: addiu      $fp, $zero, 5
c0010644: lw         $v0, -0x1540($gp)
c0010648: andi16     $v0, $v0, 0x10
c001064a: bne        $v0, $zero, 0x1b2
c001064e: lui        $a0, 0x7003
c0010652: sw         $fp, 0x3c($sp)
c0010654: lui        $v0, 0xcf80
c0010658: addiu      $fp, $zero, -7
c001065c: lw         $a3, 0x10a0($v0)
c0010660: ext        $v0, $a3, 0x1e, 1
c0010664: beqz16     $v0, 0x1c
c0010666: lw         $v0, -0x1540($gp)
c001066a: lui        $s3, 0x3f
c001066e: ori        $s3, $s3, 0xf3ff
c0010672: and        $s3, $a3, $s3
c0010676: sw         $s3, 0x24($s4)
c001067a: addiu      $fp, $zero, 6
c001067e: lw         $v0, -0x1540($gp)
c0010682: andi16     $v0, $v0, 0x10
c0010684: bne        $v0, $zero, 0xbc
c0010688: lui        $a0, 0x7003
c001068c: lw         $v0, 0x28($sp)
c001068e: not16      $v0, $v0
c0010690: sltiu      $v1, $v0, 7
c0010694: beqz16     $v1, 0xc
c0010696: sw         $fp, 0x40($sp)
c0010698: sll16      $v0, $v0, 2
c001069a: addu       $v0, $s5, $v0
c001069e: sw         $s3, ($v0)
c00106a2: lw         $v0, 0x2c($sp)
c00106a4: not16      $v0, $v0
c00106a6: sltiu      $v1, $v0, 7
c00106aa: beqz16     $v1, 0xa
c00106ac: sll16      $v0, $v0, 2
c00106ae: addu       $v0, $s5, $v0
c00106b2: sw         $s3, ($v0)
c00106b6: lw         $v0, 0x30($sp)
c00106b8: not16      $v0, $v0
c00106ba: sltiu      $v1, $v0, 7
c00106be: beqz16     $v1, 0xa
c00106c0: sll16      $v0, $v0, 2
c00106c2: addu       $v0, $s5, $v0
c00106c6: sw         $s3, ($v0)
c00106ca: lw         $v0, 0x34($sp)
c00106cc: not16      $v0, $v0
c00106ce: sltiu      $v1, $v0, 7
c00106d2: beqz16     $v1, 0xa
c00106d4: sll16      $v0, $v0, 2
c00106d6: addu       $v0, $s5, $v0
c00106da: sw         $s3, ($v0)
c00106de: lw         $v0, 0x38($sp)
c00106e0: not16      $v0, $v0
c00106e2: sltiu      $v1, $v0, 7
c00106e6: beqz16     $v1, 0xa
c00106e8: sll16      $v0, $v0, 2
c00106ea: addu       $v0, $s5, $v0
c00106ee: sw         $s3, ($v0)
c00106f2: lw         $v0, 0x3c($sp)
c00106f4: not16      $v0, $v0
c00106f6: sltiu      $v1, $v0, 7
c00106fa: beqz16     $v1, 0xa
c00106fc: sll16      $v0, $v0, 2
c00106fe: addu       $v0, $s5, $v0
c0010702: sw         $s3, ($v0)
c0010706: lw         $v0, 0x40($sp)
c0010708: not16      $v0, $v0
c001070a: sltiu      $v1, $v0, 7
c001070e: beqz16     $v1, 0xe
c0010710: addiu      $a0, $zero, 0x3f8
c0010714: sll16      $v0, $v0, 2
c0010716: addu       $v0, $s5, $v0
c001071a: sw         $s3, ($v0)
c001071e: addiu      $a1, $zero, 0xc2
c0010722: jal        0x8860
c0010726: addiu      $a2, $zero, 0xc2
c001072a: bnez16     $v0, 0x30
c001072c: addiu      $v1, $zero, 0x4108
c0010730: lui        $v0, 0xcf80
c0010734: sw         $v1, 0x138($v0)
c0010738: move       $a0, $s6
c001073a: lwm32      $s0, $s1, $s2, $s3, $s4, $s5, $s6, $fp, $ra, 0x70($sp)
c001073e: j          0x2e80
c0010742: addiusp    0x98
c0010744: addiu      $a0, $a0, 0x3027
c0010748: li16       $a1, 6
c001074a: jals       0x22b0
c001074e: li16       $a2, 6
c0010750: b16        -0xc4
c0010752: lw         $v0, 0x28($sp)
c0010754: move       $s3, $zero
c0010756: b16        -0x236
c0010758: addiu      $fp, $zero, -1
c001075c: lui        $a1, 0xcf80
c0010760: lw         $a2, 0x360($a1)
c0010764: lw         $a0, 0x30($s6)
c0010768: lw         $v1, 0x1c($s6)
c001076c: lw         $v0, -0x1540($gp)
c0010770: sw         $a2, ($s4)
c0010774: addiur2    $a0, $a0, 1
c0010776: ori        $v1, $v1, 1
c001077a: lw         $a1, 0x370($a1)
c001077e: andi16     $v0, $v0, 0x10
c0010780: addiu      $s3, $zero, 1
c0010784: sw         $a1, 4($s4)
c0010788: sw         $a0, 0x30($s6)
c001078c: li16       $a0, 1
c001078e: sb         $a0, 0x2c($s6)
c0010792: beqz       $v0, -0xc04
c0010796: sw         $v1, 0x1c($s6)
c001079a: lui        $a0, 0x7001
c001079e: addiu      $a0, $a0, 0x3007
c00107a2: jals       0x1e90
c00107a6: move       $a1, $s6
c00107a8: b          -0xc1a
c00107ac: nop        
c00107ae: lw         $a3, -0x12f0($gp)
c00107b2: li16       $a0, 0x31
c00107b4: jals       0x3fe4
c00107b8: move       $a2, $s6
c00107ba: b          -0x5dc
c00107be: lui        $v1, 0xcf80
c00107c2: jal        0x1c98
c00107c6: addiu      $a0, $a0, 0x3009
c00107ca: b          -0x5fc
c00107ce: lw         $v0, -0x1538($gp)
c00107d2: addiu      $a0, $a0, 0x3027
c00107d6: li16       $a1, 2
c00107d8: jals       0x22b0
c00107dc: li16       $a2, 2
c00107de: b16        -0x23a
c00107e0: sw         $fp, 0x30($sp)
c00107e2: addiu      $a0, $a0, 0x3027
c00107e6: li16       $a1, 1
c00107e8: jals       0x22b0
c00107ec: li16       $a2, 1
c00107ee: b16        -0x284
c00107f0: sw         $fp, 0x2c($sp)
c00107f2: movep      $a1, $a2, $zero, $zero
c00107f4: jal        0x22b0
c00107f8: addiu      $a0, $a0, 0x3027
c00107fc: b16        -0x2cc
c00107fe: sw         $fp, 0x28($sp)
c0010800: addiu      $a0, $a0, 0x3027
c0010804: li16       $a1, 5
c0010806: jals       0x22b0
c001080a: li16       $a2, 5
c001080c: b16        -0x1ba
c001080e: sw         $fp, 0x3c($sp)
c0010810: addiu      $a0, $a0, 0x3027
c0010814: li16       $a1, 4
c0010816: jals       0x22b0
c001081a: li16       $a2, 4
c001081c: b16        -0x204
c001081e: sw         $fp, 0x38($sp)
c0010820: addiu      $a0, $a0, 0x3027
c0010824: li16       $a1, 3
c0010826: jals       0x22b0
c001082a: li16       $a2, 3
c001082c: b16        -0x24e
c001082e: sw         $fp, 0x34($sp)
c0010830: lw         $a3, 0x90($s6)
c0010834: lw         $a1, 0x6028($v0)
c0010838: b          -0x7d6
c001083c: li16       $a0, 0x18
c001083e: jals       0x13c50
c0010842: nop        
c0010844: b          -0x866
c0010848: nop        
c001084a: nop        
c001084c: addiusp    -0x60
c001084e: swm32      $s0, $s1, $s2, $s3, $s4, $s5, $s6, $fp, $ra, 0x38($sp)
c0010852: lw         $s0, -0x1348($gp)
c0010856: lui        $v0, 0xcf80
c001085a: lw         $a1, 0x130($v0)
c001085e: beqz       $s0, 0x19c
c0010862: lui        $v0, 0xc1ff
c0010866: lw16       $v1, 4($s0)
c0010868: lw         $s2, -0x1344($gp)
c001086c: ori        $v0, $v0, 0xfffc
c0010870: and        $s3, $v1, $v0
c0010874: movz       $s3, $zero, $v1
c0010878: lw16       $a0, ($s0)
c001087a: lw         $v1, 0x88($s0)
c001087e: addu       $s2, $s3, $s2
c0010882: lw         $s6, 0x14($s2)
c0010886: and        $s5, $a0, $v0
c001088a: and        $s4, $v1, $v0
c001088e: movz       $s5, $zero, $a0
c0010892: movz       $s4, $zero, $v1
c0010896: beqz       $s6, 0x244
c001089a: and        $s1, $s6, $v0
c001089e: move       $s6, $s1
c00108a0: andi16     $v0, $a1, 0x20
c00108a2: beqz       $v0, 0x1c8
c00108a6: lw         $v0, -0x153c($gp)
c00108aa: andi       $v0, $v0, 0x200
c00108ae: bne        $v0, $zero, 0x356
c00108b2: lui        $v1, 0xcf80
c00108b6: lw         $v0, -0x1540($gp)
c00108ba: andi16     $v0, $v0, 2
c00108bc: bne        $v0, $zero, 0x222
c00108c0: lui        $a0, 0x7000
c00108c4: lw         $v0, -0x1544($gp)
c00108c8: andi16     $v0, $v0, 0x10
c00108ca: beqz       $v0, 0x136
c00108ce: lw         $v0, -0x12f8($gp)
c00108d2: li16       $v1, 0x20
c00108d4: lui        $v0, 0xcf80
c00108d8: sw         $v1, 0x138($v0)
c00108dc: jals       0x140a8
c00108e0: move       $a0, $s1
c00108e2: lw         $v0, -0x1540($gp)
c00108e6: andi16     $v1, $v0, 0x40
c00108e8: bne        $v1, $zero, 0x204
c00108ec: li16       $a2, 1
c00108ee: andi16     $v1, $v0, 0x80
c00108f0: bne        $v1, $zero, 0x212
c00108f4: lw         $a2, -0x107c($gp)
c00108f8: lw         $v1, -0x14b4($gp)
c00108fc: andi16     $v1, $v1, 1
c00108fe: beqz       $v1, 0x218
c0010902: lbu        $v1, -0x1308($gp)
c0010906: bnezc      $v1, 0x32e
c001090a: lw16       $a0, 0x1c($s0)
c001090c: lw         $v1, 0x48($s2)
c0010910: addiu      $a1, $zero, -2
c0010914: and16      $a0, $a1
c0010916: andi16     $v1, $v1, 2
c0010918: beqz       $v1, 0x20c
c001091c: sw16       $a0, 0x1c($s0)
c001091e: lui        $v1, 0xcf80
c0010922: lw         $a0, 0xcb0($v1)
c0010926: lw         $a1, 0xcb4($v1)
c001092a: or16       $a0, $a1
c001092c: bne        $a0, $zero, 0x374
c0010930: move       $s6, $zero
c0010932: andi16     $v0, $v0, 2
c0010934: bne        $v0, $zero, 0x348
c0010938: lui        $a0, 0x7000
c001093c: lui        $v0, 0xcf80
c0010940: lui        $v1, 0x4000
c0010944: sw         $v1, 0xc50($v0)
c0010948: lw         $v0, 0x48($s2)
c001094c: andi16     $v0, $v0, 2
c001094e: beqzc      $v0, 0xe8
c0010952: bne        $s6, $zero, 0xe4
c0010956: li16       $v0, 1
c0010958: sw         $v0, 0x78($s1)
c001095c: addiu      $a0, $zero, 0xc50
c0010960: move       $a1, $zero
c0010962: jal        0x8860
c0010966: lui        $a2, 0x4000
c001096a: beqzc      $v0, 0xba
c001096e: lw         $v0, 0x48($s2)
c0010972: andi16     $v0, $v0, 2
c0010974: beqzc      $v0, 0xb0
c0010978: bne        $s6, $zero, 0x37e
c001097c: move       $a0, $s0
c001097e: lw         $v1, 0x44($s1)
c0010982: lui        $v0, 0xc1ff
c0010986: ori        $v0, $v0, 0xfffc
c001098a: and16      $v0, $v1
c001098c: movz       $v0, $zero, $v1
c0010990: jals       0x2d1c
c0010994: sb16       $zero, ($v0)
c0010996: lw         $v0, -0x1304($gp)
c001099a: bne        $v0, $zero, 0x2d2
c001099e: addiu      $a0, $gp, -0x1304
c00109a2: lw         $v0, -0x1344($gp)
c00109a6: movep      $a1, $a2, $s0, $s3
c00109a8: move       $a2, $s5
c00109aa: move       $a3, $s2
c00109ac: jal        0x6028
c00109b0: sw         $v0, 0x10($sp)
c00109b4: lw         $v0, 0x48($s2)
c00109b8: andi16     $v0, $v0, 2
c00109ba: bnez16     $v0, 0x62
c00109bc: lw         $v0, -0xe44($gp)
c00109c0: lui        $v0, 0xcf80
c00109c4: move       $a1, $zero
c00109c6: lui        $a0, 0x80
c00109ca: sw         $a0, 0x100($v0)
c00109ce: sw         $a1, 0x104($v0)
c00109d2: movep      $a1, $a2, $zero, $zero
c00109d4: addiu      $a0, $gp, -0x134c
c00109d8: lw         $v1, 0x100($v0)
c00109dc: sw         $a2, 0x100($v0)
c00109e0: sw         $a3, 0x104($v0)
c00109e4: lw         $v0, 0x100($v0)
c00109e8: jals       0x97b4
c00109ec: nop        
c00109ee: move       $a0, $s4
c00109f0: jals       0x5344
c00109f4: li16       $a1, 2
c00109f6: lbu        $v0, 0x2c($s0)
c00109fa: bnezc      $v0, 0xd0
c00109fe: lwm32      $s0, $s1, $s2, $s3, $s4, $s5, $s6, $fp, $ra, 0x38($sp)
c0010a02: jraddiusp  0x60
c0010a04: bne        $v0, $zero, -0x136
c0010a08: lui        $v1, 0xcf80
c0010a0c: lw16       $v0, ($v1)
c0010a0e: addiu      $a0, $zero, -0x301
c0010a12: and16      $v0, $a0
c0010a14: ori        $v0, $v0, 0x200
c0010a18: sw16       $v0, ($v1)
c0010a1a: b16        -0x148
c0010a1c: li16       $v1, 0x20
c0010a1e: ori        $v0, $v0, 8
c0010a22: b16        -0x64
c0010a24: sw         $v0, -0xe44($gp)
c0010a28: jals       0x2d1c
c0010a2c: move       $a0, $s0
c0010a2e: beqz       $s6, -0x9c
c0010a32: lui        $v0, 0xcf80
c0010a36: b16        -0x72
c0010a38: move       $a1, $zero
c0010a3a: lw         $v0, 0x48($s1)
c0010a3e: andi16     $v0, $v0, 8
c0010a40: bne        $v0, $zero, -0xec
c0010a44: li16       $v0, 1
c0010a46: lui        $v0, 0xcf80
c0010a4a: lw         $a1, 0xd20($v0)
c0010a4e: lw         $v0, -0x1540($gp)
c0010a52: andi16     $v0, $v0, 2
c0010a54: beqz       $v0, -0xfc
c0010a58: sw         $a1, 0x78($s1)
c0010a5c: lui        $a0, 0x7001
c0010a60: jal        0x1e90
c0010a64: addiu      $a0, $a0, 0x1025
c0010a68: b16        -0x10a
c0010a6a: addiu      $a0, $zero, 0xc50
c0010a6e: andi16     $a1, $a1, 0x80
c0010a70: beqz16     $a1, -0x7c
c0010a72: andi16     $v0, $v0, 0x80
c0010a74: bne        $v0, $zero, 0x33c
c0010a78: lui        $v1, 0xcf80
c0010a7c: lbu        $v0, 0x94($s0)
c0010a80: addiu      $a0, $zero, 0x80
c0010a84: lui        $v1, 0xcf80
c0010a88: sw         $a0, 0x138($v1)
c0010a8c: beqzc      $v0, 0x2a4
c0010a90: lw         $v0, -0x1540($gp)
c0010a94: andi16     $v0, $v0, 2
c0010a96: bne        $v0, $zero, 0x34a
c0010a9a: lui        $a0, 0x7000
c0010a9e: jals       0xc560
c0010aa2: li16       $a0, 2
c0010aa4: lw         $a3, 8($s2)
c0010aa8: li16       $v0, 2
c0010aaa: sw         $v0, 0x28($sp)
c0010aac: sw         $zero, 0x10($sp)
c0010aae: move       $v0, $zero
c0010ab0: move       $v1, $zero
c0010ab2: swp        $v0, 0x18($sp)
c0010ab6: swp        $v0, 0x20($sp)
c0010aba: movep      $a1, $a2, $zero, $s0
c0010abc: jals       0x79cc
c0010ac0: li16       $a2, 0x10
c0010ac2: lw16       $v0, 0x34($s0)
c0010ac4: li16       $v1, 1
c0010ac6: sb         $v1, 0x2c($s0)
c0010aca: addiur2    $v0, $v0, 1
c0010acc: sw16       $v0, 0x34($s0)
c0010ace: move       $a1, $s0
c0010ad0: addiu      $a0, $gp, -0x14cc
c0010ad4: lwm32      $s0, $s1, $s2, $s3, $s4, $s5, $s6, $fp, $ra, 0x38($sp)
c0010ad8: j          0x814c
c0010adc: addiusp    0x60
c0010ade: b16        -0x240
c0010ae0: move       $s1, $zero
c0010ae2: jal        0x1c98
c0010ae6: addiu      $a0, $a0, 0x1008
c0010aea: b16        -0x224
c0010aec: lw         $v0, -0x1544($gp)
c0010af0: lw         $v0, -0x107c($gp)
c0010af4: movep      $a1, $a2, $s4, $s1
c0010af6: li16       $a3, 1
c0010af8: jal        0x12368
c0010afc: sw         $v0, 0x10($sp)
c0010b00: b16        -0x214
c0010b02: lw         $v0, -0x1540($gp)
c0010b06: lui        $a0, 0x7002
c0010b0a: addiu      $a0, $a0, 0x500e
c0010b0e: jals       0x2088
c0010b12: move       $a1, $s6
c0010b14: b16        -0x21e
c0010b16: lw         $v0, -0x1540($gp)
c0010b1a: lw         $v1, 0x48($s2)
c0010b1e: andi16     $v1, $v1, 2
c0010b20: bne        $v1, $zero, -0x202
c0010b24: lui        $v1, 0xcf80
c0010b28: move       $s6, $zero
c0010b2a: andi16     $v0, $v0, 0x80
c0010b2c: bne        $v0, $zero, 0x1f6
c0010b30: lui        $a0, 0x7000
c0010b34: lui        $s7, 0xcf80
c0010b38: li16       $v0, 1
c0010b3a: sw         $v0, 0x260($s7)
c0010b3e: addiu      $a0, $zero, 0x260
c0010b42: move       $a1, $zero
c0010b44: jals       0x8860
c0010b48: li16       $a2, 1
c0010b4a: lw         $a0, 0xcb0($s7)
c0010b4e: lw         $a1, 0xcb4($s7)
c0010b52: or16       $a0, $a1
c0010b54: beqz       $a0, -0x226
c0010b58: lw         $v0, -0x1540($gp)
c0010b5c: lw         $v1, 0x48($s2)
c0010b60: andi16     $v1, $v1, 2
c0010b62: beqzc      $v1, 8
c0010b66: beqz       $s6, 0x13a
c0010b6a: addiu      $s6, $zero, 1
c0010b6e: andi16     $v0, $v0, 2
c0010b70: bne        $v0, $zero, 0x212
c0010b74: lui        $a0, 0x7000
c0010b78: lui        $v1, 0x4000
c0010b7c: lui        $v0, 0xcf80
c0010b80: sw         $v1, 0xc50($v0)
c0010b84: lw         $s7, 0x48($s2)
c0010b88: andi       $s7, $s7, 2
c0010b8c: beqz       $s7, 0x142
c0010b90: lui        $v0, 0xcf80
c0010b94: bnezc      $s6, 0x13a
c0010b98: move       $s6, $zero
c0010b9a: lui        $v0, 0xcf80
c0010b9e: lw         $v1, 0xcb4($v0)
c0010ba2: lw         $v0, 0xcb0($v0)
c0010ba6: lw         $t0, 0x54($s2)
c0010baa: lw         $a3, 8($s4)
c0010bae: addiu      $a0, $v0, 0x200
c0010bb2: sltu       $a1, $a0, $v0
c0010bb6: andi16     $v0, $a0, 3
c0010bb8: bne        $v0, $zero, -0x260
c0010bbc: addu16     $a1, $a1, $v1
c0010bbe: li16       $v0, 2
c0010bc0: sw         $v0, 0x10($sp)
c0010bc2: addiu      $fp, $zero, 1
c0010bc6: addiu      $v0, $zero, 0x100
c0010bca: sw         $v0, 0x14($sp)
c0010bcc: sw         $fp, 0x18($sp)
c0010bce: sw         $zero, 0x1c($sp)
c0010bd0: move       $a2, $s4
c0010bd2: addiur2    $a3, $a3, 1
c0010bd4: jal        0xdd5c
c0010bd8: sw         $t0, 0x30($sp)
c0010bdc: beqz       $v0, -0x284
c0010be0: move       $a0, $v0
c0010be2: lw         $v1, 0x78($s1)
c0010be6: beqz       $s7, 0x11c
c0010bea: lw         $t0, 0x30($sp)
c0010bec: addiu      $v1, $v1, 0x1f
c0010bf0: srl16      $a2, $v1, 5
c0010bf2: beqz16     $a2, 8
c0010bf4: move       $a1, $zero
c0010bf6: jals       0x15db4
c0010bfa: sll16      $a2, $a2, 2
c0010bfc: jals       0xde34
c0010c00: nop        
c0010c02: b16        -0x2a4
c0010c04: addiu      $a0, $zero, 0xc50
c0010c08: lw         $v0, 8($s2)
c0010c0c: lw         $a1, 0x6020($v1)
c0010c10: lw         $a3, 0x90($s0)
c0010c14: sw         $v0, 0x10($sp)
c0010c16: lw         $a2, -0x1340($gp)
c0010c1a: li16       $a0, 9
c0010c1c: lw         $v0, 0xc($s2)
c0010c20: sw         $s0, 0x20($sp)
c0010c22: swm32      $s0, $s1, 0x18($sp)
c0010c26: sw         $v0, 0x14($sp)
c0010c28: lw16       $v0, 0x20($s0)
c0010c2a: jal        0x3b18
c0010c2e: sw         $v0, 0x24($sp)
c0010c32: b16        -0x37a
c0010c34: lw         $v0, -0x1540($gp)
c0010c38: andi16     $v0, $v0, 0x10
c0010c3a: bne        $v0, $zero, 0x156
c0010c3e: lui        $a0, 0x7000
c0010c42: lw         $v0, -0x1538($gp)
c0010c46: ext        $v0, $v0, 0x11, 1
c0010c4a: bne        $v0, $zero, 0x154
c0010c4e: lw         $a1, -0x134c($gp)
c0010c52: addiu      $a0, $zero, 0x430
c0010c56: li16       $a1, 1
c0010c58: li16       $a2, 1
c0010c5a: jal        0x8860
c0010c5e: sb         $zero, -0x1308($gp)
c0010c62: bnez16     $v0, 0x2a
c0010c64: move       $a0, $s0
c0010c66: lwm32      $s0, $s1, $s2, $s3, $s4, $s5, $s6, $fp, $ra, 0x38($sp)
c0010c6a: j          0x2d1c
c0010c6e: addiusp    0x60
c0010c70: addiu      $a1, $gp, -0x182c
c0010c74: jals       0x7ba0
c0010c78: li16       $a2, 5
c0010c7a: b16        -0x2d6
c0010c7c: lw         $v0, -0x1344($gp)
c0010c80: jal        0x1c98
c0010c84: addiu      $a0, $a0, 0x1049
c0010c88: b16        -0x34a
c0010c8a: lui        $v0, 0xcf80
c0010c8e: lui        $a0, 0xcf80
c0010c92: lw         $v0, 0x430($a0)
c0010c96: andi16     $v0, $v0, 2
c0010c98: bne        $v0, $zero, 0xa6
c0010c9c: lw         $v0, -0x1540($gp)
c0010ca0: b16        -0x396
c0010ca2: lw16       $a0, 0x1c($s0)
c0010ca4: lui        $v1, 0xcf80
c0010ca8: lw         $a0, 0xd20($v1)
c0010cac: beqz       $a0, -0x142
c0010cb0: move       $s6, $zero
c0010cb2: andi16     $v0, $v0, 2
c0010cb4: bnezc      $v0, 0x148
c0010cb8: lui        $v0, 0x4000
c0010cbc: sw         $v0, 0xc50($v1)
c0010cc0: lw         $s7, 0x48($s2)
c0010cc4: andi       $s7, $s7, 2
c0010cc8: bne        $s7, $zero, -0x132
c0010ccc: move       $s6, $zero
c0010cce: lui        $v0, 0xcf80
c0010cd2: lw         $a1, 0xd20($v0)
c0010cd6: lw         $v0, -0x1540($gp)
c0010cda: andi16     $v0, $v0, 2
c0010cdc: beqz       $v0, -0x146
c0010ce0: sw         $a1, 0x78($s1)
c0010ce4: lui        $a0, 0x7001
c0010ce8: jal        0x1e90
c0010cec: addiu      $a0, $a0, 0x1025
c0010cf0: lw         $s7, 0x48($s2)
c0010cf4: b16        -0x15c
c0010cf6: andi       $s7, $s7, 2
c0010cfa: jals       0x2d1c
c0010cfe: move       $a0, $s0
c0010d00: b16        -0x33e
c0010d02: lui        $v0, 0xcf80
c0010d06: srl        $v0, $t0, 5
c0010d0a: sll16      $v0, $v0, 2
c0010d0c: addu16     $a0, $a0, $v0
c0010d0e: lw16       $v0, ($a0)
c0010d10: sllv       $fp, $fp, $t0
c0010d14: or         $fp, $v0, $fp
c0010d18: jal        0xde34
c0010d1c: sw         $fp, ($a0)
c0010d20: b16        -0x3c2
c0010d22: addiu      $a0, $zero, 0xc50
c0010d26: jal        0x1c98
c0010d2a: addiu      $a0, $a0, 0x5007
c0010d2e: b16        -0x1f8
c0010d30: lui        $s7, 0xcf80
c0010d34: movep      $a1, $a2, $s2, $s1
c0010d36: jal        0x13664
c0010d3a: addiu      $a0, $gp, -0x134c
c0010d3e: b16        -0x27c
c0010d40: lw16       $v0, 0x34($s0)
c0010d42: lw16       $v1, 0x18($s0)
c0010d44: lw         $a2, 0x418($a0)
c0010d48: lw16       $a1, 0x30($s0)
c0010d4a: lw         $a3, 0x41c($a0)
c0010d4e: lui        $a0, 0xc1ff
c0010d52: lw         $v0, -0x1540($gp)
c0010d56: ori        $a0, $a0, 0xfffc
c0010d5a: and16      $a0, $v1
c0010d5c: movz       $a0, $zero, $v1
c0010d60: move       $v1, $a0
c0010d62: addiur2    $a0, $a1, 1
c0010d64: sw16       $a0, 0x30($s0)
c0010d66: andi16     $a1, $v0, 0x10
c0010d68: li16       $a0, 1
c0010d6a: sb         $a0, 0x2c($s0)
c0010d6e: swp        $a2, ($v1)
c0010d72: bnez16     $a1, 0x7c
c0010d74: lui        $a0, 0x7001
c0010d78: lw16       $v1, 0x1c($s0)
c0010d7a: addiu      $s6, $zero, 1
c0010d7e: ori        $v1, $v1, 1
c0010d82: b16        -0x25a
c0010d84: sw16       $v1, 0x1c($s0)
c0010d86: jal        0x1c98
c0010d8a: addiu      $a0, $a0, 0x1049
c0010d8e: b16        -0x214
c0010d90: lui        $v1, 0x4000
c0010d94: jal        0x1c98
c0010d98: addiu      $a0, $a0, 0x3010
c0010d9c: b16        -0x158
c0010d9e: lw         $v0, -0x1538($gp)
c0010da2: lw         $a3, -0x1340($gp)
c0010da6: li16       $a0, 0x31
c0010da8: jals       0x3fe4
c0010dac: move       $a2, $s0
c0010dae: b16        -0x15a
c0010db0: addiu      $a0, $zero, 0x430
c0010db4: lw         $v0, 8($s2)
c0010db8: lw         $a1, 0x6020($v1)
c0010dbc: lw         $a3, 0x90($s0)
c0010dc0: sw         $v0, 0x10($sp)
c0010dc2: lw         $a2, -0x1340($gp)
c0010dc6: li16       $a0, 7
c0010dc8: lw         $v0, 0xc($s2)
c0010dcc: sw         $s0, 0x20($sp)
c0010dce: swm32      $s0, $s1, 0x18($sp)
c0010dd2: sw         $v0, 0x14($sp)
c0010dd4: lw16       $v0, 0x20($s0)
c0010dd6: jal        0x3b18
c0010dda: sw         $v0, 0x24($sp)
c0010dde: b16        -0x360
c0010de0: lbu        $v0, 0x94($s0)
c0010de4: jal        0x1c98
c0010de8: addiu      $a0, $a0, 0x10e0
c0010dec: b16        -0x350
c0010dee: nop        
c0010df0: addiu      $a0, $a0, 0x300d
c0010df4: jals       0x1e90
c0010df8: move       $a1, $s0
c0010dfa: b16        -0x84
c0010dfc: lw         $v0, -0x1540($gp)
c0010e00: lw         $a1, 0xd20($v1)
c0010e04: lui        $a0, 0x7001
c0010e08: addiu      $a0, $a0, 0x1024
c0010e0c: jal        0x1e90
c0010e10: addu       $s6, $zero, $zero
c0010e14: b16        -0x2a8
c0010e16: lw         $v0, -0x1540($gp)
c0010e1a: nop        
c0010e1c: lw         $v0, -0x14b4($gp)
c0010e20: addiusp    -0x20
c0010e22: swm16      $s0, $s1, $ra, 0x14($sp)
c0010e24: andi16     $v0, $v0, 1
c0010e26: beqz       $v0, 0xca
c0010e2a: lw16       $s1, 4($a0)
c0010e2c: lbu        $v0, 0x44($a0)
c0010e30: bne        $v0, $zero, 0xc0
c0010e34: move       $s0, $a0
c0010e36: lw16       $v0, 0x18($s1)
c0010e38: lui        $a2, 0xc1ff
c0010e3c: lwp        $t0, 0x150($s1)
c0010e40: ori        $a2, $a2, 0xfffc
c0010e44: and        $v1, $v0, $a2
c0010e48: lui        $a1, 0xcf80
c0010e4c: movz       $v1, $zero, $v0
c0010e50: lw16       $a0, 4($s1)
c0010e52: lhu        $v0, 0x20($v1)
c0010e56: lw16       $a3, 8($s0)
c0010e58: sw         $t0, 0x428($a1)
c0010e5c: sw         $t1, 0x42c($a1)
c0010e60: sll16      $v1, $v0, 4
c0010e62: sll16      $v0, $v0, 6
c0010e64: lwp        $t0, 0x160($s1)
c0010e68: addu16     $v0, $v1, $v0
c0010e6a: and16      $a2, $a0
c0010e6c: sw         $t0, 0xcc0($a1)
c0010e70: sw         $t1, 0xcc4($a1)
c0010e74: addu16     $v0, $s1, $v0
c0010e76: movz       $a2, $zero, $a0
c0010e7a: addu16     $a0, $a2, $a3
c0010e7c: lwp        $a2, 0x168($v0)
c0010e80: sw         $a2, 0x438($a1)
c0010e84: sw         $a3, 0x43c($a1)
c0010e88: lw         $v1, 0x170($v0)
c0010e8c: lwp        $a2, 0x178($v0)
c0010e90: sw         $v1, 0x440($a1)
c0010e94: sw         $a2, 0x448($a1)
c0010e98: sw         $a3, 0x44c($a1)
c0010e9c: lw16       $v1, 0x3c($a0)
c0010e9e: lw         $a0, 0x180($v0)
c0010ea2: lw         $t1, 0x184($v0)
c0010ea6: or         $t0, $a0, $v1
c0010eaa: sw         $t0, 0x450($a1)
c0010eae: sw         $t1, 0x454($a1)
c0010eb2: lw         $a0, 0x188($v0)
c0010eb6: lw         $v1, 0x194($v0)
c0010eba: lw         $v0, 0x190($v0)
c0010ebe: sw         $a0, 0x458($a1)
c0010ec2: sw         $v0, 0x460($a1)
c0010ec6: sw         $v1, 0x464($a1)
c0010eca: lw         $a1, 0x168($s1)
c0010ece: lw         $v0, -0x1540($gp)
c0010ed2: andi16     $v0, $v0, 0x10
c0010ed4: bnez16     $v0, 0x22
c0010ed6: lw         $a2, 0x180($s1)
c0010eda: lw         $v0, -0x1538($gp)
c0010ede: ext        $v0, $v0, 0x10, 1
c0010ee2: bnez16     $v0, 0x42
c0010ee4: li16       $a0, 0x30
c0010ee6: li16       $v0, 1
c0010ee8: lui        $v1, 0xcf80
c0010eec: sw         $v0, 0x468($v1)
c0010ef0: sb         $v0, 0x44($s0)
c0010ef4: lwm16      $s0, $s1, $ra, 0x14($sp)
c0010ef6: jraddiusp  0x20
c0010ef8: ext        $a1, $a1, 0x10, 9
c0010efc: ext        $a2, $a2, 0x10, 9
c0010f00: lui        $a0, 0x7002
c0010f04: jal        0x2088
c0010f08: addiu      $a0, $a0, 0x300f
c0010f0c: lw         $v0, -0x1540($gp)
c0010f10: andi16     $v0, $v0, 0x10
c0010f12: beqz16     $v0, -0x3a
c0010f14: lui        $a0, 0x7000
c0010f18: jal        0x1c98
c0010f1c: addiu      $a0, $a0, 0x3011
c0010f20: b16        -0x44
c0010f22: lw         $v0, -0x1538($gp)
c0010f26: lw         $a1, -0x14cc($gp)
c0010f2a: lw16       $a3, 0xc($s0)
c0010f2c: jals       0x3fe4
c0010f30: move       $a2, $s1
c0010f32: b16        -0x4c
c0010f34: li16       $v0, 1
c0010f36: nop        
c0010f38: li16       $v1, 2
c0010f3a: lui        $v0, 0xcf80
c0010f3e: sw         $v1, 0xcb8($v0)
c0010f42: addiu      $a0, $zero, 0xcb8
c0010f46: move       $a1, $zero
c0010f48: j          0x8860
c0010f4c: li16       $a2, 2
c0010f4e: nop        
c0010f50: lui        $v0, 0xcf80
c0010f54: lw         $v1, 0xcb4($v0)
c0010f58: lw         $v0, 0xcb0($v0)
c0010f5c: addiusp    -0x38
c0010f5e: swm16      $s0, $s1, $s2, $s3, $ra, -0x1c($sp)
c0010f60: andi       $s3, $a3, 0xff
c0010f64: addiu      $t0, $v0, 0x200
c0010f68: sltu       $v0, $t0, $v0
c0010f6c: andi       $t1, $t0, 3
c0010f70: lw16       $a3, 8($a1)
c0010f72: beqz       $t1, 6
c0010f76: addu16     $v0, $v0, $v1
c0010f78: lwm16      $s0, $s1, $s2, $s3, $ra, -0x1c($sp)
c0010f7a: jraddiusp  0x38
c0010f7c: li16       $v1, 2
c0010f7e: sw         $v1, 0x10($sp)
c0010f80: li16       $s0, 1
c0010f82: addiu      $v1, $zero, 0x100
c0010f86: sw         $v1, 0x14($sp)
c0010f88: sw         $s0, 0x18($sp)
c0010f8a: sw         $zero, 0x1c($sp)
c0010f8c: move       $s1, $a2
c0010f8e: move       $s2, $a0
c0010f90: move       $a2, $a1
c0010f92: move       $a0, $t0
c0010f94: move       $a1, $v0
c0010f96: jals       0xdd5c
c0010f9a: addiur2    $a3, $a3, 1
c0010f9c: beqz16     $v0, -0x26
c0010f9e: move       $a0, $v0
c0010fa0: beqz       $s3, 0x1c
c0010fa4: lw         $v1, 8($s2)
c0010fa8: addiu      $a2, $v1, 0x1f
c0010fac: srl16      $a2, $a2, 5
c0010fae: beqz16     $a2, 8
c0010fb0: move       $a1, $zero
c0010fb2: jals       0x15db4
c0010fb6: sll16      $a2, $a2, 2
c0010fb8: lwm16      $s0, $s1, $s2, $s3, $ra, -0x1c($sp)
c0010fba: j          0xde34
c0010fbe: addiusp    0x38
c0010fc0: srl16      $v0, $s1, 5
c0010fc2: sll16      $v0, $v0, 2
c0010fc4: addu16     $a0, $a0, $v0
c0010fc6: lw16       $v0, ($a0)
c0010fc8: sllv       $s0, $s0, $s1
c0010fcc: or16       $s0, $v0
c0010fce: sw         $s0, ($a0)
c0010fd2: lwm16      $s0, $s1, $s2, $s3, $ra, -0x1c($sp)
c0010fd4: j          0xde34
c0010fd8: addiusp    0x38
c0010fda: nop        
c0010fdc: lw16       $v0, 0x10($a0)
c0010fde: addiusp    -0x30
c0010fe0: swm16      $s0, $s1, $ra, -0x1c($sp)
c0010fe2: lui        $s1, 0xc1ff
c0010fe6: ori        $s1, $s1, 0xfffc
c0010fea: beqz       $v0, 0x98
c0010fee: and16      $s1, $v0
c0010ff0: beqz       $s1, 0x92
c0010ff4: lui        $v0, 0xcf80
c0010ff8: lw         $v1, 0xcb4($v0)
c0010ffc: lw         $v0, 0xcb0($v0)
c0011000: move       $a3, $a2
c0011002: move       $s0, $a0
c0011004: move       $a2, $a1
c0011006: li16       $a0, 2
c0011008: addiu      $a1, $zero, 0x100
c001100c: sw         $a0, 0x10($sp)
c001100e: sw         $a1, 0x14($sp)
c0011010: addiu      $a0, $v0, 0x200
c0011014: sw         $zero, 0x18($sp)
c0011016: sw         $zero, 0x1c($sp)
c0011018: sltu       $a1, $a0, $v0
c001101c: jals       0xdd5c
c0011020: addu16     $a1, $a1, $v1
c0011022: beqzc      $v0, 0x52
c0011026: sw16       $zero, ($s1)
c0011028: lw16       $v1, 8($s0)
c001102a: beqz16     $v1, 0x46
c001102c: move       $t0, $s1
c001102e: move       $t2, $zero
c0011030: movep      $a1, $a2, $zero, $zero
c0011032: addiu      $t1, $zero, 0x800
c0011036: bne        $a1, $t1, 0xe
c001103a: nop        
c001103c: b16        0x2c
c001103e: addius5    $t2, 1
c0011040: beq        $a1, $t1, 0x3e
c0011044: sw         $zero, ($t0)
c0011048: srl16      $v1, $a1, 3
c001104a: addu16     $a2, $v0, $v1
c001104c: andi16     $v1, $a1, 7
c001104e: bnezc      $v1, 2
c0011052: lbu16      $a3, ($a2)
c0011054: srav       $v1, $a3, $v1
c0011058: andi16     $v1, $v1, 1
c001105a: beqz16     $v1, -0x1c
c001105c: addiur2    $a1, $a1, 1
c001105e: addiur2    $a1, $a1, -1
c0011060: sw         $a1, ($t0)
c0011064: addiur2    $a1, $a1, 1
c0011066: lw16       $v1, 8($s0)
c0011068: addius5    $t2, 1
c001106a: sltu       $a2, $t2, $v1
c001106e: bnez16     $a2, -0x3a
c0011070: addius5    $t0, 4
c0011072: jals       0xde34
c0011076: nop        
c0011078: sw16       $zero, ($s0)
c001107a: lw16       $v0, ($s1)
c001107c: sw16       $v0, 4($s0)
c001107e: lwm16      $s0, $s1, $ra, -0x1c($sp)
c0011080: jraddiusp  0x30
c0011082: b16        -0x1c
c0011084: lw16       $v1, 8($s0)
c0011086: sw16       $zero, ($a0)
c0011088: sw16       $zero, 4($a0)
c001108a: lwm16      $s0, $s1, $ra, -0x1c($sp)
c001108c: jraddiusp  0x30
c001108e: nop        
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
c0011458: li16       $v0, 1
c001145a: lw16       $v0, 0x1c($s1)
c001145c: addiu      $v1, $zero, -2
c0011460: and16      $v1, $v0
c0011462: lw         $v0, -0x1540($gp)
c0011466: sw16       $v1, 0x1c($s1)
c0011468: andi       $v0, $v0, 0x400
c001146c: beqz       $v0, -0x2e4
c0011470: sb         $zero, 0x44($s2)
c0011474: move       $a3, $zero
c0011476: move       $v0, $zero
c0011478: b16        0x46
c001147a: move       $a0, $zero
c001147c: b16        -0x3c4
c001147e: move       $s0, $zero
c0011480: move       $a0, $s5
c0011482: li16       $a1, 1
c0011484: jals       0x1234c
c0011488: move       $a2, $zero
c001148a: bnezc      $v0, 0x3a2
c001148e: li16       $v0, 3
c0011490: b16        -0x320
c0011492: sw         $v0, 0x4c($s5)
c0011496: jals       0xa28c
c001149a: nop        
c001149c: b16        -0x390
c001149e: lw         $v0, -0x1544($gp)
c00114a2: jals       0xdc70
c00114a6: move       $a0, $s1
c00114a8: bne        $v0, $zero, -0x396
c00114ac: move       $v0, $zero
c00114ae: b16        -0x366
c00114b0: nop        
c00114b2: lw         $a0, 0x48($s5)
c00114b6: b16        -0xf8
c00114b8: and16      $a0, $a1
c00114ba: lw         $a0, 0x4c($s5)
c00114be: move       $a3, $s5
c00114c0: lw         $v1, 0x34($sp)
c00114c2: sw         $a0, 0x10($sp)
c00114c4: sw         $s1, 0x14($sp)
c00114c6: lui        $a0, 0x7006
c00114ca: sw         $v1, 0x18($sp)
c00114cc: move       $a2, $v0
c00114ce: ori        $a0, $a0, 0xb00f
c00114d2: jals       0x2748
c00114d6: li16       $a1, 2
c00114d8: b16        -0x34c
c00114da: li16       $v0, 1
c00114dc: lw         $v0, -0x1540($gp)
c00114e0: andi16     $v0, $v0, 2
c00114e2: bnez16     $v0, 0x7c
c00114e4: lui        $a0, 0x7000
c00114e8: move       $t0, $zero
c00114ea: lui        $a3, 4
c00114ee: lui        $a0, 0xcf80
c00114f2: lw         $v0, 0x3b0($a0)
c00114f6: lw         $v1, 0x130($a0)
c00114fa: addiu      $a1, $t0, 1
c00114fe: sltu       $a2, $a1, $a3
c0011502: ext        $v0, $v0, 0, 0x15
c0011506: andi16     $v1, $v1, 0x80
c0011508: bne        $v1, $zero, 0xca
c001150c: sltiu      $v0, $v0, 2
c0011510: bnezc      $a2, 0x58
c0011514: beq        $a1, $a3, 0x1e
c0011518: lw         $v1, -0x1518($gp)
c001151c: bnez16     $v0, -0x30
c001151e: li16       $v1, 1
c0011520: lw         $v0, -0x1518($gp)
c0011524: sw         $zero, 0xdd4($v0)
c0011528: lui        $v0, 0xcf80
c001152c: sw         $v1, 0xcf8($v0)
c0011530: b16        -0x116
c0011532: lui        $a0, 0xcf80
c0011536: lw         $v0, -0x1540($gp)
c001153a: andi       $v0, $v0, 0x400
c001153e: bne        $v0, $zero, 0x378
c0011542: sw         $zero, 0xdd4($v1)
c0011546: lui        $v0, 0xcf80
c001154a: lw         $a3, 0x3b0($v0)
c001154e: addiu      $a0, $zero, 0x3b0
c0011552: li16       $a1, 2
c0011554: jals       0xd564
c0011558: li16       $a2, 2
c001155a: b16        -0x140
c001155c: lui        $a0, 0xcf80
c0011560: jal        0x1c98
c0011564: addiu      $a0, $a0, 0x10a8
c0011568: b16        -0x80
c001156a: move       $t0, $zero
c001156c: b16        -0x52
c001156e: move       $t0, $a1
c0011570: sw         $a0, 0x250($v0)
c0011574: move       $a1, $zero
c0011576: addiu      $a0, $zero, 0x250
c001157a: jals       0x8860
c001157e: li16       $a2, 1
c0011580: bne        $v0, $zero, -0x36e
c0011584: move       $v0, $zero
c0011586: b          -0x440
c001158a: nop        
c001158c: lw         $a2, -0x107c($gp)
c0011590: lui        $a0, 0x7002
c0011594: addiu      $a0, $a0, 0x500f
c0011598: jals       0x2088
c001159c: move       $a1, $s5
c001159e: lw         $v0, -0x1540($gp)
c00115a2: andi16     $v0, $v0, 0x80
c00115a4: beqzc      $v0, -0x3f4
c00115a8: lw         $a1, 0x60($s5)
c00115ac: lw         $a0, 0x90($s5)
c00115b0: lw         $v0, 0x94($s5)
c00115b4: lw         $a3, 0x64($s5)
c00115b8: sw         $a1, 0x10($sp)
c00115ba: sw         $a0, 0x18($sp)
c00115bc: sw         $v0, 0x14($sp)
c00115be: sw         $s7, 0x1c($sp)
c00115c0: lui        $a0, 0x7007
c00115c4: addiu      $a0, $a0, 0x5021
c00115c8: move       $a1, $s1
c00115ca: jals       0x2790
c00115ce: move       $a2, $s5
c00115d0: b          -0x41e
c00115d4: lw         $v1, 0x38($sp)
c00115d6: lw         $v0, -0x1518($gp)
c00115da: sw         $zero, 0xdd4($v0)
c00115de: li16       $v0, 1
c00115e0: sw         $v0, 0xcf8($a0)
c00115e4: b16        -0x1ca
c00115e6: lui        $a0, 0xcf80
c00115ea: andi       $v0, $v0, 0x400
c00115ee: bne        $v0, $zero, 0x244
c00115f2: lui        $a0, 0x7004
c00115f6: lw         $a2, 0x1c($s6)
c00115fa: li16       $v0, 2
c00115fc: lwp        $a0, 0x90($s5)
c0011600: sw         $s7, 0x10($sp)
c0011602: sw         $v0, 0x14($sp)
c0011604: jals       0xdf5c
c0011608: move       $a3, $s0
c001160a: lwp        $a0, 0xa8($s5)
c001160e: or         $v0, $a0, $a1
c0011612: beqz       $v0, -0x432
c0011616: li16       $v0, 1
c0011618: lw         $v0, -0x1540($gp)
c001161c: andi       $v0, $v0, 0x400
c0011620: bne        $v0, $zero, 0x2b0
c0011624: move       $a3, $a0
c0011626: li16       $v0, 2
c0011628: sw         $s7, 0x10($sp)
c001162a: sw         $v0, 0x14($sp)
c001162c: addiu      $a2, $zero, 0x300
c0011630: jals       0xdf5c
c0011634: move       $a3, $s0
c0011636: b          -0x456
c001163a: li16       $v0, 1
c001163c: lw         $a1, 0xa4($s5)
c0011640: lw         $a2, 0xa0($s5)
c0011644: lui        $a0, 0x7003
c0011648: jal        0x22b0
c001164c: addiu      $a0, $a0, 0x5018
c0011650: b16        -0x32a
c0011652: lw         $v0, 0x30($sp)
c0011654: lw         $a2, 0x18($s6)
c0011658: sw         $a0, 0xcb0($v0)
c001165c: sw         $a1, 0xcb4($v0)
c0011660: sw         $a2, 0xc48($v0)
c0011664: lw         $v0, 0x30($sp)
c0011666: beqz16     $v0, 8
c0011668: lui        $v0, 0xcf80
c001166c: sw         $zero, 0x78($s5)
c0011670: li16       $a0, 1
c0011672: sw         $zero, 0xce0($v0)
c0011676: sw         $a0, 0xcb8($v0)
c001167a: lw         $a0, 0x78($s5)
c001167e: sw         $a0, 0xd20($v0)
c0011682: lw         $v0, 0x48($fp)
c0011686: andi16     $v0, $v0, 2
c0011688: beqz       $v0, -0x372
c001168c: addiu      $a0, $s5, 0x70
c0011690: move       $a1, $s0
c0011692: jals       0x10fdc
c0011696: move       $a2, $s7
c0011698: b16        -0x37c
c001169a: lw         $v0, -0x1540($gp)
c001169e: lw         $a0, 0x48($fp)
c00116a2: andi16     $a0, $a0, 4
c00116a4: beqzc      $a0, -0x476
c00116a8: lwp        $a0, 0x10($s6)
c00116ac: sw         $a0, 0xc80($v0)
c00116b0: sw         $a1, 0xc84($v0)
c00116b4: b          -0x472
c00116b8: lw         $a0, 0x34($fp)
c00116bc: beqz16     $v0, 0xa
c00116be: lw         $v1, -0xf90($gp)
c00116c2: b16        -0x2c2
c00116c4: sb         $zero, -0xee8($gp)
c00116c8: lui        $v0, 0xffff
c00116cc: bne        $v1, $v0, -0xe
c00116d0: lui        $v0, 0xcf80
c00116d4: lw         $a2, 0x160($v0)
c00116d8: lw         $a3, 0x164($v0)
c00116dc: xor        $v1, $a2, $a3
c00116e0: bgez       $v1, 0xa
c00116e4: nop        
c00116e6: lw         $a2, 0x160($v0)
c00116ea: lw         $a3, 0x164($v0)
c00116ee: lw         $v0, -0xef8($gp)
c00116f2: andi16     $a1, $a3, 0xffff
c00116f4: li16       $a0, 0x14
c00116f6: addiu      $v1, $v0, -2
c00116fa: sltu       $v0, $v1, $v0
c00116fe: addu16     $a2, $v1, $a2
c0011700: addiur2    $v0, $v0, -1
c0011702: sltu       $v1, $a2, $v1
c0011706: addu16     $a3, $v0, $a1
c0011708: jals       0xac24
c001170c: addu16     $a3, $v1, $a3
c001170e: b16        -0x30e
c0011710: sb         $zero, -0xee8($gp)
c0011714: lw         $a0, 0xc($fp)
c0011718: lw16       $v0, 0x20($s1)
c001171a: lw         $t1, 8($fp)
c001171e: lw         $a1, 0x6020($a1)
c0011722: lw         $a2, 0xc($s2)
c0011726: lw         $a3, 0x90($s1)
c001172a: sw         $a0, 0x14($sp)
c001172c: sw         $v0, 0x24($sp)
c001172e: sw         $t1, 0x10($sp)
c0011730: sw         $s1, 0x18($sp)
c0011732: sw         $s5, 0x1c($sp)
c0011734: sw         $s1, 0x20($sp)
c0011736: jals       0x3b18
c001173a: li16       $a0, 8
c001173c: b16        -0x348
c001173e: lw         $v0, -0x153c($gp)
c0011742: lw         $v0, 0x48($fp)
c0011746: lw         $a2, 0xc($s2)
c001174a: lw16       $a3, 0x20($s1)
c001174c: lw         $a1, 8($fp)
c0011750: lw         $a0, 0xc($fp)
c0011754: lw         $t1, 0x90($s1)
c0011758: ext        $v0, $v0, 1, 1
c001175c: sw         $a2, 0x24($sp)
c001175e: lw         $a2, 0x34($sp)
c0011760: sw         $a3, 0x20($sp)
c0011762: sw         $a1, 0x28($sp)
c0011764: sw         $a0, 0x2c($sp)
c0011766: sw         $v1, 0x10($sp)
c0011768: sw         $v0, 0x14($sp)
c001176a: sw         $s4, 0x18($sp)
c001176c: sw         $t1, 0x1c($sp)
c001176e: lui        $a0, 0x700b
c0011772: addiu      $a0, $a0, 0x1077
c0011776: move       $a1, $s1
c0011778: jals       0x28d8
c001177c: move       $a3, $s5
c001177e: b16        -0x396
c0011780: lw         $v0, -0x153c($gp)
c0011784: lw         $a2, -0x107c($gp)
c0011788: move       $a1, $s5
c001178a: jals       0x14238
c001178e: li16       $a3, 1
c0011790: b16        -0x3e8
c0011792: lw         $v0, -0x1544($gp)
c0011796: move       $a0, $s0
c0011798: move       $a1, $s5
c001179a: li16       $a2, 1
c001179c: sw         $v0, 0x10($sp)
c001179e: jals       0x12368
c00117a2: move       $a3, $zero
c00117a4: b          -0x41e
c00117a8: lw         $v0, 0x48($fp)
c00117ac: lw         $v0, -0x1540($gp)
c00117b0: andi16     $a0, $v0, 0x10
c00117b2: bne        $a0, $zero, 0x9e
c00117b6: li16       $a2, 1
c00117b8: lhu        $s6, 0x20($s3)
c00117bc: lwp        $a0, 0x158($s1)
c00117c0: subu       $s6, $a2, $s6
c00117c4: lui        $a2, 0xcf80
c00117c8: sw         $a0, 0x408($a2)
c00117cc: sw         $a1, 0x40c($a2)
c00117d0: andi       $s6, $s6, 0xffff
c00117d4: lwp        $a2, ($s3)
c00117d8: lui        $a0, 0xcf80
c00117dc: sh         $s6, 0x20($s3)
c00117e0: sw         $a2, 0x418($a0)
c00117e4: sw         $a3, 0x41c($a0)
c00117e8: b          -0x46e
c00117ec: andi16     $v0, $v0, 0x40
c00117ee: lw         $a2, 0x84($s5)
c00117f2: lui        $v0, 0xc1ff
c00117f6: ori        $v0, $v0, 0xfffc
c00117fa: beqz16     $a2, 8
c00117fc: and        $a0, $a2, $v0
c0011800: bnezc      $a0, 0xa4
c0011804: addiu      $v0, $zero, -9
c0011808: and16      $a1, $v0
c001180a: b          -0x4c8
c001180e: sw         $a1, 0x48($s5)
c0011812: jal        0x141f8
c0011816: lw         $a0, -0x107c($gp)
c001181a: b          -0x604
c001181e: lw         $a0, 0x30($fp)
c0011822: li16       $a0, 3
c0011824: sw         $a0, 0xce0($v0)
c0011828: b          -0x532
c001182c: lui        $v0, 0xcf80
c0011830: b          -0x6c2
c0011834: li16       $v0, 1
c0011836: lw         $v0, 0x1c($s6)
c001183a: lw         $a3, 0x90($s5)
c001183e: lw         $a2, 0x94($s5)
c0011842: sw         $v0, 0x10($sp)
c0011844: ori        $a0, $a0, 0xb016
c0011848: jals       0x24d8
c001184c: move       $a1, $s1
c001184e: b16        -0x256
c0011850: lw         $a2, 0x1c($s6)
c0011854: lw         $a3, 0x158($s1)
c0011858: lw         $a2, 0x15c($s1)
c001185c: lui        $a0, 0x7003
c0011860: move       $a1, $s1
c0011862: jal        0x22b0
c0011866: addiu      $a0, $a0, 0x300e
c001186a: lw         $v0, -0x1540($gp)
c001186e: lhu        $a1, 0x20($s3)
c0011872: lwp        $t2, 0x158($s1)
c0011876: addiu      $s6, $zero, 1
c001187a: lui        $t1, 0xcf80
c001187e: subu       $s6, $s6, $a1
c0011882: andi16     $a3, $v0, 0x10
c0011884: sw         $t2, 0x408($t1)
c0011888: andi       $s6, $s6, 0xffff
c001188c: sw         $t3, 0x40c($t1)
c0011890: beqz       $a3, -0xc0
c0011894: lui        $a0, 0x7002
c0011898: addiu      $a0, $a0, 0x301e
c001189c: jals       0x2088
c00118a0: move       $a2, $s6
c00118a2: b16        -0xd0
c00118a4: lw         $v0, -0x1540($gp)
c00118a8: lw         $a2, 0x88($s5)
c00118ac: move       $a1, $zero
c00118ae: jals       0x15db4
c00118b2: sll16      $a2, $a2, 2
c00118b4: b16        -0xb2
c00118b6: lw         $a1, 0x48($s5)
c00118ba: lui        $a0, 0x7003
c00118be: ori        $a0, $a0, 0xb00d
c00118c2: li16       $a1, 1
c00118c4: addiu      $a2, $zero, 0x3b0
c00118c8: jals       0x22b0
c00118cc: li16       $a3, 2
c00118ce: b16        -0x386
c00118d0: lui        $v0, 0xcf80
c00118d4: addiu      $v0, $zero, 0x300
c00118d8: sw         $v0, 0x10($sp)
c00118da: lui        $a0, 0x7004
c00118de: move       $a2, $a1
c00118e0: ori        $a0, $a0, 0xb045
c00118e4: jals       0x24d8
c00118e8: move       $a1, $s1
c00118ea: lwp        $a0, 0xa8($s5)
c00118ee: b16        -0x2c8
c00118f0: li16       $v0, 2
c00118f2: nop        
c00118f4: addiusp    -0x50
c00118f6: swm32      $s0, $s1, $s2, $ra, 0x40($sp)
c00118fa: move       $s2, $a1
c00118fc: move       $s0, $a0
c00118fe: bne        $a1, $zero, 0xaa
c0011902: move       $s1, $a2
c0011904: beqz16     $a2, 0x18
c0011906: li16       $v0, 1
c0011908: beq        $a2, $v0, 0x56
c001190c: lw         $v1, -0x1540($gp)
c0011910: andi16     $v1, $v1, 0x80
c0011912: bne        $v1, $zero, 0xec
c0011916: move       $v0, $zero
c0011918: lwm32      $s0, $s1, $s2, $ra, 0x40($sp)
c001191c: jraddiusp  0x50
c001191e: lw16       $a2, 0x20($a0)
c0011920: lw         $t3, 0x10($a0)
c0011924: lw16       $a3, 0x24($a0)
c0011926: lwp        $t0, 8($s0)
c001192a: lui        $v0, 0xcf80
c001192e: move       $t2, $zero
c0011930: li16       $v1, 1
c0011932: sw         $t0, 0x210($v0)
c0011936: sw         $t1, 0x214($v0)
c001193a: sw         $t2, 0x220($v0)
c001193e: sw         $t3, 0x224($v0)
c0011942: sw         $a2, 0x390($v0)
c0011946: sw         $a3, 0x394($v0)
c001194a: sw         $v1, 0x208($v0)
c001194e: addiu      $a0, $zero, 0x208
c0011952: jals       0x8860
c0011956: li16       $a2, 1
c0011958: bnez16     $v0, -0x4a
c001195a: lw         $v1, -0x1540($gp)
c001195e: b16        -0x48
c0011960: li16       $v0, 1
c0011962: lw16       $v1, 0x10($a0)
c0011964: lw         $t2, 0x20($a0)
c0011968: lw         $t3, 0x24($a0)
c001196c: lwp        $t0, 8($s0)
c0011970: lui        $v0, 0xcf80
c0011974: srl        $t5, $v1, 0xa
c0011978: sll        $t4, $v1, 0x16
c001197c: sw         $t0, 0x218($v0)
c0011980: sw         $t1, 0x21c($v0)
c0011984: sw         $t4, 0x230($v0)
c0011988: sw         $t5, 0x234($v0)
c001198c: sw         $t2, 0x398($v0)
c0011990: sw         $t3, 0x39c($v0)
c0011994: sw         $a2, 0x200($v0)
c0011998: jal        0x8860
c001199c: addiu      $a0, $zero, 0x200
c00119a0: bne        $v0, $zero, -0x94
c00119a4: lw         $v1, -0x1540($gp)
c00119a8: b16        -0x92
c00119aa: li16       $v0, 1
c00119ac: li16       $v0, 1
c00119ae: bne        $a1, $v0, -0xa2
c00119b2: lw         $v1, -0x1540($gp)
c00119b6: beqz       $a2, 0x88
c00119ba: lui        $v0, 0xcf80
c00119be: bne        $a2, $a1, -0xb0
c00119c2: andi16     $v1, $v1, 0x80
c00119c4: lw16       $v1, 0x10($s0)
c00119c6: lwp        $a0, 8($s0)
c00119ca: lui        $v0, 0xcf80
c00119ce: sw         $a0, 0x2078($v0)
c00119d2: sw         $a1, 0x207c($v0)
c00119d6: sw         $v1, 0x2080($v0)
c00119da: addiu      $a0, $zero, 0x20a8
c00119de: move       $a1, $zero
c00119e0: lwp        $t0, 0x20($s0)
c00119e4: sw         $t0, 0x2090($v0)
c00119e8: sw         $t1, 0x2094($v0)
c00119ec: sw         $a2, 0x20a8($v0)
c00119f0: jals       0x8860
c00119f4: nop        
c00119f6: bne        $v0, $zero, -0xea
c00119fa: lw         $v1, -0x1540($gp)
c00119fe: b16        -0xe8
c0011a00: li16       $v0, 1
c0011a02: lw16       $a1, 0x10($s0)
c0011a04: lw16       $a0, 0x20($s0)
c0011a06: lw         $t2, 0x1c($s0)
c0011a0a: lw         $t1, 0x14($s0)
c0011a0e: lw         $t0, 0x18($s0)
c0011a12: lw16       $v1, 0x24($s0)
c0011a14: lwp        $a2, 8($s0)
c0011a18: sw         $a1, 0x28($sp)
c0011a1a: sw         $a0, 0x2c($sp)
c0011a1c: sw         $a3, 0x1c($sp)
c0011a1e: sw         $a2, 0x20($sp)
c0011a20: sw         $t2, 0x10($sp)
c0011a22: sw         $t1, 0x14($sp)
c0011a24: sw         $t0, 0x18($sp)
c0011a26: sw         $zero, 0x24($sp)
c0011a28: sw         $v1, 0x30($sp)
c0011a2a: lui        $a0, 0x700c
c0011a2e: addiu      $a0, $a0, 0x501f
c0011a32: movep      $a1, $a2, $s0, $s2
c0011a34: move       $a3, $s1
c0011a36: jal        0x2934
c0011a3a: sw         $v0, 0x38($sp)
c0011a3e: b16        -0x128
c0011a40: lw         $v0, 0x38($sp)
c0011a42: lw16       $v1, 0x10($s0)
c0011a44: lwp        $a0, 8($s0)
c0011a48: li16       $a2, 1
c0011a4a: sw         $a0, 0x20b8($v0)
c0011a4e: sw         $a1, 0x20bc($v0)
c0011a52: sw         $v1, 0x20c0($v0)
c0011a56: addiu      $a0, $zero, 0x20b0
c0011a5a: move       $a1, $zero
c0011a5c: lw         $t0, 0x20($s0)
c0011a60: lw         $t1, 0x24($s0)
c0011a64: sw         $t0, 0x20d0($v0)
c0011a68: sw         $t1, 0x20d4($v0)
c0011a6c: sw         $s2, 0x20b0($v0)
c0011a70: jals       0x8860
c0011a74: nop        
c0011a76: bne        $v0, $zero, -0x16a
c0011a7a: lw         $v1, -0x1540($gp)
c0011a7e: b16        -0x168
c0011a80: li16       $v0, 1
c0011a82: nop        
c0011a84: lw         $v0, -0x1074($gp)
c0011a88: addiusp    -0x48
c0011a8a: swm32      $s0, $s1, $s2, $s3, $s4, $s5, $ra, 0x2c($sp)
c0011a8e: sh         $zero, 0x1c($sp)
c0011a92: move       $s0, $a0
c0011a94: move       $s1, $a1
c0011a96: move       $s2, $a2
c0011a98: beq        $v0, $a0, 0x274
c0011a9c: sh         $zero, 0x18($sp)
c0011aa0: lw         $v0, -0x1070($gp)
c0011aa4: beq        $v0, $s0, 0x280
c0011aa8: li16       $v0, 1
c0011aaa: lw         $v0, -0x106c($gp)
c0011aae: beq        $v0, $s0, 0x23c
c0011ab2: lw         $v0, -0x1068($gp)
c0011ab6: beq        $v0, $s0, 0x24c
c0011aba: li16       $v0, 1
c0011abc: lbu        $v0, 0x1c($sp)
c0011ac0: beqz16     $v0, 0x48
c0011ac2: lbu        $v0, 0x1d($sp)
c0011ac6: lw         $v0, -0x1348($gp)
c0011aca: beqz16     $v0, 0x3e
c0011acc: lbu        $v0, 0x1d($sp)
c0011ad0: beqz       $v0, 0x182
c0011ad4: move       $s3, $zero
c0011ad6: lw         $v0, -0x12f8($gp)
c0011ada: beqz       $v0, 0x178
c0011ade: lbu        $v0, -0xe88($gp)
c0011ae2: bne        $v0, $zero, 0x174
c0011ae6: lui        $v0, 0xcf80
c0011aea: lui        $v1, 0xcf80
c0011aee: lw         $v0, 0xf08($v1)
c0011af2: andi16     $v0, $v0, 3
c0011af4: bne        $v0, $zero, 0x162
c0011af8: lui        $v0, 0xcf80
c0011afc: lw         $s3, 0x2a8($v1)
c0011b00: xori       $s3, $s3, 2
c0011b04: b16        0x150
c0011b06: ext        $s3, $s3, 1, 1
c0011b0a: beqz16     $v0, 0x76
c0011b0c: move       $s3, $zero
c0011b0e: lw         $v0, -0x12f8($gp)
c0011b12: beqz16     $v0, 0x6e
c0011b14: lbu        $v0, -0xe88($gp)
c0011b18: bnez16     $v0, 0x6a
c0011b1a: move       $s4, $zero
c0011b1c: lui        $v1, 0xcf80
c0011b20: lw         $v0, 0xf08($v1)
c0011b24: andi16     $v0, $v0, 3
c0011b26: bnezc      $v0, 0x5a
c0011b2a: lw         $s3, 0x2a8($v1)
c0011b2e: move       $s4, $zero
c0011b30: xori       $s3, $s3, 2
c0011b34: ext        $s3, $s3, 1, 1
c0011b38: beqz       $s3, 0x48
c0011b3c: lui        $v0, 0xcf80
c0011b40: lw         $a1, 0x2a0($v0)
c0011b44: lw         $v0, -0x1540($gp)
c0011b48: andi16     $v0, $v0, 0x40
c0011b4a: bne        $v0, $zero, 0x366
c0011b4e: lui        $a0, 0x7001
c0011b52: lui        $s5, 0xcf80
c0011b56: lw         $v0, 0x2a0($s5)
c0011b5a: addiu      $a0, $zero, 0x2a8
c0011b5e: li16       $a1, 2
c0011b60: li16       $a2, 2
c0011b62: ori        $v0, $v0, 2
c0011b66: sw         $v0, 0x2a0($s5)
c0011b6a: jal        0x8860
c0011b6e: addiu      $s3, $zero, 1
c0011b72: bnez16     $v0, 0x10
c0011b74: lw         $v0, -0x1540($gp)
c0011b78: andi16     $v0, $v0, 0x40
c0011b7a: bnezc      $v0, 0x21c
c0011b7e: b16        0x78
c0011b80: move       $v0, $zero
c0011b82: move       $s4, $zero
c0011b84: lw16       $v0, 0x1c($s0)
c0011b86: lw16       $v1, 8($s0)
c0011b88: lw         $t0, 0xc($s0)
c0011b8c: lw16       $a1, 0x10($s0)
c0011b8e: subu16     $s1, $s1, $v0
c0011b90: subu       $s1, $s1, $s2
c0011b94: sll16      $a0, $s1, 2
c0011b96: lbu        $a3, 0x18($sp)
c0011b9a: subu16     $a0, $v1, $a0
c0011b9c: sltu       $v1, $v1, $a0
c0011ba0: subu       $t3, $t0, $v1
c0011ba4: move       $t2, $a0
c0011ba6: addu16     $v0, $s1, $v0
c0011ba8: addu16     $v1, $a1, $s1
c0011baa: sw         $s2, 0x30($s0)
c0011bae: sw16       $v0, 0x1c($s0)
c0011bb0: swp        $t2, 8($s0)
c0011bb4: beqz16     $a3, 0x1a
c0011bb6: sw16       $v1, 0x10($s0)
c0011bb8: lw         $v0, -0x1074($gp)
c0011bbc: beq        $v0, $s0, 0x20e
c0011bc0: lui        $v0, 0xcf80
c0011bc4: lw         $v0, -0x1070($gp)
c0011bc8: beq        $v0, $s0, 0x254
c0011bcc: lui        $v0, 0xcf80
c0011bd0: lbu        $v0, 0x19($sp)
c0011bd4: bnez16     $v0, 0x28
c0011bd6: lw         $v0, -0x106c($gp)
c0011bda: bne        $s4, $zero, 0xba
c0011bde: addiu      $s2, $zero, 1
c0011be2: bnezc      $s3, 0x14c
c0011be6: beqz       $s2, 0xe
c0011bea: move       $v0, $zero
c0011bec: lw         $v1, -0x1540($gp)
c0011bf0: andi16     $v1, $v1, 0x40
c0011bf2: bne        $v1, $zero, 0x1b8
c0011bf6: li16       $v0, 1
c0011bf8: lwm32      $s0, $s1, $s2, $s3, $s4, $s5, $ra, 0x2c($sp)
c0011bfc: jraddiusp  0x48
c0011bfe: beq        $v0, $s0, 0x262
c0011c02: lui        $v0, 0xcf80
c0011c06: lw         $v0, -0x1068($gp)
c0011c0a: bne        $v0, $s0, -0x34
c0011c0e: lui        $v0, 0xcf80
c0011c12: lw         $v1, 0x2088($v0)
c0011c16: lwp        $a0, 8($s0)
c0011c1a: lw         $t1, 0x2098($v0)
c0011c1e: lw         $t0, 0x20a0($v0)
c0011c22: addu16     $v1, $s1, $v1
c0011c24: sw         $a0, 0x2078($v0)
c0011c28: sw         $a1, 0x207c($v0)
c0011c2c: sw         $v1, 0x2080($v0)
c0011c30: li16       $v1, 1
c0011c32: sw         $t1, 0x2090($v0)
c0011c36: sw         $t0, 0x2094($v0)
c0011c3a: sw         $v1, 0x20a8($v0)
c0011c3e: addiu      $a0, $zero, 0x20a8
c0011c42: move       $a1, $zero
c0011c44: jals       0x8860
c0011c48: li16       $a2, 1
c0011c4a: beqz       $s4, -0x6c
c0011c4e: move       $s2, $v0
c0011c50: b16        0x4a
c0011c52: lui        $v0, 0xcf80
c0011c56: lui        $v0, 0xcf80
c0011c5a: lw         $a1, 0x2a0($v0)
c0011c5e: lw         $v0, -0x1540($gp)
c0011c62: andi16     $v0, $v0, 0x40
c0011c64: bne        $v0, $zero, 0x120
c0011c68: lui        $a0, 0x7001
c0011c6c: lui        $s5, 0xcf80
c0011c70: lw         $v0, 0x2a0($s5)
c0011c74: addiu      $a0, $zero, 0x2a8
c0011c78: li16       $a1, 1
c0011c7a: li16       $a2, 1
c0011c7c: ori        $v0, $v0, 1
c0011c80: sw         $v0, 0x2a0($s5)
c0011c84: jal        0x8860
c0011c88: addiu      $s4, $zero, 1
c0011c8c: bne        $v0, $zero, -0x158
c0011c90: lw         $v0, -0x1540($gp)
c0011c94: b16        -0x11c
c0011c96: andi16     $v0, $v0, 0x40
c0011c98: lui        $v0, 0xcf80
c0011c9c: lw         $v1, 0x2a0($v0)
c0011ca0: lw         $v0, -0x1540($gp)
c0011ca4: andi16     $v0, $v0, 0x40
c0011ca6: bne        $v0, $zero, 0x232
c0011caa: lui        $a0, 0x7001
c0011cae: lui        $s4, 0xcf80
c0011cb2: lw         $v0, 0x2a0($s4)
c0011cb6: addiu      $v1, $zero, -2
c0011cba: addiu      $a0, $zero, 0x2a8
c0011cbe: move       $a1, $zero
c0011cc0: and16      $v0, $v1
c0011cc2: sw         $v0, 0x2a0($s4)
c0011cc6: jals       0x8860
c0011cca: li16       $a2, 1
c0011ccc: bne        $v0, $zero, -0xee
c0011cd0: lw         $v0, -0x1540($gp)
c0011cd4: andi16     $v0, $v0, 0x40
c0011cd6: beqzc      $v0, -0x15c
c0011cda: lw         $a1, 0x2a8($s4)
c0011cde: lui        $a0, 0x7001
c0011ce2: jal        0x1e90
c0011ce6: addiu      $a0, $a0, 0x400f
c0011cea: b16        -0xf4
c0011cec: move       $v0, $zero
c0011cee: li16       $v0, 1
c0011cf0: sb         $v0, 0x1d($sp)
c0011cf4: sb         $v0, 0x19($sp)
c0011cf8: lw         $v0, -0x1068($gp)
c0011cfc: bne        $v0, $s0, -0x240
c0011d00: lbu        $v0, 0x1c($sp)
c0011d04: li16       $v0, 1
c0011d06: sb         $v0, 0x1d($sp)
c0011d0a: b16        -0x250
c0011d0c: sb         $v0, 0x19($sp)
c0011d10: li16       $v0, 1
c0011d12: sb         $v0, 0x1c($sp)
c0011d16: sb         $v0, 0x18($sp)
c0011d1a: lw         $v0, -0x1070($gp)
c0011d1e: bne        $v0, $s0, -0x274
c0011d22: lw         $v0, -0x106c($gp)
c0011d26: li16       $v0, 1
c0011d28: sb         $v0, 0x1c($sp)
c0011d2c: b16        -0x284
c0011d2e: sb         $v0, 0x18($sp)
c0011d32: lui        $v0, 0xcf80
c0011d36: lw         $v1, 0x2a0($v0)
c0011d3a: lw         $v0, -0x1540($gp)
c0011d3e: andi16     $v0, $v0, 0x40
c0011d40: bne        $v0, $zero, 0x182
c0011d44: lui        $a0, 0x7001
c0011d48: lui        $s3, 0xcf80
c0011d4c: lw         $v0, 0x2a0($s3)
c0011d50: addiu      $v1, $zero, -3
c0011d54: addiu      $a0, $zero, 0x2a8
c0011d58: move       $a1, $zero
c0011d5a: and16      $v0, $v1
c0011d5c: sw         $v0, 0x2a0($s3)
c0011d60: jals       0x8860
c0011d64: li16       $a2, 2
c0011d66: bnezc      $v0, -0x184
c0011d6a: lw         $v0, -0x1540($gp)
c0011d6e: andi16     $v0, $v0, 0x40
c0011d70: beqzc      $v0, -0x1f6
c0011d74: lw         $a1, 0x2a8($s3)
c0011d78: lui        $a0, 0x7001
c0011d7c: jal        0x1e90
c0011d80: addiu      $a0, $a0, 0x400f
c0011d84: b16        -0x18e
c0011d86: move       $v0, $zero
c0011d88: addiu      $a0, $a0, 0x400b
c0011d8c: jal        0x1e90
c0011d90: ori        $a1, $a1, 1
c0011d94: b16        -0x126
c0011d96: lui        $s5, 0xcf80
c0011d9a: lw         $a1, 0x2a8($s5)
c0011d9e: lui        $a0, 0x7001
c0011da2: jal        0x1e90
c0011da6: addiu      $a0, $a0, 0x400f
c0011daa: b16        -0x1b4
c0011dac: move       $v0, $zero
c0011dae: lw16       $a0, 8($s0)
c0011db0: lw16       $v1, 0xc($s0)
c0011db2: lw16       $a3, 0x1c($s0)
c0011db4: move       $a1, $s0
c0011db6: sw         $v0, 0x20($sp)
c0011db8: swp        $v1, 0x10($sp)
c0011dbc: lui        $a0, 0x7005
c0011dc0: addiu      $a0, $a0, 0x4007
c0011dc4: jals       0x2704
c0011dc8: subu16     $a2, $a3, $s1
c0011dca: b16        -0x1d4
c0011dcc: lw         $v0, 0x20($sp)
c0011dce: lw         $t1, 0x348($v0)
c0011dd2: lw         $t0, 0x3a0($v0)
c0011dd6: lw         $v1, 0x2000($v0)
c0011dda: move       $a2, $zero
c0011ddc: addu       $a3, $s1, $t1
c0011de0: sw         $t2, 0x210($v0)
c0011de4: sw         $t3, 0x214($v0)
c0011de8: sw         $a2, 0x220($v0)
c0011dec: sw         $a3, 0x224($v0)
c0011df0: sw         $t0, 0x390($v0)
c0011df4: sw         $v1, 0x394($v0)
c0011df8: li16       $v1, 1
c0011dfa: sw         $v1, 0x208($v0)
c0011dfe: addiu      $a0, $zero, 0x208
c0011e02: move       $a1, $zero
c0011e04: jals       0x8860
c0011e08: li16       $a2, 1
c0011e0a: bne        $v0, $zero, -0x246
c0011e0e: lw         $v0, -0x1070($gp)
c0011e12: move       $s2, $zero
c0011e14: beqz       $s4, -0x236
c0011e18: lui        $v0, 0xcf80
c0011e1c: b16        -0x182
c0011e1e: nop        
c0011e20: lw         $v1, 0x20c8($v0)
c0011e24: lwp        $a0, 8($s0)
c0011e28: lw         $t1, 0x20d8($v0)
c0011e2c: lw         $t0, 0x20e0($v0)
c0011e30: addu16     $v1, $s1, $v1
c0011e32: sw         $a0, 0x20b8($v0)
c0011e36: sw         $a1, 0x20bc($v0)
c0011e3a: sw         $v1, 0x20c0($v0)
c0011e3e: li16       $v1, 1
c0011e40: sw         $t1, 0x20d0($v0)
c0011e44: sw         $t0, 0x20d4($v0)
c0011e48: sw         $v1, 0x20b0($v0)
c0011e4c: addiu      $a0, $zero, 0x20b0
c0011e50: move       $a1, $zero
c0011e52: jals       0x8860
c0011e56: li16       $a2, 1
c0011e58: bne        $v0, $zero, -0x288
c0011e5c: lbu        $v0, 0x19($sp)
c0011e60: b16        -0x4e
c0011e62: move       $s2, $zero
c0011e64: lw         $v1, 0x350($v0)
c0011e68: lw         $t3, 0x3a8($v0)
c0011e6c: lw         $t2, 0x2008($v0)
c0011e70: lwp        $a0, 8($s0)
c0011e74: addu16     $v1, $s1, $v1
c0011e76: srl        $t1, $v1, 0xa
c0011e7a: sll        $t0, $v1, 0x16
c0011e7e: li16       $v1, 1
c0011e80: sw         $a0, 0x218($v0)
c0011e84: sw         $a1, 0x21c($v0)
c0011e88: sw         $t0, 0x230($v0)
c0011e8c: sw         $t1, 0x234($v0)
c0011e90: sw         $t3, 0x398($v0)
c0011e94: sw         $t2, 0x39c($v0)
c0011e98: sw         $v1, 0x200($v0)
c0011e9c: addiu      $a0, $zero, 0x200
c0011ea0: move       $a1, $zero
c0011ea2: jals       0x8860
c0011ea6: li16       $a2, 1
c0011ea8: bne        $v0, $zero, -0x2a2
c0011eac: lw         $v0, -0x1068($gp)
c0011eb0: b16        -0x9e
c0011eb2: move       $s2, $zero
c0011eb4: addiu      $a0, $a0, 0x400d
c0011eb8: jal        0x1e90
c0011ebc: ori        $a1, $a1, 2
c0011ec0: b16        -0x36c
c0011ec2: lui        $s5, 0xcf80
c0011ec6: addiu      $a1, $zero, -3
c0011eca: addiu      $a0, $a0, 0x400e
c0011ece: jal        0x1e90
c0011ed2: and        $a1, $v1, $a1
c0011ed6: b16        -0x18c
c0011ed8: lui        $s3, 0xcf80
c0011edc: addiu      $a1, $zero, -2
c0011ee0: addiu      $a0, $a0, 0x400c
c0011ee4: jal        0x1e90
c0011ee8: and        $a1, $v1, $a1
c0011eec: b16        -0x23c
c0011eee: lui        $s4, 0xcf80
c0011ef2: nop        
c0011ef4: lui        $v0, 0xcf80
c0011ef8: lw         $v0, 0x2a8($v0)
c0011efc: and16      $v0, $a0
c0011efe: jr16       $ra
c0011f00: sltu       $v0, $zero, $v0
c0011f04: lui        $v0, 0xcf80
c0011f08: lw         $a1, 0x2a0($v0)
c0011f0c: lw         $v0, -0x1540($gp)
c0011f10: addiusp    -0x20
c0011f12: andi16     $a0, $a0, 0xff
c0011f14: swm16      $s0, $ra, 0x18($sp)
c0011f16: beqz16     $a0, 0x32
c0011f18: andi16     $v0, $v0, 0x40
c0011f1a: bnez16     $v0, 0x76
c0011f1c: lui        $a0, 0x7001
c0011f20: lui        $s0, 0xcf80
c0011f24: lw         $v0, 0x2a0($s0)
c0011f28: addiu      $a0, $zero, 0x2a8
c0011f2c: li16       $a1, 1
c0011f2e: li16       $a2, 1
c0011f30: ori        $v0, $v0, 1
c0011f34: sw         $v0, 0x2a0($s0)
c0011f38: jals       0x8860
c0011f3c: nop        
c0011f3e: beqz16     $v0, 0x34
c0011f40: lw         $v1, -0x1540($gp)
c0011f44: li16       $v0, 1
c0011f46: lwm16      $s0, $ra, 0x18($sp)
c0011f48: jraddiusp  0x20
c0011f4a: bnez16     $v0, 0x32
c0011f4c: addiu      $v0, $zero, -2
c0011f50: lui        $s0, 0xcf80
c0011f54: lw         $v0, 0x2a0($s0)
c0011f58: addiu      $v1, $zero, -2
c0011f5c: addiu      $a0, $zero, 0x2a8
c0011f60: move       $a1, $zero
c0011f62: and16      $v0, $v1
c0011f64: sw         $v0, 0x2a0($s0)
c0011f68: jals       0x8860
c0011f6c: li16       $a2, 1
c0011f6e: bnez16     $v0, -0x2c
c0011f70: lw         $v1, -0x1540($gp)
c0011f74: andi16     $v1, $v1, 0x40
c0011f76: bnezc      $v1, 0x2a
c0011f7a: b16        -0x36
c0011f7c: move       $v0, $zero
c0011f7e: lui        $a0, 0x7001
c0011f82: addiu      $a0, $a0, 0x400c
c0011f86: jals       0x1e90
c0011f8a: and16      $a1, $v0
c0011f8c: b16        -0x3a
c0011f8e: lui        $s0, 0xcf80
c0011f92: addiu      $a0, $a0, 0x400b
c0011f96: jal        0x1e90
c0011f9a: ori        $a1, $a1, 1
c0011f9e: b16        -0x7c
c0011fa0: lui        $s0, 0xcf80
c0011fa4: lw         $a1, 0x2a8($s0)
c0011fa8: lui        $a0, 0x7001
c0011fac: addiu      $a0, $a0, 0x400f
c0011fb0: jal        0x1e90
c0011fb4: sw         $v0, 0x10($sp)
c0011fb8: b16        -0x74
c0011fba: lw         $v0, 0x10($sp)
c0011fbc: lui        $v0, 0xcf80
c0011fc0: lw         $a1, 0x2a0($v0)
c0011fc4: lw         $v0, -0x1540($gp)
c0011fc8: addiusp    -0x20
c0011fca: andi16     $a0, $a0, 0xff
c0011fcc: swm16      $s0, $ra, 0x18($sp)
c0011fce: beqz16     $a0, 0x32
c0011fd0: andi16     $v0, $v0, 0x40
c0011fd2: bnez16     $v0, 0x76
c0011fd4: lui        $a0, 0x7001
c0011fd8: lui        $s0, 0xcf80
c0011fdc: lw         $v0, 0x2a0($s0)
c0011fe0: addiu      $a0, $zero, 0x2a8
c0011fe4: li16       $a1, 2
c0011fe6: li16       $a2, 2
c0011fe8: ori        $v0, $v0, 2
c0011fec: sw         $v0, 0x2a0($s0)
c0011ff0: jals       0x8860
c0011ff4: nop        
c0011ff6: beqz16     $v0, 0x34
c0011ff8: lw         $v1, -0x1540($gp)
c0011ffc: li16       $v0, 1
c0011ffe: lwm16      $s0, $ra, 0x18($sp)
c0012000: jraddiusp  0x20
c0012002: bnez16     $v0, 0x32
c0012004: addiu      $v0, $zero, -3
c0012008: lui        $s0, 0xcf80
c001200c: lw         $v0, 0x2a0($s0)
c0012010: addiu      $v1, $zero, -3
c0012014: addiu      $a0, $zero, 0x2a8
c0012018: move       $a1, $zero
c001201a: and16      $v0, $v1
c001201c: sw         $v0, 0x2a0($s0)
c0012020: jals       0x8860
c0012024: li16       $a2, 2
c0012026: bnez16     $v0, -0x2c
c0012028: lw         $v1, -0x1540($gp)
c001202c: andi16     $v1, $v1, 0x40
c001202e: bnezc      $v1, 0x2a
c0012032: b16        -0x36
c0012034: move       $v0, $zero
c0012036: lui        $a0, 0x7001
c001203a: addiu      $a0, $a0, 0x400e
c001203e: jals       0x1e90
c0012042: and16      $a1, $v0
c0012044: b16        -0x3a
c0012046: lui        $s0, 0xcf80
c001204a: addiu      $a0, $a0, 0x400d
c001204e: jal        0x1e90
c0012052: ori        $a1, $a1, 2
c0012056: b16        -0x7c
c0012058: lui        $s0, 0xcf80
c001205c: lw         $a1, 0x2a8($s0)
c0012060: lui        $a0, 0x7001
c0012064: addiu      $a0, $a0, 0x400f
c0012068: jal        0x1e90
c001206c: sw         $v0, 0x10($sp)
c0012070: b16        -0x74
c0012072: lw         $v0, 0x10($sp)
c0012074: lui        $a1, 0xcf80
c0012078: lw         $a2, 0x3d0($a1)
c001207c: lw         $a3, 0x3d4($a1)
c0012080: srl        $v0, $a0, 0x10
c0012084: lui        $v1, 0xfffe
c0012088: ori        $v1, $v1, 0xffff
c001208c: or16       $v0, $a3
c001208e: addiu      $t1, $zero, -0x101
c0012092: and16      $v1, $a2
c0012094: sll        $t0, $a0, 0x10
c0012098: and        $v0, $v0, $t1
c001209c: sll16      $a0, $a0, 0
c001209e: or         $a2, $t0, $v1
c00120a2: or         $a3, $v0, $a0
c00120a6: li16       $v1, 1
c00120a8: sw         $a2, 0x3d0($a1)
c00120ac: sw         $a3, 0x3d4($a1)
c00120b0: sw         $v1, 0x290($a1)
c00120b4: sw         $v1, 0x198($a1)
c00120b8: jrc        $ra
c00120ba: nop        
c00120bc: lw16       $v0, 0x1c($a1)
c00120be: addiusp    -0x30
c00120c0: swm16      $s0, $s1, $s2, $s3, $ra, 0x1c($sp)
c00120c2: move       $s0, $a1
c00120c4: sltu       $v0, $v0, $a2
c00120c8: move       $s1, $a2
c00120ca: move       $s3, $a0
c00120cc: beqz       $v0, 0xc2
c00120d0: sb         $zero, 0x2c($a1)
c00120d4: lw         $v0, -0x1540($gp)
c00120d8: andi       $v0, $v0, 0x100
c00120dc: bne        $v0, $zero, 0x14a
c00120e0: move       $s2, $a3
c00120e2: lw         $v0, -0x10c4($gp)
c00120e6: li16       $v1, 5
c00120e8: beq        $v0, $v1, 0xb6
c00120ec: nop        
c00120ee: beqzc      $v0, 0xb0
c00120f2: lw16       $v0, 0x18($s0)
c00120f4: bne        $s2, $v0, 0xb4
c00120f8: nop        
c00120fa: movep      $a1, $a2, $s0, $s1
c00120fc: jals       0x11a84
c0012100: move       $a2, $zero
c0012102: beqzc      $v0, 0x98
c0012106: lbu        $v0, 0x2c($s0)
c001210a: bne        $v0, $zero, 0x136
c001210e: lw         $v0, -0x1540($gp)
c0012112: lw16       $v0, 0x18($s0)
c0012114: beqz       $v0, 0xa4
c0012118: lw         $v1, -0x10c4($gp)
c001211c: lw16       $a0, 0x1c($s0)
c001211e: lw16       $v1, 0x14($s0)
c0012120: addu16     $v0, $v0, $a0
c0012122: sltu       $v0, $v1, $v0
c0012126: bne        $v0, $zero, 0x92
c001212a: lw         $v1, -0x10c4($gp)
c001212e: jal        0x2d1c
c0012132: lw         $a0, -0x1348($gp)
c0012136: beqz       $v0, 0x82
c001213a: lw         $v1, -0x10c4($gp)
c001213e: jal        0x2e80
c0012142: lw         $a0, -0x12f8($gp)
c0012146: beqz16     $v0, 0x74
c0012148: lw         $v1, -0x10c4($gp)
c001214c: jals       0x8b48
c0012150: move       $a0, $s3
c0012152: lw16       $a0, 0x28($s0)
c0012154: lui        $v1, 0x2abc
c0012158: addiu      $v1, $v1, 0x67
c001215c: sw16       $v1, ($v0)
c001215e: sw16       $a0, 8($v0)
c0012160: jals       0x8bc8
c0012164: move       $a0, $s3
c0012166: li16       $v0, 1
c0012168: sb         $v0, 0x2c($s0)
c001216c: addiu      $v0, $s3, 0x1a0
c0012170: sll16      $v1, $v0, 2
c0012172: addiu      $v0, $gp, -0x1544
c0012176: addu16     $v0, $v0, $v1
c0012178: lw16       $v1, 0x24($v0)
c001217a: li16       $a1, 1
c001217c: addiu      $a0, $s3, 0xa
c0012180: sll16      $a0, $a0, 2
c0012182: ins        $v1, $a1, 4, 1
c0012186: sw16       $v1, 0x24($v0)
c0012188: lw         $v0, -0x1518($gp)
c001218c: addu16     $v0, $v0, $a0
c001218e: b16        0x28
c0012190: sw16       $v1, 4($v0)
c0012192: lw         $v1, -0x10c4($gp)
c0012196: li16       $v0, 2
c0012198: beq        $v1, $v0, 0x50
c001219c: nop        
c001219e: lwm16      $s0, $s1, $s2, $s3, $ra, 0x1c($sp)
c00121a0: jraddiusp  0x30
c00121a2: lw16       $v0, 0x1c($s0)
c00121a4: subu16     $s1, $s1, $v0
c00121a6: sw16       $s1, 0x30($s0)
c00121a8: lwm16      $s0, $s1, $s2, $s3, $ra, 0x1c($sp)
c00121aa: jraddiusp  0x30
c00121ac: movep      $a1, $a2, $s0, $s1
c00121ae: jals       0x11a84
c00121b2: move       $a2, $s2
c00121b4: beqzc      $v0, -0x1a
c00121b8: lw         $v1, -0x10c4($gp)
c00121bc: li16       $v0, 2
c00121be: bne        $v1, $v0, -0x24
c00121c2: lw         $v0, -0x1540($gp)
c00121c6: li16       $v1, 5
c00121c8: sw         $v1, -0x10c4($gp)
c00121cc: andi       $v1, $v0, 0x100
c00121d0: bne        $v1, $zero, 0xac
c00121d4: lui        $a0, 0x7000
c00121d8: andi16     $v0, $v0, 4
c00121da: bnezc      $v0, 0x90
c00121de: li16       $v1, 0x20
c00121e0: lui        $v0, 0xcf80
c00121e4: sw         $v1, 0xb00($v0)
c00121e8: b16        -0x4c
c00121ea: nop        
c00121ec: jal        0x777c
c00121f0: addiu      $a1, $gp, -0x10b4
c00121f4: li16       $v0, 1
c00121f6: sw         $v0, -0x10c4($gp)
c00121fa: lw         $v0, -0x1540($gp)
c00121fe: andi       $v0, $v0, 0x100
c0012202: bnez16     $v0, 0x5c
c0012204: lui        $a0, 0x7000
c0012208: lw         $v0, -0x10b4($gp)
c001220c: beqz16     $v0, 8
c001220e: lw         $v0, -0x10b0($gp)
c0012212: bnezc      $v0, -0x78
c0012216: sll        $v0, $s3, 0x10
c001221a: addiu      $v1, $v0, 0xb00
c001221e: lui        $v0, 0xcf80
c0012222: or16       $v0, $v1
c0012224: sw16       $zero, ($v0)
c0012226: b16        -0x8a
c0012228: nop        
c001222a: lw16       $a2, 8($a1)
c001222c: lw16       $a1, 0xc($a1)
c001222e: sw         $a3, 0x10($sp)
c0012230: lui        $a0, 0x7004
c0012234: addiu      $a0, $a0, 0x6036
c0012238: jals       0x24d8
c001223c: move       $a3, $s1
c001223e: b16        -0x15a
c0012240: lw         $v0, -0x10c4($gp)
c0012244: andi       $v0, $v0, 0x100
c0012248: beqz       $v0, -0x94
c001224c: lui        $a0, 0x7001
c0012250: addiu      $a0, $a0, 0x6029
c0012254: jals       0x1e90
c0012258: move       $a1, $s0
c001225a: b16        -0xa0
c001225c: lw         $v1, -0x10c4($gp)
c0012260: jal        0x1c98
c0012264: addiu      $a0, $a0, 0x6021
c0012268: b16        -0x5e
c001226a: lw         $v0, -0x10b4($gp)
c001226e: lui        $a0, 0x7001
c0012272: addiu      $a0, $a0, 0x7006
c0012276: jals       0x1e90
c001227a: move       $a1, $zero
c001227c: b16        -0x9e
c001227e: li16       $v1, 0x20
c0012280: jal        0x1c98
c0012284: addiu      $a0, $a0, 0x6025
c0012288: b16        -0xb2
c001228a: lw         $v0, -0x1540($gp)
c001228e: nop        
c0012290: lw         $a2, -0x1540($gp)
c0012294: lui        $v1, 0xcf80
c0012298: addiusp    -0x20
c001229a: li16       $a3, 1
c001229c: andi16     $a2, $a2, 0x40
c001229e: lw         $v0, 0x3e0($v1)
c00122a2: sw         $ra, 0x1c($sp)
c00122a4: sw         $zero, 0x3e0($v1)
c00122a8: sw         $a3, 0x388($v1)
c00122ac: sw         $zero, 0x298($v1)
c00122b0: sw         $zero, 0x1c8($v1)
c00122b4: bnez16     $a2, 0x16
c00122b6: lw         $ra, 0x1c($sp)
c00122b8: lui        $v1, 0xcf80
c00122bc: addiu      $a0, $zero, 0x100
c00122c0: sw         $a0, 0x138($v1)
c00122c4: li16       $a0, 1
c00122c6: sw         $a0, 0x380($v1)
c00122ca: jraddiusp  0x20
c00122cc: move       $a1, $a0
c00122ce: lui        $a0, 0x7001
c00122d2: addiu      $a0, $a0, 0x401c
c00122d6: jal        0x1e90
c00122da: sw         $v0, 0x10($sp)
c00122de: lw         $ra, 0x1c($sp)
c00122e0: lui        $v1, 0xcf80
c00122e4: addiu      $a0, $zero, 0x100
c00122e8: lw         $v0, 0x10($sp)
c00122ea: sw         $a0, 0x138($v1)
c00122ee: li16       $a0, 1
c00122f0: sw         $a0, 0x380($v1)
c00122f4: jraddiusp  0x20
c00122f6: nop        
c00122f8: addiusp    -0x28
c00122fa: addiu      $a2, $zero, 0x100
c00122fe: swm16      $s0, $s1, $ra, 0x1c($sp)
c0012300: move       $s1, $a0
c0012302: move       $s0, $a1
c0012304: addiu      $a0, $zero, 0x130
c0012308: jal        0x8860
c001230c: addiu      $a1, $zero, 0x100
c0012310: beqz16     $v0, 0x10
c0012312: lui        $v1, 0xcf80
c0012316: addiu      $a0, $zero, 0x100
c001231a: sw         $a0, 0x138($v1)
c001231e: lui        $v1, 0xcf80
c0012322: sw         $s0, 0x3e0($v1)
c0012326: lw         $v1, -0x1540($gp)
c001232a: andi16     $v1, $v1, 0x40
c001232c: bnez16     $v1, 8
c001232e: lui        $a0, 0x7002
c0012332: lwm16      $s0, $s1, $ra, 0x1c($sp)
c0012334: jraddiusp  0x28
c0012336: movep      $a1, $a2, $s1, $v0
c0012338: addiu      $a0, $a0, 0x400a
c001233c: jal        0x2088
c0012340: sw         $v0, 0x10($sp)
c0012344: lw         $v0, 0x10($sp)
c0012346: lwm16      $s0, $s1, $ra, 0x1c($sp)
c0012348: jraddiusp  0x28
c001234a: nop        
c001234c: li16       $v0, 2
c001234e: beq        $a1, $v0, 0x10
c0012352: nop        
c0012354: lw         $v0, 0x4c($a0)
c0012358: xori       $v0, $v0, 9
c001235c: jr16       $ra
c001235e: sltiu      $v0, $v0, 1
c0012362: jr16       $ra
c0012364: move       $v0, $zero
c0012366: nop        
c0012368: lw         $v0, -0x1540($gp)
c001236c: addiusp    -0x40
c001236e: swm16      $s0, $s1, $s2, $ra, -0x10($sp)
c0012370: lui        $s0, 0xcf80
c0012374: andi16     $v0, $v0, 0x40
c0012376: andi       $s2, $a2, 0xff
c001237a: lw         $s1, 0x50($sp)
c001237c: andi16     $a2, $a3, 0xff
c001237e: lw         $v1, 0x2b0($s0)
c0012382: bnezc      $v0, 0x9c
c0012386: bnezc      $s2, 0x19c
c001238a: lw         $a0, 0x2078($s0)
c001238e: lw         $a1, 0x207c($s0)
c0012392: lw         $a0, 0x218($s0)
c0012396: lw         $a1, 0x21c($s0)
c001239a: lw         $v1, 0x2008($s0)
c001239e: bnez16     $s1, 0x34
c00123a0: lui        $a0, 0xcf80
c00123a4: lw         $a2, 0x270($a0)
c00123a8: lw         $a3, 0x274($a0)
c00123ac: lw         $v1, 0x2c0($a0)
c00123b0: lw         $t2, 0x1248($a0)
c00123b4: lw         $t3, 0x124c($a0)
c00123b8: lw         $t0, 0x1250($a0)
c00123bc: ext        $v1, $v1, 0, 0x16
c00123c0: lw         $t1, 0x1254($a0)
c00123c4: lw         $a1, 0x1264($a0)
c00123c8: lw         $a0, 0x1260($a0)
c00123cc: bnezc      $v0, 0x30
c00123d0: lwm16      $s0, $s1, $s2, $ra, -0x10($sp)
c00123d2: jraddiusp  0x40
c00123d4: lw         $a2, 0x280($a0)
c00123d8: lw         $a3, 0x284($a0)
c00123dc: lw         $v1, 0x2d0($a0)
c00123e0: lw         $t2, 0x1268($a0)
c00123e4: lw         $t3, 0x126c($a0)
c00123e8: lw         $t0, 0x1270($a0)
c00123ec: ext        $v1, $v1, 0, 0x16
c00123f0: lw         $t1, 0x1274($a0)
c00123f4: lw         $a1, 0x1284($a0)
c00123f8: lw         $a0, 0x1280($a0)
c00123fc: beqzc      $v0, -0x30
c0012400: sw         $a1, 0x24($sp)
c0012402: sw         $a0, 0x28($sp)
c0012404: sw         $v1, 0x10($sp)
c0012406: sw         $t3, 0x14($sp)
c0012408: sw         $t2, 0x18($sp)
c001240a: sw         $t1, 0x1c($sp)
c001240c: sw         $t0, 0x20($sp)
c001240e: lui        $a0, 0x700a
c0012412: move       $a1, $s1
c0012414: move       $a3, $s1
c0012416: jal        0x2880
c001241a: addiu      $a0, $a0, 0x4001
c001241e: lwm16      $s0, $s1, $s2, $ra, -0x10($sp)
c0012420: jraddiusp  0x40
c0012422: sw         $a1, 0x10($sp)
c0012424: sw         $a0, 0x14($sp)
c0012426: andi16     $v0, $v1, 1
c0012428: lui        $a0, 0x7007
c001242c: andi16     $v1, $v1, 2
c001242e: swp        $v0, 0x18($sp)
c0012432: movep      $a1, $a2, $s2, $s1
c0012434: jal        0x2790
c0012438: addiu      $a0, $a0, 0x4010
c001243c: bne        $s2, $zero, 0x80
c0012440: lw         $v0, -0x1540($gp)
c0012444: lw         $t0, 0x2078($s0)
c0012448: lw         $t1, 0x207c($s0)
c001244c: lw         $t2, 0x218($s0)
c0012450: andi16     $v0, $v0, 0x40
c0012452: lw         $t3, 0x21c($s0)
c0012456: lw         $v1, 0x2008($s0)
c001245a: beqzc      $v0, -0xc0
c001245e: lw         $a3, 0x2088($s0)
c0012462: lw         $t4, 0x2098($s0)
c0012466: lw         $a1, 0x20a0($s0)
c001246a: lw         $a0, 0x350($s0)
c001246e: lw         $v0, 0x3a8($s0)
c0012472: addiu      $a2, $zero, -0x10
c0012476: ext        $t4, $t4, 0, 0x16
c001247a: ext        $a1, $a1, 0, 0x16
c001247e: ext        $a0, $a0, 0, 0x16
c0012482: and        $t2, $t2, $a2
c0012486: andi       $t3, $t3, 0xff
c001248a: ext        $v0, $v0, 0, 0x16
c001248e: ext        $v1, $v1, 0, 0x16
c0012492: sw         $t4, 0x10($sp)
c0012494: sw         $a1, 0x14($sp)
c0012496: sw         $t3, 0x18($sp)
c0012498: sw         $t2, 0x1c($sp)
c001249a: sw         $a0, 0x20($sp)
c001249c: ext        $a3, $a3, 0, 0x16
c00124a0: lui        $a0, 0x700a
c00124a4: swp        $v0, 0x24($sp)
c00124a8: addiu      $a0, $a0, 0x4011
c00124ac: andi       $a1, $t1, 0xff
c00124b0: jal        0x2880
c00124b4: and        $a2, $a2, $t0
c00124b8: lw         $v0, -0x1540($gp)
c00124bc: b16        -0x120
c00124be: andi16     $v0, $v0, 0x40
c00124c0: lw         $t0, 0x20b8($s0)
c00124c4: lw         $t1, 0x20bc($s0)
c00124c8: lw         $a0, 0x210($s0)
c00124cc: andi16     $v0, $v0, 0x40
c00124ce: lw         $a1, 0x214($s0)
c00124d2: lw         $v1, 0x2000($s0)
c00124d6: beqzc      $v0, -0x13c
c00124da: lw         $a3, 0x20c8($s0)
c00124de: lw         $t4, 0x20d8($s0)
c00124e2: lw         $t3, 0x20e0($s0)
c00124e6: lw         $t2, 0x348($s0)
c00124ea: lw         $v0, 0x3a0($s0)
c00124ee: addiu      $a2, $zero, -0x10
c00124f2: and16      $a0, $a2
c00124f4: ext        $t4, $t4, 0, 0x16
c00124f8: ext        $t3, $t3, 0, 0x16
c00124fc: ext        $t2, $t2, 0, 0x16
c0012500: ext        $v0, $v0, 0, 0x16
c0012504: ext        $v1, $v1, 0, 0x16
c0012508: andi16     $a1, $a1, 0xff
c001250a: sw         $a0, 0x1c($sp)
c001250c: lui        $a0, 0x700a
c0012510: sw         $t4, 0x10($sp)
c0012512: sw         $t3, 0x14($sp)
c0012514: sw         $a1, 0x18($sp)
c0012516: sw         $t2, 0x20($sp)
c0012518: swp        $v0, 0x24($sp)
c001251c: ext        $a3, $a3, 0, 0x16
c0012520: b16        -0x76
c0012522: addiu      $a0, $a0, 0x4012
c0012526: lw         $a0, 0x20b8($s0)
c001252a: lw         $a1, 0x20bc($s0)
c001252e: lw         $a0, 0x210($s0)
c0012532: lw         $a1, 0x214($s0)
c0012536: lw         $v1, 0x2000($s0)
c001253a: b16        -0x19e
c001253c: nop        
c001253e: nop        
c0012540: addiusp    -0x48
c0012542: swm32      $s0, $s1, $s2, $s3, $s4, $s5, $s6, $fp, $ra, 0x20($sp)
c0012546: addiu      $s1, $gp, -0x1544
c001254a: lui        $fp, 0x7006
c001254e: move       $s4, $s1
c0012550: move       $s0, $s1
c0012552: move       $v0, $zero
c0012554: move       $s3, $zero
c0012556: addiu      $s7, $zero, 2
c001255a: addiu      $s6, $zero, 3
c001255e: addiu      $s5, $zero, 4
c0012562: ori        $fp, $fp, 0xb04b
c0012566: lw         $s2, -0x1078($gp)
c001256a: lw         $v1, -0x107c($gp)
c001256e: lw         $a1, 0x4d0($s0)
c0012572: beqz16     $a1, 0x7a
c0012574: movz       $s2, $v1, $s3
c0012578: lw         $v0, -0x1044($gp)
c001257c: beqz       $v0, 0x262
c0012580: sw         $zero, 0x4d0($s0)
c0012584: lw         $v1, -0x1064($gp)
c0012588: beq        $a1, $v1, 0x60
c001258c: sltiu      $v1, $v0, 2
c0012590: bne        $v1, $zero, 0x24e
c0012594: lw         $v1, -0x1060($gp)
c0012598: beq        $a1, $v1, 0x50
c001259c: nop        
c001259e: beq        $v0, $s7, 0x240
c00125a2: lw         $v1, -0x105c($gp)
c00125a6: beq        $a1, $v1, 0x42
c00125aa: nop        
c00125ac: beq        $v0, $s6, 0x232
c00125b0: lw         $v1, -0x1058($gp)
c00125b4: beq        $a1, $v1, 0x34
c00125b8: nop        
c00125ba: beq        $v0, $s5, 0x224
c00125be: lw         $v1, -0x1054($gp)
c00125c2: beq        $a1, $v1, 0x26
c00125c6: li16       $v1, 5
c00125c8: beq        $v0, $v1, 0x216
c00125cc: lw         $v1, -0x1050($gp)
c00125d0: beq        $a1, $v1, 0x18
c00125d4: li16       $v1, 6
c00125d6: beq        $v0, $v1, 0x208
c00125da: lw         $v1, -0x104c($gp)
c00125de: beq        $a1, $v1, 0xa
c00125e2: li16       $v1, 7
c00125e4: beq        $v0, $v1, 0x1fe
c00125e8: lw         $v1, -0x1540($gp)
c00125ec: li16       $v0, 1
c00125ee: lw         $a1, 0x4d4($s0)
c00125f2: beqzc      $a1, 0x76
c00125f6: lw         $v0, -0x1044($gp)
c00125fa: beqz       $v0, 0x1b2
c00125fe: sw         $zero, 0x4d4($s0)
c0012602: lw         $v1, -0x1064($gp)
c0012606: beq        $a1, $v1, 0x60
c001260a: sltiu      $v1, $v0, 2
c001260e: bne        $v1, $zero, 0x19e
c0012612: lw         $v1, -0x1060($gp)
c0012616: beq        $a1, $v1, 0x50
c001261a: nop        
c001261c: beq        $v0, $s7, 0x190
c0012620: lw         $v1, -0x105c($gp)
c0012624: beq        $a1, $v1, 0x42
c0012628: nop        
c001262a: beq        $v0, $s6, 0x182
c001262e: lw         $v1, -0x1058($gp)
c0012632: beq        $a1, $v1, 0x34
c0012636: nop        
c0012638: beq        $v0, $s5, 0x174
c001263c: lw         $v1, -0x1054($gp)
c0012640: beq        $a1, $v1, 0x26
c0012644: li16       $v1, 5
c0012646: beq        $v0, $v1, 0x166
c001264a: lw         $v1, -0x1050($gp)
c001264e: beq        $a1, $v1, 0x18
c0012652: li16       $v1, 6
c0012654: beq        $v0, $v1, 0x158
c0012658: lw         $v1, -0x104c($gp)
c001265c: beq        $a1, $v1, 0xa
c0012660: li16       $v1, 7
c0012662: beq        $v0, $v1, 0x14e
c0012666: lw         $v1, -0x1540($gp)
c001266a: li16       $v0, 1
c001266c: beqz       $s3, 0x134
c0012670: addiur2    $s0, $s0, 8
c0012672: lui        $s2, 0xc1ff
c0012676: lui        $s5, 0x7006
c001267a: move       $s3, $zero
c001267c: ori        $s2, $s2, 0xfffc
c0012680: addiu      $s6, $zero, 1
c0012684: ori        $s5, $s5, 0xb04b
c0012688: lw         $s0, 0x4c0($s1)
c001268c: beqzc      $s0, 0x100
c0012690: lw         $v1, 0x50($s0)
c0012694: beqz16     $v1, 0x7a
c0012696: and        $a1, $v1, $s2
c001269a: beqzc      $a1, 0x72
c001269e: lw         $v0, -0x1044($gp)
c00126a2: beqz       $v0, 0x19e
c00126a6: lw         $v1, -0x1064($gp)
c00126aa: beq        $a1, $v1, 0x60
c00126ae: sltiu      $v1, $v0, 2
c00126b2: bne        $v1, $zero, 0x18e
c00126b6: lw         $v1, -0x1060($gp)
c00126ba: beq        $a1, $v1, 0x50
c00126be: li16       $v1, 2
c00126c0: beq        $v0, $v1, 0x180
c00126c4: lw         $v1, -0x105c($gp)
c00126c8: beq        $a1, $v1, 0x42
c00126cc: li16       $v1, 3
c00126ce: beq        $v0, $v1, 0x172
c00126d2: lw         $v1, -0x1058($gp)
c00126d6: beq        $v1, $a1, 0x34
c00126da: li16       $v1, 4
c00126dc: beq        $v0, $v1, 0x164
c00126e0: lw         $v1, -0x1054($gp)
c00126e4: beq        $v1, $a1, 0x26
c00126e8: li16       $v1, 5
c00126ea: beq        $v0, $v1, 0x156
c00126ee: lw         $v1, -0x1050($gp)
c00126f2: beq        $v1, $a1, 0x18
c00126f6: li16       $v1, 6
c00126f8: beq        $v0, $v1, 0x148
c00126fc: lw         $v1, -0x104c($gp)
c0012700: beq        $v1, $a1, 0xa
c0012704: li16       $v1, 7
c0012706: beq        $v0, $v1, 0x13e
c001270a: lw         $v1, -0x1540($gp)
c001270e: li16       $v0, 1
c0012710: lw         $v1, 0x54($s0)
c0012714: beqz16     $v1, 0x7a
c0012716: and        $a1, $v1, $s2
c001271a: beqzc      $a1, 0x72
c001271e: lw         $v0, -0x1044($gp)
c0012722: beqz       $v0, 0xec
c0012726: lw         $v1, -0x1064($gp)
c001272a: beq        $a1, $v1, 0x60
c001272e: sltiu      $v1, $v0, 2
c0012732: bne        $v1, $zero, 0xdc
c0012736: lw         $v1, -0x1060($gp)
c001273a: beq        $a1, $v1, 0x50
c001273e: li16       $v1, 2
c0012740: beq        $v0, $v1, 0xce
c0012744: lw         $v1, -0x105c($gp)
c0012748: beq        $a1, $v1, 0x42
c001274c: li16       $v1, 3
c001274e: beq        $v0, $v1, 0xc0
c0012752: lw         $v1, -0x1058($gp)
c0012756: beq        $a1, $v1, 0x34
c001275a: li16       $v1, 4
c001275c: beq        $v0, $v1, 0xb2
c0012760: lw         $v1, -0x1054($gp)
c0012764: beq        $v1, $a1, 0x26
c0012768: li16       $v1, 5
c001276a: beq        $v0, $v1, 0xa4
c001276e: lw         $v1, -0x1050($gp)
c0012772: beq        $v1, $a1, 0x18
c0012776: li16       $v1, 6
c0012778: beq        $v0, $v1, 0x96
c001277c: lw         $v1, -0x104c($gp)
c0012780: beq        $v1, $a1, 0xa
c0012784: li16       $v1, 7
c0012786: beq        $v0, $v1, 0x8c
c001278a: lw         $v1, -0x1540($gp)
c001278e: li16       $v0, 1
c0012790: bne        $s3, $s6, 0x16
c0012794: addiur2    $s1, $s1, 4
c0012796: sw         $zero, -0x1084($gp)
c001279a: sw         $zero, -0x1080($gp)
c001279e: lwm32      $s0, $s1, $s2, $s3, $s4, $s5, $s6, $fp, $ra, 0x20($sp)
c00127a2: jraddiusp  0x48
c00127a4: b16        -0x240
c00127a6: addiu      $s3, $zero, 1
c00127aa: b16        -0x124
c00127ac: addiu      $s3, $zero, 1
c00127b0: lw         $v1, -0x1540($gp)
c00127b4: sll16      $a0, $v0, 2
c00127b6: addu       $a0, $s4, $a0
c00127ba: addiur2    $v0, $v0, 1
c00127bc: andi       $v1, $v1, 0x400
c00127c0: sw         $a1, 0x4e0($a0)
c00127c4: beqz       $v1, -0x15e
c00127c8: sw         $v0, -0x1044($gp)
c00127cc: lw16       $a2, 0x28($a1)
c00127ce: li16       $v0, 1
c00127d0: sw         $v0, 0x10($sp)
c00127d2: sw         $s3, 0x14($sp)
c00127d4: sw         $s2, 0x18($sp)
c00127d6: move       $a0, $fp
c00127d8: jals       0x2748
c00127dc: move       $a3, $zero
c00127de: b16        -0x174
c00127e0: li16       $v0, 1
c00127e2: lw         $v1, -0x1540($gp)
c00127e6: sll16      $a0, $v0, 2
c00127e8: addu       $a0, $s4, $a0
c00127ec: addiur2    $v0, $v0, 1
c00127ee: andi       $v1, $v1, 0x400
c00127f2: sw         $a1, 0x4e0($a0)
c00127f6: beqz       $v1, -0x20e
c00127fa: sw         $v0, -0x1044($gp)
c00127fe: lw16       $a2, 0x28($a1)
c0012800: sw         $zero, 0x10($sp)
c0012802: sw         $s3, 0x14($sp)
c0012804: sw         $s2, 0x18($sp)
c0012806: move       $a0, $fp
c0012808: jals       0x2748
c001280c: move       $a3, $zero
c001280e: b16        -0x222
c0012810: li16       $v0, 1
c0012812: lw         $v1, -0x1540($gp)
c0012816: sll16      $a0, $v0, 2
c0012818: addu       $a0, $s4, $a0
c001281c: addiur2    $v0, $v0, 1
c001281e: andi       $v1, $v1, 0x400
c0012822: sw         $a1, 0x4e0($a0)
c0012826: beqz       $v1, -0x9c
c001282a: sw         $v0, -0x1044($gp)
c001282e: lw16       $a2, 0x28($a1)
c0012830: li16       $v0, -1
c0012832: sw         $s6, 0x10($sp)
c0012834: sw         $v0, 0x14($sp)
c0012836: sw         $s3, 0x18($sp)
c0012838: move       $a0, $s5
c001283a: jals       0x2748
c001283e: move       $a3, $zero
c0012840: b16        -0xb2
c0012842: li16       $v0, 1
c0012844: lw         $v1, -0x1540($gp)
c0012848: sll16      $a0, $v0, 2
c001284a: addu       $a0, $s4, $a0
c001284e: addiur2    $v0, $v0, 1
c0012850: andi       $v1, $v1, 0x400
c0012854: sw         $a1, 0x4e0($a0)
c0012858: beqz       $v1, -0x14e
c001285c: sw         $v0, -0x1044($gp)
c0012860: lw16       $a2, 0x28($a1)
c0012862: li16       $v0, -1
c0012864: sw         $v0, 0x14($sp)
c0012866: sw         $zero, 0x10($sp)
c0012868: sw         $s3, 0x18($sp)
c001286a: move       $a0, $s5
c001286c: jals       0x2748
c0012870: move       $a3, $zero
c0012872: b16        -0x164
c0012874: li16       $v0, 1
c0012876: nop        
c0012878: addiusp    -0x30
c001287a: lui        $v0, 0x8000
c001287e: addiu      $v1, $v0, 0x800
c0012882: swm32      $s0, $s1, $s2, $s3, $s4, $s5, $ra, 0x14($sp)
c0012886: move       $s5, $a0
c0012888: cache      1, ($v0)
c001288c: addiur2    $v0, $v0, 0x10
c001288e: bne        $v0, $v1, -0xa
c0012892: nop        
c0012894: lui        $v0, 0xbfc0
c0012898: li16       $v1, 1
c001289a: sw         $v1, 0x1800($v0)
c001289e: ehb        
c00128a2: sync       0
c00128a6: sll        $s4, $s5, 2
c00128aa: sll        $s0, $s5, 5
c00128ae: lw         $v0, 0x1800($v0)
c00128b2: move       $a0, $zero
c00128b4: addiu      $s2, $gp, -0x1544
c00128b8: lui        $v0, 0xcf80
c00128bc: addu       $s3, $s4, $s0
c00128c0: lw16       $v0, 0x20($v0)
c00128c2: jal        0x32fc
c00128c6: addu       $s3, $s2, $s3
c00128ca: jals       0x8b48
c00128ce: move       $a0, $s5
c00128d0: lw         $v1, 0x500($s3)
c00128d4: move       $s1, $v0
c00128d6: addiu      $v0, $s5, 0x1a0
c00128da: lui        $a0, 0x2abc
c00128de: sw16       $v1, 8($s1)
c00128e0: addiu      $a0, $a0, 0x68
c00128e4: sw16       $a0, ($s1)
c00128e6: lwxs       $v0, $v0($s2)
c00128ea: lw         $v0, 0x880($v0)
c00128ee: beqz       $v1, 0x10c
c00128f2: sw16       $v0, 0xc($s1)
c00128f4: lw         $a1, 0x4e0($s3)
c00128f8: lw         $v0, -0x1540($gp)
c00128fc: lw16       $a0, 0x28($a1)
c00128fe: andi       $v0, $v0, 0x400
c0012902: bne        $v0, $zero, 0x110
c0012906: sw16       $a0, 0x10($s1)
c0012908: sltiu      $v0, $v1, 2
c001290c: bne        $v0, $zero, 0xee
c0012910: addu       $s3, $s4, $s0
c0012914: addu       $s3, $s2, $s3
c0012918: lw         $a1, 0x4e4($s3)
c001291c: lw         $v0, -0x1540($gp)
c0012920: lw16       $a0, 0x28($a1)
c0012922: andi       $v0, $v0, 0x400
c0012926: bne        $v0, $zero, 0x100
c001292a: sw16       $a0, 0x14($s1)
c001292c: sltiu      $v0, $v1, 3
c0012930: bne        $v0, $zero, 0xca
c0012934: addu       $s3, $s4, $s0
c0012938: addu       $s3, $s2, $s3
c001293c: lw         $a1, 0x4e8($s3)
c0012940: lw         $v0, -0x1540($gp)
c0012944: lw16       $a0, 0x28($a1)
c0012946: andi       $v0, $v0, 0x400
c001294a: bne        $v0, $zero, 0xf0
c001294e: sw16       $a0, 0x18($s1)
c0012950: sltiu      $v0, $v1, 4
c0012954: bne        $v0, $zero, 0xa6
c0012958: addu       $s3, $s4, $s0
c001295c: addu       $s3, $s2, $s3
c0012960: lw         $a1, 0x4ec($s3)
c0012964: lw         $v0, -0x1540($gp)
c0012968: lw16       $a0, 0x28($a1)
c001296a: andi       $v0, $v0, 0x400
c001296e: bne        $v0, $zero, 0xe0
c0012972: sw16       $a0, 0x1c($s1)
c0012974: sltiu      $v0, $v1, 5
c0012978: bne        $v0, $zero, 0x82
c001297c: addu       $s3, $s4, $s0
c0012980: addu       $s3, $s2, $s3
c0012984: lw         $a1, 0x4f0($s3)
c0012988: lw         $v0, -0x1540($gp)
c001298c: lw16       $a0, 0x28($a1)
c001298e: andi       $v0, $v0, 0x400
c0012992: bne        $v0, $zero, 0xd0
c0012996: sw16       $a0, 0x20($s1)
c0012998: sltiu      $v0, $v1, 6
c001299c: bnez16     $v0, 0x60
c001299e: addu       $s3, $s4, $s0
c00129a2: addu       $s3, $s2, $s3
c00129a6: lw         $a1, 0x4f4($s3)
c00129aa: lw         $v0, -0x1540($gp)
c00129ae: lw16       $a0, 0x28($a1)
c00129b0: andi       $v0, $v0, 0x400
c00129b4: bne        $v0, $zero, 0xc2
c00129b8: sw16       $a0, 0x24($s1)
c00129ba: sltiu      $v0, $v1, 7
c00129be: bnez16     $v0, 0x3e
c00129c0: addu       $s3, $s4, $s0
c00129c4: addu       $s3, $s2, $s3
c00129c8: lw         $a1, 0x4f8($s3)
c00129cc: lw         $v0, -0x1540($gp)
c00129d0: lw16       $a0, 0x28($a1)
c00129d2: andi       $v0, $v0, 0x400
c00129d6: bne        $v0, $zero, 0xb4
c00129da: sw16       $a0, 0x28($s1)
c00129dc: sltiu      $v1, $v1, 8
c00129e0: bnez16     $v1, 0x1c
c00129e2: addu       $v0, $s4, $s0
c00129e6: addu       $v0, $s2, $v0
c00129ea: lw         $a1, 0x4fc($v0)
c00129ee: lw         $v0, -0x1540($gp)
c00129f2: lw16       $v1, 0x28($a1)
c00129f4: andi       $v0, $v0, 0x400
c00129f8: bne        $v0, $zero, 0xa6
c00129fc: sw16       $v1, 0x2c($s1)
c00129fe: addu       $s0, $s4, $s0
c0012a02: move       $a0, $s5
c0012a04: jal        0x8bc8
c0012a08: addu       $s2, $s2, $s0
c0012a0c: sw         $zero, 0x500($s2)
c0012a10: lwm32      $s0, $s1, $s2, $s3, $s4, $s5, $ra, 0x14($sp)
c0012a14: jraddiusp  0x30
c0012a16: lw16       $a2, 0x28($a1)
c0012a18: lui        $a0, 0x7002
c0012a1c: jal        0x2088
c0012a20: ori        $a0, $a0, 0xb034
c0012a24: b16        -0x11e
c0012a26: lw         $v1, 0x500($s3)
c0012a2a: lw16       $a2, 0x28($a1)
c0012a2c: lui        $a0, 0x7002
c0012a30: jal        0x2088
c0012a34: ori        $a0, $a0, 0xb034
c0012a38: b16        -0x10e
c0012a3a: lw         $v1, 0x500($s3)
c0012a3e: lw16       $a2, 0x28($a1)
c0012a40: lui        $a0, 0x7002
c0012a44: jal        0x2088
c0012a48: ori        $a0, $a0, 0xb034
c0012a4c: b16        -0xfe
c0012a4e: lw         $v1, 0x500($s3)
c0012a52: lw16       $a2, 0x28($a1)
c0012a54: lui        $a0, 0x7002
c0012a58: jal        0x2088
c0012a5c: ori        $a0, $a0, 0xb034
c0012a60: b16        -0xee
c0012a62: lw         $v1, 0x500($s3)
c0012a66: lw16       $a2, 0x28($a1)
c0012a68: lui        $a0, 0x7002
c0012a6c: jal        0x2088
c0012a70: ori        $a0, $a0, 0xb034
c0012a74: b16        -0xde
c0012a76: lw         $v1, 0x500($s3)
c0012a7a: lw16       $a2, 0x28($a1)
c0012a7c: lui        $a0, 0x7002
c0012a80: jal        0x2088
c0012a84: ori        $a0, $a0, 0xb034
c0012a88: b16        -0xd0
c0012a8a: lw         $v1, 0x500($s3)
c0012a8e: lw16       $a2, 0x28($a1)
c0012a90: lui        $a0, 0x7002
c0012a94: jal        0x2088
c0012a98: ori        $a0, $a0, 0xb034
c0012a9c: b16        -0xc2
c0012a9e: lw         $v1, 0x500($s3)
c0012aa2: lw16       $a2, 0x28($a1)
c0012aa4: lui        $a0, 0x7002
c0012aa8: jal        0x2088
c0012aac: ori        $a0, $a0, 0xb034
c0012ab0: b16        -0xb0
c0012ab2: addu       $s0, $s4, $s0
c0012ab6: nop        
c0012ab8: lui        $v0, 0xcf80
c0012abc: lw         $t0, 0x160($v0)
c0012ac0: lw         $t1, 0x164($v0)
c0012ac4: addiusp    -0x40
c0012ac6: swm32      $s0, $s1, $s2, $s3, $s4, $s5, $s6, $fp, $ra, 0x18($sp)
c0012aca: addiu      $s3, $gp, -0x1544
c0012ace: addiu      $s5, $a2, 0x1a0
c0012ad2: xor        $v1, $t0, $t1
c0012ad6: move       $fp, $a0
c0012ad8: move       $s0, $a1
c0012ada: bgez       $v1, 0xc
c0012ade: lwxs       $s4, $s5($s3)
c0012ae2: lw         $t0, 0x160($v0)
c0012ae6: lw         $t1, 0x164($v0)
c0012aea: lui        $v0, 0x8000
c0012aee: move       $s1, $t0
c0012af0: andi       $s2, $t1, 0xffff
c0012af4: addiu      $v1, $v0, 0x800
c0012af8: cache      1, ($v0)
c0012afc: addiur2    $v0, $v0, 0x10
c0012afe: bne        $v0, $v1, -0xa
c0012b02: nop        
c0012b04: lui        $v0, 0xbfc0
c0012b08: li16       $v1, 1
c0012b0a: sw         $v1, 0x1800($v0)
c0012b0e: ehb        
c0012b12: sync       0
c0012b16: lui        $s6, 0xcf80
c0012b1a: move       $a0, $zero
c0012b1c: lw         $v0, 0x1800($v0)
c0012b20: lw         $v0, 0x20($s6)
c0012b24: jals       0x32fc
c0012b28: nop        
c0012b2a: beqzc      $v0, 0xd2
c0012b2e: beqz       $fp, 0xee
c0012b32: lui        $a2, 0x7001
c0012b36: ori        $s7, $a2, 0xb035
c0012b3a: li16       $v0, 1
c0012b3c: b16        0x14
c0012b3e: move       $s6, $zero
c0012b40: andi       $v1, $v1, 0x400
c0012b44: bne        $v1, $zero, 0xac
c0012b48: move       $a0, $s7
c0012b4a: addius5    $s6, 1
c0012b4c: beq        $s6, $fp, 0x32
c0012b50: addiur2    $s0, $s0, 4
c0012b52: lw16       $a1, ($s0)
c0012b54: bgez       $a1, -0x18
c0012b58: lw         $v1, -0x1540($gp)
c0012b5c: andi       $v1, $v1, 0x400
c0012b60: beqz16     $v1, -0x18
c0012b62: move       $v0, $zero
c0012b64: sw         $v0, 0x10($sp)
c0012b66: lui        $v0, 0x7001
c0012b6a: ori        $v0, $v0, 0xb037
c0012b6e: ext        $a1, $a1, 0, 0x1f
c0012b72: move       $a0, $v0
c0012b74: jals       0x1e90
c0012b78: addius5    $s6, 1
c0012b7a: addiur2    $s0, $s0, 4
c0012b7c: bne        $s6, $fp, -0x2e
c0012b80: lw         $v0, 0x10($sp)
c0012b82: sll        $s5, $s5, 2
c0012b86: addiu      $s0, $s4, 0x4c
c0012b8a: addu       $s3, $s3, $s5
c0012b8e: addiu      $s4, $s4, 0x8cc
c0012b92: b16        0xe
c0012b94: lui        $s5, 0x200
c0012b98: addiu      $s0, $s0, 0x88
c0012b9c: beq        $s0, $s4, 0x4e
c0012ba0: nop        
c0012ba2: lw         $v1, ($s3)
c0012ba6: lw         $a0, -0x10($s0)
c0012baa: lw         $v1, 0x880($v1)
c0012bae: bne        $a0, $v1, -0x1a
c0012bb2: nop        
c0012bb4: lw16       $a2, ($s0)
c0012bb6: addiu      $v1, $a2, -2
c0012bba: sltiu      $v1, $v1, 2
c0012bbe: beqzc      $v1, -0x2a
c0012bc2: swp        $s1, 0x24($s0)
c0012bc6: lw         $v1, -0x1538($gp)
c0012bca: and        $v1, $v1, $s5
c0012bce: beqz16     $v1, -0x34
c0012bd0: addiu      $s0, $s0, 0x88
c0012bd4: addiu      $s0, $s0, -0x88
c0012bd8: li16       $a0, 5
c0012bda: movep      $a1, $a2, $zero, $zero
c0012bdc: addiu      $s0, $s0, 0x88
c0012be0: jal        0x3a94
c0012be4: sw         $v0, 0x10($sp)
c0012be8: bne        $s0, $s4, -0x4a
c0012bec: lw         $v0, 0x10($sp)
c0012bee: lwm32      $s0, $s1, $s2, $s3, $s4, $s5, $s6, $fp, $ra, 0x18($sp)
c0012bf2: jraddiusp  0x40
c0012bf4: jal        0x1e90
c0012bf8: sw         $v0, 0x10($sp)
c0012bfc: b16        -0xb4
c0012bfe: lw         $v0, 0x10($sp)
c0012c00: lw         $a3, 0x3820($s6)
c0012c04: lui        $a0, 0xc003
c0012c08: lui        $a2, 0xc003
c0012c0c: addiu      $a0, $a0, 0x3fb8
c0012c10: addiu      $a1, $zero, 0x94c
c0012c14: jal        0x7eb0
c0012c18: addiu      $a2, $a2, 0x3fd4
c0012c1c: b16        -0xf0
c0012c1e: nop        
c0012c20: b16        -0xa0
c0012c22: li16       $v0, 1
c0012c24: addiu      $v1, $gp, -0x1544
c0012c28: addiu      $v0, $a0, 0x130
c0012c2c: lwxs       $v0, $v0($v1)
c0012c30: beqz16     $a0, 0x3e
c0012c32: lui        $v1, 0xcf80
c0012c36: lw         $a2, 0x2d0($v1)
c0012c3a: lw         $a0, 0x280($v1)
c0012c3e: lw         $a1, 0x284($v1)
c0012c42: sw         $a2, 0x40($v0)
c0012c46: swp        $a0, 0x38($v0)
c0012c4a: lw         $a0, 0x1268($v1)
c0012c4e: lw         $a1, 0x126c($v1)
c0012c52: swp        $a0, 8($v0)
c0012c56: lw         $a0, 0x1270($v1)
c0012c5a: lw         $a1, 0x1274($v1)
c0012c5e: swp        $a0, 0x18($v0)
c0012c62: lw         $a0, 0x1280($v1)
c0012c66: lw         $a1, 0x1284($v1)
c0012c6a: swp        $a0, 0x28($v0)
c0012c6e: jrc        $ra
c0012c70: lw         $a2, 0x2c0($v1)
c0012c74: lw         $a0, 0x270($v1)
c0012c78: lw         $a1, 0x274($v1)
c0012c7c: sw         $a2, 0x40($v0)
c0012c80: swp        $a0, 0x38($v0)
c0012c84: lw         $a0, 0x1248($v1)
c0012c88: lw         $a1, 0x124c($v1)
c0012c8c: swp        $a0, 8($v0)
c0012c90: lw         $a0, 0x1250($v1)
c0012c94: lw         $a1, 0x1254($v1)
c0012c98: swp        $a0, 0x18($v0)
c0012c9c: lw         $a0, 0x1260($v1)
c0012ca0: lw         $a1, 0x1264($v1)
c0012ca4: swp        $a0, 0x28($v0)
c0012ca8: jrc        $ra
c0012caa: nop        
c0012cac: lui        $v0, 0xcf80
c0012cb0: lw         $v1, 0x2b0($v0)
c0012cb4: beqzc      $a0, 0x4c
c0012cb8: addiusp    -0x48
c0012cba: bne        $a1, $zero, 0x86
c0012cbe: sw         $ra, 0x44($sp)
c0012cc0: beqzc      $a2, 0x26
c0012cc4: lw         $t2, 0x350($v0)
c0012cc8: sw         $t2, 0x10($a0)
c0012ccc: lw         $t1, 0x3a8($v0)
c0012cd0: sw         $t1, 0x20($a0)
c0012cd4: lw         $t0, 0x2008($v0)
c0012cd8: sw         $t0, 0x24($a0)
c0012cdc: lw         $v1, -0x1540($gp)
c0012ce0: andi16     $v1, $v1, 0x80
c0012ce2: bnez16     $v1, 0x24
c0012ce4: move       $v0, $zero
c0012ce6: lw         $ra, 0x44($sp)
c0012ce8: jraddiusp  0x48
c0012cea: lw         $t2, 0x348($v0)
c0012cee: sw         $t2, 0x10($a0)
c0012cf2: lw         $t1, 0x3a0($v0)
c0012cf6: sw         $t1, 0x20($a0)
c0012cfa: lw         $t0, 0x2000($v0)
c0012cfe: b16        -0x24
c0012d00: sw         $t0, 0x24($a0)
c0012d04: jr16       $ra
c0012d06: li16       $v0, 1
c0012d08: lw16       $v1, 8($a0)
c0012d0a: lw         $t5, 0xc($a0)
c0012d0e: lw         $t4, 0x1c($a0)
c0012d12: lw         $t3, 0x14($a0)
c0012d16: move       $a3, $a2
c0012d18: move       $a2, $a1
c0012d1a: move       $a1, $a0
c0012d1c: lw16       $a0, 0x18($a0)
c0012d1e: sw         $t5, 0x1c($sp)
c0012d20: sw         $t4, 0x10($sp)
c0012d22: sw         $t3, 0x14($sp)
c0012d24: sw         $a0, 0x18($sp)
c0012d26: sw         $v1, 0x20($sp)
c0012d28: sw         $zero, 0x24($sp)
c0012d2a: sw         $t2, 0x28($sp)
c0012d2c: sw         $t1, 0x2c($sp)
c0012d2e: sw         $t0, 0x30($sp)
c0012d30: lui        $a0, 0x700c
c0012d34: addiu      $a0, $a0, 0x501e
c0012d38: jal        0x2934
c0012d3c: sw         $v0, 0x38($sp)
c0012d40: b16        -0x5c
c0012d42: lw         $v0, 0x38($sp)
c0012d44: bnezc      $a2, 0x1a
c0012d48: lw         $t2, 0x20c8($v0)
c0012d4c: sw         $t2, 0x10($a0)
c0012d50: lw         $t1, 0x20d8($v0)
c0012d54: sw         $t1, 0x20($a0)
c0012d58: lw         $t0, 0x20e0($v0)
c0012d5c: b16        -0x82
c0012d5e: sw         $t0, 0x24($a0)
c0012d62: lw         $t2, 0x2088($v0)
c0012d66: sw         $t2, 0x10($a0)
c0012d6a: lw         $t1, 0x2098($v0)
c0012d6e: sw         $t1, 0x20($a0)
c0012d72: lw         $t0, 0x20a0($v0)
c0012d76: b16        -0x9c
c0012d78: sw         $t0, 0x24($a0)
c0012d7c: addiusp    -0x78
c0012d7e: li16       $v0, 2
c0012d80: swm32      $s0, $s1, $s2, $s3, $s4, $s5, $s6, $fp, $ra, 0x50($sp)
c0012d84: beq        $a2, $v0, 0xc
c0012d88: li16       $v0, 9
c0012d8a: lw         $v1, 0x4c($a1)
c0012d8e: beq        $v1, $v0, 0x96
c0012d92: li16       $v0, 1
c0012d94: lw         $s3, -0x1084($gp)
c0012d98: move       $s5, $a3
c0012d9a: move       $s0, $a1
c0012d9c: move       $s1, $a2
c0012d9e: beq        $a1, $s3, 0x8c
c0012da2: addiu      $s4, $gp, -0x1544
c0012da6: lw         $v0, -0x1080($gp)
c0012daa: beq        $s0, $v0, 0x82
c0012dae: addiu      $s6, $zero, 1
c0012db2: beqzc      $s3, 0x584
c0012db6: lw         $a1, 0x4c($s3)
c0012dba: addiu      $a0, $a1, -5
c0012dbe: sltiu      $a0, $a0, 2
c0012dc2: bnezc      $a0, 0x7a6
c0012dc6: beqzc      $v0, 0x572
c0012dca: lw         $a2, 0x4c($v0)
c0012dce: addiu      $a0, $a2, -5
c0012dd2: sltiu      $a0, $a0, 2
c0012dd6: bne        $a0, $zero, 0x7b8
c0012dda: li16       $a0, 3
c0012ddc: beq        $a1, $a0, 0x76c
c0012de0: nop        
c0012de2: beq        $a2, $a0, 0x768
c0012de6: move       $s3, $v0
c0012de8: lui        $a0, 0xc003
c0012dec: lui        $a2, 0xc003
c0012df0: addiu      $a0, $a0, 0x3fb8
c0012df4: addiu      $a1, $zero, 0x4b4
c0012df8: addiu      $a2, $a2, 0x4014
c0012dfc: jals       0x7eb0
c0012e00: move       $a3, $s0
c0012e02: b16        0x24
c0012e04: li16       $v0, 1
c0012e06: lw         $a2, 0x88($sp)
c0012e0a: move       $a1, $zero
c0012e0c: sw         $a3, 0x48($sp)
c0012e0e: sw         $t2, 0x44($sp)
c0012e10: sw         $t3, 0x40($sp)
c0012e12: jal        0x12cac
c0012e16: sw         $t0, 0x3c($sp)
c0012e1a: lw         $t0, 0x3c($sp)
c0012e1c: lw         $t3, 0x40($sp)
c0012e1e: lw         $t2, 0x44($sp)
c0012e20: beqz       $v0, 0x14e
c0012e24: lw         $a3, 0x48($sp)
c0012e26: li16       $v0, 1
c0012e28: lwm32      $s0, $s1, $s2, $s3, $s4, $s5, $s6, $fp, $ra, 0x50($sp)
c0012e2c: jraddiusp  0x78
c0012e2e: move       $s6, $zero
c0012e30: lw         $v0, -0x1540($gp)
c0012e34: andi16     $v0, $v0, 0x80
c0012e36: bne        $v0, $zero, 0x6c6
c0012e3a: lui        $a0, 0x7002
c0012e3e: sw         $zero, 0x38($sp)
c0012e40: move       $v0, $zero
c0012e42: li16       $a0, 4
c0012e44: beq        $s1, $a0, 0x3aa
c0012e48: lw         $a0, -0x107c($gp)
c0012e4c: lw         $a0, -0x1078($gp)
c0012e50: bnezc      $a0, 0x362
c0012e54: beqz       $s6, 0x41e
c0012e58: lui        $a0, 0xcf80
c0012e5c: lui        $a2, 0x101
c0012e60: ori        $a2, $a2, 1
c0012e64: move       $a3, $zero
c0012e66: sw         $a2, 0x3d0($a0)
c0012e6a: sw         $a3, 0x3d4($a0)
c0012e6e: bne        $v0, $zero, 0x3a6
c0012e72: lui        $a0, 0xcf80
c0012e76: addiu      $fp, $zero, 1
c0012e7a: lw         $v0, 0x88($sp)
c0012e7e: lw         $a0, 0x50($s0)
c0012e82: sh         $zero, 0x30($sp)
c0012e86: sw         $zero, 0x20($sp)
c0012e88: sltiu      $s3, $v0, 1
c0012e8c: addiu      $s7, $v0, 0x98
c0012e90: addiu      $s6, $s3, 0x98
c0012e94: sll        $s7, $s7, 3
c0012e98: sll        $s6, $s6, 3
c0012e9c: lui        $v0, 0xc1ff
c0012ea0: addu       $s7, $s4, $s7
c0012ea4: addu       $s6, $s4, $s6
c0012ea8: ori        $v0, $v0, 0xfffc
c0012eac: sw         $zero, 0x24($sp)
c0012eae: sw         $zero, 0x18($sp)
c0012eb0: sw         $zero, 0x1c($sp)
c0012eb2: sh         $zero, 0x2c($sp)
c0012eb6: addiu      $s2, $s7, 0x10
c0012eba: addiu      $t0, $s6, 0x10
c0012ebe: sll        $s5, $s5, 0x19
c0012ec2: lw         $a1, 0x10($s7)
c0012ec6: lw         $a2, 0x10($s6)
c0012eca: beqz       $a0, -0xa8
c0012ece: and16      $v0, $a0
c0012ed0: addu       $v0, $s5, $v0
c0012ed4: beqzc      $v0, -0xb2
c0012ed8: bne        $a1, $v0, 0x4c4
c0012edc: nop        
c0012ede: lw         $a0, 0x54($s0)
c0012ee2: lui        $v0, 0xc1ff
c0012ee6: ori        $v0, $v0, 0xfffc
c0012eea: lw         $a1, 4($s2)
c0012eee: lw         $a2, 4($t0)
c0012ef2: beqz       $a0, -0xd0
c0012ef6: and16      $v0, $a0
c0012ef8: addu       $v0, $s5, $v0
c0012efc: beqzc      $v0, -0xda
c0012f00: bne        $a1, $v0, 0x4b6
c0012f04: nop        
c0012f06: lw         $v0, -0x1348($gp)
c0012f0a: beqz       $v0, 0x464
c0012f0e: lw         $v0, -0x12f8($gp)
c0012f12: beqz       $v0, 0x3b8
c0012f16: lbu        $t2, 0x30($sp)
c0012f1a: lbu        $v0, -0xe88($gp)
c0012f1e: bne        $v0, $zero, 0x3ae
c0012f22: move       $t3, $t2
c0012f24: lui        $v0, 0xcf80
c0012f28: lw         $v0, 0xf08($v0)
c0012f2c: andi16     $v0, $v0, 3
c0012f2e: bne        $v0, $zero, 0x39e
c0012f32: move       $t3, $t2
c0012f34: bne        $t2, $zero, 0x3a4
c0012f38: lui        $v0, 0xcf80
c0012f3c: lbu        $v0, 0x31($sp)
c0012f40: bne        $v0, $zero, 0x490
c0012f44: move       $t3, $zero
c0012f46: lw         $a1, 0x50($s0)
c0012f4a: lui        $v0, 0xc1ff
c0012f4e: lw         $a3, 0x10($s6)
c0012f52: ori        $v0, $v0, 0xfffc
c0012f56: and16      $v0, $a1
c0012f58: addu       $v0, $s5, $v0
c0012f5c: lw         $a0, 0x20($sp)
c0012f5e: movz       $v0, $zero, $a1
c0012f62: move       $s6, $v0
c0012f64: xor16      $v0, $a3
c0012f66: sltu       $v0, $zero, $v0
c0012f6a: bne        $a0, $zero, -0x168
c0012f6e: sb         $v0, 0x28($sp)
c0012f72: lbu        $v0, 0x2c($sp)
c0012f76: bne        $v0, $zero, 0x4a8
c0012f7a: lw         $a0, 0x18($sp)
c0012f7c: bnezc      $a0, 0x55e
c0012f80: lw         $v0, 0x54($s0)
c0012f84: lui        $a3, 0xc1ff
c0012f88: lw         $s6, 4($t0)
c0012f8c: ori        $a3, $a3, 0xfffc
c0012f90: and16      $a3, $v0
c0012f92: addu       $s5, $s5, $a3
c0012f96: lw         $a0, 0x24($sp)
c0012f98: movz       $s5, $zero, $v0
c0012f9c: xor        $v0, $s5, $s6
c0012fa0: sltu       $v0, $zero, $v0
c0012fa4: bne        $a0, $zero, 0x4ac
c0012fa8: sb         $v0, 0x29($sp)
c0012fac: lbu        $v0, 0x2d($sp)
c0012fb0: bne        $v0, $zero, 0x4be
c0012fb4: lw         $a0, 0x1c($sp)
c0012fb6: bnezc      $a0, 0x52c
c0012fba: lbu        $a2, 0x28($sp)
c0012fbe: lbu        $a3, 0x29($sp)
c0012fc2: li16       $a0, 1
c0012fc4: li16       $v0, 3
c0012fc6: li16       $a1, 2
c0012fc8: movz       $v0, $a0, $a2
c0012fcc: movz       $a1, $zero, $a2
c0012fd0: movn       $a1, $v0, $a3
c0012fd4: lw         $v0, -0x1540($gp)
c0012fd8: lui        $a0, 0xcf80
c0012fdc: sw         $a1, 0x2b0($a0)
c0012fe0: andi16     $v0, $v0, 0x80
c0012fe2: bnezc      $v0, 0x18a
c0012fe6: bne        $t2, $zero, 0x130
c0012fea: lui        $v0, 0xcf80
c0012fee: bne        $t3, $zero, 0x4b0
c0012ff2: lui        $v0, 0xcf80
c0012ff6: lw         $v0, 0x38($sp)
c0012ff8: beqz       $v0, 0x38a
c0012ffc: li16       $v0, 2
c0012ffe: li16       $a0, 1
c0013000: jal        0x33c0
c0013004: sllv       $a0, $a0, $fp
c0013008: beqz       $v0, 0x106
c001300c: addiu      $v0, $fp, 0x130
c0013010: lwxs       $a0, $v0($s4)
c0013014: beq        $a0, $s0, 0x22
c0013018: sw         $s1, 0x4c($s0)
c001301c: lwp        $a0, ($s0)
c0013020: bne        $fp, $zero, 0x1b8
c0013024: lui        $a2, 0xcf80
c0013028: sw         $a0, 0x2d8($a2)
c001302c: sw         $a1, 0x2dc($a2)
c0013030: sll16      $v0, $v0, 2
c0013032: addu       $v1, $s4, $v0
c0013036: sw         $s0, ($v1)
c001303a: lw         $v0, 0x38($sp)
c001303c: beqzc      $v0, 0x3a
c0013040: lwp        $a0, 8($s0)
c0013044: bne        $fp, $zero, 0x148
c0013048: lui        $v0, 0xcf80
c001304c: sw         $a0, 0x1248($v0)
c0013050: sw         $a1, 0x124c($v0)
c0013054: lwp        $a0, 0x18($s0)
c0013058: sw         $a0, 0x1250($v0)
c001305c: sw         $a1, 0x1254($v0)
c0013060: lwp        $a0, 0x28($s0)
c0013064: sw         $a0, 0x1260($v0)
c0013068: sw         $a1, 0x1264($v0)
c001306c: lw         $v0, 0x4c($s0)
c0013070: li16       $v1, 2
c0013072: bne        $v0, $v1, 0x14
c0013076: lw         $v1, -0x1540($gp)
c001307a: bne        $s3, $zero, 0x16a
c001307e: move       $v0, $zero
c0013080: sw         $fp, -0x1078($gp)
c0013084: lwm32      $s0, $s1, $s2, $s3, $s4, $s5, $s6, $fp, $ra, 0x50($sp)
c0013088: jraddiusp  0x78
c001308a: andi16     $v1, $v1, 0x80
c001308c: bne        $v1, $zero, 0x584
c0013090: xori       $a1, $v0, 4
c0013094: lui        $v1, 0xcf80
c0013098: lw         $t2, 0x3d0($v1)
c001309c: lw         $t3, 0x3d4($v1)
c00130a0: lui        $v0, 0xfffe
c00130a4: ori        $v0, $v0, 0xffff
c00130a8: addiu      $a3, $zero, -0x101
c00130ac: and        $v0, $t2, $v0
c00130b0: sll        $t0, $fp, 0x10
c00130b4: and        $a3, $a3, $t3
c00130b8: sll        $a2, $fp, 8
c00130bc: or         $a0, $t0, $v0
c00130c0: or         $a1, $a3, $a2
c00130c4: sw         $a0, 0x3d0($v1)
c00130c8: sw         $a1, 0x3d4($v1)
c00130cc: lwp        $a0, 0x38($s0)
c00130d0: beqz       $fp, 0x418
c00130d4: lw         $v0, 0x40($s0)
c00130d8: sw         $v0, 0x2c8($v1)
c00130dc: sw         $a0, 0x278($v1)
c00130e0: sw         $a1, 0x27c($v1)
c00130e4: lui        $s0, 0xcf80
c00130e8: li16       $s1, 1
c00130ea: sw         $s1, 0x190($s0)
c00130ee: addiu      $a0, $zero, 0x190
c00130f2: move       $a1, $zero
c00130f4: jals       0x8860
c00130f8: li16       $a2, 1
c00130fa: beqz16     $v0, 0x18
c00130fc: li16       $v0, 2
c00130fe: sw         $s1, 0x288($s0)
c0013102: addiu      $a0, $zero, 0x288
c0013106: move       $a1, $zero
c0013108: jals       0x8860
c001310c: li16       $a2, 1
c001310e: bnezc      $v0, -0x98
c0013112: li16       $v0, 2
c0013114: lwm32      $s0, $s1, $s2, $s3, $s4, $s5, $s6, $fp, $ra, 0x50($sp)
c0013118: jraddiusp  0x78
c001311a: lw         $a1, 0x2a0($v0)
c001311e: lw         $v0, -0x1540($gp)
c0013122: andi16     $v0, $v0, 0x40
c0013124: bne        $v0, $zero, 0x4d4
c0013128: addiu      $v0, $zero, -2
c001312c: lui        $s2, 0xcf80
c0013130: lw         $v0, 0x2a0($s2)
c0013134: addiu      $a2, $zero, -2
c0013138: sw         $t3, 0x3c($sp)
c001313a: addiu      $a0, $zero, 0x2a8
c001313e: and16      $v0, $a2
c0013140: sw         $v0, 0x2a0($s2)
c0013144: move       $a1, $zero
c0013146: jals       0x8860
c001314a: li16       $a2, 1
c001314c: bne        $v0, $zero, -0x162
c0013150: lw         $t3, 0x3c($sp)
c0013152: lw         $v0, -0x1540($gp)
c0013156: andi16     $v0, $v0, 0x40
c0013158: beqzc      $v0, -0x4a
c001315c: lw         $a1, 0x2a8($s2)
c0013160: lui        $a0, 0x7001
c0013164: jal        0x1e90
c0013168: addiu      $a0, $a0, 0x400f
c001316c: b16        -0x5a
c001316e: li16       $v0, 2
c0013170: lui        $a0, 0x7003
c0013174: addiu      $a0, $a0, 0x501d
c0013178: sw         $t2, 0x40($sp)
c001317a: jal        0x22b0
c001317e: sw         $t3, 0x3c($sp)
c0013182: lw         $t2, 0x40($sp)
c0013184: beqz       $t2, -0x19a
c0013188: lw         $t3, 0x3c($sp)
c001318a: b16        -0x72
c001318c: lui        $v0, 0xcf80
c0013190: sw         $a0, 0x1268($v0)
c0013194: sw         $a1, 0x126c($v0)
c0013198: lwp        $a0, 0x18($s0)
c001319c: sw         $a0, 0x1270($v0)
c00131a0: sw         $a1, 0x1274($v0)
c00131a4: lwp        $a0, 0x28($s0)
c00131a8: sw         $a0, 0x1280($v0)
c00131ac: sw         $a1, 0x1284($v0)
c00131b0: b16        -0x142
c00131b2: lw         $v0, 0x4c($s0)
c00131b6: bne        $s6, $zero, 0xa4
c00131ba: lui        $a2, 0x101
c00131be: lui        $a0, 0xcf80
c00131c2: addiu      $a2, $zero, 0x100
c00131c6: li16       $a3, 1
c00131c8: sw         $a2, 0x3d0($a0)
c00131cc: sw         $a3, 0x3d4($a0)
c00131d0: bne        $v0, $zero, 0xb4
c00131d4: lui        $a0, 0xcf80
c00131d8: b16        -0x360
c00131da: move       $fp, $zero
c00131dc: sw         $a0, 0x2e0($a2)
c00131e0: sw         $a1, 0x2e4($a2)
c00131e4: b16        -0x1b4
c00131e6: sll16      $v0, $v0, 2
c00131e8: sw         $fp, -0x107c($gp)
c00131ec: lwm32      $s0, $s1, $s2, $s3, $s4, $s5, $s6, $fp, $ra, 0x50($sp)
c00131f0: jraddiusp  0x78
c00131f2: bnezc      $a0, 0x15a
c00131f6: beqz       $s6, 0x7c
c00131fa: lui        $a0, 0xcf80
c00131fe: lui        $a2, 1
c0013202: ori        $a2, $a2, 0x100
c0013206: li16       $a3, 1
c0013208: sw         $a2, 0x3d0($a0)
c001320c: sw         $a3, 0x3d4($a0)
c0013210: beqz       $v0, -0x39e
c0013214: lui        $a0, 0xcf80
c0013218: lw         $a1, 0x2d0($a0)
c001321c: lw         $v0, -0x1080($gp)
c0013220: lw         $a2, 0x280($a0)
c0013224: lw         $a3, 0x284($a0)
c0013228: addiu      $fp, $zero, 1
c001322c: sw         $a1, 0x40($v0)
c0013230: swp        $a2, 0x38($v0)
c0013234: lw         $a2, 0x1268($a0)
c0013238: lw         $a3, 0x126c($a0)
c001323c: swp        $a2, 8($v0)
c0013240: lw         $a2, 0x1270($a0)
c0013244: lw         $a3, 0x1274($a0)
c0013248: swp        $a2, 0x18($v0)
c001324c: lw         $a1, 0x1284($a0)
c0013250: lw         $a0, 0x1280($a0)
c0013254: swp        $a0, 0x28($v0)
c0013258: b16        -0x3dc
c001325a: lw         $v0, 0x88($sp)
c001325e: lui        $a0, 0xcf80
c0013262: ori        $a2, $a2, 0x101
c0013266: li16       $a3, 1
c0013268: sw         $a2, 0x3d0($a0)
c001326c: sw         $a3, 0x3d4($a0)
c0013270: b          -0x406
c0013274: nop        
c0013276: movep      $a1, $a2, $zero, $zero
c0013278: sw         $a2, 0x3d0($a0)
c001327c: sw         $a3, 0x3d4($a0)
c0013280: beqz       $v0, -0xac
c0013284: lui        $a0, 0xcf80
c0013288: lw         $a1, 0x2c0($a0)
c001328c: lw         $v0, -0x1084($gp)
c0013290: lw         $a2, 0x270($a0)
c0013294: lw         $a3, 0x274($a0)
c0013298: move       $fp, $zero
c001329a: sw         $a1, 0x40($v0)
c001329e: swp        $a2, 0x38($v0)
c00132a2: lw         $a2, 0x1248($a0)
c00132a6: lw         $a3, 0x124c($a0)
c00132aa: swp        $a2, 8($v0)
c00132ae: lw         $a2, 0x1250($a0)
c00132b2: lw         $a3, 0x1254($a0)
c00132b6: swp        $a2, 0x18($v0)
c00132ba: lw         $a1, 0x1264($a0)
c00132be: lw         $a0, 0x1260($a0)
c00132c2: swp        $a0, 0x28($v0)
c00132c6: b          -0x44c
c00132ca: lw         $v0, 0x88($sp)
c00132ce: move       $t3, $t2
c00132d0: beqz       $t2, -0x38e
c00132d4: sb         $zero, 0x31($sp)
c00132d8: lui        $v0, 0xcf80
c00132dc: lw         $a1, 0x2a0($v0)
c00132e0: lw         $v0, -0x1540($gp)
c00132e4: andi16     $v0, $v0, 0x40
c00132e6: bne        $v0, $zero, 0x2ba
c00132ea: lui        $a0, 0x7001
c00132ee: lui        $a3, 0xcf80
c00132f2: lw         $v0, 0x2a0($a3)
c00132f6: sw         $t0, 0x40($sp)
c00132f8: addiu      $a0, $zero, 0x2a8
c00132fc: li16       $a1, 1
c00132fe: ori        $v0, $v0, 1
c0013302: sw         $v0, 0x2a0($a3)
c0013306: li16       $a2, 1
c0013308: jal        0x8860
c001330c: sw         $a3, 0x3c($sp)
c0013310: lwp        $a3, 0x3c($sp)
c0013314: bne        $v0, $zero, -0x3dc
c0013318: addiu      $t2, $zero, 1
c001331c: lw         $v0, -0x1540($gp)
c0013320: andi16     $v0, $v0, 0x40
c0013322: beqzc      $v0, -0x214
c0013326: lw         $a1, 0x2a8($a3)
c001332a: lui        $a0, 0x7001
c001332e: jal        0x1e90
c0013332: addiu      $a0, $a0, 0x400f
c0013336: b16        -0x224
c0013338: li16       $v0, 2
c001333a: move       $s6, $zero
c001333c: lw         $v0, -0x1540($gp)
c0013340: andi16     $v0, $v0, 0x80
c0013342: bne        $v0, $zero, 0x1cc
c0013346: li16       $v1, 1
c0013348: move       $v0, $zero
c001334a: b          -0x50c
c001334e: sw         $v1, 0x38($sp)
c0013350: bne        $s6, $zero, -0xf6
c0013354: lui        $a2, 0x101
c0013358: lui        $a2, 0x100
c001335c: lui        $a0, 0xcf80
c0013360: ori        $a2, $a2, 1
c0013364: move       $a3, $zero
c0013366: sw         $a2, 0x3d0($a0)
c001336a: sw         $a3, 0x3d4($a0)
c001336e: b16        -0x1a0
c0013370: nop        
c0013372: beqz       $v0, 0x226
c0013376: lbu        $v0, -0xe88($gp)
c001337a: beqz       $v0, -0x45a
c001337e: move       $t2, $zero
c0013380: b          -0x43e
c0013384: move       $t3, $zero
c0013386: beq        $s1, $v0, -0x38a
c001338a: li16       $a0, 1
c001338c: addiu      $v0, $fp, 0x130
c0013390: lwxs       $a0, $v0($s4)
c0013394: bne        $a0, $s0, -0x37c
c0013398: sw         $s1, 0x4c($s0)
c001339c: b16        -0x324
c001339e: nop        
c00133a0: beqzc      $a1, 0xa
c00133a4: beq        $a1, $a2, 0x210
c00133a8: addu       $a0, $sp, $s3
c00133ac: sw         $a1, 0x20($sp)
c00133ae: beq        $a2, $v0, 0x17a
c00133b2: li16       $a0, 1
c00133b4: b          -0x4da
c00133b8: sw         $v0, 0x18($sp)
c00133ba: beqzc      $a1, 0xa
c00133be: beq        $a1, $a2, 0x22e
c00133c2: addu       $a0, $sp, $s3
c00133c6: sw         $a1, 0x24($sp)
c00133c8: beq        $a2, $v0, 0x170
c00133cc: li16       $a0, 1
c00133ce: b          -0x4cc
c00133d2: sw         $v0, 0x1c($sp)
c00133d4: lui        $v0, 0xcf80
c00133d8: lw         $a1, 0x2a0($v0)
c00133dc: lw         $v0, -0x1540($gp)
c00133e0: andi16     $v0, $v0, 0x40
c00133e2: bne        $v0, $zero, 0x1de
c00133e6: lui        $a0, 0x7001
c00133ea: lui        $a3, 0xcf80
c00133ee: lw         $v0, 0x2a0($a3)
c00133f2: sw         $t2, 0x44($sp)
c00133f4: sw         $t0, 0x40($sp)
c00133f6: addiu      $a0, $zero, 0x2a8
c00133fa: ori        $v0, $v0, 2
c00133fe: sw         $v0, 0x2a0($a3)
c0013402: li16       $a1, 2
c0013404: li16       $a2, 2
c0013406: jal        0x8860
c001340a: sw         $a3, 0x3c($sp)
c001340e: addiu      $t3, $zero, 1
c0013412: lwp        $a3, 0x3c($sp)
c0013416: bne        $v0, $zero, -0x4d4
c001341a: lw         $t2, 0x44($sp)
c001341c: b16        -0xfe
c001341e: lw         $v0, -0x1540($gp)
c0013422: move       $a0, $a3
c0013424: movep      $a1, $a2, $zero, $s3
c0013426: sw         $t2, 0x44($sp)
c0013428: sw         $t3, 0x40($sp)
c001342a: jal        0x12cac
c001342e: sw         $t0, 0x3c($sp)
c0013432: bne        $v0, $zero, -0x610
c0013436: move       $a0, $s6
c0013438: lw         $a2, 0x88($sp)
c001343c: sw         $s6, 0x10($s7)
c0013440: jals       0x118f4
c0013444: move       $a1, $zero
c0013446: lw         $t0, 0x3c($sp)
c0013448: lw         $t3, 0x40($sp)
c001344a: beqz       $v0, -0x4ce
c001344e: lw         $t2, 0x44($sp)
c0013450: b16        -0x33e
c0013452: li16       $v0, 2
c0013454: lw         $a2, 0x88($sp)
c0013458: li16       $a1, 1
c001345a: sw         $t2, 0x40($sp)
c001345c: jal        0x12cac
c0013460: sw         $t3, 0x3c($sp)
c0013464: lw         $t3, 0x3c($sp)
c0013466: beqz       $v0, -0x4be
c001346a: lw         $t2, 0x40($sp)
c001346c: b          -0x648
c0013470: li16       $v0, 1
c0013472: move       $a0, $s6
c0013474: li16       $a1, 1
c0013476: move       $a2, $s3
c0013478: sw         $t2, 0x40($sp)
c001347a: jal        0x12cac
c001347e: sw         $t3, 0x3c($sp)
c0013482: bne        $v0, $zero, -0x660
c0013486: move       $a0, $s5
c0013488: lw         $a2, 0x88($sp)
c001348c: sw         $s5, 4($s2)
c0013490: jals       0x118f4
c0013494: li16       $a1, 1
c0013496: lw         $t3, 0x3c($sp)
c0013498: beqz       $v0, -0x4e2
c001349c: lw         $t2, 0x40($sp)
c001349e: b16        -0x38c
c00134a0: li16       $v0, 2
c00134a2: lw         $a1, 0x2a0($v0)
c00134a6: lw         $v0, -0x1540($gp)
c00134aa: andi16     $v0, $v0, 0x40
c00134ac: bne        $v0, $zero, 0x12c
c00134b0: addiu      $v0, $zero, -3
c00134b4: lui        $s2, 0xcf80
c00134b8: lw         $v0, 0x2a0($s2)
c00134bc: addiu      $a2, $zero, -3
c00134c0: addiu      $a0, $zero, 0x2a8
c00134c4: move       $a1, $zero
c00134c6: and16      $v0, $a2
c00134c8: sw         $v0, 0x2a0($s2)
c00134cc: jals       0x8860
c00134d0: li16       $a2, 2
c00134d2: bne        $v0, $zero, -0x4e0
c00134d6: lw         $v0, -0x1540($gp)
c00134da: b16        -0x384
c00134dc: andi16     $v0, $v0, 0x40
c00134de: sw         $t2, 0x44($sp)
c00134e0: sw         $t3, 0x40($sp)
c00134e2: b16        -0xac
c00134e4: sw         $t0, 0x3c($sp)
c00134e6: sw         $t2, 0x40($sp)
c00134e8: b16        -0x62
c00134ea: sw         $t3, 0x3c($sp)
c00134ec: sw         $v0, 0x2b8($v1)
c00134f0: sw         $a0, 0x268($v1)
c00134f4: sw         $a1, 0x26c($v1)
c00134f8: b          -0x414
c00134fc: lui        $s0, 0xcf80
c0013500: addiu      $a0, $a0, 0x5008
c0013504: move       $a1, $s0
c0013506: jals       0x2088
c001350a: move       $a2, $s6
c001350c: b          -0x6d0
c0013510: sw         $zero, 0x38($sp)
c0013512: lui        $a0, 0x7002
c0013516: addiu      $a0, $a0, 0x5009
c001351a: move       $a1, $s0
c001351c: jals       0x2088
c0013520: move       $a2, $s6
c0013522: li16       $v1, 1
c0013524: move       $v0, $zero
c0013526: b          -0x6e8
c001352a: sw         $v1, 0x38($sp)
c001352c: addu       $v0, $sp, $s3
c0013530: sb         $a0, 0x2c($sp)
c0013534: b          -0x65a
c0013538: sb         $a0, 0x30($v0)
c001353c: addu       $v0, $sp, $s3
c0013540: sb         $a0, 0x2d($sp)
c0013544: b          -0x642
c0013548: sb         $a0, 0x30($v0)
c001354c: move       $s6, $zero
c001354e: lw         $v0, -0x1540($gp)
c0013552: andi16     $v0, $v0, 0x80
c0013554: bne        $v0, $zero, 0xfc
c0013558: lui        $a0, 0x7003
c001355c: li16       $v0, 2
c001355e: bne        $s1, $v0, 0xea
c0013562: li16       $v1, 1
c0013564: sw         $zero, 0x38($sp)
c0013566: b          -0x71e
c001356a: li16       $v0, 1
c001356c: move       $s6, $zero
c001356e: lw         $v0, -0x1540($gp)
c0013572: andi16     $v0, $v0, 0x80
c0013574: bne        $v0, $zero, 0xc2
c0013578: lui        $a0, 0x7003
c001357c: xori       $v1, $s1, 2
c0013580: xori       $v0, $a1, 5
c0013584: sltu       $v1, $zero, $v1
c0013588: sw         $v1, 0x38($sp)
c001358a: b          -0x74c
c001358e: sltu       $v0, $zero, $v0
c0013592: move       $a1, $a2
c0013594: move       $s3, $v0
c0013596: b16        -0x2a
c0013598: addiu      $s6, $zero, 1
c001359c: move       $t2, $zero
c001359e: b          -0x65c
c00135a2: move       $t3, $zero
c00135a4: addiu      $a0, $a0, 0x400b
c00135a8: ori        $a1, $a1, 1
c00135ac: jal        0x1e90
c00135b0: sw         $t0, 0x3c($sp)
c00135b4: b16        -0x2c8
c00135b6: lw         $t0, 0x3c($sp)
c00135b8: li16       $a1, 1
c00135ba: sb         $a1, 0x30($a0)
c00135be: b          -0x6e4
c00135c2: sw         $v0, 0x18($sp)
c00135c4: addiu      $a0, $a0, 0x400d
c00135c8: ori        $a1, $a1, 2
c00135cc: sw         $t2, 0x40($sp)
c00135ce: jal        0x1e90
c00135d2: sw         $t0, 0x3c($sp)
c00135d6: lw         $t2, 0x40($sp)
c00135d8: b16        -0x1f0
c00135da: lw         $t0, 0x3c($sp)
c00135dc: lui        $a0, 0x7001
c00135e0: addiu      $a0, $a0, 0x400e
c00135e4: jals       0x1e90
c00135e8: and16      $a1, $v0
c00135ea: b16        -0x134
c00135ec: lui        $s2, 0xcf80
c00135f0: li16       $a1, 1
c00135f2: sb         $a1, 0x30($a0)
c00135f6: b          -0x6f4
c00135fa: sw         $v0, 0x1c($sp)
c00135fc: lui        $a0, 0x7001
c0013600: addiu      $a0, $a0, 0x400c
c0013604: and16      $a1, $v0
c0013606: jal        0x1e90
c001360a: sw         $t3, 0x3c($sp)
c001360e: b          -0x4e6
c0013612: lw         $t3, 0x3c($sp)
c0013614: lw16       $a0, 0x38($s0)
c0013616: lw16       $v1, 0x3c($s0)
c0013618: lw         $a3, 0x40($s0)
c001361c: sltiu      $a1, $a1, 1
c0013620: swp        $v1, 0x10($sp)
c0013624: lui        $a0, 0x7005
c0013628: addiu      $a0, $a0, 0x500c
c001362c: jals       0x2704
c0013630: move       $a2, $fp
c0013632: b          -0x59e
c0013636: lui        $v1, 0xcf80
c001363a: movep      $a1, $a2, $s0, $s3
c001363c: addiu      $a0, $a0, 0x500a
c0013640: jals       0x22b0
c0013644: move       $a3, $s6
c0013646: b16        -0xcc
c0013648: lw         $a1, 0x4c($s3)
c001364c: li16       $v0, 1
c001364e: b          -0x810
c0013652: sw         $v1, 0x38($sp)
c0013654: addiu      $a0, $a0, 0x500b
c0013658: movep      $a1, $a2, $s0, $s3
c001365a: jals       0x22b0
c001365e: move       $a3, $s6
c0013660: b16        -0x104
c0013662: li16       $v0, 2
c0013664: lw         $v0, -0x1540($gp)
c0013668: addiusp    -0x48
c001366a: swm32      $s0, $s1, $s2, $s3, $s4, $s5, $s6, $ra, 0x28($sp)
c001366e: move       $s5, $a0
c0013670: andi16     $v0, $v0, 2
c0013672: move       $s1, $a1
c0013674: move       $s2, $a2
c0013676: bne        $v0, $zero, 0x23c
c001367a: lw         $s3, 4($a0)
c001367e: lw         $v0, -0x1544($gp)
c0013682: andi16     $v0, $v0, 0x80
c0013684: bnezc      $v0, 0x246
c0013688: lw         $s4, 0x54($s2)
c001368c: lui        $s0, 0xc1ff
c0013690: ori        $s0, $s0, 0xfffc
c0013694: beqz       $s4, 0x262
c0013698: and        $s0, $s4, $s0
c001369c: move       $s4, $s0
c001369e: lw16       $v0, 0x30($s0)
c00136a0: bnezc      $v0, 0x158
c00136a4: lw         $v0, -0xdc4($gp)
c00136a8: ext        $v1, $v0, 0x12, 1
c00136ac: bne        $v1, $zero, 0xc6
c00136b0: lui        $v1, 0xfffb
c00136b4: lui        $s5, 0xcf80
c00136b8: addiu      $s6, $zero, 1
c00136bc: sw         $s6, 0x320($s5)
c00136c0: addiu      $a0, $zero, 0x130
c00136c4: li16       $a1, 0x40
c00136c6: jals       0x8860
c00136ca: li16       $a2, 0x40
c00136cc: beqzc      $v0, 0xd4
c00136d0: li16       $v0, 0x40
c00136d2: sw         $v0, 0x138($s5)
c00136d6: lw         $v0, 0x3b0($s5)
c00136da: beqzc      $v0, 0x14
c00136de: sw         $s6, 0xcf0($s5)
c00136e2: addiu      $a0, $zero, 0xcf0
c00136e6: move       $a1, $zero
c00136e8: jals       0x8860
c00136ec: li16       $a2, 1
c00136ee: beqzc      $v0, 0xb2
c00136f2: jals       0x2d1c
c00136f6: move       $a0, $s3
c00136f8: lw16       $v0, 0x1c($s1)
c00136fa: lui        $s3, 0xc1ff
c00136fe: ori        $s3, $s3, 0xfffc
c0013702: lw16       $v1, 0x18($s1)
c0013704: and        $a0, $v0, $s3
c0013708: movz       $a0, $zero, $v0
c001370c: move       $v0, $a0
c001370e: lw         $a0, -0x1540($gp)
c0013712: lwp        $a1, 0x4c($s1)
c0013716: and        $a3, $v1, $s3
c001371a: movz       $a3, $zero, $v1
c001371e: move       $v1, $a3
c0013720: andi       $a0, $a0, 0x100
c0013724: li16       $a3, 7
c0013726: sw         $a3, 0x4c($s2)
c001372a: sw         $a1, -0x10c0($gp)
c001372e: sw         $a2, -0x10bc($gp)
c0013732: sw         $v1, -0x10b4($gp)
c0013736: bnez16     $a0, 0x7c
c0013738: sw         $v0, -0x10b0($gp)
c001373c: beqz       $a1, 0xa6
c0013740: lui        $v0, 0xcf80
c0013744: lw         $v1, 0xcb4($v0)
c0013748: lw         $v0, 0xcb0($v0)
c001374c: or16       $v0, $v1
c001374e: beqz       $v0, 0x13e
c0013752: lw         $v0, -0x1540($gp)
c0013756: andi       $v0, $v0, 0x100
c001375a: lui        $v1, 0xcf80
c001375e: lw         $v1, 0xd20($v1)
c0013762: sw         $v1, 0x78($s2)
c0013766: li16       $v1, 1
c0013768: bne        $v0, $zero, 0x230
c001376c: sw         $v1, -0x10c4($gp)
c0013770: lwm32      $s0, $s1, $s2, $s3, $s4, $s5, $s6, $ra, 0x28($sp)
c0013774: jraddiusp  0x48
c0013776: ori        $v1, $v1, 0xffff
c001377a: and16      $v0, $v1
c001377c: sw         $v0, -0xdc4($gp)
c0013780: lw         $v0, -0xdc0($gp)
c0013784: li16       $v1, 1
c0013786: lui        $s5, 0xcf80
c001378a: addiu      $s6, $zero, 1
c001378e: sw16       $v1, ($v0)
c0013790: sw         $s6, 0x320($s5)
c0013794: addiu      $a0, $zero, 0x130
c0013798: li16       $a1, 0x40
c001379a: jals       0x8860
c001379e: li16       $a2, 0x40
c00137a0: bnezc      $v0, -0xd4
c00137a4: jals       0x2d1c
c00137a8: move       $a0, $s3
c00137aa: lw         $v0, -0x1540($gp)
c00137ae: b16        -0x4a
c00137b0: andi       $v0, $v0, 0x100
c00137b4: lw         $a2, -0x1070($gp)
c00137b8: lw         $a3, -0x1074($gp)
c00137bc: lui        $a0, 0x7003
c00137c0: addiur2    $a1, $s1, 0x10
c00137c2: jal        0x22b0
c00137c6: addiu      $a0, $a0, 0x6007
c00137ca: lw         $v0, -0x10c0($gp)
c00137ce: bne        $v0, $zero, 0x22c
c00137d2: and        $a1, $v0, $s3
c00137d6: lw         $v0, -0x1540($gp)
c00137da: andi       $v0, $v0, 0x100
c00137de: bnezc      $v0, 0x294
c00137e2: lui        $v0, 0xcf80
c00137e6: lw         $v1, 0xcb4($v0)
c00137ea: lw         $v0, 0xcb0($v0)
c00137ee: or16       $v0, $v1
c00137f0: beqz       $v0, 0x9c
c00137f4: move       $v0, $zero
c00137f6: b16        -0x9a
c00137f8: lui        $v1, 0xcf80
c00137fc: lw16       $a1, 0x1c($s0)
c00137fe: movep      $a1, $a2, $s0, $zero
c0013800: jals       0x11a84
c0013804: addu16     $a1, $v0, $a1
c0013806: beqz       $v0, -0x166
c001380a: lui        $a0, 0xcf80
c001380e: li16       $v0, 1
c0013810: sw         $v0, 0x328($a0)
c0013814: lw         $v0, 0x160($a0)
c0013818: lw         $v1, 0x164($a0)
c001381c: xor        $a1, $v0, $v1
c0013820: bgez       $a1, 0x10
c0013824: addiu      $s6, $zero, 1
c0013828: lw         $v0, 0x160($a0)
c001382c: lw         $v1, 0x164($a0)
c0013830: addiu      $s6, $zero, 1
c0013834: sb         $s6, 0x2c($s5)
c0013838: andi16     $a0, $v1, 0xffff
c001383a: lbu        $v1, 0x2c($s0)
c001383e: sw         $v0, 0x30($s5)
c0013842: lui        $v0, 0xcf80
c0013846: sw         $a0, 0x34($s5)
c001384a: sb         $s6, -0xef4($gp)
c001384e: sw         $zero, 0xb00($v0)
c0013852: beqz       $v1, 0xa8
c0013856: lw         $v0, -0x1540($gp)
c001385a: andi       $v0, $v0, 0x100
c001385e: bne        $v0, $zero, 0x2c4
c0013862: lui        $a0, 0x7001
c0013866: lw         $v0, -0x153c($gp)
c001386a: ext        $v1, $v0, 0x19, 1
c001386e: bne        $v1, $zero, 0x286
c0013872: lui        $a0, 0xcf80
c0013876: ext        $v0, $v0, 0x12, 1
c001387a: beqz       $v0, -0x10e
c001387e: lw         $v0, -0xf94($gp)
c0013882: beqz       $v0, 0x1a4
c0013886: lui        $v0, 0xffff
c001388a: b16        -0x11c
c001388c: sb         $zero, -0xee8($gp)
c0013890: lbu        $v0, 0x2c($s0)
c0013894: li16       $s1, 1
c0013896: beqz       $v0, 0x114
c001389a: sw         $s1, 0x78($s2)
c001389e: lw         $v0, -0x1540($gp)
c00138a2: andi       $v0, $v0, 0x100
c00138a6: bne        $v0, $zero, 0x290
c00138aa: lui        $a0, 0x7001
c00138ae: li16       $v0, 2
c00138b0: b16        -0x142
c00138b2: sw         $v0, -0x10c4($gp)
c00138b6: lui        $a0, 0x7002
c00138ba: addiu      $a0, $a0, 0x100b
c00138be: jals       0x2088
c00138c2: move       $a1, $s3
c00138c4: lw         $v0, -0x1544($gp)
c00138c8: andi16     $v0, $v0, 0x80
c00138ca: beqzc      $v0, -0x246
c00138ce: lui        $a0, 0xc003
c00138d2: lui        $a2, 0xc003
c00138d6: addiu      $a0, $a0, 0x3fb8
c00138da: addiu      $a1, $zero, 0xaf9
c00138de: jal        0x7d74
c00138e2: addiu      $a2, $a2, 0x4038
c00138e6: lw         $s4, 0x54($s2)
c00138ea: lui        $s0, 0xc1ff
c00138ee: ori        $s0, $s0, 0xfffc
c00138f2: bne        $s4, $zero, -0x25a
c00138f6: and        $s0, $s4, $s0
c00138fa: b16        -0x25e
c00138fc: move       $s0, $zero
c00138fe: lw16       $v0, 0x18($s0)
c0013900: beqzc      $v0, 0x88
c0013904: lw16       $a0, 0x1c($s0)
c0013906: lw16       $v1, 0x14($s0)
c0013908: addu16     $v0, $v0, $a0
c001390a: sltu       $v0, $v1, $v0
c001390e: bne        $v0, $zero, 0x7e
c0013912: lw         $v0, -0x1540($gp)
c0013916: jal        0x2d1c
c001391a: lw         $a0, -0x1348($gp)
c001391e: beqz16     $v0, 0x70
c0013920: lw         $v0, -0x1540($gp)
c0013924: jal        0x2e80
c0013928: lw         $a0, -0x12f8($gp)
c001392c: beqz16     $v0, 0x62
c001392e: lw         $v0, -0x1540($gp)
c0013932: jals       0x8b48
c0013936: move       $a0, $zero
c0013938: lw16       $a0, 0x28($s0)
c001393a: lui        $v1, 0x2abc
c001393e: addiu      $v1, $v1, 0x67
c0013942: sw16       $v1, ($v0)
c0013944: sw16       $a0, 8($v0)
c0013946: jals       0x8bc8
c001394a: move       $a0, $zero
c001394c: sb         $s6, 0x2c($s0)
c0013950: li16       $a0, 1
c0013952: lw         $v0, -0x1540($gp)
c0013956: lw         $v1, -0xea0($gp)
c001395a: andi       $v0, $v0, 0x100
c001395e: ins        $v1, $a0, 4, 1
c0013962: lw         $a0, -0x1518($gp)
c0013966: sw         $v1, -0xea0($gp)
c001396a: sw16       $v1, 0x2c($a0)
c001396c: beqzc      $v0, -0x10a
c0013970: lw16       $v0, 0x10($s0)
c0013972: lw16       $a2, 8($s0)
c0013974: lw16       $a1, 0xc($s0)
c0013976: lw16       $a3, 0x1c($s0)
c0013978: sw         $v0, 0x10($sp)
c001397a: lui        $a0, 0x7004
c001397e: jal        0x24d8
c0013982: addiu      $a0, $a0, 0x602c
c0013986: b16        -0x11e
c0013988: lw         $v0, -0x153c($gp)
c001398c: lw         $v0, -0x1540($gp)
c0013990: andi       $v0, $v0, 0x100
c0013994: beqzc      $v0, -0x132
c0013998: b16        -0x28
c001399a: lw16       $v0, 0x10($s0)
c001399c: lui        $a0, 0x7000
c00139a0: lwm32      $s0, $s1, $s2, $s3, $s4, $s5, $s6, $ra, 0x28($sp)
c00139a4: addiu      $a0, $a0, 0x6021
c00139a8: j          0x1c98
c00139ac: addiusp    0x48
c00139ae: lw16       $v0, 0x18($s0)
c00139b0: beqz16     $v0, 0x26
c00139b2: move       $a0, $zero
c00139b4: lw16       $a0, 0x1c($s0)
c00139b6: lw16       $v1, 0x14($s0)
c00139b8: addu16     $v0, $v0, $a0
c00139ba: sltu       $v0, $v1, $v0
c00139be: bnez16     $v0, 0x18
c00139c0: move       $a0, $zero
c00139c2: jal        0x2d1c
c00139c6: lw         $a0, -0x1348($gp)
c00139ca: bne        $v0, $zero, 0xc6
c00139ce: lw         $v0, -0x1540($gp)
c00139d2: b16        -0x26e
c00139d4: andi       $v0, $v0, 0x100
c00139d8: jal        0x777c
c00139dc: addiu      $a1, $gp, -0x10b4
c00139e0: li16       $v0, 1
c00139e2: sw         $v0, -0x10c4($gp)
c00139e6: lw         $v0, -0x1540($gp)
c00139ea: andi       $v0, $v0, 0x100
c00139ee: bne        $v0, $zero, 0x8c
c00139f2: lui        $v0, 0xcf80
c00139f6: sw         $zero, 0xb00($v0)
c00139fa: b16        -0x28c
c00139fc: nop        
c00139fe: lw         $v0, -0x1540($gp)
c0013a02: andi       $v0, $v0, 0x100
c0013a06: beqz       $v0, -0x2c6
c0013a0a: lui        $v0, 0xcf80
c0013a0e: beqzc      $a1, 0x64
c0013a12: lw16       $a2, ($a1)
c0013a14: lw         $a3, -0x10bc($gp)
c0013a18: lui        $a0, 0x7003
c0013a1c: jal        0x22b0
c0013a20: addiu      $a0, $a0, 0x6042
c0013a24: b16        -0x2e2
c0013a26: lui        $v0, 0xcf80
c0013a2a: lw         $v1, -0xf90($gp)
c0013a2e: bne        $v1, $v0, -0x1a8
c0013a32: lui        $v0, 0xcf80
c0013a36: lw         $a2, 0x160($v0)
c0013a3a: lw         $a3, 0x164($v0)
c0013a3e: xor        $v1, $a2, $a3
c0013a42: bgez       $v1, 0xa
c0013a46: nop        
c0013a48: lw         $a2, 0x160($v0)
c0013a4c: lw         $a3, 0x164($v0)
c0013a50: lw         $v0, -0xef8($gp)
c0013a54: andi16     $a1, $a3, 0xffff
c0013a56: li16       $a0, 0x14
c0013a58: addiu      $v1, $v0, -2
c0013a5c: sltu       $v0, $v1, $v0
c0013a60: addu16     $a2, $v1, $a2
c0013a62: addiur2    $v0, $v0, -1
c0013a64: sltu       $v1, $a2, $v1
c0013a68: addu16     $a3, $v0, $a1
c0013a6a: jals       0xac24
c0013a6e: addu16     $a3, $v1, $a3
c0013a70: b16        -0x302
c0013a72: sb         $zero, -0xee8($gp)
c0013a76: movep      $a1, $a2, $zero, $zero
c0013a78: b16        -0x62
c0013a7a: lw         $a3, -0x10bc($gp)
c0013a7e: lui        $a0, 0x7000
c0013a82: jal        0x1c98
c0013a86: addiu      $a0, $a0, 0x6021
c0013a8a: lui        $v0, 0xcf80
c0013a8e: b16        -0x320
c0013a90: sw         $zero, 0xb00($v0)
c0013a94: jal        0x2e80
c0013a98: lw         $a0, -0x12f8($gp)
c0013a9c: beqz       $v0, -0xce
c0013aa0: lw         $v0, -0x1540($gp)
c0013aa4: jals       0x8b48
c0013aa8: move       $a0, $zero
c0013aaa: lw16       $a0, 0x28($s0)
c0013aac: lui        $v1, 0x2abc
c0013ab0: addiu      $v1, $v1, 0x67
c0013ab4: sw16       $v1, ($v0)
c0013ab6: sw16       $a0, 8($v0)
c0013ab8: jals       0x8bc8
c0013abc: move       $a0, $zero
c0013abe: sb         $s1, 0x2c($s0)
c0013ac2: lw         $a0, -0x1518($gp)
c0013ac6: lw         $v0, -0x1540($gp)
c0013aca: lw         $v1, -0xea0($gp)
c0013ace: andi       $v0, $v0, 0x100
c0013ad2: ins        $v1, $s1, 4, 1
c0013ad6: sw         $v1, -0xea0($gp)
c0013ada: sw16       $v1, 0x2c($a0)
c0013adc: li16       $v1, 2
c0013ade: beqz       $v0, -0x372
c0013ae2: sw         $v1, -0x10c4($gp)
c0013ae6: lui        $a0, 0x7000
c0013aea: lwm32      $s0, $s1, $s2, $s3, $s4, $s5, $s6, $ra, 0x28($sp)
c0013aee: addiu      $a0, $a0, 0x6022
c0013af2: j          0x1c98
c0013af6: addiusp    0x48
c0013af8: lw16       $v0, 0xc($s1)
c0013afa: lw16       $v1, 8($s1)
c0013afc: lw         $a1, 0x6020($a0)
c0013b00: lw         $a3, 0x90($s3)
c0013b04: sw         $v1, 0x10($sp)
c0013b06: sw         $v0, 0x14($sp)
c0013b08: sw         $s3, 0x18($sp)
c0013b0a: swp        $s2, 0x1c($sp)
c0013b0e: li16       $a0, 0x19
c0013b10: lw         $v0, 0x20($s3)
c0013b14: lw         $a2, 0xc($s5)
c0013b18: jal        0x3b18
c0013b1c: sw         $v0, 0x24($sp)
c0013b20: b16        -0x2ac
c0013b22: lw         $v0, -0x153c($gp)
c0013b26: addiu      $a0, $a0, 0x6029
c0013b2a: jals       0x1e90
c0013b2e: move       $a1, $s4
c0013b30: lw         $v0, -0x1540($gp)
c0013b34: b16        -0x1ca
c0013b36: andi       $v0, $v0, 0x100
c0013b3a: addiu      $a0, $a0, 0x6029
c0013b3e: jals       0x1e90
c0013b42: move       $a1, $s4
c0013b44: lw         $v0, -0x1540($gp)
c0013b48: b16        -0x6e
c0013b4a: andi       $v0, $v0, 0x100
c0013b4e: nop        
c0013b50: lbu        $v0, -0x10a8($gp)
c0013b54: addiusp    -0x28
c0013b56: swm16      $s0, $s1, $ra, 0x1c($sp)
c0013b58: bnez16     $v0, 0x46
c0013b5a: lw         $s1, -0x10b8($gp)
c0013b5e: lw16       $v0, 0x1c($s1)
c0013b60: andi16     $v0, $v0, 1
c0013b62: bnez16     $v0, 0x38
c0013b64: lui        $s0, 0xc1ff
c0013b68: lw16       $v0, 4($s1)
c0013b6a: ori        $s0, $s0, 0xfffc
c0013b6e: and16      $s0, $v0
c0013b70: movz       $s0, $zero, $v0
c0013b74: move       $v0, $s0
c0013b76: lw         $s0, -0x10ac($gp)
c0013b7a: addu16     $s0, $v0, $s0
c0013b7c: movep      $a1, $a2, $s1, $s0
c0013b7e: jals       0x8cb0
c0013b82: li16       $a2, 3
c0013b84: beqz16     $v0, 0x48
c0013b86: lw         $v0, -0xe40($gp)
c0013b8a: lw         $v1, -0x1540($gp)
c0013b8e: ori        $v0, $v0, 8
c0013b92: andi16     $v1, $v1, 2
c0013b94: bne        $v1, $zero, 0x82
c0013b98: sw         $v0, -0xe40($gp)
c0013b9c: lwm16      $s0, $s1, $ra, 0x1c($sp)
c0013b9e: jraddiusp  0x28
c0013ba0: lw         $v0, -0x1540($gp)
c0013ba4: li16       $v1, 5
c0013ba6: sw         $v1, -0x10c4($gp)
c0013baa: andi       $v1, $v0, 0x100
c0013bae: bne        $v1, $zero, 0x82
c0013bb2: lui        $a0, 0x7000
c0013bb6: andi16     $v0, $v0, 4
c0013bb8: bne        $v0, $zero, 0x86
c0013bbc: lui        $a0, 0x7001
c0013bc0: li16       $v1, 0x20
c0013bc2: lui        $v0, 0xcf80
c0013bc6: sw         $v1, 0xb00($v0)
c0013bca: lwm16      $s0, $s1, $ra, 0x1c($sp)
c0013bcc: jraddiusp  0x28
c0013bce: lw         $v0, -0x10ac($gp)
c0013bd2: li16       $v1, 1
c0013bd4: sw         $v1, 0x10($sp)
c0013bd6: addiu      $a0, $gp, -0x12fc
c0013bda: movep      $a1, $a2, $s1, $s0
c0013bdc: move       $a3, $v0
c0013bde: sw         $s1, -0x12f8($gp)
c0013be2: jal        0xe5a8
c0013be6: sw         $v0, -0x12f4($gp)
c0013bea: bnez16     $v0, 0x22
c0013bec: li16       $a0, 2
c0013bee: li16       $v0, 4
c0013bf0: sw         $v0, -0x10c4($gp)
c0013bf4: lw         $v0, -0x1540($gp)
c0013bf8: andi       $v0, $v0, 0x100
c0013bfc: beqz16     $v0, -0x62
c0013bfe: lui        $a0, 0x7000
c0013c02: lwm16      $s0, $s1, $ra, 0x1c($sp)
c0013c04: addiu      $a0, $a0, 0x6024
c0013c08: j          0x1c98
c0013c0c: addiusp    0x28
c0013c0e: lwm16      $s0, $s1, $ra, 0x1c($sp)
c0013c10: addiusp    0x28
c0013c12: j          0xc560
c0013c16: sw         $zero, -0x12f8($gp)
c0013c1a: lw         $a3, -0x10ac($gp)
c0013c1e: sw         $v0, 0x10($sp)
c0013c20: lui        $a0, 0x7004
c0013c24: addiu      $a0, $a0, 0x1056
c0013c28: li16       $a1, 3
c0013c2a: jals       0x24d8
c0013c2e: move       $a2, $s1
c0013c30: b16        -0x96
c0013c32: nop        
c0013c34: jal        0x1c98
c0013c38: addiu      $a0, $a0, 0x6025
c0013c3c: b16        -0x88
c0013c3e: lw         $v0, -0x1540($gp)
c0013c42: addiu      $a0, $a0, 0x7006
c0013c46: jals       0x1e90
c0013c4a: move       $a1, $zero
c0013c4c: b16        -0x8c
c0013c4e: li16       $v1, 0x20
c0013c50: lw         $v0, -0x1540($gp)
c0013c54: addiusp    -0x18
c0013c56: andi       $v0, $v0, 0x100
c0013c5a: bnez16     $v0, 0x2c
c0013c5c: sw         $ra, 0x14($sp)
c0013c5e: lw         $v0, -0x1540($gp)
c0013c62: lui        $v1, 0xcf80
c0013c66: sw         $zero, 0x338($v1)
c0013c6a: li16       $a0, 6
c0013c6c: andi       $v1, $v0, 0x100
c0013c70: bnez16     $v1, 0x3a
c0013c72: sw         $a0, -0x10c4($gp)
c0013c76: andi16     $v0, $v0, 4
c0013c78: bnez16     $v0, 0x48
c0013c7a: lw         $ra, 0x14($sp)
c0013c7c: li16       $v1, 0x20
c0013c7e: lui        $v0, 0xcf80
c0013c82: sw         $v1, 0xb00($v0)
c0013c86: jraddiusp  0x18
c0013c88: lui        $a0, 0x7000
c0013c8c: jal        0x1c98
c0013c90: addiu      $a0, $a0, 0x600b
c0013c94: lw         $v0, -0x1540($gp)
c0013c98: lui        $v1, 0xcf80
c0013c9c: sw         $zero, 0x338($v1)
c0013ca0: li16       $a0, 6
c0013ca2: andi       $v1, $v0, 0x100
c0013ca6: beqz16     $v1, -0x32
c0013ca8: sw         $a0, -0x10c4($gp)
c0013cac: lui        $a0, 0x7000
c0013cb0: jal        0x1c98
c0013cb4: addiu      $a0, $a0, 0x6026
c0013cb8: lw         $v0, -0x1540($gp)
c0013cbc: andi16     $v0, $v0, 4
c0013cbe: beqz16     $v0, -0x44
c0013cc0: lw         $ra, 0x14($sp)
c0013cc2: lui        $a0, 0x7001
c0013cc6: addiu      $a0, $a0, 0x7006
c0013cca: jals       0x1e90
c0013cce: move       $a1, $zero
c0013cd0: lw         $ra, 0x14($sp)
c0013cd2: li16       $v1, 0x20
c0013cd4: lui        $v0, 0xcf80
c0013cd8: sw         $v1, 0xb00($v0)
c0013cdc: jraddiusp  0x18
c0013cde: nop        
c0013ce0: lw         $v1, -0x10c4($gp)
c0013ce4: addiusp    -0x18
c0013ce6: addiur2    $v0, $v1, -1
c0013ce8: sltiu      $v0, $v0, 3
c0013cec: beqz16     $v0, 0x18
c0013cee: sw         $ra, 0x14($sp)
c0013cf0: lbu        $v0, -0x10a8($gp)
c0013cf4: bnez16     $v0, 0x10
c0013cf6: lw         $v0, -0x1070($gp)
c0013cfa: lw         $a1, -0x1068($gp)
c0013cfe: beq        $a1, $v0, 8
c0013d02: lw         $v0, -0x1540($gp)
c0013d06: lw         $ra, 0x14($sp)
c0013d08: jraddiusp  0x18
c0013d0a: andi       $a0, $v0, 0x100
c0013d0e: bnez16     $a0, 0x12
c0013d10: addius5    $v1, -2
c0013d12: sltiu      $v1, $v1, 2
c0013d16: bnezc      $v1, 0x80
c0013d1a: li16       $v0, 1
c0013d1c: b16        -0x18
c0013d1e: sb         $v0, -0x10a8($gp)
c0013d22: lui        $a0, 0x7002
c0013d26: addiu      $a0, $a0, 0x6027
c0013d2a: jals       0x2088
c0013d2e: li16       $a2, 1
c0013d30: lw         $v1, -0x10c4($gp)
c0013d34: lw         $v0, -0x1540($gp)
c0013d38: addius5    $v1, -2
c0013d3a: sltiu      $v1, $v1, 2
c0013d3e: bnez16     $v1, 0x1c
c0013d40: andi       $a0, $v0, 0x100
c0013d44: li16       $v0, 1
c0013d46: beqz16     $a0, -0x42
c0013d48: sb         $v0, -0x10a8($gp)
c0013d4c: lw         $ra, 0x14($sp)
c0013d4e: lui        $a0, 0x7000
c0013d52: addiu      $a0, $a0, 0x6028
c0013d56: j          0x1c98
c0013d5a: addiusp    0x18
c0013d5c: li16       $v1, 5
c0013d5e: bnez16     $a0, 0x1a
c0013d60: sw         $v1, -0x10c4($gp)
c0013d64: andi16     $v0, $v0, 4
c0013d66: bnez16     $v0, 0x24
c0013d68: lui        $a0, 0x7001
c0013d6c: li16       $v1, 0x20
c0013d6e: lui        $v0, 0xcf80
c0013d72: sw         $v1, 0xb00($v0)
c0013d76: b16        -0x70
c0013d78: lw         $ra, 0x14($sp)
c0013d7a: lui        $a0, 0x7000
c0013d7e: jal        0x1c98
c0013d82: addiu      $a0, $a0, 0x6025
c0013d86: b16        -0x24
c0013d88: lw         $v0, -0x1540($gp)
c0013d8c: addiu      $a0, $a0, 0x7006
c0013d90: jals       0x1e90
c0013d94: move       $a1, $zero
c0013d96: b16        -0x2a
c0013d98: li16       $v1, 0x20
c0013d9a: li16       $v1, 5
c0013d9c: b16        -0x3a
c0013d9e: sw         $v1, -0x10c4($gp)
c0013da2: nop        
c0013da4: addiusp    -0x50
c0013da6: swm32      $s0, $s1, $s2, $s3, $s4, $s5, $s6, $fp, $ra, 0x28($sp)
c0013daa: lw         $s3, 4($a0)
c0013dae: beqz       $s3, 0x9e
c0013db2: move       $s0, $a0
c0013db4: lw         $v1, 4($s3)
c0013db8: lui        $v0, 0xc1ff
c0013dbc: lw16       $a0, 8($a0)
c0013dbe: ori        $v0, $v0, 0xfffc
c0013dc2: and        $s1, $v1, $v0
c0013dc6: movz       $s1, $zero, $v1
c0013dca: addu16     $s1, $s1, $a0
c0013dcc: lw16       $v1, 0x14($s1)
c0013dce: and16      $v0, $v1
c0013dd0: movz       $v0, $zero, $v1
c0013dd4: lw         $v1, -0x10c4($gp)
c0013dd8: move       $s2, $v0
c0013dda: li16       $v0, 6
c0013ddc: beq        $v1, $v0, 0xa2
c0013de0: li16       $v0, 1
c0013de2: sw         $v0, 0x4c($s2)
c0013de6: lw         $v0, -0x1540($gp)
c0013dea: andi16     $v0, $v0, 2
c0013dec: bne        $v0, $zero, 0x1c2
c0013df0: lui        $a0, 0x7000
c0013df4: lui        $v0, 0xcf80
c0013df8: li16       $v1, 1
c0013dfa: sw         $v1, 0x328($v0)
c0013dfe: sw         $v1, 0xcf8($v0)
c0013e02: lw         $v1, -0x153c($gp)
c0013e06: ext        $v0, $v1, 0x19, 1
c0013e0a: bnezc      $v0, 0x174
c0013e0e: ext        $v1, $v1, 0x12, 1
c0013e12: bne        $v1, $zero, 0x160
c0013e16: lw         $v0, -0xf94($gp)
c0013e1a: lui        $a0, 0xcf80
c0013e1e: lw         $v0, 0x160($a0)
c0013e22: lw         $v1, 0x164($a0)
c0013e26: xor        $a1, $v0, $v1
c0013e2a: bgez       $a1, 0xc
c0013e2e: andi16     $v1, $v1, 0xffff
c0013e30: lw         $v0, 0x160($a0)
c0013e34: lw         $v1, 0x164($a0)
c0013e38: andi16     $v1, $v1, 0xffff
c0013e3a: swp        $v0, 0x30($s0)
c0013e3e: li16       $a0, 1
c0013e40: lui        $v0, 0xcf80
c0013e44: sb         $a0, 0x2c($s0)
c0013e48: sb         $a0, -0xef4($gp)
c0013e4c: sw         $zero, 0xb00($v0)
c0013e50: lw         $v0, -0x1540($gp)
c0013e54: sw         $zero, -0x10b4($gp)
c0013e58: sw         $zero, -0x10b0($gp)
c0013e5c: sw         $zero, -0x10c0($gp)
c0013e60: andi       $v0, $v0, 0x100
c0013e64: sw         $zero, -0x10bc($gp)
c0013e68: sw         $zero, -0x10b8($gp)
c0013e6c: sw         $zero, -0x10ac($gp)
c0013e70: sb         $zero, -0x10a8($gp)
c0013e74: bne        $v0, $zero, 0xec
c0013e78: sw         $zero, -0x10c4($gp)
c0013e7c: lwm32      $s0, $s1, $s2, $s3, $s4, $s5, $s6, $fp, $ra, 0x28($sp)
c0013e80: jraddiusp  0x50
c0013e82: lw         $v1, -0x1540($gp)
c0013e86: andi16     $v0, $v1, 0x80
c0013e88: bne        $v0, $zero, 0x1b6
c0013e8c: lw         $v0, -0x1084($gp)
c0013e90: lw         $v0, -0x1084($gp)
c0013e94: beqz       $v0, 0x198
c0013e98: li16       $a0, 2
c0013e9a: lw         $v0, 0x4c($v0)
c0013e9e: addiu      $s7, $zero, 0x100
c0013ea2: lui        $fp, 1
c0013ea6: addiu      $s6, $zero, 1
c0013eaa: xori       $v0, $v0, 8
c0013eae: movz       $s7, $zero, $v0
c0013eb2: movz       $fp, $zero, $v0
c0013eb6: movn       $s6, $a0, $v0
c0013eba: sltu       $s4, $zero, $v0
c0013ebe: li16       $v0, 1
c0013ec0: andi16     $v1, $v1, 2
c0013ec2: bne        $v1, $zero, 0x1a6
c0013ec6: sw         $v0, 0x4c($s2)
c0013eca: lui        $s5, 0xcf80
c0013ece: lw         $a0, 0x3d0($s5)
c0013ed2: lw         $a1, 0x3d4($s5)
c0013ed6: lui        $v0, 0xfffe
c0013eda: ori        $v0, $v0, 0xffff
c0013ede: addiu      $v1, $zero, -0x101
c0013ee2: and16      $v0, $a0
c0013ee4: and16      $v1, $a1
c0013ee6: or         $a2, $fp, $v0
c0013eea: or         $a3, $v1, $s7
c0013eee: li16       $v0, 1
c0013ef0: sw         $a2, 0x3d0($s5)
c0013ef4: sw         $a3, 0x3d4($s5)
c0013ef8: sw         $v0, 0x290($s5)
c0013efc: sw         $v0, 0x198($s5)
c0013f00: jals       0x33c0
c0013f04: move       $a0, $s6
c0013f06: beqz       $v0, -0x8e
c0013f0a: lw         $v0, -0x1544($gp)
c0013f0e: andi16     $v0, $v0, 8
c0013f10: bne        $v0, $zero, 0xf8
c0013f14: move       $v0, $zero
c0013f16: lui        $s4, 0xcf80
c0013f1a: lw         $v0, 4($s4)
c0013f1e: addiu      $s6, $zero, -0x301
c0013f22: addiu      $s5, $zero, 1
c0013f26: addiu      $a0, $zero, 0x1b8
c0013f2a: and        $v0, $v0, $s6
c0013f2e: ori        $v0, $v0, 0x100
c0013f32: sw         $v0, 4($s4)
c0013f36: sw         $s5, 0x1b8($s4)
c0013f3a: move       $a1, $zero
c0013f3c: jals       0x8860
c0013f40: li16       $a2, 1
c0013f42: lw         $v1, 4($s4)
c0013f46: and        $v1, $v1, $s6
c0013f4a: ori        $v1, $v1, 0x200
c0013f4e: sw         $v1, 4($s4)
c0013f52: beqzc      $v0, -0xda
c0013f56: sw         $s5, 0x328($s4)
c0013f5a: sw         $s5, 0xca8($s4)
c0013f5e: b16        -0x15a
c0013f60: lw         $v1, -0x153c($gp)
c0013f64: lui        $a0, 0x7000
c0013f68: lwm32      $s0, $s1, $s2, $s3, $s4, $s5, $s6, $fp, $ra, 0x28($sp)
c0013f6c: addiu      $a0, $a0, 0x6020
c0013f70: j          0x1c98
c0013f74: addiusp    0x50
c0013f76: beqz16     $v0, 0x48
c0013f78: lw         $v1, -0xf90($gp)
c0013f7c: b16        -0x164
c0013f7e: sb         $zero, -0xee8($gp)
c0013f82: lw16       $v0, 8($s1)
c0013f84: lui        $v1, 0xcf80
c0013f88: lw         $a1, 0x6020($v1)
c0013f8c: lw         $a3, 0x90($s3)
c0013f90: sw         $v0, 0x10($sp)
c0013f92: li16       $a0, 0x19
c0013f94: lw16       $v0, 0xc($s1)
c0013f96: lw16       $a2, 0xc($s0)
c0013f98: sw         $s3, 0x18($sp)
c0013f9a: swp        $s2, 0x1c($sp)
c0013f9e: sw         $v0, 0x14($sp)
c0013fa0: lw         $v0, 0x20($s3)
c0013fa4: jal        0x3b18
c0013fa8: sw         $v0, 0x24($sp)
c0013fac: b16        -0x1a0
c0013fae: lw         $v1, -0x153c($gp)
c0013fb2: jal        0x1c98
c0013fb6: addiu      $a0, $a0, 0x100a
c0013fba: b16        -0x1c4
c0013fbc: lui        $v0, 0xcf80
c0013fc0: lui        $v0, 0xffff
c0013fc4: bne        $v1, $v0, -0x4c
c0013fc8: lui        $v0, 0xcf80
c0013fcc: lw         $a2, 0x160($v0)
c0013fd0: lw         $a3, 0x164($v0)
c0013fd4: xor        $v1, $a2, $a3
c0013fd8: bgez       $v1, 0xa
c0013fdc: nop        
c0013fde: lw         $a2, 0x160($v0)
c0013fe2: lw         $a3, 0x164($v0)
c0013fe6: lw         $v0, -0xef8($gp)
c0013fea: andi16     $a1, $a3, 0xffff
c0013fec: li16       $a0, 0x14
c0013fee: addiu      $v1, $v0, -2
c0013ff2: sltu       $v0, $v1, $v0
c0013ff6: addu16     $a2, $v1, $a2
c0013ff8: addiur2    $v0, $v0, -1
c0013ffa: sltu       $v1, $a2, $v1
c0013ffe: addu16     $a3, $v0, $a1
c0014000: jals       0xac24
c0014004: addu16     $a3, $v1, $a3
c0014006: b16        -0x1ee
c0014008: sb         $zero, -0xee8($gp)
c001400c: beqz       $s4, 0x6e
c0014010: move       $v1, $zero
c0014012: sw         $v0, 0x1270($s5)
c0014016: sw         $v1, 0x1274($s5)
c001401a: sw         $v0, 0x1268($s5)
c001401e: sw         $v1, 0x126c($s5)
c0014022: sw         $v0, 0x1280($s5)
c0014026: sw         $v1, 0x1284($s5)
c001402a: b16        -0x112
c001402c: lui        $s4, 0xcf80
c0014030: addiu      $s7, $zero, 0x100
c0014034: lui        $fp, 1
c0014038: addiu      $s6, $zero, 2
c001403c: b16        -0x180
c001403e: addiu      $s4, $zero, 1
c0014042: beqz16     $v0, 0x5e
c0014044: lui        $a1, 0x7fff
c0014048: lw         $a1, 0x4c($v0)
c001404c: lw         $v0, -0x1080($gp)
c0014050: beqz16     $v0, 0x4a
c0014052: lui        $a2, 0x7fff
c0014056: lw         $a2, 0x4c($v0)
c001405a: lui        $a0, 0x7002
c001405e: jal        0x2088
c0014062: addiu      $a0, $a0, 0x501c
c0014066: b16        -0x1d8
c0014068: lw         $v1, -0x1540($gp)
c001406c: lui        $a0, 0x7000
c0014070: jal        0x1c98
c0014074: addiu      $a0, $a0, 0x1009
c0014078: b16        -0x1ac
c001407a: lui        $s5, 0xcf80
c001407e: sw         $v0, 0x1250($s5)
c0014082: sw         $v1, 0x1254($s5)
c0014086: sw         $v0, 0x1248($s5)
c001408a: sw         $v1, 0x124c($s5)
c001408e: sw         $v0, 0x1260($s5)
c0014092: sw         $v1, 0x1264($s5)
c0014096: b16        -0x17e
c0014098: lui        $s4, 0xcf80
c001409c: b16        -0x44
c001409e: ori        $a2, $a2, 0xffff
c00140a2: b16        -0x58
c00140a4: ori        $a1, $a1, 0xffff
c00140a8: beqzc      $a0, 0x14
c00140ac: lw         $v0, 0x4c($a0)
c00140b0: addiur2    $v0, $v0, -1
c00140b2: sltiu      $v0, $v0, 2
c00140b6: beqzc      $v0, 6
c00140ba: li16       $v0, 3
c00140bc: sw         $v0, 0x4c($a0)
c00140c0: jrc        $ra
c00140c2: nop        
c00140c4: beqz16     $a0, 0x20
c00140c6: andi16     $a1, $a1, 0xff
c00140c8: lw         $v0, 0x4c($a0)
c00140cc: li16       $v1, 4
c00140ce: bne        $v0, $v1, 0x14
c00140d2: nop        
c00140d4: lw         $v1, -0x10c4($gp)
c00140d8: beq        $v1, $v0, 0x14
c00140dc: li16       $v0, 8
c00140de: bnez16     $a1, 8
c00140e0: li16       $v0, 5
c00140e2: sw         $v0, 0x4c($a0)
c00140e6: jrc        $ra
c00140e8: li16       $v0, 6
c00140ea: jr16       $ra
c00140ec: sw         $v0, 0x4c($a0)
c00140f0: jr16       $ra
c00140f2: sw         $v0, 0x4c($a0)
c00140f6: nop        
c00140f8: lw         $v0, -0x1084($gp)
c00140fc: addiusp    -0x18
c00140fe: beqz16     $v0, 0x42
c0014100: sw         $ra, 0x14($sp)
c0014102: lui        $v1, 0xcf80
c0014106: lw         $a2, 0x2c0($v1)
c001410a: lw         $a0, 0x270($v1)
c001410e: lw         $a1, 0x274($v1)
c0014112: sw         $a2, 0x40($v0)
c0014116: swp        $a0, 0x38($v0)
c001411a: lw         $a0, 0x1248($v1)
c001411e: lw         $a1, 0x124c($v1)
c0014122: swp        $a0, 8($v0)
c0014126: lw         $a0, 0x1250($v1)
c001412a: lw         $a1, 0x1254($v1)
c001412e: swp        $a0, 0x18($v0)
c0014132: lw         $a0, 0x1260($v1)
c0014136: lw         $a1, 0x1264($v1)
c001413a: swp        $a0, 0x28($v0)
c001413e: sw         $zero, -0x1084($gp)
c0014142: lw         $a0, -0x1074($gp)
c0014146: bnezc      $a0, 0x6e
c001414a: lw         $a0, -0x1070($gp)
c001414e: bnez16     $a0, 0x7a
c0014150: sw         $zero, -0x1074($gp)
c0014154: lw         $v0, -0x1080($gp)
c0014158: beqz16     $v0, 0x44
c001415a: sw         $zero, -0x1070($gp)
c001415e: lui        $v1, 0xcf80
c0014162: lw         $a2, 0x2d0($v1)
c0014166: lw         $a0, 0x280($v1)
c001416a: lw         $a1, 0x284($v1)
c001416e: sw         $a2, 0x40($v0)
c0014172: swp        $a0, 0x38($v0)
c0014176: lw         $a0, 0x1268($v1)
c001417a: lw         $a1, 0x126c($v1)
c001417e: swp        $a0, 8($v0)
c0014182: lw         $a0, 0x1270($v1)
c0014186: lw         $a1, 0x1274($v1)
c001418a: swp        $a0, 0x18($v0)
c001418e: lw         $a0, 0x1280($v1)
c0014192: lw         $a1, 0x1284($v1)
c0014196: swp        $a0, 0x28($v0)
c001419a: sw         $zero, -0x1080($gp)
c001419e: lw         $a0, -0x106c($gp)
c00141a2: bnez16     $a0, 0x34
c00141a4: move       $a1, $zero
c00141a6: lw         $a0, -0x1068($gp)
c00141aa: bnez16     $a0, 0x3c
c00141ac: sw         $zero, -0x106c($gp)
c00141b0: lw         $ra, 0x14($sp)
c00141b2: sw         $zero, -0x1068($gp)
c00141b6: jraddiusp  0x18
c00141b8: movep      $a1, $a2, $zero, $zero
c00141ba: jals       0x12cac
c00141be: nop        
c00141c0: lw         $a0, -0x1070($gp)
c00141c4: beqz16     $a0, -0x72
c00141c6: sw         $zero, -0x1074($gp)
c00141ca: li16       $a1, 1
c00141cc: jals       0x12cac
c00141d0: move       $a2, $zero
c00141d2: b16        -0x7c
c00141d4: lw         $v0, -0x1080($gp)
c00141d8: jals       0x12cac
c00141dc: li16       $a2, 1
c00141de: lw         $a0, -0x1068($gp)
c00141e2: beqz16     $a0, -0x34
c00141e4: sw         $zero, -0x106c($gp)
c00141e8: li16       $a1, 1
c00141ea: jals       0x12cac
c00141ee: li16       $a2, 1
c00141f0: lw         $ra, 0x14($sp)
c00141f2: sw         $zero, -0x1068($gp)
c00141f6: jraddiusp  0x18
c00141f8: beqz16     $a0, 0x20
c00141fa: lui        $v0, 0xcf80
c00141fe: movep      $a1, $a2, $zero, $zero
c0014200: sw         $a0, 0x1270($v0)
c0014204: sw         $a1, 0x1274($v0)
c0014208: sw         $a0, 0x1268($v0)
c001420c: sw         $a1, 0x126c($v0)
c0014210: sw         $a0, 0x1280($v0)
c0014214: sw         $a1, 0x1284($v0)
c0014218: jrc        $ra
c001421a: movep      $a1, $a2, $zero, $zero
c001421c: sw         $a0, 0x1250($v0)
c0014220: sw         $a1, 0x1254($v0)
c0014224: sw         $a0, 0x1248($v0)
c0014228: sw         $a1, 0x124c($v0)
c001422c: sw         $a0, 0x1260($v0)
c0014230: sw         $a1, 0x1264($v0)
c0014234: jrc        $ra
c0014236: nop        
c0014238: addiusp    -0x58
c001423a: andi       $t5, $a3, 0xff
c001423e: swm32      $s0, $s1, $s2, $s3, $s4, $s5, $s6, $fp, $ra, 0x30($sp)
c0014242: bnez16     $a2, 0x56
c0014244: lui        $v0, 0xcf80
c0014248: lw         $t0, 0x2d8($v0)
c001424c: lw         $t1, 0x2dc($v0)
c0014250: lw         $fp, 0x2c0($v0)
c0014254: lw         $s2, 0x1250($v0)
c0014258: lw         $s3, 0x1254($v0)
c001425c: lw         $s4, 0x1248($v0)
c0014260: lw         $s5, 0x124c($v0)
c0014264: lw         $s6, 0x1260($v0)
c0014268: lw         $s7, 0x1264($v0)
c001426c: beqz       $fp, 0x12
c0014270: lw         $v0, -0x1540($gp)
c0014274: andi       $v0, $t0, 3
c0014278: beqz16     $v0, 0x48
c001427a: lw16       $a3, 8($a0)
c001427c: lwm32      $s0, $s1, $s2, $s3, $s4, $s5, $s6, $fp, $ra, 0x30($sp)
c0014280: jraddiusp  0x58
c0014282: andi16     $v0, $v0, 2
c0014284: beqz16     $v0, -0xa
c0014286: move       $a1, $a2
c0014288: lui        $a0, 0x7001
c001428c: lwm32      $s0, $s1, $s2, $s3, $s4, $s5, $s6, $fp, $ra, 0x30($sp)
c0014290: addiu      $a0, $a0, 0x1035
c0014294: j          0x1e90
c0014298: addiusp    0x58
c001429a: lw         $t0, 0x2e0($v0)
c001429e: lw         $t1, 0x2e4($v0)
c00142a2: lw         $fp, 0x2d0($v0)
c00142a6: lw         $s2, 0x1270($v0)
c00142aa: lw         $s3, 0x1274($v0)
c00142ae: lw         $s4, 0x1268($v0)
c00142b2: lw         $s5, 0x126c($v0)
c00142b6: lw         $s6, 0x1280($v0)
c00142ba: lw         $s7, 0x1284($v0)
c00142be: b16        -0x54
c00142c0: nop        
c00142c2: li16       $v1, 2
c00142c4: sll        $s1, $fp, 2
c00142c8: sw         $v1, 0x10($sp)
c00142ca: li16       $v1, 1
c00142cc: sw         $s1, 0x14($sp)
c00142ce: sw         $zero, 0x18($sp)
c00142d0: sw         $v1, 0x1c($sp)
c00142d2: move       $v0, $a0
c00142d4: move       $s0, $a2
c00142d6: move       $a0, $t0
c00142d8: move       $a1, $t1
c00142da: move       $a2, $v0
c00142dc: addiur2    $a3, $a3, 1
c00142de: jal        0xdd5c
c00142e2: sw         $t5, 0x28($sp)
c00142e6: beqz16     $v0, -0x6c
c00142e8: andi       $t7, $s3, 0xff
c00142ec: lw         $t5, 0x28($sp)
c00142ee: andi       $t8, $s5, 0xff
c00142f2: andi       $t9, $s7, 0xff
c00142f6: sll        $a1, $t7, 0x14
c00142fa: sll        $a0, $t8, 0x14
c00142fe: sll        $v1, $t9, 0x14
c0014302: srl        $t4, $s2, 0xc
c0014306: srl        $a3, $s4, 0xc
c001430a: srl        $t6, $s6, 0xc
c001430e: or         $t4, $a1, $t4
c0014312: or16       $a3, $a0
c0014314: srl        $t7, $t7, 0xc
c0014318: srl        $t8, $t8, 0xc
c001431c: or         $t6, $v1, $t6
c0014320: srl        $t9, $t9, 0xc
c0014324: movep      $a1, $a2, $zero, $zero
c0014326: move       $a1, $zero
c0014328: move       $t1, $zero
c001432a: addiu      $t0, $zero, 1
c001432e: addu16     $v1, $v0, $a0
c0014330: lw16       $v1, ($v1)
c0014332: addiur2    $a0, $a0, 4
c0014334: ext        $v1, $v1, 0, 0x1c
c0014338: xor        $t3, $v1, $t4
c001433c: xor        $t2, $v1, $a3
c0014340: xor        $v1, $v1, $t6
c0014344: movz       $t1, $t0, $t3
c0014348: movz       $a1, $t0, $t2
c001434c: bne        $s1, $a0, -0x22
c0014350: movz       $a2, $t0, $v1
c0014354: or         $t4, $t4, $t7
c0014358: beqzc      $t4, 0x4e
c001435c: bne        $t1, $zero, 0x4a
c0014360: lw         $v1, -0x1540($gp)
c0014364: andi16     $v1, $v1, 2
c0014366: bnez16     $v1, 0x78
c0014368: lui        $a0, 0x7008
c001436c: lui        $a0, 0x7003
c0014370: move       $s1, $v0
c0014372: move       $s2, $zero
c0014374: bnez16     $v1, 0x18
c0014376: addiu      $s3, $a0, 0x1033
c001437a: addius5    $s2, 1
c001437c: beq        $s2, $fp, 0x20
c0014380: addiur2    $s1, $s1, 4
c0014382: lw         $v1, -0x1540($gp)
c0014386: andi16     $v1, $v1, 2
c0014388: beqz16     $v1, -0xe
c001438a: addius5    $s2, 1
c001438c: addius5    $s2, -1
c001438e: lw16       $a3, ($s1)
c0014390: movep      $a1, $a2, $s3, $s2
c0014392: move       $a1, $s0
c0014394: jals       0x22b0
c0014398: addius5    $s2, 1
c001439a: bne        $s2, $fp, -0x1c
c001439e: addiur2    $s1, $s1, 4
c00143a0: lwm32      $s0, $s1, $s2, $s3, $s4, $s5, $s6, $fp, $ra, 0x30($sp)
c00143a4: j          0xde34
c00143a8: addiusp    0x58
c00143aa: or         $a3, $a3, $t8
c00143ae: beqzc      $a3, 6
c00143b2: beqz16     $a1, -0x50
c00143b4: lw         $v1, -0x1540($gp)
c00143b8: or         $t6, $t6, $t9
c00143bc: beqzc      $t6, 6
c00143c0: beqz16     $a2, -0x5e
c00143c2: lw         $v1, -0x1540($gp)
c00143c6: lw         $v0, -0x1540($gp)
c00143ca: andi16     $v0, $v0, 2
c00143cc: beqz16     $v0, -0x2e
c00143ce: lui        $a0, 0x7001
c00143d2: addiu      $a0, $a0, 0x1034
c00143d6: jals       0x1e90
c00143da: move       $a1, $s0
c00143dc: b16        -0x3e
c00143de: nop        
c00143e0: sw         $s5, 0x10($sp)
c00143e2: sw         $s4, 0x14($sp)
c00143e4: sw         $s7, 0x18($sp)
c00143e6: sw         $s6, 0x1c($sp)
c00143e8: sw         $t5, 0x20($sp)
c00143ea: addiu      $a0, $a0, 0x1036
c00143ee: movep      $a1, $a2, $s0, $s3
c00143f0: move       $a3, $s2
c00143f2: jal        0x27dc
c00143f6: sw         $v0, 0x28($sp)
c00143fa: lw         $v1, -0x1540($gp)
c00143fe: lw         $v0, 0x28($sp)
c0014400: b16        -0x96
c0014402: andi16     $v1, $v1, 2
c0014404: beqzc      $a1, 0x1cc
c0014408: addiusp    -0x48
c001440a: lw         $v1, 0x88($a1)
c001440e: swm32      $s0, $s1, $s2, $s3, $s4, $s5, $ra, 0x2c($sp)
c0014412: lw         $s4, 0x18($a1)
c0014416: move       $s2, $a0
c0014418: move       $s1, $a2
c001441a: lw         $a0, -0xdbc($gp)
c001441e: lw16       $a2, 0x10($a2)
c0014420: move       $s0, $a1
c0014422: lui        $v0, 0xc1ff
c0014426: lw16       $a1, 0x38($s1)
c0014428: ori        $v0, $v0, 0xfffc
c001442c: and        $s5, $v1, $v0
c0014430: and        $v0, $s4, $v0
c0014434: movz       $v0, $zero, $s4
c0014438: andi16     $a0, $a0, 1
c001443a: move       $s3, $a3
c001443c: movz       $s5, $zero, $v1
c0014440: move       $s4, $v0
c0014442: sw         $a2, 0xc($s2)
c0014446: bne        $a0, $zero, 0x19a
c001444a: sw         $a1, 0x10($s2)
c001444e: lw         $v0, -0x1544($gp)
c0014452: andi       $v0, $v0, 0x800
c0014456: bnezc      $v0, 0x17c
c001445a: move       $a0, $s5
c001445c: li16       $a1, 4
c001445e: jals       0x50b0
c0014462: move       $a2, $zero
c0014464: beqzc      $v0, 0x13c
c0014468: lw16       $v0, 0x38($s1)
c001446a: andi16     $v1, $v0, 2
c001446c: bne        $v1, $zero, 0x15c
c0014470: andi16     $v0, $v0, 0x10
c0014472: bne        $v0, $zero, 0x158
c0014476: li16       $v0, 1
c0014478: sb         $zero, -0xee0($gp)
c001447c: lwp        $a0, 0x20($s1)
c0014480: lui        $v1, 0xcf80
c0014484: lw16       $a2, 0x30($s1)
c0014486: sw         $a0, 0x480($v1)
c001448a: sw         $a1, 0x484($v1)
c001448e: lwp        $a0, 0x18($s1)
c0014492: sw         $a0, 0x17a8($v1)
c0014496: sw         $a1, 0x17ac($v1)
c001449a: lw         $v0, 0x1780($v1)
c001449e: lwp        $a0, 0x28($s1)
c00144a2: andi16     $v0, $v0, 0x10
c00144a4: or16       $v0, $a2
c00144a6: sw         $v0, 0x1780($v1)
c00144aa: sw         $a0, 0x498($v1)
c00144ae: sw         $a1, 0x49c($v1)
c00144b2: lw         $v0, -0x1544($gp)
c00144b6: andi16     $v0, $v0, 0x10
c00144b8: bnez16     $v0, 0x30
c00144ba: lbu        $v0, -0xe94($gp)
c00144be: lw         $t0, ($v1)
c00144c2: lw         $t1, 4($v1)
c00144c6: lui        $v0, 0xffff
c00144ca: addiu      $v0, $v0, 0x3f00
c00144ce: lui        $a2, 0x3f3f
c00144d2: and        $v0, $t1, $v0
c00144d6: ori        $a2, $a2, 0xffff
c00144da: and        $a0, $a2, $t0
c00144de: ori        $a1, $v0, 0x4000
c00144e2: sw16       $a0, ($v1)
c00144e4: sw16       $a1, 4($v1)
c00144e6: lbu        $v0, -0xe94($gp)
c00144ea: bne        $v0, $zero, 0xbc
c00144ee: lui        $a0, 0xcf80
c00144f2: lbu        $v0, 0x1c($s0)
c00144f6: bnezc      $v0, 0xf6
c00144fa: lw         $v0, ($s4)
c00144fe: xori       $v0, $v0, 1
c0014502: andi16     $v1, $v0, 1
c0014504: bne        $v1, $zero, 0xba
c0014508: sw         $v0, ($s4)
c001450c: lwp        $a0, 0xa8($s0)
c0014510: lui        $v0, 0xcf80
c0014514: sw         $a0, 0x4a8($v0)
c0014518: sw         $a1, 0x4ac($v0)
c001451c: lw         $v1, 0xb0($s0)
c0014520: lwp        $a0, 0xb8($s0)
c0014524: sw         $v1, 0x4b0($v0)
c0014528: sw         $a0, 0x4b8($v0)
c001452c: sw         $a1, 0x4bc($v0)
c0014530: lw         $v1, 0xc0($s0)
c0014534: sw         $v1, 0x4c0($v0)
c0014538: lbu        $v0, 0x1c($s0)
c001453c: bnez16     $v0, 0x30
c001453e: lw         $v0, -0x1540($gp)
c0014542: andi16     $v0, $v0, 2
c0014544: bnezc      $v0, 0x188
c0014548: lw         $v0, -0x153c($gp)
c001454c: andi       $v1, $v0, 0x2000
c0014550: bne        $v1, $zero, 0x152
c0014554: lui        $a1, 0xcf80
c0014558: ext        $v0, $v0, 0x12, 1
c001455c: bne        $v0, $zero, 0x13a
c0014560: lw         $v0, -0xf94($gp)
c0014564: li16       $v1, 1
c0014566: lui        $v0, 0xcf80
c001456a: sw         $v1, 0x478($v0)
c001456e: lui        $a0, 0xcf80
c0014572: lw         $v0, 0x160($a0)
c0014576: lw         $v1, 0x164($a0)
c001457a: xor        $a1, $v0, $v1
c001457e: bgez       $a1, 0xc
c0014582: andi16     $v1, $v1, 0xffff
c0014584: lw         $v0, 0x160($a0)
c0014588: lw         $v1, 0x164($a0)
c001458c: andi16     $v1, $v1, 0xffff
c001458e: swp        $v0, 0x30($s2)
c0014592: li16       $a0, 1
c0014594: lui        $v0, 0xcf80
c0014598: sb         $a0, 0x2c($s2)
c001459c: sb         $a0, -0xef4($gp)
c00145a0: sw         $zero, 0xb00($v0)
c00145a4: lwm32      $s0, $s1, $s2, $s3, $s4, $s5, $ra, 0x2c($sp)
c00145a8: jraddiusp  0x48
c00145aa: lw         $v1, 0x3828($a0)
c00145ae: lui        $v0, 0xfeff
c00145b2: ori        $v0, $v0, 0xffff
c00145b6: and16      $v0, $v1
c00145b8: sw         $v0, 0x3828($a0)
c00145bc: b16        -0xc8
c00145be: lbu        $v0, 0x1c($s0)
c00145c2: lwp        $a0, 0xd0($s0)
c00145c6: b16        -0xb4
c00145c8: lui        $v0, 0xcf80
c00145cc: li16       $v0, 1
c00145ce: b16        -0x154
c00145d0: sb         $v0, -0xee0($gp)
c00145d4: jrc        $ra
c00145d6: jals       0xdc70
c00145da: move       $a0, $s0
c00145dc: bnezc      $v0, -0x186
c00145e0: b16        -0x3e
c00145e2: nop        
c00145e4: jals       0xa28c
c00145e8: nop        
c00145ea: b16        -0x19a
c00145ec: lw         $v0, -0x1544($gp)
c00145f0: lw         $v0, ($s4)
c00145f4: andi16     $v0, $v0, 1
c00145f6: bnezc      $v0, 0xfa
c00145fa: lwp        $a0, 0xc8($s0)
c00145fe: lw16       $v1, 0x34($s1)
c0014600: lui        $v0, 0xcf80
c0014604: sw         $a0, 0x4a8($v0)
c0014608: sw         $a1, 0x4ac($v0)
c001460c: sw         $v1, 0x4b0($v0)
c0014610: lw         $v0, -0x1540($gp)
c0014614: andi16     $v0, $v0, 0x10
c0014616: bne        $v0, $zero, 0x12e
c001461a: lw16       $a1, 0x34($s1)
c001461c: jals       0x3360
c0014620: li16       $a0, 0x1c
c0014622: beqz16     $v0, -0x80
c0014624: lw         $v0, -0x1540($gp)
c0014628: andi16     $v0, $v0, 0x10
c001462a: bnezc      $v0, 0x12e
c001462e: lw         $v0, -0x153c($gp)
c0014632: andi       $v1, $v0, 0x2000
c0014636: bne        $v1, $zero, 0x19a
c001463a: lui        $a1, 0xcf80
c001463e: ext        $v0, $v0, 0x12, 1
c0014642: bne        $v0, $zero, 0x136
c0014646: lw         $v0, -0xf94($gp)
c001464a: lui        $a0, 0xcf80
c001464e: li16       $v0, 1
c0014650: sw         $v0, 0x490($a0)
c0014654: lw         $v0, 0x160($a0)
c0014658: lw         $v1, 0x164($a0)
c001465c: xor        $a1, $v0, $v1
c0014660: bgez       $a1, 0xc
c0014664: andi16     $v1, $v1, 0xffff
c0014666: lw         $v0, 0x160($a0)
c001466a: lw         $v1, 0x164($a0)
c001466e: andi16     $v1, $v1, 0xffff
c0014670: swp        $v0, 0x30($s2)
c0014674: li16       $a3, 1
c0014676: lui        $v0, 0xcf80
c001467a: sb         $a3, 0x2c($s2)
c001467e: sw         $zero, 0xb00($v0)
c0014682: addiu      $a0, $zero, 0x490
c0014686: move       $a1, $zero
c0014688: li16       $a2, 1
c001468a: jal        0x8860
c001468e: sb         $a3, -0xef4($gp)
c0014692: bnezc      $v0, -0x19c
c0014696: b16        -0xf4
c0014698: nop        
c001469a: beqz16     $v0, 0x60
c001469c: lw         $v1, -0xf90($gp)
c00146a0: b16        -0x13e
c00146a2: sb         $zero, -0xee8($gp)
c00146a6: lw16       $a0, 8($s1)
c00146a8: lw16       $v0, 0x20($s0)
c00146aa: lw16       $v1, 0xc($s1)
c00146ac: lw         $a1, 0x6030($a1)
c00146b0: lw         $a2, 0xc($s2)
c00146b4: lw         $a3, 0x90($s0)
c00146b8: sw         $a0, 0x10($sp)
c00146ba: sw         $v0, 0x24($sp)
c00146bc: sw         $v1, 0x14($sp)
c00146be: sw         $s0, 0x18($sp)
c00146c0: sw         $zero, 0x1c($sp)
c00146c2: sw         $zero, 0x20($sp)
c00146c4: jals       0x3b18
c00146c8: li16       $a0, 0xd
c00146ca: b16        -0x174
c00146cc: lw         $v0, -0x153c($gp)
c00146d0: lw16       $a0, 0x20($s0)
c00146d2: lw16       $v1, 8($s1)
c00146d4: lw16       $v0, 0xc($s1)
c00146d6: lw         $a3, 0x90($s0)
c00146da: sw         $a0, 0x10($sp)
c00146dc: sw         $v1, 0x14($sp)
c00146de: sw         $v0, 0x18($sp)
c00146e0: lui        $a0, 0x7006
c00146e4: movep      $a1, $a2, $s0, $s3
c00146e6: jal        0x2748
c00146ea: addiu      $a0, $a0, 0x107a
c00146ee: b16        -0x1a4
c00146f0: lw         $v0, -0x153c($gp)
c00146f4: lwp        $a0, 0xd8($s0)
c00146f8: b16        -0xfa
c00146fa: lw16       $v1, 0x34($s1)
c00146fc: lui        $v0, 0xffff
c0014700: bne        $v1, $v0, -0x64
c0014704: lui        $v0, 0xcf80
c0014708: lw         $a2, 0x160($v0)
c001470c: lw         $a3, 0x164($v0)
c0014710: xor        $v1, $a2, $a3
c0014714: bgez       $v1, 0xa
c0014718: nop        
c001471a: lw         $a2, 0x160($v0)
c001471e: lw         $a3, 0x164($v0)
c0014722: lw         $v0, -0xef8($gp)
c0014726: andi16     $a3, $a3, 0xffff
c0014728: li16       $a0, 0x14
c001472a: addiu      $v1, $v0, -2
c001472e: sltu       $v0, $v1, $v0
c0014732: addu16     $a2, $v1, $a2
c0014734: addiur2    $v0, $v0, -1
c0014736: sltu       $v1, $a2, $v1
c001473a: addu16     $a3, $v0, $a3
c001473c: jals       0xac24
c0014740: addu16     $a3, $v1, $a3
c0014742: b16        -0x1e0
c0014744: sb         $zero, -0xee8($gp)
c0014748: ext        $a1, $a1, 0xb, 9
c001474c: lui        $a0, 0x7001
c0014750: jal        0x1e90
c0014754: addiu      $a0, $a0, 0x3003
c0014758: b16        -0x13e
c001475a: nop        
c001475c: lw         $v0, ($s4)
c0014760: lw16       $a3, 0x28($s1)
c0014762: lw16       $a2, 0x2c($s1)
c0014764: lui        $a0, 0x7004
c0014768: andi16     $v0, $v0, 1
c001476a: sw         $v0, 0x10($sp)
c001476c: addiu      $a0, $a0, 0x301d
c0014770: jals       0x24d8
c0014774: move       $a1, $s0
c0014776: b16        -0x146
c0014778: lw         $v0, -0x153c($gp)
c001477c: beqz16     $v0, 0xa
c001477e: lw         $v1, -0xf90($gp)
c0014782: b16        -0x13a
c0014784: sb         $zero, -0xee8($gp)
c0014788: lui        $v0, 0xffff
c001478c: bne        $v1, $v0, -0xe
c0014790: lui        $v0, 0xcf80
c0014794: lw         $a2, 0x160($v0)
c0014798: lw         $a3, 0x164($v0)
c001479c: xor        $v1, $a2, $a3
c00147a0: bgez       $v1, 0xa
c00147a4: nop        
c00147a6: lw         $a2, 0x160($v0)
c00147aa: lw         $a3, 0x164($v0)
c00147ae: lw         $v0, -0xef8($gp)
c00147b2: andi16     $a1, $a3, 0xffff
c00147b4: li16       $a0, 0x14
c00147b6: addiu      $v1, $v0, -2
c00147ba: sltu       $v0, $v1, $v0
c00147be: addu16     $a2, $v1, $a2
c00147c0: addiur2    $v0, $v0, -1
c00147c2: sltu       $v1, $a2, $v1
c00147c6: addu16     $a3, $v0, $a1
c00147c8: jals       0xac24
c00147cc: addu16     $a3, $v1, $a3
c00147ce: b16        -0x186
c00147d0: sb         $zero, -0xee8($gp)
c00147d4: lw16       $a0, 8($s1)
c00147d6: lw16       $v0, 0x20($s0)
c00147d8: lw16       $v1, 0xc($s1)
c00147da: lw         $a1, 0x6030($a1)
c00147de: lw         $a2, 0xc($s2)
c00147e2: lw         $a3, 0x90($s0)
c00147e6: sw         $a0, 0x10($sp)
c00147e8: sw         $v0, 0x24($sp)
c00147ea: sw         $v1, 0x14($sp)
c00147ec: sw         $s0, 0x18($sp)
c00147ee: sw         $zero, 0x1c($sp)
c00147f0: sw         $zero, 0x20($sp)
c00147f2: jals       0x3b18
c00147f6: li16       $a0, 0xd
c00147f8: b16        -0x1bc
c00147fa: lw         $v0, -0x153c($gp)
c00147fe: nop        
c0014800: addiusp    -0x20
c0014802: lui        $v0, 0xcf80
c0014806: addiu      $a1, $zero, 0x80
c001480a: swm16      $s0, $s1, $ra, 0x14($sp)
c001480c: lw16       $s1, 4($a0)
c001480e: addiu      $a0, $zero, 0x880
c0014812: sw         $a0, 0x480($v0)
c0014816: sw         $a1, 0x484($v0)
c001481a: lw         $v0, -0x1540($gp)
c001481e: andi16     $v0, $v0, 2
c0014820: bnez16     $v0, 0x26
c0014822: lui        $s0, 0xcf80
c0014826: li16       $v0, 1
c0014828: sw         $v0, 0x478($s0)
c001482c: addiu      $a0, $zero, 0x130
c0014830: li16       $a1, 4
c0014832: jals       0x8860
c0014836: li16       $a2, 4
c0014838: li16       $v0, 4
c001483a: sw         $v0, 0x138($s0)
c001483e: move       $a0, $s1
c0014840: lwm16      $s0, $s1, $ra, 0x14($sp)
c0014842: j          0x2fe8
c0014846: addiusp    0x20
c0014848: lui        $a0, 0x7001
c001484c: move       $a1, $s1
c001484e: jal        0x1e90
c0014852: addiu      $a0, $a0, 0x1120
c0014856: lui        $s0, 0xcf80
c001485a: li16       $v0, 1
c001485c: sw         $v0, 0x478($s0)
c0014860: addiu      $a0, $zero, 0x130
c0014864: li16       $a1, 4
c0014866: jals       0x8860
c001486a: li16       $a2, 4
c001486c: li16       $v0, 4
c001486e: sw         $v0, 0x138($s0)
c0014872: move       $a0, $s1
c0014874: lwm16      $s0, $s1, $ra, 0x14($sp)
c0014876: j          0x2fe8
c001487a: addiusp    0x20
c001487c: addiusp    -0x58
c001487e: swm32      $s0, $s1, $s2, $s3, $s4, $s5, $s6, $fp, $ra, 0x30($sp)
c0014882: lw         $s0, -0x12a8($gp)
c0014886: beqz       $s0, 0x10e
c001488a: lui        $a3, 0xcf80
c001488e: lw16       $a1, 4($s0)
c0014890: lw16       $a2, ($s0)
c0014892: lw         $a0, 0x88($s0)
c0014896: lw         $v1, 0x130($a3)
c001489a: lui        $v0, 0xc1ff
c001489e: ori        $v0, $v0, 0xfffc
c00148a2: and        $s3, $a1, $v0
c00148a6: and        $s2, $a2, $v0
c00148aa: and16      $v0, $a0
c00148ac: movz       $v0, $zero, $a0
c00148b0: andi16     $v1, $v1, 4
c00148b2: movz       $s3, $zero, $a1
c00148b6: movz       $s2, $zero, $a2
c00148ba: move       $s4, $v0
c00148bc: beqz       $v1, 0xce
c00148c0: lw         $s1, -0x12a4($gp)
c00148c4: lw         $v0, -0x153c($gp)
c00148c8: addu       $s1, $s3, $s1
c00148cc: lw         $a1, 0x6030($a3)
c00148d0: andi       $v0, $v0, 0x4000
c00148d4: bne        $v0, $zero, 0xe0
c00148d8: lw         $a2, -0x12a0($gp)
c00148dc: lui        $v0, 0xcf80
c00148e0: li16       $v1, 4
c00148e2: sw         $v1, 0x138($v0)
c00148e6: lw         $v0, -0x1540($gp)
c00148ea: andi16     $v0, $v0, 2
c00148ec: bne        $v0, $zero, 0xba
c00148f0: lui        $a0, 0x7000
c00148f4: lw         $v0, -0x1544($gp)
c00148f8: andi16     $v0, $v0, 0x10
c00148fa: bnez16     $v0, 0x2c
c00148fc: lui        $a2, 0xcf80
c0014900: lw         $t0, ($a2)
c0014904: lw         $t1, 4($a2)
c0014908: lui        $v0, 0xffff
c001490c: addiu      $v0, $v0, 0x3f00
c0014910: lui        $v1, 0x3f3f
c0014914: and        $v0, $t1, $v0
c0014918: ori        $v1, $v1, 0xffff
c001491c: and        $a0, $v1, $t0
c0014920: ori        $a1, $v0, 0x8000
c0014924: sw16       $a0, ($a2)
c0014926: sw16       $a1, 4($a2)
c0014928: lw         $v0, -0x1474($gp)
c001492c: andi16     $v0, $v0, 1
c001492e: beqz16     $v0, 0x1a
c0014930: lbu        $v0, -0x1268($gp)
c0014934: lwp        $s5, 0x28($s1)
c0014938: bne        $v0, $zero, 0xa0
c001493c: lw         $v0, -0x1540($gp)
c0014940: lw16       $v0, 0x1c($s0)
c0014942: addiu      $v1, $zero, -2
c0014946: and16      $v0, $v1
c0014948: sw16       $v0, 0x1c($s0)
c001494a: jals       0x2fe8
c001494e: move       $a0, $s0
c0014950: lbu        $v0, -0xe94($gp)
c0014954: beqz16     $v0, 0x1a
c0014956: lw         $v0, -0x12a4($gp)
c001495a: lui        $v1, 0xcf80
c001495e: lw         $a0, 0x3828($v1)
c0014962: lui        $v0, 0x100
c0014966: or16       $v0, $a0
c0014968: sw         $v0, 0x3828($v1)
c001496c: lw         $v0, -0x12a4($gp)
c0014970: movep      $a1, $a2, $s0, $s3
c0014972: move       $a2, $s2
c0014974: move       $a3, $s1
c0014976: jal        0x6028
c001497a: sw         $v0, 0x10($sp)
c001497e: jal        0x97b4
c0014982: addiu      $a0, $gp, -0x12ac
c0014986: move       $a0, $s4
c0014988: jals       0x5344
c001498c: li16       $a1, 4
c001498e: lbu        $v0, 0x2c($s0)
c0014992: bnez16     $v0, 0xa
c0014994: addiu      $a0, $gp, -0x148c
c0014998: lwm32      $s0, $s1, $s2, $s3, $s4, $s5, $s6, $fp, $ra, 0x30($sp)
c001499c: jraddiusp  0x58
c001499e: move       $a1, $s0
c00149a0: lwm32      $s0, $s1, $s2, $s3, $s4, $s5, $s6, $fp, $ra, 0x30($sp)
c00149a4: j          0x814c
c00149a8: addiusp    0x58
c00149aa: jal        0x1c98
c00149ae: addiu      $a0, $a0, 0x1006
c00149b2: b16        -0xbc
c00149b4: lw         $v0, -0x1544($gp)
c00149b8: lw16       $v0, 8($s1)
c00149ba: lw         $a3, 0x90($s0)
c00149be: li16       $a0, 0xe
c00149c0: sw         $v0, 0x10($sp)
c00149c2: lw16       $v0, 0xc($s1)
c00149c4: sw         $s0, 0x18($sp)
c00149c6: sw         $zero, 0x1c($sp)
c00149c8: sw         $zero, 0x20($sp)
c00149ca: sw         $v0, 0x14($sp)
c00149cc: lw16       $v0, 0x20($s0)
c00149ce: jal        0x3b18
c00149d2: sw         $v0, 0x24($sp)
c00149d6: b16        -0xf8
c00149d8: lui        $v0, 0xcf80
c00149dc: andi16     $v0, $v0, 0x10
c00149de: bne        $v0, $zero, 0x1a0
c00149e2: lui        $a0, 0x7000
c00149e6: lw         $v0, -0x1538($gp)
c00149ea: ext        $v0, $v0, 0x11, 1
c00149ee: bne        $v0, $zero, 0x17e
c00149f2: lw         $a1, -0x12ac($gp)
c00149f6: addiu      $a0, $zero, 0x4a0
c00149fa: li16       $a1, 1
c00149fc: li16       $a2, 1
c00149fe: jal        0x8860
c0014a02: sb         $zero, -0x1268($gp)
c0014a06: beqz       $v0, 0x142
c0014a0a: lui        $v0, 0xcf80
c0014a0e: lw         $v0, 0x4a0($v0)
c0014a12: andi16     $v0, $v0, 2
c0014a14: beqz       $v0, -0xd8
c0014a18: lui        $s7, 0xc1ff
c0014a1c: lw         $v0, 0x88($s0)
c0014a20: ori        $s7, $s7, 0xfffc
c0014a24: andi       $v1, $s5, 3
c0014a28: and        $s7, $v0, $s7
c0014a2c: movz       $s7, $zero, $v0
c0014a30: beqz16     $v1, 0x1e
c0014a32: lw         $fp, 8($s7)
c0014a36: lw         $v0, -0x1540($gp)
c0014a3a: andi16     $v0, $v0, 0x10
c0014a3c: beqz       $v0, -0x100
c0014a40: lui        $a0, 0x7000
c0014a44: jal        0x1c98
c0014a48: addiu      $a0, $a0, 0x301c
c0014a4c: b16        -0x10c
c0014a4e: lw16       $v0, 0x1c($s0)
c0014a50: addiu      $t0, $zero, 4
c0014a54: li16       $v0, 8
c0014a56: sw         $t0, 0x10($sp)
c0014a58: sw         $v0, 0x14($sp)
c0014a5a: sw         $zero, 0x18($sp)
c0014a5c: sw         $zero, 0x1c($sp)
c0014a5e: addius5    $fp, 1
c0014a60: move       $a0, $s5
c0014a62: move       $a1, $s6
c0014a64: move       $a2, $s7
c0014a66: move       $a3, $fp
c0014a68: jal        0xdd5c
c0014a6c: sw         $t0, 0x28($sp)
c0014a70: beqzc      $v0, -0x3e
c0014a74: lw16       $v1, ($v0)
c0014a76: addiu      $s5, $zero, -4
c0014a7a: lbu        $s6, 4($v0)
c0014a7e: jal        0xde34
c0014a82: and        $s5, $v1, $s5
c0014a86: lw         $t0, 0x28($sp)
c0014a88: sw         $zero, 0x18($sp)
c0014a8a: sw         $zero, 0x1c($sp)
c0014a8c: move       $a0, $s5
c0014a8e: sw         $t0, 0x10($sp)
c0014a90: sw         $t0, 0x14($sp)
c0014a92: move       $a1, $s6
c0014a94: move       $a2, $s7
c0014a96: jals       0xdd5c
c0014a9a: move       $a3, $fp
c0014a9c: beqzc      $v0, -0x6a
c0014aa0: jal        0xde34
c0014aa4: lw         $s5, ($v0)
c0014aa8: lui        $v0, 0xc000
c0014aac: and        $s5, $s5, $v0
c0014ab0: lui        $v0, 0x8000
c0014ab4: beq        $s5, $v0, -0x82
c0014ab8: li16       $v0, 1
c0014aba: lw16       $v1, 0x30($s0)
c0014abc: sb         $v0, 0x2c($s0)
c0014ac0: lw         $v0, -0x1540($gp)
c0014ac4: addiur2    $v1, $v1, 1
c0014ac6: andi16     $v0, $v0, 0x10
c0014ac8: bne        $v0, $zero, 0xc4
c0014acc: sw16       $v1, 0x30($s0)
c0014ace: lw16       $v0, 0x1c($s0)
c0014ad0: ori        $v0, $v0, 1
c0014ad4: sw16       $v0, 0x1c($s0)
c0014ad6: lw         $v0, -0x129c($gp)
c0014ada: andi       $v0, $v0, 0x100
c0014ade: bnez16     $v0, 0x28
c0014ae0: lui        $v0, 0xcf80
c0014ae4: jals       0x2fe8
c0014ae8: move       $a0, $s0
c0014aea: lbu        $v0, -0xe94($gp)
c0014aee: beqz       $v0, -0x174
c0014af2: lui        $v1, 0xcf80
c0014af6: lw         $a0, 0x3828($v1)
c0014afa: lui        $v0, 0x100
c0014afe: or16       $v0, $a0
c0014b00: sw         $v0, 0x3828($v1)
c0014b04: b16        -0x188
c0014b06: nop        
c0014b08: addiu      $a0, $zero, 0x880
c0014b0c: addiu      $a1, $zero, 0x80
c0014b10: sw         $a0, 0x480($v0)
c0014b14: sw         $a1, 0x484($v0)
c0014b18: lw         $v0, -0x1540($gp)
c0014b1c: andi16     $v0, $v0, 2
c0014b1e: bne        $v0, $zero, 0x80
c0014b22: lw         $s2, -0x12a8($gp)
c0014b26: lui        $s1, 0xcf80
c0014b2a: li16       $v0, 1
c0014b2c: sw         $v0, 0x478($s1)
c0014b30: addiu      $a0, $zero, 0x130
c0014b34: li16       $a1, 4
c0014b36: jals       0x8860
c0014b3a: li16       $a2, 4
c0014b3c: li16       $v0, 4
c0014b3e: sw         $v0, 0x138($s1)
c0014b42: jals       0x2fe8
c0014b46: move       $a0, $s2
c0014b48: b16        -0x66
c0014b4a: nop        
c0014b4c: jals       0x2fe8
c0014b50: move       $a0, $s0
c0014b52: lbu        $v0, -0xe94($gp)
c0014b56: beqz       $v0, -0x1c2
c0014b5a: lui        $v1, 0xcf80
c0014b5e: lw         $a0, 0x3828($v1)
c0014b62: lui        $v0, 0x100
c0014b66: or16       $v0, $a0
c0014b68: sw         $v0, 0x3828($v1)
c0014b6c: b16        -0x1d6
c0014b6e: nop        
c0014b70: lw         $a3, -0x12a0($gp)
c0014b74: li16       $a0, 0x31
c0014b76: jals       0x3fe4
c0014b7a: move       $a2, $s0
c0014b7c: b16        -0x184
c0014b7e: addiu      $a0, $zero, 0x4a0
c0014b82: jal        0x1c98
c0014b86: addiu      $a0, $a0, 0x3004
c0014b8a: b16        -0x1a2
c0014b8c: lw         $v0, -0x1538($gp)
c0014b90: lui        $a0, 0x7001
c0014b94: addiu      $a0, $a0, 0x3001
c0014b98: jals       0x1e90
c0014b9c: move       $a1, $s0
c0014b9e: b16        -0xd0
c0014ba0: lw16       $v0, 0x1c($s0)
c0014ba2: lui        $a0, 0x7001
c0014ba6: addiu      $a0, $a0, 0x1120
c0014baa: jals       0x1e90
c0014bae: move       $a1, $s2
c0014bb0: b16        -0x88
c0014bb2: lui        $s1, 0xcf80
c0014bb6: nop        
c0014bb8: lw         $v0, -0x1474($gp)
c0014bbc: addiusp    -0x18
c0014bbe: swm16      $s0, $ra, 0x10($sp)
c0014bc0: andi16     $v0, $v0, 1
c0014bc2: beqz16     $v0, 0x32
c0014bc4: lw         $s0, -0x12a8($gp)
c0014bc8: lbu        $v0, -0x1268($gp)
c0014bcc: bnez16     $v0, 0x28
c0014bce: lw         $v0, -0x1540($gp)
c0014bd2: andi16     $v0, $v0, 0x10
c0014bd4: bnez16     $v0, 0x24
c0014bd6: lui        $a0, 0x7000
c0014bda: lw         $v0, -0x1538($gp)
c0014bde: ext        $v0, $v0, 0x10, 1
c0014be2: bnez16     $v0, 0x24
c0014be4: lw         $a1, -0x12ac($gp)
c0014be8: li16       $v0, 1
c0014bea: lui        $v1, 0xcf80
c0014bee: sw         $v0, 0x488($v1)
c0014bf2: sb         $v0, -0x1268($gp)
c0014bf6: lwm16      $s0, $ra, 0x10($sp)
c0014bf8: jraddiusp  0x18
c0014bfa: jal        0x1c98
c0014bfe: addiu      $a0, $a0, 0x3005
c0014c02: b16        -0x26
c0014c04: lw         $v0, -0x1538($gp)
c0014c08: lw         $a3, -0x12a0($gp)
c0014c0c: li16       $a0, 0x30
c0014c0e: jals       0x3fe4
c0014c12: move       $a2, $s0
c0014c14: b16        -0x2c
c0014c16: li16       $v0, 1
c0014c18: addiusp    -0x28
c0014c1a: swm16      $s0, $s1, $s2, $ra, 0x18($sp)
c0014c1c: andi       $s2, $a0, 0xff
c0014c20: .word 0c02fc00
c0014c24: addiu      $v0, $zero, -2
c0014c28: and16      $v0, $s0
c0014c2a: .word 4c00fc02
c0014c2e: ehb        
c0014c32: lw         $v0, -0x1a00($gp)
c0014c36: bne        $v0, $zero, 0x140
c0014c3a: lw         $v0, -0x1540($gp)
c0014c3e: andi       $v0, $v0, 0x4000
c0014c42: bne        $v0, $zero, 0x1c6
c0014c46: lui        $a0, 0x7001
c0014c4a: lui        $s1, 0xcf80
c0014c4e: addiu      $v0, $zero, 0x2000
c0014c52: sw         $s2, 0x140($s1)
c0014c56: sw         $v0, 0x138($s1)
c0014c5a: lw         $v0, 0x130($s1)
c0014c5e: andi       $v0, $v0, 0x2000
c0014c62: bne        $v0, $zero, 0xbe
c0014c66: ori        $v0, $zero, 0xc350
c0014c6a: lui        $s1, 0xcf80
c0014c6e: addiu      $s2, $zero, 1
c0014c72: sw         $s2, 0x148($s1)
c0014c76: lw         $v0, 0x130($s1)
c0014c7a: andi       $v0, $v0, 0x2000
c0014c7e: bnez16     $v0, 0x22
c0014c80: ori        $v0, $zero, 0xc350
c0014c84: move       $v1, $zero
c0014c86: swp        $v0, 0x10($sp)
c0014c8a: addiu      $a0, $zero, 0x130
c0014c8e: addiu      $a1, $zero, 0x2000
c0014c92: jal        0x8ac8
c0014c96: addiu      $a2, $zero, 0x2000
c0014c9a: beqz       $v0, 0xf8
c0014c9e: addiu      $v0, $zero, 0x3000
c0014ca2: lui        $s1, 0xcf80
c0014ca6: addiu      $v0, $zero, 0x2000
c0014caa: sw         $v0, 0x138($s1)
c0014cae: lw         $v0, 0x130($s1)
c0014cb2: andi       $v0, $v0, 0x2000
c0014cb6: bne        $v0, $zero, 0x130
c0014cba: ori        $v0, $zero, 0xc350
c0014cbe: lui        $s1, 0xcf80
c0014cc2: sw         $zero, 0x148($s1)
c0014cc6: lw         $v0, 0x130($s1)
c0014cca: andi       $v0, $v0, 0x2000
c0014cce: bnez16     $v0, 0x20
c0014cd0: ori        $v0, $zero, 0xc350
c0014cd4: move       $v1, $zero
c0014cd6: swp        $v0, 0x10($sp)
c0014cda: addiu      $a0, $zero, 0x130
c0014cde: addiu      $a1, $zero, 0x2000
c0014ce2: jal        0x8ac8
c0014ce6: addiu      $a2, $zero, 0x2000
c0014cea: beqz16     $v0, 0x54
c0014cec: addiu      $v0, $zero, 0x3000
c0014cf0: lui        $s1, 0xcf80
c0014cf4: addiu      $v0, $zero, 0x2000
c0014cf8: sw         $v0, 0x138($s1)
c0014cfc: lw         $v0, 0x130($s1)
c0014d00: andi       $v0, $v0, 0x2000
c0014d04: bne        $v0, $zero, 0xc0
c0014d08: move       $v0, $zero
c0014d0a: .word 6c00fc00
c0014d0e: addiu      $a0, $zero, -2
c0014d12: and16      $v1, $a0
c0014d14: andi16     $s0, $s0, 1
c0014d16: or16       $s0, $v1
c0014d18: .word 0c02fc02
c0014d1c: ehb        
c0014d20: lwm16      $s0, $s1, $s2, $ra, 0x18($sp)
c0014d22: jraddiusp  0x28
c0014d24: move       $v1, $zero
c0014d26: swp        $v0, 0x10($sp)
c0014d2a: addiu      $a0, $zero, 0x130
c0014d2e: move       $a1, $zero
c0014d30: jal        0x8ac8
c0014d34: addiu      $a2, $zero, 0x2000
c0014d38: bnezc      $v0, -0xd2
c0014d3c: addiu      $v0, $zero, 0x3000
c0014d40: sw         $v0, 0x138($s1)
c0014d44: addiu      $v0, $zero, 0x1000
c0014d48: sw         $v0, 0xb90($s1)
c0014d4c: addiu      $a0, $zero, -0x1001
c0014d50: lw         $v1, 0xb58($s1)
c0014d54: lw         $v0, -0x1540($gp)
c0014d58: and16      $v1, $a0
c0014d5a: sw         $v1, 0xb58($s1)
c0014d5e: andi       $v0, $v0, 0x4000
c0014d62: li16       $v1, 1
c0014d64: sb         $zero, -0x1a04($gp)
c0014d68: beqz16     $v0, 0x10
c0014d6a: sw         $v1, -0x1a00($gp)
c0014d6e: lui        $a0, 0x7000
c0014d72: jal        0x1c98
c0014d76: ori        $a0, $a0, 0x9004
c0014d7a: li16       $v0, 1
c0014d7c: .word 6c00fc00
c0014d80: addiu      $a0, $zero, -2
c0014d84: and16      $v1, $a0
c0014d86: andi16     $s0, $s0, 1
c0014d88: or16       $s0, $v1
c0014d8a: .word 0c02fc02
c0014d8e: ehb        
c0014d92: lwm16      $s0, $s1, $s2, $ra, 0x18($sp)
c0014d94: jraddiusp  0x28
c0014d96: sw         $v0, 0x138($s1)
c0014d9a: addiu      $v0, $zero, 0x1000
c0014d9e: sw         $v0, 0xb90($s1)
c0014da2: addiu      $a0, $zero, -0x1001
c0014da6: lw         $v1, 0xb58($s1)
c0014daa: lw         $v0, -0x1540($gp)
c0014dae: and16      $v1, $a0
c0014db0: andi       $v0, $v0, 0x4000
c0014db4: sw         $v1, 0xb58($s1)
c0014db8: sb         $zero, -0x1a04($gp)
c0014dbc: beqz16     $v0, -0x44
c0014dbe: sw         $s2, -0x1a00($gp)
c0014dc2: b16        -0x52
c0014dc4: lui        $a0, 0x7000
c0014dc8: ori        $v0, $zero, 0xc350
c0014dcc: move       $v1, $zero
c0014dce: swp        $v0, 0x10($sp)
c0014dd2: addiu      $a0, $zero, 0x130
c0014dd6: move       $a1, $zero
c0014dd8: jal        0x8ac8
c0014ddc: addiu      $a2, $zero, 0x2000
c0014de0: beqz       $v0, -0xa8
c0014de4: move       $v0, $zero
c0014de6: b16        -0xde
c0014de8: nop        
c0014dea: move       $v1, $zero
c0014dec: swp        $v0, 0x10($sp)
c0014df0: addiu      $a0, $zero, 0x130
c0014df4: move       $a1, $zero
c0014df6: jal        0x8ac8
c0014dfa: addiu      $a2, $zero, 0x2000
c0014dfe: beqz       $v0, -0xc2
c0014e02: addiu      $v0, $zero, 0x3000
c0014e06: b16        -0x146
c0014e08: lui        $s1, 0xcf80
c0014e0c: ori        $a0, $a0, 0x9001
c0014e10: jals       0x1e90
c0014e14: move       $a1, $s2
c0014e16: b16        -0x1ca
c0014e18: lui        $s1, 0xcf80
c0014e1c: jr16       $ra
c0014e1e: lw         $v0, -0x1a00($gp)
c0014e22: nop        
c0014e24: .word 4c00fc00
c0014e28: addiu      $v1, $zero, -2
c0014e2c: and16      $v1, $v0
c0014e2e: .word 6c00fc02
c0014e32: ehb        
c0014e36: lw         $v1, -0x1a00($gp)
c0014e3a: bnez16     $v1, 0x18
c0014e3c: sb16       $zero, ($a0)
c0014e3e: lbu        $v1, -0x1a04($gp)
c0014e42: beqz16     $v1, 0x10
c0014e44: li16       $v1, 1
c0014e46: sb16       $v1, ($a0)
c0014e48: lui        $v1, 0xcf80
c0014e4c: sb         $zero, -0x1a04($gp)
c0014e50: sw         $zero, 0x158($v1)
c0014e54: .word 6c00fc00
c0014e58: addiu      $a0, $zero, -2
c0014e5c: and16      $v1, $a0
c0014e5e: andi16     $v0, $v0, 1
c0014e60: or16       $v0, $v1
c0014e62: .word 4c00fc02
c0014e66: ehb        
c0014e6a: jr16       $ra
c0014e6c: lw         $v0, -0x1a00($gp)
c0014e70: addiusp    -0x20
c0014e72: swm16      $s0, $s1, $ra, 0x14($sp)
c0014e74: .word 0c02fc00
c0014e78: addiu      $v0, $zero, -2
c0014e7c: and16      $v0, $s0
c0014e7e: .word 4c00fc02
c0014e82: ehb        
c0014e86: lw         $v0, -0x1a00($gp)
c0014e8a: bnez16     $v0, 0x2a
c0014e8c: sb16       $zero, ($a0)
c0014e8e: lbu        $v0, -0x1a04($gp)
c0014e92: beqz16     $v0, 0x22
c0014e94: lbu        $v1, -0x1a03($gp)
c0014e98: sb16       $v1, ($a1)
c0014e9a: lw         $v0, -0x1540($gp)
c0014e9e: andi       $v0, $v0, 0x4000
c0014ea2: bnez16     $v0, 0x30
c0014ea4: move       $s1, $a0
c0014ea6: li16       $v0, 1
c0014ea8: sb16       $v0, ($s1)
c0014eaa: lui        $v0, 0xcf80
c0014eae: sb         $zero, -0x1a04($gp)
c0014eb2: sw         $zero, 0x158($v0)
c0014eb6: .word 4c00fc00
c0014eba: addiu      $v1, $zero, -2
c0014ebe: and16      $v0, $v1
c0014ec0: andi16     $s0, $s0, 1
c0014ec2: or16       $s0, $v0
c0014ec4: .word 0c02fc02
c0014ec8: ehb        
c0014ecc: lw         $v0, -0x1a00($gp)
c0014ed0: lwm16      $s0, $s1, $ra, 0x14($sp)
c0014ed2: jraddiusp  0x20
c0014ed4: lui        $a0, 0x7001
c0014ed8: ori        $a0, $a0, 0x900a
c0014edc: jals       0x1e90
c0014ee0: move       $a1, $v1
c0014ee2: b16        -0x3c
c0014ee4: li16       $v0, 1
c0014ee6: nop        
c0014ee8: lui        $v0, 0xcf80
c0014eec: addiu      $v1, $zero, 0x3000
c0014ef0: sw         $v1, 0x138($v0)
c0014ef4: addiu      $v1, $zero, 0x1000
c0014ef8: sw         $v1, 0xb90($v0)
c0014efc: lw         $a0, 0xb58($v0)
c0014f00: lw         $v1, -0x1540($gp)
c0014f04: ori        $a0, $a0, 0x1000
c0014f08: andi       $v1, $v1, 0x4000
c0014f0c: sw         $a0, 0xb58($v0)
c0014f10: sb         $zero, -0x1a04($gp)
c0014f14: bnez16     $v1, 6
c0014f16: sw         $zero, -0x1a00($gp)
c0014f1a: jrc        $ra
c0014f1c: lui        $a0, 0x7000
c0014f20: j          0x1c98
c0014f24: ori        $a0, $a0, 0x9003
c0014f28: lui        $v0, 0xcf80
c0014f2c: addiu      $v1, $zero, 0x3000
c0014f30: sw         $v1, 0x138($v0)
c0014f34: addiu      $v1, $zero, 0x1000
c0014f38: sw         $v1, 0xb90($v0)
c0014f3c: addiu      $a1, $zero, -0x1001
c0014f40: lw         $a0, 0xb58($v0)
c0014f44: lw         $v1, -0x1540($gp)
c0014f48: and16      $a0, $a1
c0014f4a: sw         $a0, 0xb58($v0)
c0014f4e: andi       $v1, $v1, 0x4000
c0014f52: li16       $v0, 1
c0014f54: sb         $zero, -0x1a04($gp)
c0014f58: bnez16     $v1, 6
c0014f5a: sw         $v0, -0x1a00($gp)
c0014f5e: jrc        $ra
c0014f60: lui        $a0, 0x7000
c0014f64: j          0x1c98
c0014f68: ori        $a0, $a0, 0x9004
c0014f6c: lw         $v1, -0x1a00($gp)
c0014f70: addiusp    -0x30
c0014f72: li16       $v0, 1
c0014f74: swm16      $s0, $s1, $s2, $s3, $ra, 0x1c($sp)
c0014f76: beq        $v1, $v0, 0xa4
c0014f7a: lui        $v1, 0xcf80
c0014f7e: lw         $v0, 0x130($v1)
c0014f82: andi       $v0, $v0, 0x1000
c0014f86: beqz       $v0, 0x94
c0014f8a: lw         $v0, -0x1540($gp)
c0014f8e: lbu        $s1, 0x150($v1)
c0014f92: andi       $v0, $v0, 0x4000
c0014f96: bne        $v0, $zero, 0x132
c0014f9a: andi16     $s1, $s1, 0xff
c0014f9c: lui        $s0, 0xcf80
c0014fa0: addiu      $s2, $zero, 0x1000
c0014fa4: sw         $s2, 0x138($s0)
c0014fa8: lw         $v0, 0x130($s0)
c0014fac: andi       $v0, $v0, 0x1000
c0014fb0: bne        $v0, $zero, 0x9e
c0014fb4: ori        $v0, $zero, 0xc350
c0014fb8: lui        $s0, 0xcf80
c0014fbc: addiu      $s2, $zero, 1
c0014fc0: sw         $s2, 0x158($s0)
c0014fc4: addiu      $s3, $zero, 0x1000
c0014fc8: lw         $v0, 0x130($s0)
c0014fcc: andi       $v0, $v0, 0x1000
c0014fd0: beq        $v0, $s3, 0x4e
c0014fd4: ori        $v0, $zero, 0xc350
c0014fd8: move       $v1, $zero
c0014fda: swp        $v0, 0x10($sp)
c0014fde: addiu      $a0, $zero, 0x130
c0014fe2: addiu      $a1, $zero, 0x1000
c0014fe6: jal        0x8ac8
c0014fea: addiu      $a2, $zero, 0x1000
c0014fee: bnez16     $v0, 0x32
c0014ff0: addiu      $v0, $zero, 0x3000
c0014ff4: sw         $v0, 0x138($s0)
c0014ff8: sw         $s3, 0xb90($s0)
c0014ffc: addiu      $a0, $zero, -0x1001
c0015000: lw         $v1, 0xb58($s0)
c0015004: lw         $v0, -0x1540($gp)
c0015008: and16      $v1, $a0
c001500a: andi       $v0, $v0, 0x4000
c001500e: sw         $v1, 0xb58($s0)
c0015012: sb         $zero, -0x1a04($gp)
c0015016: bne        $v0, $zero, 0x7e
c001501a: sw         $s2, -0x1a00($gp)
c001501e: lwm16      $s0, $s1, $s2, $s3, $ra, 0x1c($sp)
c0015020: jraddiusp  0x30
c0015022: lui        $s0, 0xcf80
c0015026: addiu      $s2, $zero, 0x1000
c001502a: sw         $s2, 0x138($s0)
c001502e: lw         $v0, 0x130($s0)
c0015032: andi       $v0, $v0, 0x1000
c0015036: bnez16     $v0, 0x70
c0015038: lui        $v0, 0xcf80
c001503c: addiu      $v1, $zero, 0x1000
c0015040: sw         $v1, 0xb90($v0)
c0015044: li16       $v0, 1
c0015046: sb         $s1, -0x1a03($gp)
c001504a: sb         $v0, -0x1a04($gp)
c001504e: lwm16      $s0, $s1, $s2, $s3, $ra, 0x1c($sp)
c0015050: jraddiusp  0x30
c0015052: move       $v1, $zero
c0015054: swp        $v0, 0x10($sp)
c0015058: addiu      $a0, $zero, 0x130
c001505c: move       $a1, $zero
c001505e: jal        0x8ac8
c0015062: addiu      $a2, $zero, 0x1000
c0015066: bnezc      $v0, -0xb2
c001506a: addiu      $v0, $zero, 0x3000
c001506e: sw         $v0, 0x138($s0)
c0015072: sw         $s2, 0xb90($s0)
c0015076: addiu      $a0, $zero, -0x1001
c001507a: lw         $v1, 0xb58($s0)
c001507e: lw         $v0, -0x1540($gp)
c0015082: and16      $v1, $a0
c0015084: sw         $v1, 0xb58($s0)
c0015088: andi       $v0, $v0, 0x4000
c001508c: li16       $v1, 1
c001508e: sb         $zero, -0x1a04($gp)
c0015092: beqz16     $v0, -0x76
c0015094: sw         $v1, -0x1a00($gp)
c0015098: lui        $a0, 0x7000
c001509c: lwm16      $s0, $s1, $s2, $s3, $ra, 0x1c($sp)
c001509e: ori        $a0, $a0, 0x9004
c00150a2: j          0x1c98
c00150a6: addiusp    0x30
c00150a8: ori        $v0, $zero, 0xc350
c00150ac: move       $v1, $zero
c00150ae: swp        $v0, 0x10($sp)
c00150b2: addiu      $a0, $zero, 0x130
c00150b6: move       $a1, $zero
c00150b8: jal        0x8ac8
c00150bc: addiu      $a2, $zero, 0x1000
c00150c0: beqz16     $v0, -0x58
c00150c2: lui        $v0, 0xcf80
c00150c6: b16        -0x88
c00150c8: addiu      $v1, $zero, 0x1000
c00150cc: lui        $a0, 0x7001
c00150d0: ori        $a0, $a0, 0x9002
c00150d4: jals       0x1e90
c00150d8: move       $a1, $s1
c00150da: b16        -0x13c
c00150dc: lui        $s0, 0xcf80
c00150e0: addiusp    -0x28
c00150e2: swm16      $s0, $s1, $ra, 0x1c($sp)
c00150e4: .word 0c02fc00
c00150e8: addiu      $v0, $zero, -2
c00150ec: and16      $v0, $s0
c00150ee: .word 4c00fc02
c00150f2: ehb        
c00150f6: lw         $v0, -0x1a00($gp)
c00150fa: bnez16     $v0, 0x32
c00150fc: sb16       $zero, ($a2)
c00150fe: lbu        $v0, -0x1a04($gp)
c0015102: bnez16     $v0, 0x4e
c0015104: lui        $v0, 0xcf80
c0015108: lw         $v0, 0x130($v0)
c001510c: andi       $v0, $v0, 0x1000
c0015110: bnez16     $v0, 0x3a
c0015112: move       $s1, $a2
c0015114: swp        $a0, 0x10($sp)
c0015118: addiu      $a2, $zero, 0x1000
c001511c: addiu      $a0, $zero, 0x130
c0015120: jal        0x8ac8
c0015124: addiu      $a1, $zero, 0x1000
c0015128: bnez16     $v0, 0x22
c001512a: li16       $v0, 1
c001512c: sb16       $v0, ($s1)
c001512e: .word 4c00fc00
c0015132: addiu      $v1, $zero, -2
c0015136: and16      $v0, $v1
c0015138: andi16     $s0, $s0, 1
c001513a: or16       $s0, $v0
c001513c: .word 0c02fc02
c0015140: ehb        
c0015144: lw         $v0, -0x1a00($gp)
c0015148: lwm16      $s0, $s1, $ra, 0x1c($sp)
c001514a: jraddiusp  0x28
c001514c: jals       0x14f6c
c0015150: nop        
c0015152: lui        $v0, 0xcf80
c0015156: sb         $zero, -0x1a04($gp)
c001515a: sw         $zero, 0x158($v0)
c001515e: .word 4c00fc00
c0015162: addiu      $v1, $zero, -2
c0015166: and16      $v0, $v1
c0015168: andi16     $s0, $s0, 1
c001516a: or16       $s0, $v0
c001516c: .word 0c02fc02
c0015170: ehb        
c0015174: lw         $v0, -0x1a00($gp)
c0015178: lwm16      $s0, $s1, $ra, 0x1c($sp)
c001517a: jraddiusp  0x28
c001517c: addiusp    -0x28
c001517e: swm16      $s0, $s1, $s2, $ra, 0x18($sp)
c0015180: .word 0c02fc00
c0015184: addiu      $v0, $zero, -2
c0015188: and16      $v0, $s0
c001518a: .word 4c00fc02
c001518e: ehb        
c0015192: lw         $v0, -0x1a00($gp)
c0015196: bnez16     $v0, 0x34
c0015198: sb16       $zero, ($a2)
c001519a: lbu        $v0, -0x1a04($gp)
c001519e: bnez16     $v0, 0x4a
c00151a0: lui        $v0, 0xcf80
c00151a4: lw         $v0, 0x130($v0)
c00151a8: move       $s2, $a3
c00151aa: andi       $v0, $v0, 0x1000
c00151ae: bnez16     $v0, 0x6a
c00151b0: move       $s1, $a2
c00151b2: swp        $a0, 0x10($sp)
c00151b6: addiu      $a2, $zero, 0x1000
c00151ba: addiu      $a0, $zero, 0x130
c00151be: jal        0x8ac8
c00151c2: addiu      $a1, $zero, 0x1000
c00151c6: bnez16     $v0, 0x52
c00151c8: li16       $v0, 1
c00151ca: sb16       $v0, ($s1)
c00151cc: .word 4c00fc00
c00151d0: addiu      $v1, $zero, -2
c00151d4: and16      $v0, $v1
c00151d6: andi16     $s0, $s0, 1
c00151d8: or16       $s0, $v0
c00151da: .word 0c02fc02
c00151de: ehb        
c00151e2: lw         $v0, -0x1a00($gp)
c00151e6: lwm16      $s0, $s1, $s2, $ra, 0x18($sp)
c00151e8: jraddiusp  0x28
c00151ea: lbu        $v0, -0x1a03($gp)
c00151ee: sb         $zero, -0x1a04($gp)
c00151f2: sb16       $v0, ($a3)
c00151f4: lui        $v0, 0xcf80
c00151f8: sw         $zero, 0x158($v0)
c00151fc: .word 4c00fc00
c0015200: addiu      $v1, $zero, -2
c0015204: and16      $v0, $v1
c0015206: andi16     $s0, $s0, 1
c0015208: or16       $s0, $v0
c001520a: .word 0c02fc02
c001520e: ehb        
c0015212: lw         $v0, -0x1a00($gp)
c0015216: lwm16      $s0, $s1, $s2, $ra, 0x18($sp)
c0015218: jraddiusp  0x28
c001521a: jals       0x14f6c
c001521e: nop        
c0015220: lbu        $v0, -0x1a03($gp)
c0015224: sb         $zero, -0x1a04($gp)
c0015228: sb         $v0, ($s2)
c001522c: lui        $v0, 0xcf80
c0015230: sw         $zero, 0x158($v0)
c0015234: .word 4c00fc00
c0015238: addiu      $v1, $zero, -2
c001523c: and16      $v0, $v1
c001523e: andi16     $s0, $s0, 1
c0015240: or16       $s0, $v0
c0015242: .word 0c02fc02
c0015246: ehb        
c001524a: lw         $v0, -0x1a00($gp)
c001524e: lwm16      $s0, $s1, $s2, $ra, 0x18($sp)
c0015250: jraddiusp  0x28
c0015252: nop        
c0015254: lui        $v0, 0xcf80
c0015258: addiu      $v1, $zero, 0x1000
c001525c: sw         $v1, 0x138($v0)
c0015260: li16       $v1, 1
c0015262: sw         $v1, 0x158($v0)
c0015266: lw         $v1, 0x158($v0)
c001526a: sw         $zero, 0x158($v0)
c001526e: jrc        $ra
c0015270: addiusp    -0x18
c0015272: andi16     $a0, $a0, 0xff
c0015274: li16       $v0, 1
c0015276: swm16      $s0, $ra, 0x10($sp)
c0015278: lui        $s0, 0xcf80
c001527c: sw         $a0, 0x140($s0)
c0015280: sw         $v0, 0x148($s0)
c0015284: addiu      $a0, $zero, 0x130
c0015288: addiu      $a1, $zero, 0x2000
c001528c: jal        0x8860
c0015290: addiu      $a2, $zero, 0x2000
c0015294: addiu      $v0, $zero, 0x2000
c0015298: sw         $zero, 0x148($s0)
c001529c: sw         $v0, 0x138($s0)
c00152a0: lwm16      $s0, $ra, 0x10($sp)
c00152a2: jraddiusp  0x18
c00152a4: lw16       $v1, ($a1)
c00152a6: lui        $v0, 0xcf80
c00152aa: lw         $t0, 0x17b0($v0)
c00152ae: lw         $t1, 0x17b4($v0)
c00152b2: andi16     $a0, $a0, 0xf
c00152b4: sll16      $a3, $v1, 2
c00152b6: sll        $a0, $a0, 0x18
c00152ba: addu16     $a2, $a2, $a3
c00152bc: ori        $a0, $a0, 0x17b0
c00152c0: addiu      $a3, $v1, 2
c00152c4: sw16       $a0, ($a2)
c00152c6: sw         $t0, 4($a2)
c00152ca: move       $v0, $t0
c00152cc: move       $v1, $t1
c00152ce: jr16       $ra
c00152d0: sw16       $a3, ($a1)
c00152d2: nop        
c00152d4: andi16     $a1, $a1, 0xf
c00152d6: addiusp    -0x10
c00152d8: sll        $a1, $a1, 0x18
c00152dc: addiu      $t9, $a0, 0xa0
c00152e0: move       $v0, $zero
c00152e2: move       $v1, $zero
c00152e4: lui        $t8, 0xcf80
c00152e8: lui        $t7, 0x8000
c00152ec: swm32      $s0, $s1, $s2, $s3, ($sp)
c00152f0: lhu        $t4, 0xa($a0)
c00152f4: lhu        $t3, 8($a0)
c00152f8: lw         $t2, ($a0)
c00152fc: lw         $t1, 4($a0)
c0015300: lw         $t6, 0xc($a0)
c0015304: move       $s1, $t7
c0015306: or         $s3, $t3, $t8
c001530a: movz       $s1, $zero, $t4
c001530e: or         $t3, $t3, $a1
c0015312: nor        $s2, $zero, $t4
c0015316: nor        $t5, $zero, $t2
c001531a: nor        $t0, $zero, $t1
c001531e: andi       $s0, $t4, 0x20
c0015322: or         $s1, $t3, $s1
c0015326: beqz       $t6, 0x66
c001532a: addiur2    $a0, $a0, 0x10
c001532c: lw         $t2, ($s3)
c0015330: lw         $t3, 4($s3)
c0015334: lw         $t1, ($a2)
c0015338: and        $t2, $t2, $t5
c001533c: and        $t0, $t3, $t0
c0015340: sll        $t3, $t0, 1
c0015344: sllv       $t3, $t3, $s2
c0015348: srlv       $t2, $t2, $t4
c001534c: srlv       $t0, $t0, $t4
c0015350: or         $t2, $t3, $t2
c0015354: movn       $t2, $t0, $s0
c0015358: multu      $t2, $t6
c001535c: movn       $t0, $zero, $s0
c0015360: sll        $s0, $t1, 2
c0015364: addu16     $s0, $a3, $s0
c0015366: addius5    $t1, 2
c0015368: mflo       $t4
c001536a: mfhi       $t5
c001536c: mul        $t3, $t0, $t6
c0015370: addu       $t0, $v0, $t4
c0015374: sw16       $s1, ($s0)
c0015376: sw         $t2, 4($s0)
c001537a: sw         $t1, ($a2)
c001537e: addu       $t5, $t3, $t5
c0015382: sltu       $t1, $t0, $v0
c0015386: addu       $v1, $v1, $t5
c001538a: move       $v0, $t0
c001538c: addu       $v1, $t1, $v1
c0015390: bne        $a0, $t9, -0xa4
c0015394: nop        
c0015396: lwm32      $s0, $s1, $s2, $s3, ($sp)
c001539a: jraddiusp  0x10
c001539c: lui        $v0, 0xcf80
c00153a0: li16       $v1, 1
c00153a2: sw         $v1, 0x6330($v0)
c00153a6: sw         $v1, 0x6300($v0)
c00153aa: sw         $zero, 0x6300($v0)
c00153ae: jrc        $ra
c00153b0: li16       $v1, 1
c00153b2: lui        $v0, 0xcf80
c00153b6: sw         $v1, 0x6300($v0)
c00153ba: jrc        $ra
c00153bc: lui        $a0, 0xcf80
c00153c0: lw         $v0, 0x160($a0)
c00153c4: lw         $v1, 0x164($a0)
c00153c8: addiusp    -0xf8
c00153ca: lw         $a1, -0xc30($gp)
c00153ce: swm32      $s0, $s1, $s2, $s3, $ra, 0xe4($sp)
c00153d2: xor        $a2, $v0, $v1
c00153d6: bgez       $a2, 0xc
c00153da: lw         $s2, -0xc34($gp)
c00153de: lw         $v0, 0x160($a0)
c00153e2: lw         $v1, 0x164($a0)
c00153e6: andi16     $v1, $v1, 0xffff
c00153e8: sltu       $a0, $v1, $a1
c00153ec: bnezc      $a0, 0xda
c00153f0: beq        $a1, $v1, 0xd2
c00153f4: sltu       $v1, $v0, $s2
c00153f8: subu       $s2, $v0, $s2
c00153fc: addiu      $v0, $zero, 0x6310
c0015400: sw         $v0, 0x10($sp)
c0015402: addiu      $v0, $zero, 0x6318
c0015406: sw         $v0, 0x18($sp)
c0015408: sw         $zero, 0xd0($sp)
c001540c: sw         $s2, 0x14($sp)
c001540e: lui        $v0, 0xcf80
c0015412: addiur1sp  $a3, 0x10
c0015414: lw         $v1, 0x6318($v0)
c0015418: addiu      $s1, $v0, 0x6318
c001541c: addiur1sp  $a2, 0xd0
c001541e: addiu      $a0, $gp, -0x1764
c0015422: move       $a1, $zero
c0015424: li16       $v0, 3
c0015426: sw         $v1, 0x1c($sp)
c0015428: jal        0x152d4
c001542c: sw         $v0, 0xd0($sp)
c0015430: sw         $zero, 0x1cf0($s1)
c0015434: addiur1sp  $a1, 0xd0
c0015436: addiur1sp  $a2, 0x10
c0015438: move       $a0, $zero
c001543a: move       $s3, $v1
c001543c: jals       0x152a4
c0015440: move       $s0, $v0
c0015442: addiu      $a0, $gp, -0x1804
c0015446: addu16     $s0, $v0, $s0
c0015448: sltu       $v0, $s0, $v0
c001544c: addu       $v1, $v1, $s3
c0015450: move       $a1, $zero
c0015452: addiur1sp  $a2, 0xd0
c0015454: addiur1sp  $a3, 0x10
c0015456: jals       0x152d4
c001545a: addu16     $s1, $v0, $v1
c001545c: addu16     $s1, $s1, $v1
c001545e: lw         $v1, -0x1538($gp)
c0015462: addu       $s3, $s0, $v0
c0015466: sltu       $s0, $s3, $s0
c001546a: andi16     $v1, $v1, 2
c001546c: bnez16     $v1, 0x66
c001546e: addu16     $s0, $s0, $s1
c0015470: movep      $a1, $a2, $s3, $s0
c0015472: movep      $a1, $a2, $s2, $zero
c0015474: jals       0x156b8
c0015478: nop        
c001547a: addiur2    $s1, $v0, 1
c001547c: sltu       $v0, $s1, $v0
c0015480: addu16     $s0, $v0, $v1
c0015482: lw         $v0, -0x1540($gp)
c0015486: andi       $v0, $v0, 0x200
c001548a: bnez16     $v0, 0x74
c001548c: lui        $a0, 0x7003
c0015490: lw         $v0, -0x1538($gp)
c0015494: lui        $v1, 0x8000
c0015498: addiu      $v1, $v1, 0x6328
c001549c: sw         $v1, 0xd0($sp)
c00154a0: andi16     $v0, $v0, 4
c00154a2: addiu      $v1, $zero, 0x6328
c00154a6: sw         $s0, 0xd4($sp)
c00154aa: sw         $v1, 0xd8($sp)
c00154ae: beqz16     $v0, 0xe
c00154b0: sw         $s1, 0xdc($sp)
c00154b4: li16       $a0, 0x22
c00154b6: li16       $a1, 3
c00154b8: jals       0x41b8
c00154bc: addiur1sp  $a2, 0xd0
c00154be: lwm32      $s0, $s1, $s2, $s3, $ra, 0xe4($sp)
c00154c2: jr16       $ra
c00154c4: addiusp    0xf8
c00154c6: beqzc      $v1, -0xd2
c00154ca: nor        $s2, $zero, $s2
c00154ce: b16        -0xd4
c00154d0: addu       $s2, $s2, $v0
c00154d4: lw         $a1, 0xd0($sp)
c00154d8: li16       $a0, 0x21
c00154da: jals       0x41b8
c00154de: addiur1sp  $a2, 0x10
c00154e0: movep      $a1, $a2, $s3, $s0
c00154e2: movep      $a1, $a2, $s2, $zero
c00154e4: jals       0x156b8
c00154e8: nop        
c00154ea: addiur2    $s1, $v0, 1
c00154ec: sltu       $v0, $s1, $v0
c00154f0: addu16     $s0, $v0, $v1
c00154f2: lw         $v0, -0x1540($gp)
c00154f6: andi       $v0, $v0, 0x200
c00154fa: beqz16     $v0, -0x6c
c00154fc: lui        $a0, 0x7003
c0015500: ori        $a0, $a0, 0xa038
c0015504: movep      $a1, $a2, $zero, $s0
c0015506: jals       0x22b0
c001550a: move       $a3, $s1
c001550c: b16        -0x7a
c001550e: lw         $v0, -0x1538($gp)
c0015512: nop        
c0015514: lui        $v0, 0xc003
c0015518: lw         $v1, 0x3300($v0)
c001551c: li16       $v0, 1
c001551e: beq        $v1, $v0, 4
c0015522: nop        
c0015524: jrc        $ra
c0015526: addiusp    -0x28
c0015528: sw         $ra, 0x24($sp)
c001552a: jals       0x153bc
c001552e: nop        
c0015530: lui        $a0, 0xcf80
c0015534: lw         $v0, 0x160($a0)
c0015538: lw         $v1, 0x164($a0)
c001553c: xor        $a1, $v0, $v1
c0015540: bgez       $a1, 0x10
c0015544: li16       $a1, 1
c0015546: lw         $v0, 0x160($a0)
c001554a: lw         $v1, 0x164($a0)
c001554e: lui        $a0, 0xcf80
c0015552: li16       $a1, 1
c0015554: sw         $a1, 0x6330($a0)
c0015558: addiu      $a2, $zero, 0x6320
c001555c: sw         $a1, 0x6300($a0)
c0015560: sw         $zero, 0x6300($a0)
c0015564: sw         $a1, 0x14($sp)
c0015566: addiu      $a1, $zero, 0x6318
c001556a: sw         $a1, 0x18($sp)
c001556c: sw         $a2, 0x10($sp)
c001556e: andi16     $a1, $v1, 0xffff
c0015570: lw         $v1, 0x6318($a0)
c0015574: sw         $v0, -0xc34($gp)
c0015578: lw         $v0, -0x1538($gp)
c001557c: sw         $a1, -0xc30($gp)
c0015580: andi16     $v0, $v0, 1
c0015582: beqz16     $v0, 0xc
c0015584: sw         $v1, 0x1c($sp)
c0015586: li16       $a0, 0x20
c0015588: li16       $a1, 3
c001558a: jals       0x41b8
c001558e: addiur1sp  $a2, 0x10
c0015590: lw         $ra, 0x24($sp)
c0015592: jraddiusp  0x28
c0015594: lui        $a0, 0xcf80
c0015598: lw         $v0, 0x160($a0)
c001559c: lw         $v1, 0x164($a0)
c00155a0: addiusp    -0x28
c00155a2: swm16      $s0, $ra, -0x20($sp)
c00155a4: lui        $s0, 0xc003
c00155a8: xor        $a1, $v0, $v1
c00155ac: bgez       $a1, 0x10
c00155b0: sw         $zero, 0x3300($s0)
c00155b4: lw         $v0, 0x160($a0)
c00155b8: lw         $v1, 0x164($a0)
c00155bc: lui        $a0, 0xcf80
c00155c0: li16       $a1, 1
c00155c2: sw         $a1, 0x6330($a0)
c00155c6: addiu      $a2, $zero, 0x6320
c00155ca: sw         $a1, 0x6300($a0)
c00155ce: sw         $zero, 0x6300($a0)
c00155d2: sw         $a1, 0x14($sp)
c00155d4: addiu      $a1, $zero, 0x6318
c00155d8: sw         $a1, 0x18($sp)
c00155da: sw         $a2, 0x10($sp)
c00155dc: andi16     $a1, $v1, 0xffff
c00155de: lw         $v1, 0x6318($a0)
c00155e2: sw         $v0, -0xc34($gp)
c00155e6: lw         $v0, -0x1538($gp)
c00155ea: sw         $a1, -0xc30($gp)
c00155ee: andi16     $v0, $v0, 1
c00155f0: beqz16     $v0, 0xc
c00155f2: sw         $v1, 0x1c($sp)
c00155f4: li16       $a0, 0x20
c00155f6: li16       $a1, 3
c00155f8: jals       0x41b8
c00155fc: addiur1sp  $a2, 0x10
c00155fe: li16       $v0, 1
c0015600: sw         $v0, 0x3300($s0)
c0015604: lwm16      $s0, $ra, -0x20($sp)
c0015606: jraddiusp  0x28
c0015608: lui        $v0, 0xcf80
c001560c: li16       $v1, 1
c001560e: sw         $v1, 0x6300($v0)
c0015612: lui        $v0, 0xc003
c0015616: jr16       $ra
c0015618: sw         $zero, 0x3300($v0)
c001561c: lui        $v0, 0xc003
c0015620: lw         $v0, 0x3300($v0)
c0015624: xori       $v0, $v0, 1
c0015628: jr16       $ra
c001562a: sltiu      $v0, $v0, 1
c001562e: nop        
c0015630: addiusp    -0x18
c0015632: lui        $v0, 0xcf80
c0015636: swm16      $s0, $ra, 0x10($sp)
c0015638: lw         $s0, 0x130($v0)
c001563c: lw         $v0, -0xdc4($gp)
c0015640: lui        $v1, 0xe
c0015644: and16      $v0, $v1
c0015646: bnez16     $v0, 8
c0015648: andi       $v0, $s0, 0x1000
c001564c: bnezc      $v0, 0x4e
c0015650: andi16     $s0, $s0, 0x8000
c0015652: beqz16     $s0, 0x46
c0015654: lui        $v0, 0xcf80
c0015658: ori        $v1, $zero, 0x8000
c001565c: sw         $v1, 0x138($v0)
c0015660: lw         $v0, -0x1540($gp)
c0015664: andi16     $v0, $v0, 2
c0015666: bnez16     $v0, 0x40
c0015668: lui        $a0, 0x7000
c001566c: lw         $a1, -0x1514($gp)
c0015670: lui        $a0, 0xbfc0
c0015674: li16       $v1, 1
c0015676: lw         $v0, 0x230($a1)
c001567a: addiur2    $v0, $v0, 1
c001567c: sw         $v0, 0x230($a1)
c0015680: sw         $v1, 0x1800($a0)
c0015684: ehb        
c0015688: sync       0
c001568c: lui        $v0, 0xcf80
c0015690: lw         $a0, 0x1800($a0)
c0015694: lw16       $a0, 0x20($v0)
c0015696: sw         $v1, 0x8a8($v0)
c001569a: lwm16      $s0, $ra, 0x10($sp)
c001569c: jraddiusp  0x18
c001569e: jals       0x14f6c
c00156a2: andi16     $s0, $s0, 0x8000
c00156a4: b16        -0x54
c00156a6: nop        
c00156a8: jal        0x1c98
c00156ac: addiu      $a0, $a0, 0x101f
c00156b0: b16        -0x42
c00156b2: lw         $a1, -0x1514($gp)
c00156b6: nop        
c00156b8: move       $t1, $a2
c00156ba: move       $t2, $a0
c00156bc: bne        $a3, $zero, 0x234
c00156c0: move       $v0, $a1
c00156c2: sltu       $v1, $a1, $a2
c00156c6: beqz       $v1, 0xb6
c00156ca: clz        $v1, $a2
c00156ce: beqz16     $v1, 0x16
c00156d0: sllv       $a1, $a1, $v1
c00156d4: subu       $v0, $zero, $v1
c00156d8: srlv       $v0, $a0, $v0
c00156dc: sllv       $t1, $a2, $v1
c00156e0: or16       $v0, $a1
c00156e2: sllv       $t2, $a0, $v1
c00156e6: srl        $a2, $t1, 0x10
c00156ea: andi       $a3, $t1, 0xffff
c00156ee: teq        $a2, $zero, 7
c00156f2: divu       $zero, $v0, $a2
c00156f6: srl        $v1, $t2, 0x10
c00156fa: mflo       $t0
c00156fc: mfhi       $a0
c00156fe: teq        $a2, $zero, 7
c0015702: divu       $zero, $v0, $a2
c0015706: sll        $a0, $a0, 0x10
c001570a: mul        $v0, $t0, $a3
c001570e: or16       $a0, $v1
c0015710: sltu       $a1, $a0, $v0
c0015714: beqz16     $a1, 0x1e
c0015716: move       $v1, $t0
c0015718: addu       $a0, $a0, $t1
c001571c: sltu       $a1, $a0, $t1
c0015720: bnez16     $a1, 0x12
c0015722: addiur2    $v1, $v1, -1
c0015724: sltu       $a1, $a0, $v0
c0015728: beqzc      $a1, 8
c001572c: addiu      $v1, $t0, -2
c0015730: addu       $a0, $a0, $t1
c0015734: subu16     $a0, $a0, $v0
c0015736: andi       $v0, $t2, 0xffff
c001573a: teq        $a2, $zero, 7
c001573e: divu       $zero, $a0, $a2
c0015742: mflo       $a1
c0015744: mfhi       $t0
c0015746: teq        $a2, $zero, 7
c001574a: divu       $zero, $a0, $a2
c001574e: sll        $t0, $t0, 0x10
c0015752: mul        $a0, $a1, $a3
c0015756: or         $t2, $t0, $v0
c001575a: sltu       $a2, $t2, $a0
c001575e: beqz16     $a2, 0x18
c0015760: move       $v0, $a1
c0015762: addu       $t2, $t2, $t1
c0015766: sltu       $a3, $t2, $t1
c001576a: bnez16     $a3, 0xc
c001576c: addiur2    $v0, $a1, -1
c001576e: sltu       $t2, $t2, $a0
c0015772: addius5    $a1, -2
c0015774: movn       $v0, $a1, $t2
c0015778: sll        $v1, $v1, 0x10
c001577c: b16        0x288
c001577e: or16       $v0, $v1
c0015780: bnez16     $a2, 0xc
c0015782: li16       $v0, 1
c0015784: teq        $a2, $zero, 7
c0015788: divu       $zero, $v0, $a2
c001578c: mflo       $t1
c001578e: clz        $a2, $t1
c0015792: bnez16     $a2, 8
c0015794: li16       $v1, 1
c0015796: b16        0xc2
c0015798: subu       $a1, $a1, $t1
c001579c: li16       $v1, 0x20
c001579e: sllv       $t1, $t1, $a2
c00157a2: subu16     $v1, $v1, $a2
c00157a4: sllv       $t2, $a0, $a2
c00157a8: srlv       $t3, $a1, $v1
c00157ac: sllv       $a1, $a1, $a2
c00157b0: srl        $a2, $t1, 0x10
c00157b4: srlv       $v1, $a0, $v1
c00157b8: teq        $a2, $zero, 7
c00157bc: divu       $zero, $t3, $a2
c00157c0: or         $t0, $v1, $a1
c00157c4: andi       $a1, $t1, 0xffff
c00157c8: srl        $a0, $t0, 0x10
c00157cc: mflo       $a3
c00157ce: mfhi       $v1
c00157d0: teq        $a2, $zero, 7
c00157d4: divu       $zero, $t3, $a2
c00157d8: sll        $v1, $v1, 0x10
c00157dc: mul        $v0, $a3, $a1
c00157e0: or16       $a0, $v1
c00157e2: sltu       $v1, $a0, $v0
c00157e6: beqz16     $v1, 0x1e
c00157e8: move       $t3, $a3
c00157ea: addu       $a0, $a0, $t1
c00157ee: sltu       $v1, $a0, $t1
c00157f2: bnez16     $v1, 0x12
c00157f4: addius5    $t3, -1
c00157f6: sltu       $v1, $a0, $v0
c00157fa: beqzc      $v1, 8
c00157fe: addiu      $t3, $a3, -2
c0015802: addu       $a0, $a0, $t1
c0015806: subu16     $a0, $a0, $v0
c0015808: andi       $t0, $t0, 0xffff
c001580c: teq        $a2, $zero, 7
c0015810: divu       $zero, $a0, $a2
c0015814: mflo       $a3
c0015816: mfhi       $v0
c0015818: teq        $a2, $zero, 7
c001581c: divu       $zero, $a0, $a2
c0015820: sll        $v0, $v0, 0x10
c0015824: mul        $a1, $a3, $a1
c0015828: or         $v0, $v0, $t0
c001582c: sltu       $a0, $v0, $a1
c0015830: beqz16     $a0, 0x1e
c0015832: move       $v1, $a3
c0015834: addu       $v0, $v0, $t1
c0015838: sltu       $a0, $v0, $t1
c001583c: bnez16     $a0, 0x12
c001583e: addiur2    $v1, $a3, -1
c0015840: sltu       $a0, $v0, $a1
c0015844: beqzc      $a0, 8
c0015848: addiu      $v1, $a3, -2
c001584c: addu       $v0, $v0, $t1
c0015850: sll        $t3, $t3, 0x10
c0015854: subu16     $a1, $v0, $a1
c0015856: or         $v1, $v1, $t3
c001585a: srl        $a2, $t1, 0x10
c001585e: andi       $t0, $t1, 0xffff
c0015862: teq        $a2, $zero, 7
c0015866: divu       $zero, $a1, $a2
c001586a: mflo       $t3
c001586c: mfhi       $a0
c001586e: teq        $a2, $zero, 7
c0015872: divu       $zero, $a1, $a2
c0015876: sll        $a0, $a0, 0x10
c001587a: mul        $v0, $t3, $t0
c001587e: srl        $a1, $t2, 0x10
c0015882: or16       $a0, $a1
c0015884: sltu       $a3, $a0, $v0
c0015888: beqz16     $a3, 0x1e
c001588a: move       $a1, $t3
c001588c: addu       $a0, $a0, $t1
c0015890: sltu       $a3, $a0, $t1
c0015894: bnez16     $a3, 0x12
c0015896: addiur2    $a1, $a1, -1
c0015898: sltu       $a3, $a0, $v0
c001589c: beqzc      $a3, 8
c00158a0: addiu      $a1, $t3, -2
c00158a4: addu       $a0, $a0, $t1
c00158a8: subu16     $a0, $a0, $v0
c00158aa: teq        $a2, $zero, 7
c00158ae: divu       $zero, $a0, $a2
c00158b2: mflo       $t3
c00158b4: mfhi       $v0
c00158b6: teq        $a2, $zero, 7
c00158ba: divu       $zero, $a0, $a2
c00158be: mul        $a0, $t3, $t0
c00158c2: sll        $t0, $v0, 0x10
c00158c6: andi       $v0, $t2, 0xffff
c00158ca: or         $t0, $t0, $v0
c00158ce: sltu       $a2, $t0, $a0
c00158d2: beqz16     $a2, 0x18
c00158d4: move       $v0, $t3
c00158d6: addu       $t0, $t0, $t1
c00158da: sltu       $a3, $t0, $t1
c00158de: bnez16     $a3, 0xc
c00158e0: addiur2    $v0, $v0, -1
c00158e2: sltu       $t0, $t0, $a0
c00158e6: addius5    $t3, -2
c00158e8: movn       $v0, $t3, $t0
c00158ec: sll        $a1, $a1, 0x10
c00158f0: b16        0x122
c00158f2: or16       $v0, $a1
c00158f4: sltu       $v0, $a1, $a3
c00158f8: bne        $v0, $zero, 0x10e
c00158fc: clz        $t3, $a3
c0015900: bne        $t3, $zero, 0x16
c0015904: addiu      $t0, $zero, 0x20
c0015908: sltu       $a3, $a3, $a1
c001590c: bnezc      $a3, 0x100
c0015910: sltu       $v0, $a0, $a2
c0015914: b16        0xf0
c0015916: xori       $v0, $v0, 1
c001591a: sllv       $a3, $a3, $t3
c001591e: subu       $t0, $t0, $t3
c0015922: srlv       $v0, $a2, $t0
c0015926: sllv       $a2, $a2, $t3
c001592a: or16       $a3, $v0
c001592c: srlv       $v0, $a1, $t0
c0015930: srl        $t2, $a3, 0x10
c0015934: sllv       $a1, $a1, $t3
c0015938: teq        $t2, $zero, 7
c001593c: divu       $zero, $v0, $t2
c0015940: srlv       $t0, $a0, $t0
c0015944: or         $t0, $t0, $a1
c0015948: andi16     $a1, $a3, 0xffff
c001594a: srl        $v1, $t0, 0x10
c001594e: mflo       $t4
c0015950: mfhi       $t1
c0015952: teq        $t2, $zero, 7
c0015956: divu       $zero, $v0, $t2
c001595a: sll        $t1, $t1, 0x10
c001595e: mul        $v0, $t4, $a1
c0015962: or         $t1, $t1, $v1
c0015966: sltu       $t5, $t1, $v0
c001596a: beqz       $t5, 0x20
c001596e: move       $v1, $t4
c0015970: addu       $t1, $t1, $a3
c0015974: sltu       $t5, $t1, $a3
c0015978: bne        $t5, $zero, 0x12
c001597c: addiur2    $v1, $v1, -1
c001597e: sltu       $t5, $t1, $v0
c0015982: beqzc      $t5, 8
c0015986: addiu      $v1, $t4, -2
c001598a: addu       $t1, $t1, $a3
c001598e: subu       $t1, $t1, $v0
c0015992: andi       $t0, $t0, 0xffff
c0015996: teq        $t2, $zero, 7
c001599a: divu       $zero, $t1, $t2
c001599e: mflo       $t4
c00159a0: mfhi       $v0
c00159a2: teq        $t2, $zero, 7
c00159a6: divu       $zero, $t1, $t2
c00159aa: mul        $t1, $t4, $a1
c00159ae: sll        $a1, $v0, 0x10
c00159b2: or         $a1, $a1, $t0
c00159b6: sltu       $t0, $a1, $t1
c00159ba: beqz       $t0, 0x1c
c00159be: move       $v0, $t4
c00159c0: addu16     $a1, $a1, $a3
c00159c2: sltu       $t0, $a1, $a3
c00159c6: bne        $t0, $zero, 0x10
c00159ca: addiur2    $v0, $v0, -1
c00159cc: sltu       $t0, $a1, $t1
c00159d0: beqzc      $t0, 6
c00159d4: addiu      $v0, $t4, -2
c00159d8: addu16     $a1, $a1, $a3
c00159da: sll        $v1, $v1, 0x10
c00159de: or16       $v0, $v1
c00159e0: multu      $v0, $a2
c00159e4: subu       $a1, $a1, $t1
c00159e8: mfhi       $a3
c00159ea: sltu       $v1, $a1, $a3
c00159ee: bnez16     $v1, 0x14
c00159f0: mflo       $a2
c00159f2: bne        $a3, $a1, 0x1e
c00159f6: move       $v1, $zero
c00159f8: sllv       $a0, $a0, $t3
c00159fc: sltu       $a2, $a0, $a2
c0015a00: beqzc      $a2, 0x10
c0015a04: addiur2    $v0, $v0, -1
c0015a06: b16        0xc
c0015a08: move       $v1, $zero
c0015a0a: move       $v1, $zero
c0015a0c: b16        6
c0015a0e: move       $v0, $zero
c0015a10: move       $v1, $zero
c0015a12: li16       $v0, 1
c0015a14: jrc        $ra
c0015a16: nop        
c0015a18: slti       $t2, $a2, 8
c0015a1c: bne        $t2, $zero, 0x164
c0015a20: move       $v0, $a0
c0015a22: xor        $t8, $a1, $a0
c0015a26: andi       $t8, $t8, 3
c0015a2a: bne        $t8, $zero, 0x170
c0015a2e: subu       $a3, $zero, $a0
c0015a32: andi16     $a3, $a3, 3
c0015a34: beqz16     $a3, 0xe
c0015a36: subu16     $a2, $a2, $a3
c0015a38: lwr        $t8, ($a1)
c0015a3c: addu16     $a1, $a1, $a3
c0015a3e: swr        $t8, ($a0)
c0015a42: addu16     $a0, $a0, $a3
c0015a44: andi       $t8, $a2, 0x3f
c0015a48: beq        $a2, $t8, 0xc4
c0015a4c: subu       $a3, $a2, $t8
c0015a50: addu16     $a3, $a0, $a3
c0015a52: addu       $t0, $a0, $a2
c0015a56: addiu      $t9, $t0, -0x120
c0015a5a: pref       4, ($a1)
c0015a5e: pref       4, 0x20($a1)
c0015a62: pref       4, 0x40($a1)
c0015a66: pref       4, 0x60($a1)
c0015a6a: lw         $t0, ($a1)
c0015a6e: sltu       $v1, $t9, $a0
c0015a72: bgtz       $v1, 0xc
c0015a76: lw         $t1, 4($a1)
c0015a7a: pref       0x1e, 0x80($a0)
c0015a7e: pref       0x1e, 0xa0($a0)
c0015a82: lw         $t2, 8($a1)
c0015a86: lw         $t3, 0xc($a1)
c0015a8a: lw         $t4, 0x10($a1)
c0015a8e: lw         $t5, 0x14($a1)
c0015a92: lw         $t6, 0x18($a1)
c0015a96: lw         $t7, 0x1c($a1)
c0015a9a: pref       4, 0x80($a1)
c0015a9e: sw         $t0, ($a0)
c0015aa2: sw         $t1, 4($a0)
c0015aa6: sw         $t2, 8($a0)
c0015aaa: sw         $t3, 0xc($a0)
c0015aae: sw         $t4, 0x10($a0)
c0015ab2: sw         $t5, 0x14($a0)
c0015ab6: sw         $t6, 0x18($a0)
c0015aba: sw         $t7, 0x1c($a0)
c0015abe: lw         $t0, 0x20($a1)
c0015ac2: lw         $t1, 0x24($a1)
c0015ac6: lw         $t2, 0x28($a1)
c0015aca: lw         $t3, 0x2c($a1)
c0015ace: lw         $t4, 0x30($a1)
c0015ad2: lw         $t5, 0x34($a1)
c0015ad6: lw         $t6, 0x38($a1)
c0015ada: lw         $t7, 0x3c($a1)
c0015ade: pref       4, 0xa0($a1)
c0015ae2: sw         $t0, 0x20($a0)
c0015ae6: sw         $t1, 0x24($a0)
c0015aea: sw         $t2, 0x28($a0)
c0015aee: sw         $t3, 0x2c($a0)
c0015af2: sw         $t4, 0x30($a0)
c0015af6: sw         $t5, 0x34($a0)
c0015afa: sw         $t6, 0x38($a0)
c0015afe: sw         $t7, 0x3c($a0)
c0015b02: addiu      $a0, $a0, 0x40
c0015b06: bne        $a0, $a3, -0xa0
c0015b0a: addiu      $a1, $a1, 0x40
c0015b0e: move       $a2, $t8
c0015b10: pref       4, ($a1)
c0015b14: andi       $t8, $a2, 0x1f
c0015b18: beq        $a2, $t8, 0x4a
c0015b1c: nop        
c0015b1e: lw         $t0, ($a1)
c0015b22: lw         $t1, 4($a1)
c0015b26: lw         $t2, 8($a1)
c0015b2a: lw         $t3, 0xc($a1)
c0015b2e: lw         $t4, 0x10($a1)
c0015b32: lw         $t5, 0x14($a1)
c0015b36: lw         $t6, 0x18($a1)
c0015b3a: lw         $t7, 0x1c($a1)
c0015b3e: addiu      $a1, $a1, 0x20
c0015b42: sw         $t0, ($a0)
c0015b46: sw         $t1, 4($a0)
c0015b4a: sw         $t2, 8($a0)
c0015b4e: sw         $t3, 0xc($a0)
c0015b52: sw         $t4, 0x10($a0)
c0015b56: sw         $t5, 0x14($a0)
c0015b5a: sw         $t6, 0x18($a0)
c0015b5e: sw         $t7, 0x1c($a0)
c0015b62: addiu      $a0, $a0, 0x20
c0015b66: andi       $a2, $t8, 3
c0015b6a: beq        $a2, $t8, 0x16
c0015b6e: subu       $a3, $t8, $a2
c0015b72: addu16     $a3, $a0, $a3
c0015b74: lw         $t3, ($a1)
c0015b78: addiur2    $a0, $a0, 4
c0015b7a: addiur2    $a1, $a1, 4
c0015b7c: bne        $a0, $a3, -0xc
c0015b80: sw         $t3, -4($a0)
c0015b84: blez       $a2, 0x12
c0015b88: addu16     $a3, $a0, $a2
c0015b8a: lb         $v1, ($a1)
c0015b8e: addiur2    $a0, $a0, 1
c0015b90: addiur2    $a1, $a1, 1
c0015b92: bne        $a0, $a3, -0xc
c0015b96: sb         $v1, -1($a0)
c0015b9a: jr16       $ra
c0015b9c: nop        
c0015b9e: andi16     $a3, $a3, 3
c0015ba0: beqz16     $a3, 0x12
c0015ba2: subu16     $a2, $a2, $a3
c0015ba4: lwr        $v1, ($a1)
c0015ba8: lwl        $v1, 3($a1)
c0015bac: addu16     $a1, $a1, $a3
c0015bae: swr        $v1, ($a0)
c0015bb2: addu16     $a0, $a0, $a3
c0015bb4: andi       $t8, $a2, 0x3f
c0015bb8: beq        $a2, $t8, 0x104
c0015bbc: subu       $a3, $a2, $t8
c0015bc0: addu16     $a3, $a0, $a3
c0015bc2: addu       $t0, $a0, $a2
c0015bc6: addiu      $t9, $t0, -0x120
c0015bca: pref       4, ($a1)
c0015bce: pref       4, 0x20($a1)
c0015bd2: pref       4, 0x40($a1)
c0015bd6: pref       4, 0x60($a1)
c0015bda: lwr        $t0, ($a1)
c0015bde: lwr        $t1, 4($a1)
c0015be2: lwr        $t2, 8($a1)
c0015be6: sltu       $v1, $t9, $a0
c0015bea: bgtz       $v1, 0xc
c0015bee: lwr        $t3, 0xc($a1)
c0015bf2: pref       0x1e, 0x80($a0)
c0015bf6: pref       0x1e, 0xa0($a0)
c0015bfa: lwr        $t4, 0x10($a1)
c0015bfe: lwr        $t5, 0x14($a1)
c0015c02: lwr        $t6, 0x18($a1)
c0015c06: lwr        $t7, 0x1c($a1)
c0015c0a: lwl        $t0, 3($a1)
c0015c0e: lwl        $t1, 7($a1)
c0015c12: lwl        $t2, 0xb($a1)
c0015c16: lwl        $t3, 0xf($a1)
c0015c1a: lwl        $t4, 0x13($a1)
c0015c1e: lwl        $t5, 0x17($a1)
c0015c22: lwl        $t6, 0x1b($a1)
c0015c26: lwl        $t7, 0x1f($a1)
c0015c2a: pref       4, 0x80($a1)
c0015c2e: sw         $t0, ($a0)
c0015c32: sw         $t1, 4($a0)
c0015c36: sw         $t2, 8($a0)
c0015c3a: sw         $t3, 0xc($a0)
c0015c3e: sw         $t4, 0x10($a0)
c0015c42: sw         $t5, 0x14($a0)
c0015c46: sw         $t6, 0x18($a0)
c0015c4a: sw         $t7, 0x1c($a0)
c0015c4e: lwr        $t0, 0x20($a1)
c0015c52: lwr        $t1, 0x24($a1)
c0015c56: lwr        $t2, 0x28($a1)
c0015c5a: lwr        $t3, 0x2c($a1)
c0015c5e: lwr        $t4, 0x30($a1)
c0015c62: lwr        $t5, 0x34($a1)
c0015c66: lwr        $t6, 0x38($a1)
c0015c6a: lwr        $t7, 0x3c($a1)
c0015c6e: lwl        $t0, 0x23($a1)
c0015c72: lwl        $t1, 0x27($a1)
c0015c76: lwl        $t2, 0x2b($a1)
c0015c7a: lwl        $t3, 0x2f($a1)
c0015c7e: lwl        $t4, 0x33($a1)
c0015c82: lwl        $t5, 0x37($a1)
c0015c86: lwl        $t6, 0x3b($a1)
c0015c8a: lwl        $t7, 0x3f($a1)
c0015c8e: pref       4, 0xa0($a1)
c0015c92: sw         $t0, 0x20($a0)
c0015c96: sw         $t1, 0x24($a0)
c0015c9a: sw         $t2, 0x28($a0)
c0015c9e: sw         $t3, 0x2c($a0)
c0015ca2: sw         $t4, 0x30($a0)
c0015ca6: sw         $t5, 0x34($a0)
c0015caa: sw         $t6, 0x38($a0)
c0015cae: sw         $t7, 0x3c($a0)
c0015cb2: addiu      $a0, $a0, 0x40
c0015cb6: bne        $a0, $a3, -0xe4
c0015cba: addiu      $a1, $a1, 0x40
c0015cbe: move       $a2, $t8
c0015cc0: pref       4, ($a1)
c0015cc4: andi       $t8, $a2, 0x1f
c0015cc8: beq        $a2, $t8, 0x6a
c0015ccc: nop        
c0015cce: lwr        $t0, ($a1)
c0015cd2: lwr        $t1, 4($a1)
c0015cd6: lwr        $t2, 8($a1)
c0015cda: lwr        $t3, 0xc($a1)
c0015cde: lwr        $t4, 0x10($a1)
c0015ce2: lwr        $t5, 0x14($a1)
c0015ce6: lwr        $t6, 0x18($a1)
c0015cea: lwr        $t7, 0x1c($a1)
c0015cee: lwl        $t0, 3($a1)
c0015cf2: lwl        $t1, 7($a1)
c0015cf6: lwl        $t2, 0xb($a1)
c0015cfa: lwl        $t3, 0xf($a1)
c0015cfe: lwl        $t4, 0x13($a1)
c0015d02: lwl        $t5, 0x17($a1)
c0015d06: lwl        $t6, 0x1b($a1)
c0015d0a: lwl        $t7, 0x1f($a1)
c0015d0e: addiu      $a1, $a1, 0x20
c0015d12: sw         $t0, ($a0)
c0015d16: sw         $t1, 4($a0)
c0015d1a: sw         $t2, 8($a0)
c0015d1e: sw         $t3, 0xc($a0)
c0015d22: sw         $t4, 0x10($a0)
c0015d26: sw         $t5, 0x14($a0)
c0015d2a: sw         $t6, 0x18($a0)
c0015d2e: sw         $t7, 0x1c($a0)
c0015d32: addiu      $a0, $a0, 0x20
c0015d36: andi       $a2, $t8, 3
c0015d3a: beq        $a2, $t8, 0x1a
c0015d3e: subu       $a3, $t8, $a2
c0015d42: addu16     $a3, $a0, $a3
c0015d44: lwr        $v1, ($a1)
c0015d48: lwl        $v1, 3($a1)
c0015d4c: addiur2    $a0, $a0, 4
c0015d4e: addiur2    $a1, $a1, 4
c0015d50: bne        $a0, $a3, -0x10
c0015d54: sw         $v1, -4($a0)
c0015d58: beqz       $a2, -0x1c2
c0015d5c: addu16     $a3, $a0, $a2
c0015d5e: lb         $v1, ($a1)
c0015d62: addiur2    $a0, $a0, 1
c0015d64: addiur2    $a1, $a1, 1
c0015d66: bne        $a0, $a3, -0xc
c0015d6a: sb         $v1, -1($a0)
c0015d6e: jr16       $ra
c0015d70: nop        
c0015d72: nop        
c0015d74: sltu       $v1, $a1, $a0
c0015d78: beqz16     $v1, 0x26
c0015d7a: move       $v0, $a0
c0015d7c: addu16     $a3, $a1, $a2
c0015d7e: sltu       $v1, $a0, $a3
c0015d82: beqz16     $v1, 0x1e
c0015d84: move       $v1, $zero
c0015d86: move       $v1, $a2
c0015d88: li16       $a1, -1
c0015d8a: addiur2    $v1, $v1, -1
c0015d8c: beq        $v1, $a1, 0x22
c0015d90: subu16     $a0, $v1, $a2
c0015d92: addu16     $a0, $a3, $a0
c0015d94: lbu        $t0, ($a0)
c0015d98: addu16     $a0, $v0, $v1
c0015d9a: b16        -0x12
c0015d9c: sb         $t0, ($a0)
c0015da0: move       $v1, $zero
c0015da2: beq        $v1, $a2, 0xc
c0015da6: addu16     $a0, $a1, $v1
c0015da8: lbu16      $a3, ($a0)
c0015daa: addu16     $a0, $v0, $v1
c0015dac: addiur2    $v1, $v1, 1
c0015dae: b16        -0xe
c0015db0: sb16       $a3, ($a0)
c0015db2: jrc        $ra
c0015db4: slti       $t2, $a2, 8
c0015db8: bne        $t2, $zero, 0xc2
c0015dbc: move       $v0, $a0
c0015dbe: beqz16     $a1, 0xe
c0015dc0: subu       $a3, $zero, $a0
c0015dc4: nop        
c0015dc6: ins        $a1, $a1, 8, 8
c0015dca: ins        $a1, $a1, 0x10, 0x10
c0015dce: andi       $t2, $a3, 3
c0015dd2: beqz       $t2, 0xc
c0015dd6: subu       $a2, $a2, $t2
c0015dda: swr        $a1, ($a0)
c0015dde: addu       $a0, $a0, $t2
c0015de2: andi       $t2, $a3, 4
c0015de6: beqz       $t2, 0xa
c0015dea: subu       $a2, $a2, $t2
c0015dee: sw16       $a1, ($a0)
c0015df0: addu       $a0, $a0, $t2
c0015df4: andi       $t8, $a2, 0x3f
c0015df8: beq        $a2, $t8, 0x4c
c0015dfc: subu       $a3, $a2, $t8
c0015e00: addu16     $a3, $a0, $a3
c0015e02: addu       $t0, $a0, $a2
c0015e06: addiu      $t9, $t0, -0x120
c0015e0a: sltu       $v1, $t9, $a0
c0015e0e: bgtz       $v1, 0xa
c0015e12: nop        
c0015e14: pref       0x1e, 0x80($a0)
c0015e18: pref       0x1e, 0xa0($a0)
c0015e1c: sw16       $a1, ($a0)
c0015e1e: sw16       $a1, 4($a0)
c0015e20: sw16       $a1, 8($a0)
c0015e22: sw16       $a1, 0xc($a0)
c0015e24: sw16       $a1, 0x10($a0)
c0015e26: sw16       $a1, 0x14($a0)
c0015e28: sw16       $a1, 0x18($a0)
c0015e2a: sw16       $a1, 0x1c($a0)
c0015e2c: sw16       $a1, 0x20($a0)
c0015e2e: sw16       $a1, 0x24($a0)
c0015e30: sw16       $a1, 0x28($a0)
c0015e32: sw16       $a1, 0x2c($a0)
c0015e34: sw16       $a1, 0x30($a0)
c0015e36: sw16       $a1, 0x34($a0)
c0015e38: sw16       $a1, 0x38($a0)
c0015e3a: sw16       $a1, 0x3c($a0)
c0015e3c: addiu      $a0, $a0, 0x40
c0015e40: bne        $a0, $a3, -0x3a
c0015e44: nop        
c0015e46: move       $a2, $t8
c0015e48: andi       $t8, $a2, 0x1f
c0015e4c: beq        $a2, $t8, 0x16
c0015e50: nop        
c0015e52: sw16       $a1, ($a0)
c0015e54: sw16       $a1, 4($a0)
c0015e56: sw16       $a1, 8($a0)
c0015e58: sw16       $a1, 0xc($a0)
c0015e5a: sw16       $a1, 0x10($a0)
c0015e5c: sw16       $a1, 0x14($a0)
c0015e5e: sw16       $a1, 0x18($a0)
c0015e60: sw16       $a1, 0x1c($a0)
c0015e62: addiu      $a0, $a0, 0x20
c0015e66: andi       $a2, $t8, 3
c0015e6a: beq        $a2, $t8, 0x10
c0015e6e: subu       $a3, $t8, $a2
c0015e72: addu16     $a3, $a0, $a3
c0015e74: addiur2    $a0, $a0, 4
c0015e76: bne        $a0, $a3, -6
c0015e7a: sw         $a1, -4($a0)
c0015e7e: blez       $a2, 0xc
c0015e82: addu16     $a3, $a0, $a2
c0015e84: addiur2    $a0, $a0, 1
c0015e86: bne        $a0, $a3, -6
c0015e8a: sb         $a1, -1($a0)
c0015e8e: jr16       $ra
c0015e90: nop        
c0015e92: nop        
c0015e94: addiur2    $v0, $a0, 1
c0015e96: lbu16      $v1, ($a0)
c0015e98: nop        
c0015e9a: bnez16     $v1, -6
c0015e9c: addiur2    $a0, $a0, 1
c0015e9e: jr16       $ra
c0015ea0: subu16     $v0, $a0, $v0
c0015ea2: nop        

# --- .text.startup @ 0xc0015ea4 ---
c0015ea4: addiusp    -0x18
c0015ea6: sw         $ra, 0x14($sp)
c0015ea8: jals       0x8498
c0015eac: nop        
c0015eae: lw         $v1, 0x170($v0)
c0015eb2: beqz       $v1, 0xb4
c0015eb6: addiur2    $v1, $v1, -1
c0015eb8: sltiu      $a0, $v1, 6
c0015ebc: beqz       $a0, 0xa4
c0015ec0: addiu      $a0, $gp, -0x19fc
c0015ec4: addiu      $a1, $gp, -0x19e4
c0015ec8: lwxs       $a1, $v1($a1)
c0015ecc: lwxs       $v1, $v1($a0)
c0015ed0: sll16      $a1, $a1, 5
c0015ed2: sll16      $v1, $v1, 5
c0015ed4: ori        $a1, $a1, 0xb
c0015ed8: ori        $v1, $v1, 0xb
c0015edc: .word b900fc02
c0015ee0: ehb        
c0015ee4: .word 1900fc0a
c0015ee8: ehb        
c0015eec: .word 7900fc12
c0015ef0: ehb        
c0015ef4: .word 1900fc1a
c0015ef8: ehb        
c0015efc: lwp        $v1, ($v0)
c0015f00: sll        $a0, $a0, 0x18
c0015f04: srl16      $v1, $v1, 0
c0015f06: or16       $v1, $a0
c0015f08: lui        $a0, 0xfff
c0015f0c: ori        $a0, $a0, 0xfff0
c0015f10: and16      $v1, $a0
c0015f12: lui        $a0, 0xbfc0
c0015f16: sw         $v1, 0x1810($a0)
c0015f1a: li16       $a0, 1
c0015f1c: lui        $v1, 0xcf80
c0015f20: sw         $a0, 0x8a0($v1)
c0015f24: move       $a0, $v0
c0015f26: lw         $v1, 0x144($v0)
c0015f2a: lui        $v0, 0xc1ff
c0015f2e: ori        $v0, $v0, 0xfffc
c0015f32: and16      $v0, $v1
c0015f34: movz       $v0, $zero, $v1
c0015f38: lw16       $v1, ($v0)
c0015f3a: lw16       $v0, 4($v0)
c0015f3c: sw         $v1, -0xed8($gp)
c0015f40: jal        0x1194
c0015f44: sw         $v0, -0xed4($gp)
c0015f48: .word 4c00fc00
c0015f4c: ori        $v0, $v0, 1
c0015f50: .word 4c00fc02
c0015f54: ehb        
c0015f58: wait       
c0015f5c: wait       
c0015f60: b16        -0xa
c0015f62: nop        
c0015f64: li16       $v1, 0xb
c0015f66: b16        -0x8c
c0015f68: li16       $a1, 0xb
c0015f6a: .word 1900fc0a
c0015f6e: ehb        
c0015f72: .word 1900fc1a
c0015f76: ehb        
c0015f7a: b16        -0x80
c0015f7c: nop        
c0015f7e: nop        
