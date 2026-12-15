# thumb=True start=0x11dbd8 size=640
    11dbd8: f0b5             push     {r4, r5, r6, r7, lr}
    11dbda: 03af             add      r7, sp, #0xc  ; write@LIBC+0xc
    11dbdc: 2de9000f         push.w   {r8, sb, sl, fp}
    11dbe0: 89b0             sub      sp, #0x24  ; write@LIBC+0x24
    11dbe2: 0646             mov      r6, r0
    11dbe4: 8948             ldr      r0, [pc, #0x224]
    11dbe6: 9346             mov      fp, r2
    11dbe8: 0d46             mov      r5, r1
    11dbea: 7844             add      r0, pc
    11dbec: 8146             mov      sb, r0
    11dbee: 0068             ldr      r0, [r0]
    11dbf0: 40f09eec         blx      #0x15e530  ; glDispatchComputeIndirect+0x3e43c
    11dbf4: 0028             cmp      r0, #0  ; write@LIBC
    11dbf6: 6fd0             beq      #0x11dcd8  ; glDispatchCompute+0x100
    11dbf8: 4107             lsls     r1, r0, #0x1d  ; write@LIBC+0x1d
    11dbfa: 71d1             bne      #0x11dce0  ; glDispatchCompute+0x108
    11dbfc: 8046             mov      r8, r0
    11dbfe: 8449             ldr      r1, [pc, #0x210]
    11dc00: 41f26800         movw     r0, #0x1068  ; write@LIBC+0x1068
    11dc04: 4044             add      r0, r8
    11dc06: 0590             str      r0, [sp, #0x14]
    11dc08: 7944             add      r1, pc
    11dc0a: 44f20464         movw     r4, #0x4604  ; write@LIBC+0x4604
    11dc0e: 0878             ldrb     r0, [r1]
    11dc10: 0007             lsls     r0, r0, #0x1c  ; write@LIBC+0x1c
    11dc12: 00f18f80         bmi.w    #0x11dd34  ; glDispatchCompute+0x15c
    11dc16: 98f88500         ldrb.w   r0, [r8, #0x85]
    11dc1a: 08eb040a         add.w    sl, r8, r4
    11dc1e: c006             lsls     r0, r0, #0x1b  ; write@LIBC+0x1b
    11dc20: 00f19180         bmi.w    #0x11dd46  ; glDispatchCompute+0x16e
    11dc24: 002e             cmp      r6, #0  ; write@LIBC
    11dc26: 4ed0             beq      #0x11dcc6  ; glDispatchCompute+0xee
    11dc28: 002d             cmp      r5, #0  ; write@LIBC
    11dc2a: 18bf             it       ne
    11dc2c: bbf1000f         cmpne.w  fp, #0  ; write@LIBC
    11dc30: 49d0             beq      #0x11dcc6  ; glDispatchCompute+0xee
    11dc32: 45ea0600         orr.w    r0, r5, r6
    11dc36: 0c46             mov      r4, r1
    11dc38: 40ea0b00         orr.w    r0, r0, fp
    11dc3c: b0f5803f         cmp.w    r0, #0x10000  ; write@LIBC+0x10000
    11dc40: 18d2             bhs      #0x11dc74  ; glDispatchCompute+0x9c
    11dc42: 0020             movs     r0, #0  ; write@LIBC
    11dc44: 06a9             add      r1, sp, #0x18  ; write@LIBC+0x18
    11dc46: cde90600         strd     r0, r0, [sp, #0x18]
    11dc4a: 4046             mov      r0, r8
    11dc4c: 3246             mov      r2, r6
    11dc4e: 2b46             mov      r3, r5
    11dc50: cdf800b0         str.w    fp, [sp]
    11dc54: 00f004f9         bl       #0x11de60  ; glDispatchCompute+0x288
    11dc58: a0b3             cbz      r0, #0x11dcc4  ; glDispatchCompute+0xec
    11dc5a: 7449             ldr      r1, [pc, #0x1d0]
    11dc5c: 40f6fe62         movw     r2, #0xefe  ; write@LIBC+0xefe
    11dc60: 734b             ldr      r3, [pc, #0x1cc]
    11dc62: 7448             ldr      r0, [pc, #0x1d0]
    11dc64: 7944             add      r1, pc
    11dc66: 7b44             add      r3, pc
    11dc68: 7844             add      r0, pc
    11dc6a: 0090             str      r0, [sp]
    11dc6c: 0220             movs     r0, #2  ; write@LIBC+0x2
    11dc6e: 40f018e9         blx      #0x15dea0  ; glDispatchComputeIndirect+0x3ddac
    11dc72: 27e0             b        #0x11dcc4  ; glDispatchCompute+0xec
    11dc74: daf85808         ldr.w    r0, [sl, #0x858]
    11dc78: c0b9             cbnz     r0, #0x11dcac  ; glDispatchCompute+0xd4
    11dc7a: 47f64910         movw     r0, #0x7949  ; write@LIBC+0x7949
    11dc7e: 40f20151         movw     r1, #0x501  ; write@LIBC+0x501
    11dc82: 4044             add      r0, r8
    11dc84: caf85818         str.w    r1, [sl, #0x858]
    11dc88: 0178             ldrb     r1, [r0]
    11dc8a: 0029             cmp      r1, #0  ; write@LIBC
    11dc8c: 4146             mov      r1, r8
    11dc8e: 18bf             it       ne
    11dc90: 48f00101         orrne    r1, r8, #1  ; write@LIBC+0x1
    11dc94: d0f80700         ldr.w    r0, [r0, #7]
    11dc98: 0028             cmp      r0, #0  ; write@LIBC
    11dc9a: 18bf             it       ne
    11dc9c: 41f00201         orrne    r1, r1, #2  ; write@LIBC+0x2
    11dca0: d9f80000         ldr.w    r0, [sb]
    11dca4: 41f00401         orr      r1, r1, #4  ; write@LIBC+0x4
    11dca8: 40f04aec         blx      #0x15e540  ; glDispatchComputeIndirect+0x3e44c
    11dcac: 5c4a             ldr      r2, [pc, #0x170]
    11dcae: 40f20151         movw     r1, #0x501  ; write@LIBC+0x501
    11dcb2: 5c4b             ldr      r3, [pc, #0x170]
    11dcb4: 5c48             ldr      r0, [pc, #0x170]
    11dcb6: 7a44             add      r2, pc
    11dcb8: 7b44             add      r3, pc
    11dcba: 7844             add      r0, pc
    11dcbc: 0090             str      r0, [sp]
    11dcbe: 4046             mov      r0, r8
    11dcc0: 36f7f4f8         bl       #0x53eac  ; glGetPointerv+0x130
    11dcc4: 2146             mov      r1, r4
    11dcc6: 0878             ldrb     r0, [r1]
    11dcc8: 0007             lsls     r0, r0, #0x1c  ; write@LIBC+0x1c
    11dcca: 48bf             it       mi
    11dccc: 3ff064fb         blmi     #0x15d398  ; glDispatchComputeIndirect+0x3d2a4
    11dcd0: 98f88500         ldrb.w   r0, [r8, #0x85]
    11dcd4: 8006             lsls     r0, r0, #0x1a  ; write@LIBC+0x1a
    11dcd6: 49d4             bmi      #0x11dd6c  ; glDispatchCompute+0x194
    11dcd8: 09b0             add      sp, #0x24  ; write@LIBC+0x24
    11dcda: bde8000f         pop.w    {r8, sb, sl, fp}
    11dcde: f0bd             pop      {r4, r5, r6, r7, pc}
    11dce0: 20f00708         bic      r8, r0, #7  ; write@LIBC+0x7
    11dce4: c007             lsls     r0, r0, #0x1f  ; write@LIBC+0x1f
    11dce6: 8ad0             beq      #0x11dbfe  ; glDispatchCompute+0x26
    11dce8: 44f65c60         movw     r0, #0x4e5c  ; write@LIBC+0x4e5c
    11dcec: 58f80010         ldr.w    r1, [r8, r0]
    11dcf0: 0029             cmp      r1, #0  ; write@LIBC
    11dcf2: f1d1             bne      #0x11dcd8  ; glDispatchCompute+0x100
    11dcf4: 4044             add      r0, r8
    11dcf6: 40f20751         movw     r1, #0x507  ; write@LIBC+0x507
    11dcfa: 0160             str      r1, [r0]
    11dcfc: 47f64910         movw     r0, #0x7949  ; write@LIBC+0x7949
    11dd00: 18f80000         ldrb.w   r0, [r8, r0]
    11dd04: 4146             mov      r1, r8
    11dd06: 0028             cmp      r0, #0  ; write@LIBC
    11dd08: 47f65010         movw     r0, #0x7950  ; write@LIBC+0x7950
    11dd0c: 18bf             it       ne
    11dd0e: 48f00101         orrne    r1, r8, #1  ; write@LIBC+0x1
    11dd12: 58f80000         ldr.w    r0, [r8, r0]
    11dd16: 0028             cmp      r0, #0  ; write@LIBC
    11dd18: 18bf             it       ne
    11dd1a: 41f00201         orrne    r1, r1, #2  ; write@LIBC+0x2
    11dd1e: d9f80000         ldr.w    r0, [sb]
    11dd22: 41f00401         orr      r1, r1, #4  ; write@LIBC+0x4
    11dd26: 09b0             add      sp, #0x24  ; write@LIBC+0x24
    11dd28: bde8000f         pop.w    {r8, sb, sl, fp}
    11dd2c: bde8f040         pop.w    {r4, r5, r6, r7, lr}
    11dd30: 40f02eb8         b.w      #0x15dd90  ; glDispatchComputeIndirect+0x3dc9c
    11dd34: 8a46             mov      sl, r1
    11dd36: 3749             ldr      r1, [pc, #0xdc]
    11dd38: 374a             ldr      r2, [pc, #0xdc]
    11dd3a: 7944             add      r1, pc
    11dd3c: 7a44             add      r2, pc
    11dd3e: 3ff06dfa         bl       #0x15d21c  ; glDispatchComputeIndirect+0x3d128
    11dd42: 5146             mov      r1, sl
    11dd44: 67e7             b        #0x11dc16  ; glDispatchCompute+0x3e
    11dd46: 0598             ldr      r0, [sp, #0x14]
    11dd48: 0c46             mov      r4, r1
    11dd4a: 0023             movs     r3, #0  ; write@LIBC
    11dd4c: 0168             ldr      r1, [r0]
    11dd4e: 8068             ldr      r0, [r0, #8]
    11dd50: 0068             ldr      r0, [r0]
    11dd52: 324a             ldr      r2, [pc, #0xc8]
    11dd54: 7a44             add      r2, pc
    11dd56: cde90012         strd     r1, r2, [sp]
    11dd5a: 2621             movs     r1, #0x26  ; write@LIBC+0x26
    11dd5c: 4c22             movs     r2, #0x4c  ; write@LIBC+0x4c
    11dd5e: 2ff006fb         bl       #0x14d36e  ; glDispatchComputeIndirect+0x2d27a
    11dd62: 2146             mov      r1, r4
    11dd64: 002e             cmp      r6, #0  ; write@LIBC
    11dd66: 7ff45faf         bne.w    #0x11dc28  ; glDispatchCompute+0x50
    11dd6a: ace7             b        #0x11dcc6  ; glDispatchCompute+0xee
    11dd6c: 0598             ldr      r0, [sp, #0x14]
    11dd6e: d0f8b807         ldr.w    r0, [r0, #0x7b8]
    11dd72: 0028             cmp      r0, #0  ; write@LIBC
    11dd74: 47d0             beq      #0x11de06  ; glDispatchCompute+0x22e
    11dd76: d0f8f011         ldr.w    r1, [r0, #0x1f0]
    11dd7a: 01f03f01         and      r1, r1, #0x3f  ; write@LIBC+0x3f
    11dd7e: 0429             cmp      r1, #4  ; write@LIBC+0x4
    11dd80: 14d0             beq      #0x11ddac  ; glDispatchCompute+0x1d4
    11dd82: 2d49             ldr      r1, [pc, #0xb4]
    11dd84: 40f69e76         movw     r6, #0xf9e  ; write@LIBC+0xf9e
    11dd88: 2c4b             ldr      r3, [pc, #0xb0]
    11dd8a: 2d48             ldr      r0, [pc, #0xb4]
    11dd8c: 7944             add      r1, pc
    11dd8e: 2d4a             ldr      r2, [pc, #0xb4]
    11dd90: 7b44             add      r3, pc
    11dd92: 7844             add      r0, pc
    11dd94: cde90006         strd     r0, r6, [sp]
    11dd98: 7a44             add      r2, pc
    11dd9a: 0292             str      r2, [sp, #8]
    11dd9c: 0120             movs     r0, #1  ; write@LIBC+0x1
    11dd9e: 40f69e72         movw     r2, #0xf9e  ; write@LIBC+0xf9e
    11dda2: 40f07ee8         blx      #0x15dea0  ; glDispatchComputeIndirect+0x3ddac
    11dda6: 0598             ldr      r0, [sp, #0x14]
    11dda8: d0f8b807         ldr.w    r0, [r0, #0x7b8]
    11ddac: 416f             ldr      r1, [r0, #0x74]
    11ddae: 0968             ldr      r1, [r1]
    11ddb0: 4968             ldr      r1, [r1, #4]
    11ddb2: 0229             cmp      r1, #2  ; write@LIBC+0x2
    11ddb4: 14d0             beq      #0x11dde0  ; glDispatchCompute+0x208
    11ddb6: 2449             ldr      r1, [pc, #0x90]
    11ddb8: 40f69e76         movw     r6, #0xf9e  ; write@LIBC+0xf9e
    11ddbc: 234b             ldr      r3, [pc, #0x8c]
    11ddbe: 2448             ldr      r0, [pc, #0x90]
    11ddc0: 7944             add      r1, pc
    11ddc2: 244a             ldr      r2, [pc, #0x90]
    11ddc4: 7b44             add      r3, pc
    11ddc6: 7844             add      r0, pc
    11ddc8: cde90006         strd     r0, r6, [sp]
    11ddcc: 7a44             add      r2, pc
    11ddce: 0292             str      r2, [sp, #8]
    11ddd0: 0120             movs     r0, #1  ; write@LIBC+0x1
    11ddd2: 40f69e72         movw     r2, #0xf9e  ; write@LIBC+0xf9e
    11ddd6: 40f064e8         blx      #0x15dea0  ; glDispatchComputeIndirect+0x3ddac
    11ddda: 0598             ldr      r0, [sp, #0x14]
    11dddc: d0f8b807         ldr.w    r0, [r0, #0x7b8]
    11dde0: 00f5fc71         add.w    r1, r0, #0x1f8  ; write@LIBC+0x1f8
    11dde4: 0826             movs     r6, #8  ; write@LIBC+0x8
    11dde6: 0598             ldr      r0, [sp, #0x14]
    11dde8: 44f2c055         movw     r5, #0x45c0  ; write@LIBC+0x45c0
    11ddec: daf80020         ldr.w    r2, [sl]
    11ddf0: 4544             add      r5, r8
    11ddf2: 0368             ldr      r3, [r0]
    11ddf4: 8068             ldr      r0, [r0, #8]
    11ddf6: 0068             ldr      r0, [r0]
    11ddf8: cde90051         strd     r5, r1, [sp]
    11ddfc: 2621             movs     r1, #0x26  ; write@LIBC+0x26
    11ddfe: 0296             str      r6, [sp, #8]
    11de00: 2ff016fc         bl       #0x14d630  ; glDispatchComputeIndirect+0x2d53c
    11de04: 68e7             b        #0x11dcd8  ; glDispatchCompute+0x100
    11de06: 0021             movs     r1, #0  ; write@LIBC
    11de08: 0026             movs     r6, #0  ; write@LIBC
    11de0a: ece7             b        #0x11dde6  ; glDispatchCompute+0x20e
    11de0c: c659             ldr      r6, [r0, r7]
    11de0e: 0400             movs     r4, r0
    11de10: 9456             ldrsb    r4, [r2, r2]
    11de12: 0400             movs     r4, r0
    11de14: 4354             strb     r3, [r0, r1]
    11de16: f1ff1e5d         vcvt.u16.f16 d21, d14, #0xf  ; write@LIBC+0xf
