# thumb=True start=0x36760 size=2076
    36760: f0b5             push     {r4, r5, r6, r7, lr}
    36762: 03af             add      r7, sp, #0xc  ; vsnprintf@LIBC+0xc
    36764: 2de9000f         push.w   {r8, sb, sl, fp}
    36768: d9b0             sub      sp, #0x164  ; vsnprintf@LIBC+0x164
    3676a: 8346             mov      fp, r0
    3676c: 0020             movs     r0, #0  ; vsnprintf@LIBC
    3676e: bbf1000f         cmp.w    fp, #0  ; vsnprintf@LIBC
    36772: cde91232         strd     r3, r2, [sp, #0x48]
    36776: 8df83700         strb.w   r0, [sp, #0x37]
    3677a: 00f01a83         beq.w    #0x36db2  ; RGXCreateComputeContextCCB+0x652
    3677e: 8946             mov      sb, r1
    36780: 0029             cmp      r1, #0  ; vsnprintf@LIBC
    36782: 00f02483         beq.w    #0x36dce  ; RGXCreateComputeContextCCB+0x66e
    36786: d7f80880         ldr.w    r8, [r7, #8]
    3678a: b8f1000f         cmp.w    r8, #0  ; vsnprintf@LIBC
    3678e: 00f02c83         beq.w    #0x36dea  ; RGXCreateComputeContextCCB+0x68a
    36792: d9f81000         ldr.w    r0, [sb, #0x10]
    36796: 0028             cmp      r0, #0  ; vsnprintf@LIBC
    36798: 00f03583         beq.w    #0x36e06  ; RGXCreateComputeContextCCB+0x6a6
    3679c: 0120             movs     r0, #1  ; vsnprintf@LIBC+0x1
    3679e: 4ff49471         mov.w    r1, #0x128  ; vsnprintf@LIBC+0x128
    367a2: 1c46             mov      r4, r3
    367a4: 1646             mov      r6, r2
    367a6: 2bf0f4e8         blx      #0x61990  ; PVRSRVDMABufReleaseDevMemExt+0x4364
    367aa: 0028             cmp      r0, #0  ; vsnprintf@LIBC
    367ac: 61d0             beq      #0x36872  ; RGXCreateComputeContextCCB+0x112
    367ae: 10aa             add      r2, sp, #0x40  ; vsnprintf@LIBC+0x40
    367b0: 8246             mov      sl, r0
    367b2: 0720             movs     r0, #7  ; vsnprintf@LIBC+0x7
    367b4: 1df0eefb         bl       #0x53f94  ; PVRSRVCreateAppHintState
    367b8: 9949             ldr      r1, [pc, #0x264]
    367ba: 4ff0ff32         mov.w    r2, #-1
    367be: 1098             ldr      r0, [sp, #0x40]
    367c0: 0fab             add      r3, sp, #0x3c  ; vsnprintf@LIBC+0x3c
    367c2: 0f92             str      r2, [sp, #0x3c]
    367c4: 0eaa             add      r2, sp, #0x38  ; vsnprintf@LIBC+0x38
    367c6: 7944             add      r1, pc
    367c8: 0092             str      r2, [sp]
    367ca: 0322             movs     r2, #3  ; vsnprintf@LIBC+0x3
    367cc: 1df060fe         bl       #0x54490  ; PVRSRVGetAppHint
    367d0: d9f81020         ldr.w    r2, [sb, #0x10]
    367d4: 0df13705         add.w    r5, sp, #0x37  ; vsnprintf@LIBC+0x37
    367d8: 0e9b             ldr      r3, [sp, #0x38]
    367da: 9249             ldr      r1, [pc, #0x248]
    367dc: 1098             ldr      r0, [sp, #0x40]
    367de: 9342             cmp      r3, r2
    367e0: 38bf             it       lo
    367e2: 1a46             movlo    r2, r3
    367e4: 0e92             str      r2, [sp, #0x38]
    367e6: 0af13002         add.w    r2, sl, #0x30  ; vsnprintf@LIBC+0x30
    367ea: 7944             add      r1, pc
    367ec: 0092             str      r2, [sp]
    367ee: 0622             movs     r2, #6  ; vsnprintf@LIBC+0x6
    367f0: 2b46             mov      r3, r5
    367f2: 1df04dfe         bl       #0x54490  ; PVRSRVGetAppHint
    367f6: 1098             ldr      r0, [sp, #0x40]
    367f8: 0af58472         add.w    r2, sl, #0x108  ; vsnprintf@LIBC+0x108
    367fc: 8a49             ldr      r1, [pc, #0x228]
    367fe: 2b46             mov      r3, r5
    36800: 0092             str      r2, [sp]
    36802: 0622             movs     r2, #6  ; vsnprintf@LIBC+0x6
    36804: 7944             add      r1, pc
    36806: 1df043fe         bl       #0x54490  ; PVRSRVGetAppHint
    3680a: eeb3             cbz      r6, #0x36888  ; RGXCreateComputeContextCCB+0x128
    3680c: 002c             cmp      r4, #0  ; vsnprintf@LIBC
    3680e: 48d0             beq      #0x368a2  ; RGXCreateComputeContextCCB+0x142
    36810: 8649             ldr      r1, [pc, #0x218]
    36812: 14aa             add      r2, sp, #0x50  ; vsnprintf@LIBC+0x50
    36814: 1098             ldr      r0, [sp, #0x40]
    36816: 0df13703         add.w    r3, sp, #0x37  ; vsnprintf@LIBC+0x37
    3681a: 7944             add      r1, pc
    3681c: 0092             str      r2, [sp]
    3681e: 0622             movs     r2, #6  ; vsnprintf@LIBC+0x6
    36820: 1df036fe         bl       #0x54490  ; PVRSRVGetAppHint
    36824: 9df85000         ldrb.w   r0, [sp, #0x50]
    36828: 0a22             movs     r2, #0xa  ; vsnprintf@LIBC+0xa
    3682a: 0fab             add      r3, sp, #0x3c  ; vsnprintf@LIBC+0x3c
    3682c: 0028             cmp      r0, #0  ; vsnprintf@LIBC
    3682e: 1cbf             itt      ne
    36830: 4ff0ff30         movne.w  r0, #-1
    36834: c9f80c00         strne.w  r0, [sb, #0xc]
    36838: 7d49             ldr      r1, [pc, #0x1f4]
    3683a: 1098             ldr      r0, [sp, #0x40]
    3683c: 0f92             str      r2, [sp, #0x3c]
    3683e: 0af59072         add.w    r2, sl, #0x120  ; vsnprintf@LIBC+0x120
    36842: 7944             add      r1, pc
    36844: 0092             str      r2, [sp]
    36846: 0322             movs     r2, #3  ; vsnprintf@LIBC+0x3
    36848: 1df022fe         bl       #0x54490  ; PVRSRVGetAppHint
    3684c: 1099             ldr      r1, [sp, #0x40]
    3684e: 1df0dbfd         bl       #0x54408  ; PVRSRVFreeAppHintState
    36852: 0af11c01         add.w    r1, sl, #0x1c  ; vsnprintf@LIBC+0x1c
    36856: 5846             mov      r0, fp
    36858: fef75efd         bl       #0x35318  ; PVRSRVAcquireGlobalEventHandle
    3685c: 68b3             cbz      r0, #0x368ba  ; RGXCreateComputeContextCCB+0x15a
    3685e: 7549             ldr      r1, [pc, #0x1d4]
    36860: 0446             mov      r4, r0
    36862: 754b             ldr      r3, [pc, #0x1d4]
    36864: 40f2cd12         movw     r2, #0x1cd  ; vsnprintf@LIBC+0x1cd
    36868: 7944             add      r1, pc
    3686a: 0090             str      r0, [sp]
    3686c: 7b44             add      r3, pc
    3686e: 0220             movs     r0, #2  ; vsnprintf@LIBC+0x2
    36870: bde0             b        #0x369ee  ; RGXCreateComputeContextCCB+0x28e
    36872: 7249             ldr      r1, [pc, #0x1c8]
    36874: 0220             movs     r0, #2  ; vsnprintf@LIBC+0x2
    36876: 724b             ldr      r3, [pc, #0x1c8]
    36878: 40f29112         movw     r2, #0x191  ; vsnprintf@LIBC+0x191
    3687c: 7944             add      r1, pc
    3687e: 7b44             add      r3, pc
    36880: 1ef0a2f9         bl       #0x54bc8  ; PVRSRVDebugPrintf
    36884: 0124             movs     r4, #1  ; vsnprintf@LIBC+0x1
    36886: c3e0             b        #0x36a10  ; RGXCreateComputeContextCCB+0x2b0
    36888: 6e49             ldr      r1, [pc, #0x1b8]
    3688a: 0022             movs     r2, #0  ; vsnprintf@LIBC
    3688c: 1098             ldr      r0, [sp, #0x40]
    3688e: 0fab             add      r3, sp, #0x3c  ; vsnprintf@LIBC+0x3c
    36890: 0f92             str      r2, [sp, #0x3c]
    36892: 13aa             add      r2, sp, #0x4c  ; vsnprintf@LIBC+0x4c
    36894: 7944             add      r1, pc
    36896: 0092             str      r2, [sp]
    36898: 0322             movs     r2, #3  ; vsnprintf@LIBC+0x3
    3689a: 1df0f9fd         bl       #0x54490  ; PVRSRVGetAppHint
    3689e: 002c             cmp      r4, #0  ; vsnprintf@LIBC
    368a0: b6d1             bne      #0x36810  ; RGXCreateComputeContextCCB+0xb0
    368a2: 6949             ldr      r1, [pc, #0x1a4]
    368a4: 0022             movs     r2, #0  ; vsnprintf@LIBC
    368a6: 1098             ldr      r0, [sp, #0x40]
    368a8: 0fab             add      r3, sp, #0x3c  ; vsnprintf@LIBC+0x3c
    368aa: 0f92             str      r2, [sp, #0x3c]
    368ac: 12aa             add      r2, sp, #0x48  ; vsnprintf@LIBC+0x48
    368ae: 7944             add      r1, pc
    368b0: 0092             str      r2, [sp]
    368b2: 0322             movs     r2, #3  ; vsnprintf@LIBC+0x3
    368b4: 1df0ecfd         bl       #0x54490  ; PVRSRVGetAppHint
    368b8: aae7             b        #0x36810  ; RGXCreateComputeContextCCB+0xb0
    368ba: 4320             movs     r0, #0x43  ; vsnprintf@LIBC+0x43
    368bc: 0af58876         add.w    r6, sl, #0x110  ; vsnprintf@LIBC+0x110
    368c0: 8af81001         strb.w   r0, [sl, #0x110]
    368c4: 0022             movs     r2, #0  ; vsnprintf@LIBC
    368c6: 99f81400         ldrb.w   r0, [sb, #0x14]
    368ca: 4ff0ff35         mov.w    r5, #-1
    368ce: d9f80810         ldr.w    r1, [sb, #8]
    368d2: 8af81101         strb.w   r0, [sl, #0x111]
    368d6: 14a8             add      r0, sp, #0x50  ; vsnprintf@LIBC+0x50
    368d8: 8af81221         strb.w   r2, [sl, #0x112]
    368dc: 3246             mov      r2, r6
    368de: caf80810         str.w    r1, [sl, #8]
    368e2: 0021             movs     r1, #0  ; vsnprintf@LIBC
    368e4: caf80c51         str.w    r5, [sl, #0x10c]
    368e8: 26f0a2fe         bl       #0x5d630  ; PVRSRVDMABufReleaseDevMemExt+0x4
    368ec: 0446             mov      r4, r0
    368ee: 002c             cmp      r4, #0  ; vsnprintf@LIBC
    368f0: 1498             ldr      r0, [sp, #0x50]
    368f2: 18bf             it       ne
    368f4: 2846             movne    r0, r5
    368f6: caf80c01         str.w    r0, [sl, #0x10c]
    368fa: 07d0             beq      #0x3690c  ; RGXCreateComputeContextCCB+0x1ac
    368fc: b4f5ba7f         cmp.w    r4, #0x174  ; vsnprintf@LIBC+0x174
    36900: 65d8             bhi      #0x369ce  ; RGXCreateComputeContextCCB+0x26e
    36902: 5248             ldr      r0, [pc, #0x148]
    36904: 7844             add      r0, pc
    36906: 50f82400         ldr.w    r0, [r0, r4, lsl #2]
    3690a: 62e0             b        #0x369d2  ; RGXCreateComputeContextCCB+0x272
    3690c: 5846             mov      r0, fp
    3690e: 0121             movs     r1, #1  ; vsnprintf@LIBC+0x1
    36910: 0124             movs     r4, #1  ; vsnprintf@LIBC+0x1
    36912: f2f79bf8         bl       #0x28a4c  ; PVRSRVGetClientEventFilter
    36916: c006             lsls     r0, r0, #0x1b  ; vsnprintf@LIBC+0x1b
    36918: 16d5             bpl      #0x36948  ; RGXCreateComputeContextCCB+0x1e8
    3691a: 14ad             add      r5, sp, #0x50  ; vsnprintf@LIBC+0x50
    3691c: 3146             mov      r1, r6
    3691e: 05f11400         add.w    r0, r5, #0x14  ; vsnprintf@LIBC+0x14
    36922: 1f22             movs     r2, #0x1f  ; vsnprintf@LIBC+0x1f
    36924: 1494             str      r4, [sp, #0x50]
    36926: 2af0dcef         blx      #0x618e0  ; PVRSRVDMABufReleaseDevMemExt+0x42b4
    3692a: 0020             movs     r0, #0  ; vsnprintf@LIBC
    3692c: 8df88300         strb.w   r0, [sp, #0x83]
    36930: 2bf086e8         blx      #0x61a40  ; PVRSRVDMABufReleaseDevMemExt+0x4414
    36934: daf80c11         ldr.w    r1, [sl, #0x10c]
    36938: 16aa             add      r2, sp, #0x58  ; vsnprintf@LIBC+0x58
    3693a: 13c2             stm      r2!, {r0, r1, r4}
    3693c: 5846             mov      r0, fp
    3693e: 0421             movs     r1, #4  ; vsnprintf@LIBC+0x4
    36940: 2a46             mov      r2, r5
    36942: 4023             movs     r3, #0x40  ; vsnprintf@LIBC+0x40
    36944: f1f770ff         bl       #0x28828  ; PVRSRVWriteClientEvent
    36948: daf80800         ldr.w    r0, [sl, #8]
    3694c: 0af13801         add.w    r1, sl, #0x38  ; vsnprintf@LIBC+0x38
    36950: 0890             str      r0, [sp, #0x20]
    36952: 0b91             str      r1, [sp, #0x2c]
    36954: 0af12001         add.w    r1, sl, #0x20  ; vsnprintf@LIBC+0x20
    36958: 4068             ldr      r0, [r0, #4]
    3695a: cdf830b0         str.w    fp, [sp, #0x30]
    3695e: 0a91             str      r1, [sp, #0x28]
    36960: c568             ldr      r5, [r0, #0xc]
    36962: adb1             cbz      r5, #0x36990  ; RGXCreateComputeContextCCB+0x230
    36964: d0f810b0         ldr.w    fp, [r0, #0x10]
    36968: 394c             ldr      r4, [pc, #0xe4]
    3696a: 7c44             add      r4, pc
    3696c: dbf80080         ldr.w    r8, [fp]
    36970: d8f80060         ldr.w    r6, [r8]
    36974: 3046             mov      r0, r6
    36976: 2af024ef         blx      #0x617c0  ; PVRSRVDMABufReleaseDevMemExt+0x4194
    3697a: 421c             adds     r2, r0, #1  ; vsnprintf@LIBC+0x1
    3697c: 3046             mov      r0, r6
    3697e: 2146             mov      r1, r4
    36980: 2af026ef         blx      #0x617d0  ; PVRSRVDMABufReleaseDevMemExt+0x41a4
    36984: 0028             cmp      r0, #0  ; vsnprintf@LIBC
    36986: 7bd0             beq      #0x36a80  ; RGXCreateComputeContextCCB+0x320
    36988: 0bf1040b         add.w    fp, fp, #4  ; vsnprintf@LIBC+0x4
    3698c: 013d             subs     r5, #1  ; vsnprintf@LIBC+0x1
    3698e: edd1             bne      #0x3696c  ; RGXCreateComputeContextCCB+0x20c
    36990: 3049             ldr      r1, [pc, #0xc0]
    36992: 4d24             movs     r4, #0x4d  ; vsnprintf@LIBC+0x4d
    36994: 304b             ldr      r3, [pc, #0xc0]
    36996: 0220             movs     r0, #2  ; vsnprintf@LIBC+0x2
    36998: 7944             add      r1, pc
    3699a: 4ff47872         mov.w    r2, #0x3e0  ; vsnprintf@LIBC+0x3e0
    3699e: 7b44             add      r3, pc
    369a0: 0094             str      r4, [sp]
    369a2: 1ef011f9         bl       #0x54bc8  ; PVRSRVDebugPrintf
    369a6: ddf830b0         ldr.w    fp, [sp, #0x30]
    369aa: dde90a12         ldrd     r1, r2, [sp, #0x28]
    369ae: 5846             mov      r0, fp
    369b0: 1bf0defb         bl       #0x52170  ; RGXConfigHWPerfCounters+0x66c
    369b4: 2949             ldr      r1, [pc, #0xa4]
    369b6: 0220             movs     r0, #2  ; vsnprintf@LIBC+0x2
    369b8: 294b             ldr      r3, [pc, #0xa4]
    369ba: 40f2e712         movw     r2, #0x1e7  ; vsnprintf@LIBC+0x1e7
    369be: 7944             add      r1, pc
    369c0: 0094             str      r4, [sp]
    369c2: 7b44             add      r3, pc
    369c4: 1ef000f9         bl       #0x54bc8  ; PVRSRVDebugPrintf
    369c8: d7f80880         ldr.w    r8, [r7, #8]
    369cc: 11e0             b        #0x369f2  ; RGXCreateComputeContextCCB+0x292
    369ce: 2548             ldr      r0, [pc, #0x94]
    369d0: 7844             add      r0, pc
    369d2: 2549             ldr      r1, [pc, #0x94]
    369d4: 254b             ldr      r3, [pc, #0x94]
    369d6: 264a             ldr      r2, [pc, #0x98]
    369d8: 7944             add      r1, pc
    369da: 264d             ldr      r5, [pc, #0x98]
    369dc: 7b44             add      r3, pc
    369de: 7a44             add      r2, pc
    369e0: cde90020         strd     r2, r0, [sp]
    369e4: 7d44             add      r5, pc
    369e6: 0295             str      r5, [sp, #8]
    369e8: 0220             movs     r0, #2  ; vsnprintf@LIBC+0x2
    369ea: 40f2d912         movw     r2, #0x1d9  ; vsnprintf@LIBC+0x1d9
    369ee: 1ef0ebf8         bl       #0x54bc8  ; PVRSRVDebugPrintf
    369f2: 5846             mov      r0, fp
    369f4: 5146             mov      r1, sl
    369f6: fff7b5fd         bl       #0x36564  ; RGXDestroyComputeContext
    369fa: 48b1             cbz      r0, #0x36a10  ; RGXCreateComputeContextCCB+0x2b0
    369fc: 1e49             ldr      r1, [pc, #0x78]
    369fe: 4ff41e72         mov.w    r2, #0x278  ; vsnprintf@LIBC+0x278
    36a02: 1e4b             ldr      r3, [pc, #0x78]
    36a04: 7944             add      r1, pc
    36a06: 0090             str      r0, [sp]
    36a08: 7b44             add      r3, pc
    36a0a: 0220             movs     r0, #2  ; vsnprintf@LIBC+0x2
    36a0c: 1ef0dcf8         bl       #0x54bc8  ; PVRSRVDebugPrintf
    36a10: 0020             movs     r0, #0  ; vsnprintf@LIBC
    36a12: c8f80000         str.w    r0, [r8]
    36a16: 2046             mov      r0, r4
    36a18: 59b0             add      sp, #0x164  ; vsnprintf@LIBC+0x164
    36a1a: bde8000f         pop.w    {r8, sb, sl, fp}
    36a1e: f0bd             pop      {r4, r5, r6, r7, pc}
    36a20: abc5             stm      r5!, {r0, r1, r3, r5, r7}
