# thumb=True start=0x36f7c size=1948
    36f7c: f0b5             push     {r4, r5, r6, r7, lr}
    36f7e: 03af             add      r7, sp, #0xc  ; vsnprintf@LIBC+0xc
    36f80: 2de9000f         push.w   {r8, sb, sl, fp}
    36f84: 81b0             sub      sp, #4  ; vsnprintf@LIBC+0x4
    36f86: 2ded048b         vpush    {d8, d9}
    36f8a: adf52c7d         sub.w    sp, sp, #0x2b0  ; vsnprintf@LIBC+0x2b0
    36f8e: 1392             str      r2, [sp, #0x4c]
    36f90: 0446             mov      r4, r0
    36f92: dff82007         ldr.w    r0, [pc, #0x720]
    36f96: 002c             cmp      r4, #0  ; vsnprintf@LIBC
    36f98: 7844             add      r0, pc
    36f9a: 0068             ldr      r0, [r0]
    36f9c: 0068             ldr      r0, [r0]
    36f9e: ab90             str      r0, [sp, #0x2ac]
    36fa0: 00f05a83         beq.w    #0x37658  ; RGXKickCDM+0x6dc
    36fa4: 8b46             mov      fp, r1
    36fa6: 0029             cmp      r1, #0  ; vsnprintf@LIBC
    36fa8: 00f06483         beq.w    #0x37674  ; RGXKickCDM+0x6f8
    36fac: dbf80000         ldr.w    r0, [fp]
    36fb0: 0028             cmp      r0, #0  ; vsnprintf@LIBC
    36fb2: 00f06d83         beq.w    #0x37690  ; RGXKickCDM+0x714
    36fb6: 2046             mov      r0, r4
    36fb8: 0121             movs     r1, #1  ; vsnprintf@LIBC+0x1
    36fba: 9846             mov      r8, r3
    36fbc: f1f746fd         bl       #0x28a4c  ; PVRSRVGetClientEventFilter
    36fc0: 8007             lsls     r0, r0, #0x1e  ; vsnprintf@LIBC+0x1e
    36fc2: 0dd5             bpl      #0x36fe0  ; RGXKickCDM+0x64
    36fc4: 0020             movs     r0, #0  ; vsnprintf@LIBC
    36fc6: 0421             movs     r1, #4  ; vsnprintf@LIBC+0x4
    36fc8: cde95000         strd     r0, r0, [sp, #0x140]
    36fcc: 4eaa             add      r2, sp, #0x138  ; vsnprintf@LIBC+0x138
    36fce: dbf81000         ldr.w    r0, [fp, #0x10]
    36fd2: 1023             movs     r3, #0x10  ; vsnprintf@LIBC+0x10
    36fd4: cde94e10         strd     r1, r0, [sp, #0x138]
    36fd8: 2046             mov      r0, r4
    36fda: 0121             movs     r1, #1  ; vsnprintf@LIBC+0x1
    36fdc: f1f724fc         bl       #0x28828  ; PVRSRVWriteClientEvent
    36fe0: dbf800a0         ldr.w    sl, [fp]
    36fe4: 4ff4fc63         mov.w    r3, #0x7e0  ; vsnprintf@LIBC+0x7e0
    36fe8: dbf81800         ldr.w    r0, [fp, #0x18]
    36fec: 4ff40035         mov.w    r5, #0x20000  ; vsnprintf@LIBC+0x20000
    36ff0: 1194             str      r4, [sp, #0x44]
    36ff2: 9af82c20         ldrb.w   r2, [sl, #0x2c]
    36ff6: daf82810         ldr.w    r1, [sl, #0x28]
    36ffa: 21f00f01         bic      r1, r1, #0xf  ; vsnprintf@LIBC+0xf
    36ffe: c0e90612         strd     r1, r2, [r0, #0x18]
    37002: dbf80c00         ldr.w    r0, [fp, #0xc]
    37006: dbf81810         ldr.w    r1, [fp, #0x18]
    3700a: 9af83060         ldrb.w   r6, [sl, #0x30]
    3700e: daf81821         ldr.w    r2, [sl, #0x118]
    37012: 03ebc010         add.w    r0, r3, r0, lsl #7
    37016: 4ff60003         movw     r3, #0xf800  ; vsnprintf@LIBC+0xf800
    3701a: 002e             cmp      r6, #0  ; vsnprintf@LIBC
    3701c: c0f20f03         movt     r3, #0xf  ; vsnprintf@LIBC+0xf
    37020: 08bf             it       eq
    37022: 00ea0305         andeq.w  r5, r0, r3
    37026: 45ea0200         orr.w    r0, r5, r2
    3702a: 4862             str      r0, [r1, #0x24]
    3702c: dbf81000         ldr.w    r0, [fp, #0x10]
    37030: 0025             movs     r5, #0  ; vsnprintf@LIBC
    37032: dbe90196         ldrd     sb, r6, [fp, #4]
    37036: b8f1000f         cmp.w    r8, #0  ; vsnprintf@LIBC
    3703a: 1890             str      r0, [sp, #0x60]
    3703c: dbf81400         ldr.w    r0, [fp, #0x14]
    37040: 1790             str      r0, [sp, #0x5c]
    37042: dbf81800         ldr.w    r0, [fp, #0x18]
    37046: 1690             str      r0, [sp, #0x58]
    37048: 4d95             str      r5, [sp, #0x134]
    3704a: 8df88c52         strb.w   r5, [sp, #0x28c]
    3704e: 0dd0             beq      #0x3706c  ; RGXKickCDM+0xf0
    37050: 4046             mov      r0, r8
    37052: 2021             movs     r1, #0x20  ; vsnprintf@LIBC+0x20
    37054: 2af0a4ec         blx      #0x619a0  ; PVRSRVDMABufReleaseDevMemExt+0x4374
    37058: 0446             mov      r4, r0
    3705a: a3a8             add      r0, sp, #0x28c  ; vsnprintf@LIBC+0x28c
    3705c: 4146             mov      r1, r8
    3705e: 2246             mov      r2, r4
    37060: 2af03eec         blx      #0x618e0  ; PVRSRVDMABufReleaseDevMemExt+0x42b4
    37064: 202c             cmp      r4, #0x20  ; vsnprintf@LIBC+0x20
    37066: 08bf             it       eq
    37068: 1f24             moveq    r4, #0x1f  ; vsnprintf@LIBC+0x1f
    3706a: 0555             strb     r5, [r0, r4]
    3706c: b34a             ldr      r2, [pc, #0x2cc]
    3706e: 4dab             add      r3, sp, #0x134  ; vsnprintf@LIBC+0x134
    37070: 4846             mov      r0, sb
    37072: 3146             mov      r1, r6
    37074: 7a44             add      r2, pc
    37076: fff79bf8         bl       #0x361b0  ; PVRSRVGetTFBCLossyGroup+0x48
    3707a: 10b1             cbz      r0, #0x37082  ; RGXKickCDM+0x106
    3707c: 119e             ldr      r6, [sp, #0x44]
    3707e: 8146             mov      sb, r0
    37080: 9fe2             b        #0x375c2  ; RGXKickCDM+0x646
    37082: cdf834a0         str.w    sl, [sp, #0x34]
    37086: ddf834a1         ldr.w    sl, [sp, #0x134]
    3708a: baf1000f         cmp.w    sl, #0  ; vsnprintf@LIBC
    3708e: 11d1             bne      #0x370b4  ; RGXKickCDM+0x138
    37090: ab49             ldr      r1, [pc, #0x2ac]
    37092: 40f23b36         movw     r6, #0x33b  ; vsnprintf@LIBC+0x33b
    37096: ab4b             ldr      r3, [pc, #0x2ac]
    37098: ab48             ldr      r0, [pc, #0x2ac]
    3709a: 7944             add      r1, pc
    3709c: ab4a             ldr      r2, [pc, #0x2ac]
    3709e: 7b44             add      r3, pc
    370a0: 7844             add      r0, pc
    370a2: cde90006         strd     r0, r6, [sp]
    370a6: 7a44             add      r2, pc
    370a8: 0292             str      r2, [sp, #8]
    370aa: 0120             movs     r0, #1  ; vsnprintf@LIBC+0x1
    370ac: 40f23b32         movw     r2, #0x33b  ; vsnprintf@LIBC+0x33b
    370b0: 1df08afd         bl       #0x54bc8  ; PVRSRVDebugPrintf
    370b4: daf80890         ldr.w    sb, [sl, #8]
    370b8: daf82000         ldr.w    r0, [sl, #0x20]
    370bc: 09eb0006         add.w    r6, sb, r0
    370c0: 4c96             str      r6, [sp, #0x130]
    370c2: b500             lsls     r5, r6, #2  ; vsnprintf@LIBC+0x2
    370c4: 2846             mov      r0, r5
    370c6: 2af01cec         blx      #0x61900  ; PVRSRVDMABufReleaseDevMemExt+0x42d4
    370ca: 8046             mov      r8, r0
    370cc: 2846             mov      r0, r5
    370ce: 2af018ec         blx      #0x61900  ; PVRSRVDMABufReleaseDevMemExt+0x42d4
    370d2: 0446             mov      r4, r0
    370d4: 2846             mov      r0, r5
    370d6: 2af014ec         blx      #0x61900  ; PVRSRVDMABufReleaseDevMemExt+0x42d4
    370da: daf80010         ldr.w    r1, [sl]
    370de: 4caa             add      r2, sp, #0x130  ; vsnprintf@LIBC+0x130
    370e0: cde91404         strd     r0, r4, [sp, #0x50]
    370e4: 4b46             mov      r3, sb
    370e6: cde90062         strd     r6, r2, [sp]
    370ea: 0022             movs     r2, #0  ; vsnprintf@LIBC
    370ec: 0490             str      r0, [sp, #0x10]
    370ee: 5046             mov      r0, sl
    370f0: cde90284         strd     r8, r4, [sp, #8]
    370f4: 0025             movs     r5, #0  ; vsnprintf@LIBC
    370f6: 09f0c9ff         bl       #0x4108c  ; RGXGetSizeInTilesFromRenderTarget+0x12c
    370fa: cdf84880         str.w    r8, [sp, #0x48]
    370fe: 90b1             cbz      r0, #0x37126  ; RGXKickCDM+0x1aa
    37100: 9349             ldr      r1, [pc, #0x24c]
    37102: 8146             mov      sb, r0
    37104: 934b             ldr      r3, [pc, #0x24c]
    37106: 40f24d32         movw     r2, #0x34d  ; vsnprintf@LIBC+0x34d
    3710a: 9348             ldr      r0, [pc, #0x24c]
    3710c: 7944             add      r1, pc
    3710e: 7b44             add      r3, pc
    37110: 7844             add      r0, pc
    37112: 0090             str      r0, [sp]
    37114: 0220             movs     r0, #2  ; vsnprintf@LIBC+0x2
    37116: 1df057fd         bl       #0x54bc8  ; PVRSRVDebugPrintf
    3711a: 4ff0ff38         mov.w    r8, #-1
    3711e: 119e             ldr      r6, [sp, #0x44]
    37120: dde91345         ldrd     r4, r5, [sp, #0x4c]
    37124: 2be2             b        #0x3757e  ; RGXKickCDM+0x602
    37126: 4ea8             add      r0, sp, #0x138  ; vsnprintf@LIBC+0x138
    37128: cdf830a0         str.w    sl, [sp, #0x30]
    3712c: 5c30             adds     r0, #0x5c  ; vsnprintf@LIBC+0x5c
    3712e: 0e90             str      r0, [sp, #0x38]
    37130: 08f13800         add.w    r0, r8, #0x38  ; vsnprintf@LIBC+0x38
    37134: 0590             str      r0, [sp, #0x14]
    37136: 08f13000         add.w    r0, r8, #0x30  ; vsnprintf@LIBC+0x30
    3713a: 0690             str      r0, [sp, #0x18]
    3713c: 08f12800         add.w    r0, r8, #0x28  ; vsnprintf@LIBC+0x28
    37140: 0790             str      r0, [sp, #0x1c]
    37142: 08f12000         add.w    r0, r8, #0x20  ; vsnprintf@LIBC+0x20
    37146: 0890             str      r0, [sp, #0x20]
    37148: 08f11800         add.w    r0, r8, #0x18  ; vsnprintf@LIBC+0x18
    3714c: 0990             str      r0, [sp, #0x24]
    3714e: 08f11000         add.w    r0, r8, #0x10  ; vsnprintf@LIBC+0x10
    37152: 0a90             str      r0, [sp, #0x28]
    37154: 08f10800         add.w    r0, r8, #8  ; vsnprintf@LIBC+0x8
    37158: 0b90             str      r0, [sp, #0x2c]
    3715a: 8ea8             add      r0, sp, #0x238  ; vsnprintf@LIBC+0x238
    3715c: ddf83081         ldr.w    r8, [sp, #0x130]
    37160: 3c30             adds     r0, #0x3c  ; vsnprintf@LIBC+0x3c
    37162: 0f90             str      r0, [sp, #0x3c]
    37164: 1198             ldr      r0, [sp, #0x44]
    37166: 80ef5080         vmov.i32 q4, #0  ; vsnprintf@LIBC
    3716a: 139c             ldr      r4, [sp, #0x4c]
    3716c: ddf834a0         ldr.w    sl, [sp, #0x34]
    37170: 0068             ldr      r0, [r0]
    37172: 1990             str      r0, [sp, #0x64]
    37174: 4ff0ff30         mov.w    r0, #-1
    37178: 1090             str      r0, [sp, #0x40]
    3717a: 002c             cmp      r4, #0  ; vsnprintf@LIBC
    3717c: 14bf             ite      ne
    3717e: daf80c91         ldrne.w  sb, [sl, #0x10c]
    37182: 4ff0ff39         moveq.w  sb, #-1
    37186: 1998             ldr      r0, [sp, #0x64]
    37188: daf80060         ldr.w    r6, [sl]
    3718c: 007b             ldrb     r0, [r0, #0xc]
    3718e: 2028             cmp      r0, #0x20  ; vsnprintf@LIBC+0x20
    37190: 18bf             it       ne
    37192: 4028             cmpne    r0, #0x40  ; vsnprintf@LIBC+0x40
    37194: 17d1             bne      #0x371c6  ; RGXKickCDM+0x24a
    37196: 4028             cmp      r0, #0x40  ; vsnprintf@LIBC+0x40
    37198: 29d1             bne      #0x371ee  ; RGXKickCDM+0x272
    3719a: 2520             movs     r0, #0x25  ; vsnprintf@LIBC+0x25
    3719c: a190             str      r0, [sp, #0x284]
    3719e: 5feac800         lsls.w   r0, r8, #3  ; vsnprintf@LIBC+0x3
    371a2: 5ad0             beq      #0x3725a  ; RGXKickCDM+0x2de
    371a4: 2af0aceb         blx      #0x61900  ; PVRSRVDMABufReleaseDevMemExt+0x42d4
    371a8: 0446             mov      r4, r0
    371aa: 0028             cmp      r0, #0  ; vsnprintf@LIBC
    371ac: 56d1             bne      #0x3725c  ; RGXKickCDM+0x2e0
    371ae: 6b49             ldr      r1, [pc, #0x1ac]
    371b0: 0220             movs     r0, #2  ; vsnprintf@LIBC+0x2
    371b2: 6b4b             ldr      r3, [pc, #0x1ac]
    371b4: 40f26622         movw     r2, #0x266  ; vsnprintf@LIBC+0x266
    371b8: 7944             add      r1, pc
    371ba: 7b44             add      r3, pc
    371bc: 1df004fd         bl       #0x54bc8  ; PVRSRVDebugPrintf
    371c0: 0120             movs     r0, #1  ; vsnprintf@LIBC+0x1
    371c2: a190             str      r0, [sp, #0x284]
    371c4: b1e0             b        #0x3732a  ; RGXKickCDM+0x3ae
    371c6: 6749             ldr      r1, [pc, #0x19c]
    371c8: 674b             ldr      r3, [pc, #0x19c]
    371ca: 6848             ldr      r0, [pc, #0x1a0]
    371cc: 7944             add      r1, pc
    371ce: 684a             ldr      r2, [pc, #0x1a0]
    371d0: 7b44             add      r3, pc
    371d2: 7844             add      r0, pc
    371d4: 0090             str      r0, [sp]
    371d6: 7a44             add      r2, pc
    371d8: 5420             movs     r0, #0x54  ; vsnprintf@LIBC+0x54
    371da: cde90102         strd     r0, r2, [sp, #4]
    371de: 0120             movs     r0, #1  ; vsnprintf@LIBC+0x1
    371e0: 5422             movs     r2, #0x54  ; vsnprintf@LIBC+0x54
    371e2: 1df0f1fc         bl       #0x54bc8  ; PVRSRVDebugPrintf
    371e6: 1998             ldr      r0, [sp, #0x64]
    371e8: 007b             ldrb     r0, [r0, #0xc]
    371ea: 4028             cmp      r0, #0x40  ; vsnprintf@LIBC+0x40
    371ec: d5d0             beq      #0x3719a  ; RGXKickCDM+0x21e
    371ee: 0f98             ldr      r0, [sp, #0x3c]
    371f0: 8eab             add      r3, sp, #0x238  ; vsnprintf@LIBC+0x238
    371f2: 8121             movs     r1, #0x81  ; vsnprintf@LIBC+0x81
    371f4: 0522             movs     r2, #5  ; vsnprintf@LIBC+0x5
    371f6: cde98e55         strd     r5, r5, [sp, #0x238]
    371fa: 00f98f8a         vst1.32  {d8, d9}, [r0]
    371fe: a3a8             add      r0, sp, #0x28c  ; vsnprintf@LIBC+0x28c
    37200: 9590             str      r0, [sp, #0x254]
    37202: 2aa8             add      r0, sp, #0xa8  ; vsnprintf@LIBC+0xa8
    37204: 9790             str      r0, [sp, #0x25c]
    37206: 3ba8             add      r0, sp, #0xec  ; vsnprintf@LIBC+0xec
    37208: 9390             str      r0, [sp, #0x24c]
    3720a: 2520             movs     r0, #0x25  ; vsnprintf@LIBC+0x25
    3720c: 8c90             str      r0, [sp, #0x230]
    3720e: 1298             ldr      r0, [sp, #0x48]
    37210: 9690             str      r0, [sp, #0x258]
    37212: 1798             ldr      r0, [sp, #0x5c]
    37214: 9890             str      r0, [sp, #0x260]
    37216: 1498             ldr      r0, [sp, #0x50]
    37218: 9290             str      r0, [sp, #0x248]
    3721a: 1598             ldr      r0, [sp, #0x54]
    3721c: 9190             str      r0, [sp, #0x244]
    3721e: 3020             movs     r0, #0x30  ; vsnprintf@LIBC+0x30
    37220: 9b90             str      r0, [sp, #0x26c]
    37222: 1898             ldr      r0, [sp, #0x60]
    37224: 9c90             str      r0, [sp, #0x270]
    37226: 1698             ldr      r0, [sp, #0x58]
    37228: 9490             str      r0, [sp, #0x250]
    3722a: 4c20             movs     r0, #0x4c  ; vsnprintf@LIBC+0x4c
    3722c: 0090             str      r0, [sp]
    3722e: 8ca8             add      r0, sp, #0x230  ; vsnprintf@LIBC+0x230
    37230: 0190             str      r0, [sp, #4]
    37232: 0820             movs     r0, #8  ; vsnprintf@LIBC+0x8
    37234: 0290             str      r0, [sp, #8]
    37236: 1998             ldr      r0, [sp, #0x64]
    37238: cdf86882         str.w    r8, [sp, #0x268]
    3723c: 9096             str      r6, [sp, #0x240]
    3723e: cdf86492         str.w    sb, [sp, #0x264]
    37242: 1df005fc         bl       #0x54a50  ; PVRSRVIsKernel64Bit+0x1ac
    37246: 0028             cmp      r0, #0  ; vsnprintf@LIBC
    37248: 40f07c81         bne.w    #0x37544  ; RGXKickCDM+0x5c8
    3724c: dde98c90         ldrd     sb, r0, [sp, #0x230]
    37250: 1090             str      r0, [sp, #0x40]
    37252: b9f1190f         cmp.w    sb, #0x19  ; vsnprintf@LIBC+0x19
    37256: 90d0             beq      #0x3717a  ; RGXKickCDM+0x1fe
    37258: 11e1             b        #0x3747e  ; RGXKickCDM+0x502
    3725a: 0024             movs     r4, #0  ; vsnprintf@LIBC
    3725c: a8f10100         sub.w    r0, r8, #1  ; vsnprintf@LIBC+0x1
    37260: 1028             cmp      r0, #0x10  ; vsnprintf@LIBC+0x10
    37262: 1fd8             bhi      #0x372a4  ; RGXKickCDM+0x328
    37264: b8f1020f         cmp.w    r8, #2  ; vsnprintf@LIBC+0x2
    37268: 09d3             blo      #0x3727e  ; RGXKickCDM+0x302
    3726a: 1299             ldr      r1, [sp, #0x48]
    3726c: 01eb8800         add.w    r0, r1, r8, lsl #2
    37270: 8442             cmp      r4, r0
    37272: 80f08380         bhs.w    #0x3737c  ; RGXKickCDM+0x400
    37276: 04ebc800         add.w    r0, r4, r8, lsl #3
    3727a: 8842             cmp      r0, r1
    3727c: 7ed9             bls      #0x3737c  ; RGXKickCDM+0x400
    3727e: 0020             movs     r0, #0  ; vsnprintf@LIBC
    37280: 1299             ldr      r1, [sp, #0x48]
    37282: a8eb0002         sub.w    r2, r8, r0
    37286: 01eb8001         add.w    r1, r1, r0, lsl #2
    3728a: c000             lsls     r0, r0, #3  ; vsnprintf@LIBC+0x3
    3728c: 51f8043b         ldr      r3, [r1], #4  ; vsnprintf@LIBC+0x4
    37290: 013a             subs     r2, #1  ; vsnprintf@LIBC+0x1
    37292: 2350             str      r3, [r4, r0]
    37294: 04eb0003         add.w    r3, r4, r0
    37298: 00f10800         add.w    r0, r0, #8  ; vsnprintf@LIBC+0x8
    3729c: 5d60             str      r5, [r3, #4]
    3729e: f5d1             bne      #0x3728c  ; RGXKickCDM+0x310
    372a0: 2146             mov      r1, r4
    372a2: 00e0             b        #0x372a6  ; RGXKickCDM+0x32a
    372a4: 0021             movs     r1, #0  ; vsnprintf@LIBC
    372a6: 0e98             ldr      r0, [sp, #0x38]
    372a8: 4eab             add      r3, sp, #0x138  ; vsnprintf@LIBC+0x138
    372aa: cde95c15         strd     r1, r5, [sp, #0x170]
    372ae: 8121             movs     r1, #0x81  ; vsnprintf@LIBC+0x81
    372b0: 0522             movs     r2, #5  ; vsnprintf@LIBC+0x5
    372b2: cde95065         strd     r6, r5, [sp, #0x140]
    372b6: 00f98f8a         vst1.32  {d8, d9}, [r0]
    372ba: a3a8             add      r0, sp, #0x28c  ; vsnprintf@LIBC+0x28c
    372bc: 5a90             str      r0, [sp, #0x168]
    372be: 3ba8             add      r0, sp, #0xec  ; vsnprintf@LIBC+0xec
    372c0: 5b95             str      r5, [sp, #0x16c]
    372c2: cde95550         strd     r5, r0, [sp, #0x154]
    372c6: 1498             ldr      r0, [sp, #0x50]
    372c8: 5995             str      r5, [sp, #0x164]
    372ca: cde95e55         strd     r5, r5, [sp, #0x178]
    372ce: cde95350         strd     r5, r0, [sp, #0x14c]
    372d2: 1598             ldr      r0, [sp, #0x54]
    372d4: 5290             str      r0, [sp, #0x148]
    372d6: 1698             ldr      r0, [sp, #0x58]
    372d8: cde94e55         strd     r5, r5, [sp, #0x138]
    372dc: cde96198         strd     sb, r8, [sp, #0x184]
    372e0: cde95750         strd     r5, r0, [sp, #0x15c]
    372e4: 1798             ldr      r0, [sp, #0x5c]
    372e6: 6090             str      r0, [sp, #0x180]
    372e8: 3020             movs     r0, #0x30  ; vsnprintf@LIBC+0x30
    372ea: 6390             str      r0, [sp, #0x18c]
    372ec: 1898             ldr      r0, [sp, #0x60]
    372ee: 6490             str      r0, [sp, #0x190]
    372f0: 6c20             movs     r0, #0x6c  ; vsnprintf@LIBC+0x6c
    372f2: 0090             str      r0, [sp]
    372f4: a1a8             add      r0, sp, #0x284  ; vsnprintf@LIBC+0x284
    372f6: 0190             str      r0, [sp, #4]
    372f8: 0820             movs     r0, #8  ; vsnprintf@LIBC+0x8
    372fa: 0290             str      r0, [sp, #8]
    372fc: 1998             ldr      r0, [sp, #0x64]
    372fe: 1df0a7fb         bl       #0x54a50  ; PVRSRVIsKernel64Bit+0x1ac
    37302: 58b1             cbz      r0, #0x3731c  ; RGXKickCDM+0x3a0
    37304: 1b49             ldr      r1, [pc, #0x6c]
    37306: 0220             movs     r0, #2  ; vsnprintf@LIBC+0x2
    37308: 1b4b             ldr      r3, [pc, #0x6c]
    3730a: 40f29a22         movw     r2, #0x29a  ; vsnprintf@LIBC+0x29a
    3730e: 7944             add      r1, pc
    37310: 7b44             add      r3, pc
    37312: 1df059fc         bl       #0x54bc8  ; PVRSRVDebugPrintf
    37316: 2520             movs     r0, #0x25  ; vsnprintf@LIBC+0x25
    37318: a190             str      r0, [sp, #0x284]
    3731a: 01e0             b        #0x37320  ; RGXKickCDM+0x3a4
    3731c: a298             ldr      r0, [sp, #0x288]
    3731e: 1090             str      r0, [sp, #0x40]
    37320: 002c             cmp      r4, #0  ; vsnprintf@LIBC
    37322: 1cbf             itt      ne
    37324: 2046             movne    r0, r4
    37326: 2af0e4ea         blxne    #0x618f0  ; PVRSRVDMABufReleaseDevMemExt+0x42c4
    3732a: ddf88492         ldr.w    sb, [sp, #0x284]
    3732e: 139c             ldr      r4, [sp, #0x4c]
    37330: b9f1190f         cmp.w    sb, #0x19  ; vsnprintf@LIBC+0x19
    37334: 3ff421af         beq.w    #0x3717a  ; RGXKickCDM+0x1fe
    37338: a1e0             b        #0x3747e  ; RGXKickCDM+0x502
    3733a: 00bf             nop      
    3733c: 81d3             blo      #0x37242  ; RGXKickCDM+0x2c6
