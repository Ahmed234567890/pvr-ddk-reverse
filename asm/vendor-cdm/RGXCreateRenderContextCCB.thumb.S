# thumb=True start=0x42ab0 size=4192
    42ab0: f0b5             push     {r4, r5, r6, r7, lr}
    42ab2: 03af             add      r7, sp, #0xc  ; vsnprintf@LIBC+0xc
    42ab4: 2de9000f         push.w   {r8, sb, sl, fp}
    42ab8: adf5157d         sub.w    sp, sp, #0x254  ; vsnprintf@LIBC+0x254
    42abc: 0029             cmp      r1, #0  ; vsnprintf@LIBC
    42abe: cde95432         strd     r3, r2, [sp, #0x150]
    42ac2: 00f0bd85         beq.w    #0x43640  ; RGXCreateRenderContextCCB+0xb90
    42ac6: 8146             mov      sb, r0
    42ac8: 3869             ldr      r0, [r7, #0x10]
    42aca: 0028             cmp      r0, #0  ; vsnprintf@LIBC
    42acc: 00f0c685         beq.w    #0x4365c  ; RGXCreateRenderContextCCB+0xbac
    42ad0: 0d46             mov      r5, r1
    42ad2: 8846             mov      r8, r1
    42ad4: 55f8280f         ldr      r0, [r5, #0x28]!
    42ad8: 0028             cmp      r0, #0  ; vsnprintf@LIBC
    42ada: 00f0cd85         beq.w    #0x43678  ; RGXCreateRenderContextCCB+0xbc8
    42ade: 4646             mov      r6, r8
    42ae0: 56f82c0f         ldr      r0, [r6, #0x2c]!
    42ae4: 0028             cmp      r0, #0  ; vsnprintf@LIBC
    42ae6: 00f0d585         beq.w    #0x43694  ; RGXCreateRenderContextCCB+0xbe4
    42aea: 0120             movs     r0, #1  ; vsnprintf@LIBC+0x1
    42aec: 4ff4e471         mov.w    r1, #0x1c8  ; vsnprintf@LIBC+0x1c8
    42af0: 1ef04eef         blx      #0x61990  ; PVRSRVDMABufReleaseDevMemExt+0x4364
    42af4: 0028             cmp      r0, #0  ; vsnprintf@LIBC
    42af6: 00f0d180         beq.w    #0x42c9c  ; RGXCreateRenderContextCCB+0x1ec
    42afa: 8246             mov      sl, r0
    42afc: 0020             movs     r0, #0  ; vsnprintf@LIBC
    42afe: 56aa             add      r2, sp, #0x158  ; vsnprintf@LIBC+0x158
    42b00: 8df82801         strb.w   r0, [sp, #0x128]
    42b04: 0720             movs     r0, #7  ; vsnprintf@LIBC+0x7
    42b06: 11f045fa         bl       #0x53f94  ; PVRSRVCreateAppHintState
    42b0a: 5698             ldr      r0, [sp, #0x158]
    42b0c: 4aac             add      r4, sp, #0x128  ; vsnprintf@LIBC+0x128
    42b0e: db49             ldr      r1, [pc, #0x36c]
    42b10: 0af11f02         add.w    r2, sl, #0x1f  ; vsnprintf@LIBC+0x1f
    42b14: 0092             str      r2, [sp]
    42b16: 0622             movs     r2, #6  ; vsnprintf@LIBC+0x6
    42b18: 7944             add      r1, pc
    42b1a: 2346             mov      r3, r4
    42b1c: 11f0b8fc         bl       #0x54490  ; PVRSRVGetAppHint
    42b20: 5698             ldr      r0, [sp, #0x158]
    42b22: 0622             movs     r2, #6  ; vsnprintf@LIBC+0x6
    42b24: d649             ldr      r1, [pc, #0x358]
    42b26: 2346             mov      r3, r4
    42b28: 0af11d0b         add.w    fp, sl, #0x1d  ; vsnprintf@LIBC+0x1d
    42b2c: cdf800b0         str.w    fp, [sp]
    42b30: 7944             add      r1, pc
    42b32: 11f0adfc         bl       #0x54490  ; PVRSRVGetAppHint
    42b36: 5698             ldr      r0, [sp, #0x158]
    42b38: 0af11c02         add.w    r2, sl, #0x1c  ; vsnprintf@LIBC+0x1c
    42b3c: d149             ldr      r1, [pc, #0x344]
    42b3e: 2346             mov      r3, r4
    42b40: 0092             str      r2, [sp]
    42b42: 0622             movs     r2, #6  ; vsnprintf@LIBC+0x6
    42b44: 7944             add      r1, pc
    42b46: 11f0a3fc         bl       #0x54490  ; PVRSRVGetAppHint
    42b4a: 9af81c00         ldrb.w   r0, [sl, #0x1c]
    42b4e: 4aac             add      r4, sp, #0x128  ; vsnprintf@LIBC+0x128
    42b50: 0af10c02         add.w    r2, sl, #0xc  ; vsnprintf@LIBC+0xc
    42b54: 0028             cmp      r0, #0  ; vsnprintf@LIBC
    42b56: 1cbf             itt      ne
    42b58: 0120             movne    r0, #1  ; vsnprintf@LIBC+0x1
    42b5a: 8bf80000         strbne.w r0, [fp]
    42b5e: 5698             ldr      r0, [sp, #0x158]
    42b60: 2346             mov      r3, r4
    42b62: c949             ldr      r1, [pc, #0x324]
    42b64: 0092             str      r2, [sp]
    42b66: 0622             movs     r2, #6  ; vsnprintf@LIBC+0x6
    42b68: 7944             add      r1, pc
    42b6a: 11f091fc         bl       #0x54490  ; PVRSRVGetAppHint
    42b6e: 5698             ldr      r0, [sp, #0x158]
    42b70: 0af11e02         add.w    r2, sl, #0x1e  ; vsnprintf@LIBC+0x1e
    42b74: c549             ldr      r1, [pc, #0x314]
    42b76: 2346             mov      r3, r4
    42b78: 0092             str      r2, [sp]
    42b7a: 0622             movs     r2, #6  ; vsnprintf@LIBC+0x6
    42b7c: 7944             add      r1, pc
    42b7e: 11f087fc         bl       #0x54490  ; PVRSRVGetAppHint
    42b82: 5698             ldr      r0, [sp, #0x158]
    42b84: 1baa             add      r2, sp, #0x6c  ; vsnprintf@LIBC+0x6c
    42b86: c249             ldr      r1, [pc, #0x308]
    42b88: 2b46             mov      r3, r5
    42b8a: 0092             str      r2, [sp]
    42b8c: 0322             movs     r2, #3  ; vsnprintf@LIBC+0x3
    42b8e: 7944             add      r1, pc
    42b90: 11f07efc         bl       #0x54490  ; PVRSRVGetAppHint
    42b94: 2a68             ldr      r2, [r5]
    42b96: 1b9b             ldr      r3, [sp, #0x6c]
    42b98: be49             ldr      r1, [pc, #0x2f8]
    42b9a: 5698             ldr      r0, [sp, #0x158]
    42b9c: 9342             cmp      r3, r2
    42b9e: 38bf             it       lo
    42ba0: 1a46             movlo    r2, r3
    42ba2: 1b92             str      r2, [sp, #0x6c]
    42ba4: 1aaa             add      r2, sp, #0x68  ; vsnprintf@LIBC+0x68
    42ba6: 7944             add      r1, pc
    42ba8: 0092             str      r2, [sp]
    42baa: 0322             movs     r2, #3  ; vsnprintf@LIBC+0x3
    42bac: 3346             mov      r3, r6
    42bae: 11f06ffc         bl       #0x54490  ; PVRSRVGetAppHint
    42bb2: 3068             ldr      r0, [r6]
    42bb4: 1a99             ldr      r1, [sp, #0x68]
    42bb6: 559a             ldr      r2, [sp, #0x154]
    42bb8: 8142             cmp      r1, r0
    42bba: 38bf             it       lo
    42bbc: 0846             movlo    r0, r1
    42bbe: 1a90             str      r0, [sp, #0x68]
    42bc0: 52b9             cbnz     r2, #0x42bd8  ; RGXCreateRenderContextCCB+0x128
    42bc2: b549             ldr      r1, [pc, #0x2d4]
    42bc4: 0022             movs     r2, #0  ; vsnprintf@LIBC
    42bc6: 5698             ldr      r0, [sp, #0x158]
    42bc8: 1cab             add      r3, sp, #0x70  ; vsnprintf@LIBC+0x70
    42bca: 1c92             str      r2, [sp, #0x70]
    42bcc: 55aa             add      r2, sp, #0x154  ; vsnprintf@LIBC+0x154
    42bce: 7944             add      r1, pc
    42bd0: 0092             str      r2, [sp]
    42bd2: 0322             movs     r2, #3  ; vsnprintf@LIBC+0x3
    42bd4: 11f05cfc         bl       #0x54490  ; PVRSRVGetAppHint
    42bd8: 5498             ldr      r0, [sp, #0x150]
    42bda: 50b9             cbnz     r0, #0x42bf2  ; RGXCreateRenderContextCCB+0x142
    42bdc: af49             ldr      r1, [pc, #0x2bc]
    42bde: 0022             movs     r2, #0  ; vsnprintf@LIBC
    42be0: 5698             ldr      r0, [sp, #0x158]
    42be2: 1cab             add      r3, sp, #0x70  ; vsnprintf@LIBC+0x70
    42be4: 1c92             str      r2, [sp, #0x70]
    42be6: 54aa             add      r2, sp, #0x150  ; vsnprintf@LIBC+0x150
    42be8: 7944             add      r1, pc
    42bea: 0092             str      r2, [sp]
    42bec: 0322             movs     r2, #3  ; vsnprintf@LIBC+0x3
    42bee: 11f04ffc         bl       #0x54490  ; PVRSRVGetAppHint
    42bf2: b868             ldr      r0, [r7, #8]
    42bf4: 58b9             cbnz     r0, #0x42c0e  ; RGXCreateRenderContextCCB+0x15e
    42bf6: aa49             ldr      r1, [pc, #0x2a8]
    42bf8: 0022             movs     r2, #0  ; vsnprintf@LIBC
    42bfa: 5698             ldr      r0, [sp, #0x158]
    42bfc: 1cab             add      r3, sp, #0x70  ; vsnprintf@LIBC+0x70
    42bfe: 1c92             str      r2, [sp, #0x70]
    42c00: 07f10802         add.w    r2, r7, #8  ; vsnprintf@LIBC+0x8
    42c04: 7944             add      r1, pc
    42c06: 0092             str      r2, [sp]
    42c08: 0322             movs     r2, #3  ; vsnprintf@LIBC+0x3
    42c0a: 11f041fc         bl       #0x54490  ; PVRSRVGetAppHint
    42c0e: f868             ldr      r0, [r7, #0xc]
    42c10: cdf860b0         str.w    fp, [sp, #0x60]
    42c14: 58b9             cbnz     r0, #0x42c2e  ; RGXCreateRenderContextCCB+0x17e
    42c16: a349             ldr      r1, [pc, #0x28c]
    42c18: 0022             movs     r2, #0  ; vsnprintf@LIBC
    42c1a: 5698             ldr      r0, [sp, #0x158]
    42c1c: 1cab             add      r3, sp, #0x70  ; vsnprintf@LIBC+0x70
    42c1e: 1c92             str      r2, [sp, #0x70]
    42c20: 07f10c02         add.w    r2, r7, #0xc  ; vsnprintf@LIBC+0xc
    42c24: 7944             add      r1, pc
    42c26: 0092             str      r2, [sp]
    42c28: 0322             movs     r2, #3  ; vsnprintf@LIBC+0x3
    42c2a: 11f031fc         bl       #0x54490  ; PVRSRVGetAppHint
    42c2e: 5699             ldr      r1, [sp, #0x158]
    42c30: 11f0eafb         bl       #0x54408  ; PVRSRVFreeAppHintState
    42c34: 5620             movs     r0, #0x56  ; vsnprintf@LIBC+0x56
    42c36: 0af5e075         add.w    r5, sl, #0x1c0  ; vsnprintf@LIBC+0x1c0
    42c3a: 56ae             add      r6, sp, #0x158  ; vsnprintf@LIBC+0x158
    42c3c: 98f81c10         ldrb.w   r1, [r8, #0x1c]
    42c40: 8af8c001         strb.w   r0, [sl, #0x1c0]
    42c44: 0020             movs     r0, #0  ; vsnprintf@LIBC
    42c46: d8f80820         ldr.w    r2, [r8, #8]
    42c4a: 4ff0ff34         mov.w    r4, #-1
    42c4e: 5023             movs     r3, #0x50  ; vsnprintf@LIBC+0x50
    42c50: caf80420         str.w    r2, [sl, #4]
    42c54: 8af8c601         strb.w   r0, [sl, #0x1c6]
    42c58: 2a46             mov      r2, r5
    42c5a: 8af8c201         strb.w   r0, [sl, #0x1c2]
    42c5e: 3046             mov      r0, r6
    42c60: 8af8c511         strb.w   r1, [sl, #0x1c5]
    42c64: 8af8c111         strb.w   r1, [sl, #0x1c1]
    42c68: 0021             movs     r1, #0  ; vsnprintf@LIBC
    42c6a: cae96e44         strd     r4, r4, [sl, #0x1b8]
    42c6e: 8af8c431         strb.w   r3, [sl, #0x1c4]
    42c72: 1af0ddfc         bl       #0x5d630  ; PVRSRVDMABufReleaseDevMemExt+0x4
    42c76: 8346             mov      fp, r0
    42c78: 5698             ldr      r0, [sp, #0x158]
    42c7a: bbf1000f         cmp.w    fp, #0  ; vsnprintf@LIBC
    42c7e: 18bf             it       ne
    42c80: 2046             movne    r0, r4
    42c82: bbf1000f         cmp.w    fp, #0  ; vsnprintf@LIBC
    42c86: caf8b801         str.w    r0, [sl, #0x1b8]
    42c8a: 13d0             beq      #0x42cb4  ; RGXCreateRenderContextCCB+0x204
    42c8c: bbf5ba7f         cmp.w    fp, #0x174  ; vsnprintf@LIBC+0x174
    42c90: 48d8             bhi      #0x42d24  ; RGXCreateRenderContextCCB+0x274
    42c92: 8548             ldr      r0, [pc, #0x214]
    42c94: 7844             add      r0, pc
    42c96: 50f82b00         ldr.w    r0, [r0, fp, lsl #2]
    42c9a: 45e0             b        #0x42d28  ; RGXCreateRenderContextCCB+0x278
    42c9c: 8349             ldr      r1, [pc, #0x20c]
    42c9e: 0220             movs     r0, #2  ; vsnprintf@LIBC+0x2
    42ca0: 834b             ldr      r3, [pc, #0x20c]
    42ca2: 40f2e472         movw     r2, #0x7e4  ; vsnprintf@LIBC+0x7e4
    42ca6: 7944             add      r1, pc
    42ca8: 7b44             add      r3, pc
    42caa: 11f08dff         bl       #0x54bc8  ; PVRSRVDebugPrintf
    42cae: 4ff0010b         mov.w    fp, #1  ; vsnprintf@LIBC+0x1
    42cb2: 4ce0             b        #0x42d4e  ; RGXCreateRenderContextCCB+0x29e
    42cb4: 4846             mov      r0, sb
    42cb6: 0121             movs     r1, #1  ; vsnprintf@LIBC+0x1
    42cb8: 0af5e279         add.w    sb, sl, #0x1c4  ; vsnprintf@LIBC+0x1c4
    42cbc: 0124             movs     r4, #1  ; vsnprintf@LIBC+0x1
    42cbe: 1990             str      r0, [sp, #0x64]
    42cc0: e5f7c4fe         bl       #0x28a4c  ; PVRSRVGetClientEventFilter
    42cc4: c006             lsls     r0, r0, #0x1b  ; vsnprintf@LIBC+0x1b
    42cc6: 15d5             bpl      #0x42cf4  ; RGXCreateRenderContextCCB+0x244
    42cc8: 06f11400         add.w    r0, r6, #0x14  ; vsnprintf@LIBC+0x14
    42ccc: 2946             mov      r1, r5
    42cce: 1f22             movs     r2, #0x1f  ; vsnprintf@LIBC+0x1f
    42cd0: 5694             str      r4, [sp, #0x158]
    42cd2: 1ef006ee         blx      #0x618e0  ; PVRSRVDMABufReleaseDevMemExt+0x42b4
    42cd6: 0020             movs     r0, #0  ; vsnprintf@LIBC
    42cd8: 8df88b01         strb.w   r0, [sp, #0x18b]
    42cdc: 1ef0b0ee         blx      #0x61a40  ; PVRSRVDMABufReleaseDevMemExt+0x4414
    42ce0: 58aa             add      r2, sp, #0x160  ; vsnprintf@LIBC+0x160
    42ce2: daf8b811         ldr.w    r1, [sl, #0x1b8]
    42ce6: 13c2             stm      r2!, {r0, r1, r4}
    42ce8: 0421             movs     r1, #4  ; vsnprintf@LIBC+0x4
    42cea: 3246             mov      r2, r6
    42cec: 1998             ldr      r0, [sp, #0x64]
    42cee: 4023             movs     r3, #0x40  ; vsnprintf@LIBC+0x40
    42cf0: e5f79afd         bl       #0x28828  ; PVRSRVWriteClientEvent
    42cf4: 56ae             add      r6, sp, #0x158  ; vsnprintf@LIBC+0x158
    42cf6: 0021             movs     r1, #0  ; vsnprintf@LIBC
    42cf8: 4a46             mov      r2, sb
    42cfa: 3046             mov      r0, r6
    42cfc: 1af098fc         bl       #0x5d630  ; PVRSRVDMABufReleaseDevMemExt+0x4
    42d00: 8346             mov      fp, r0
    42d02: bbf1000f         cmp.w    fp, #0  ; vsnprintf@LIBC
    42d06: 5698             ldr      r0, [sp, #0x158]
    42d08: 18bf             it       ne
    42d0a: 4ff0ff30         movne.w  r0, #-1
    42d0e: caf8bc01         str.w    r0, [sl, #0x1bc]
    42d12: 22d0             beq      #0x42d5a  ; RGXCreateRenderContextCCB+0x2aa
    42d14: bbf5ba7f         cmp.w    fp, #0x174  ; vsnprintf@LIBC+0x174
    42d18: 6ed8             bhi      #0x42df8  ; RGXCreateRenderContextCCB+0x348
    42d1a: 6648             ldr      r0, [pc, #0x198]
    42d1c: 7844             add      r0, pc
    42d1e: 50f82b00         ldr.w    r0, [r0, fp, lsl #2]
    42d22: 6be0             b        #0x42dfc  ; RGXCreateRenderContextCCB+0x34c
    42d24: 6448             ldr      r0, [pc, #0x190]
    42d26: 7844             add      r0, pc
    42d28: 6449             ldr      r1, [pc, #0x190]
    42d2a: 654b             ldr      r3, [pc, #0x194]
    42d2c: 654a             ldr      r2, [pc, #0x194]
    42d2e: 7944             add      r1, pc
    42d30: 654c             ldr      r4, [pc, #0x194]
    42d32: 7b44             add      r3, pc
    42d34: 7a44             add      r2, pc
    42d36: cde90020         strd     r2, r0, [sp]
    42d3a: 0220             movs     r0, #2  ; vsnprintf@LIBC+0x2
    42d3c: 40f65a02         movw     r2, #0x85a  ; vsnprintf@LIBC+0x85a
    42d40: 7c44             add      r4, pc
    42d42: 0294             str      r4, [sp, #8]
    42d44: 11f040ff         bl       #0x54bc8  ; PVRSRVDebugPrintf
    42d48: 5046             mov      r0, sl
    42d4a: 1ef0d2ed         blx      #0x618f0  ; PVRSRVDMABufReleaseDevMemExt+0x42c4
    42d4e: 5846             mov      r0, fp
    42d50: 0df5157d         add.w    sp, sp, #0x254  ; vsnprintf@LIBC+0x254
    42d54: bde8000f         pop.w    {r8, sb, sl, fp}
    42d58: f0bd             pop      {r4, r5, r6, r7, pc}
    42d5a: 1998             ldr      r0, [sp, #0x64]
    42d5c: 0121             movs     r1, #1  ; vsnprintf@LIBC+0x1
    42d5e: cdf84880         str.w    r8, [sp, #0x48]
    42d62: 0124             movs     r4, #1  ; vsnprintf@LIBC+0x1
    42d64: e5f772fe         bl       #0x28a4c  ; PVRSRVGetClientEventFilter
    42d68: c006             lsls     r0, r0, #0x1b  ; vsnprintf@LIBC+0x1b
    42d6a: 15d5             bpl      #0x42d98  ; RGXCreateRenderContextCCB+0x2e8
    42d6c: 06f11400         add.w    r0, r6, #0x14  ; vsnprintf@LIBC+0x14
    42d70: 4946             mov      r1, sb
    42d72: 1f22             movs     r2, #0x1f  ; vsnprintf@LIBC+0x1f
    42d74: 5694             str      r4, [sp, #0x158]
    42d76: 1ef0b4ed         blx      #0x618e0  ; PVRSRVDMABufReleaseDevMemExt+0x42b4
    42d7a: 0020             movs     r0, #0  ; vsnprintf@LIBC
    42d7c: 8df88b01         strb.w   r0, [sp, #0x18b]
    42d80: 1ef05eee         blx      #0x61a40  ; PVRSRVDMABufReleaseDevMemExt+0x4414
    42d84: 58aa             add      r2, sp, #0x160  ; vsnprintf@LIBC+0x160
    42d86: daf8bc11         ldr.w    r1, [sl, #0x1bc]
    42d8a: 13c2             stm      r2!, {r0, r1, r4}
    42d8c: 0421             movs     r1, #4  ; vsnprintf@LIBC+0x4
    42d8e: 3246             mov      r2, r6
    42d90: 1998             ldr      r0, [sp, #0x64]
    42d92: 4023             movs     r3, #0x40  ; vsnprintf@LIBC+0x40
    42d94: e5f748fd         bl       #0x28828  ; PVRSRVWriteClientEvent
    42d98: daf804b0         ldr.w    fp, [sl, #4]
    42d9c: dbf80400         ldr.w    r0, [fp, #4]
    42da0: c668             ldr      r6, [r0, #0xc]
    42da2: a6b1             cbz      r6, #0x42dce  ; RGXCreateRenderContextCCB+0x31e
    42da4: 0569             ldr      r5, [r0, #0x10]
    42da6: 4948             ldr      r0, [pc, #0x124]
    42da8: 7844             add      r0, pc
    42daa: 8046             mov      r8, r0
    42dac: 2c68             ldr      r4, [r5]
    42dae: d4f80090         ldr.w    sb, [r4]
    42db2: 4846             mov      r0, sb
    42db4: 1ef004ed         blx      #0x617c0  ; PVRSRVDMABufReleaseDevMemExt+0x4194
    42db8: 421c             adds     r2, r0, #1  ; vsnprintf@LIBC+0x1
    42dba: 4846             mov      r0, sb
    42dbc: 4146             mov      r1, r8
    42dbe: 1ef008ed         blx      #0x617d0  ; PVRSRVDMABufReleaseDevMemExt+0x41a4
    42dc2: 0028             cmp      r0, #0  ; vsnprintf@LIBC
    42dc4: 00f09c80         beq.w    #0x42f00  ; RGXCreateRenderContextCCB+0x450
    42dc8: 0435             adds     r5, #4  ; vsnprintf@LIBC+0x4
    42dca: 013e             subs     r6, #1  ; vsnprintf@LIBC+0x1
    42dcc: eed1             bne      #0x42dac  ; RGXCreateRenderContextCCB+0x2fc
    42dce: 4049             ldr      r1, [pc, #0x100]
    42dd0: 40f66306         movw     r6, #0x863  ; vsnprintf@LIBC+0x863
    42dd4: 3f4b             ldr      r3, [pc, #0xfc]
    42dd6: 4048             ldr      r0, [pc, #0x100]
    42dd8: 7944             add      r1, pc
    42dda: 404a             ldr      r2, [pc, #0x100]
    42ddc: 7b44             add      r3, pc
    42dde: 7844             add      r0, pc
    42de0: cde90006         strd     r0, r6, [sp]
    42de4: 7a44             add      r2, pc
    42de6: 0292             str      r2, [sp, #8]
    42de8: 0120             movs     r0, #1  ; vsnprintf@LIBC+0x1
    42dea: 40f66302         movw     r2, #0x863  ; vsnprintf@LIBC+0x863
    42dee: 11f0ebfe         bl       #0x54bc8  ; PVRSRVDebugPrintf
    42df2: daf804b0         ldr.w    fp, [sl, #4]
    42df6: 84e0             b        #0x42f02  ; RGXCreateRenderContextCCB+0x452
    42df8: 3948             ldr      r0, [pc, #0xe4]
    42dfa: 7844             add      r0, pc
    42dfc: 199e             ldr      r6, [sp, #0x64]
    42dfe: 3949             ldr      r1, [pc, #0xe4]
    42e00: 394b             ldr      r3, [pc, #0xe4]
    42e02: 3a4a             ldr      r2, [pc, #0xe8]
    42e04: 7944             add      r1, pc
    42e06: 3a4c             ldr      r4, [pc, #0xe8]
    42e08: 7b44             add      r3, pc
    42e0a: 7a44             add      r2, pc
    42e0c: cde90020         strd     r2, r0, [sp]
    42e10: 0220             movs     r0, #2  ; vsnprintf@LIBC+0x2
    42e12: 40f65c02         movw     r2, #0x85c  ; vsnprintf@LIBC+0x85c
    42e16: 7c44             add      r4, pc
    42e18: 0294             str      r4, [sp, #8]
    42e1a: 11f0d5fe         bl       #0x54bc8  ; PVRSRVDebugPrintf
    42e1e: daf8b841         ldr.w    r4, [sl, #0x1b8]
    42e22: 601c             adds     r0, r4, #1  ; vsnprintf@LIBC+0x1
    42e24: 90d0             beq      #0x42d48  ; RGXCreateRenderContextCCB+0x298
    42e26: 2046             mov      r0, r4
    42e28: 1ef0c2ed         blx      #0x619b0  ; PVRSRVDMABufReleaseDevMemExt+0x4384
    42e2c: b0f1ff3f         cmp.w    r0, #-1
    42e30: 13dd             ble      #0x42e5a  ; RGXCreateRenderContextCCB+0x3aa
    42e32: 3046             mov      r0, r6
    42e34: 0121             movs     r1, #1  ; vsnprintf@LIBC+0x1
    42e36: 0125             movs     r5, #1  ; vsnprintf@LIBC+0x1
    42e38: e5f708fe         bl       #0x28a4c  ; PVRSRVGetClientEventFilter
    42e3c: 8006             lsls     r0, r0, #0x1a  ; vsnprintf@LIBC+0x1a
    42e3e: 7ff583af         bpl.w    #0x42d48  ; RGXCreateRenderContextCCB+0x298
    42e42: 5894             str      r4, [sp, #0x160]
    42e44: 5695             str      r5, [sp, #0x158]
    42e46: 1ef0fced         blx      #0x61a40  ; PVRSRVDMABufReleaseDevMemExt+0x4414
    42e4a: 56aa             add      r2, sp, #0x158  ; vsnprintf@LIBC+0x158
    42e4c: 5790             str      r0, [sp, #0x15c]
    42e4e: 3046             mov      r0, r6
    42e50: 0521             movs     r1, #5  ; vsnprintf@LIBC+0x5
    42e52: 0c23             movs     r3, #0xc  ; vsnprintf@LIBC+0xc
    42e54: e5f7e8fc         bl       #0x28828  ; PVRSRVWriteClientEvent
    42e58: 76e7             b        #0x42d48  ; RGXCreateRenderContextCCB+0x298
    42e5a: 1ef0e2ed         blx      #0x61a20  ; PVRSRVDMABufReleaseDevMemExt+0x43f4
    42e5e: 0068             ldr      r0, [r0]
    42e60: 1ef0aeed         blx      #0x619c0  ; PVRSRVDMABufReleaseDevMemExt+0x4394
    42e64: 2349             ldr      r1, [pc, #0x8c]
    42e66: 244b             ldr      r3, [pc, #0x90]
    42e68: 244a             ldr      r2, [pc, #0x90]
    42e6a: 7944             add      r1, pc
    42e6c: 7b44             add      r3, pc
    42e6e: 7a44             add      r2, pc
    42e70: cde90020         strd     r2, r0, [sp]
    42e74: 0220             movs     r0, #2  ; vsnprintf@LIBC+0x2
    42e76: db22             movs     r2, #0xdb  ; vsnprintf@LIBC+0xdb
    42e78: 64e7             b        #0x42d44  ; RGXCreateRenderContextCCB+0x294
    42e7a: 00bf             nop      
    42e7c: 7532             adds     r2, #0x75  ; vsnprintf@LIBC+0x75
