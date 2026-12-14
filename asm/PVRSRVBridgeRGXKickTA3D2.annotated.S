
pvrsrvkm.ko:	file format elf64-littleaarch64

Disassembly of section .text:

00000000000aa200 <PVRSRVBridgeRGXKickTA3D2>:
   aa200: a9ba7bfd     	stp	x29, x30, [sp, #-0x60]!
   aa204: a9016ffc     	stp	x28, x27, [sp, #0x10]
   aa208: a90267fa     	stp	x26, x25, [sp, #0x20]
   aa20c: a9035ff8     	stp	x24, x23, [sp, #0x30]
   aa210: a90457f6     	stp	x22, x21, [sp, #0x40]
   aa214: a9054ff4     	stp	x20, x19, [sp, #0x50]
   aa218: 910003fd     	mov	x29, sp
   aa21c: d10983ff     	sub	sp, sp, #0x260
   aa220: aa0303f3     	mov	x19, x3
   aa224: d2800008     	mov	x8, #0x0                // =0
   aa228: f2a00008     	movk	x8, #0x0, lsl #16
   aa22c: f2c00008     	movk	x8, #0x0, lsl #32
   aa230: f2e00008     	movk	x8, #0x0, lsl #48
   aa234: f9400108     	ldr	x8, [x8]
   aa238: aa0103f4     	mov	x20, x1
   aa23c: f81f03a8     	stur	x8, [x29, #-0x10]
   aa240: a941d428     	ldp	x8, x21, [x1, #0x18]
   aa244: a93e7fbf     	stp	xzr, xzr, [x29, #-0x20]
   aa248: f81a83a8     	stur	x8, [x29, #-0x58]
   aa24c: f9400428     	ldr	x8, [x1, #0x8]
   aa250: f81983a8     	stur	x8, [x29, #-0x68]
   aa254: a93d7fbf     	stp	xzr, xzr, [x29, #-0x30]
   aa258: f9401428     	ldr	x8, [x1, #0x28]
   aa25c: f81903a8     	stur	x8, [x29, #-0x70]
   aa260: f9400828     	ldr	x8, [x1, #0x10]
   aa264: f81883a8     	stur	x8, [x29, #-0x78]
   aa268: f81c83bf     	stur	xzr, [x29, #-0x38]
   aa26c: b940cc36     	ldr	w22, [x1, #0xcc]
   aa270: 71004adf     	cmp	w22, #0x12
   aa274: 54003c82     	b.hs	0xaaa04 <PVRSRVBridgeRGXKickTA3D2+0x804>
   aa278: b940d288     	ldr	w8, [x20, #0xd0]
   aa27c: 7100491f     	cmp	w8, #0x12
   aa280: 54003c22     	b.hs	0xaaa04 <PVRSRVBridgeRGXKickTA3D2+0x804>
   aa284: b940ca89     	ldr	w9, [x20, #0xc8]
   aa288: 7100493f     	cmp	w9, #0x12
   aa28c: 54003bc2     	b.hs	0xaaa04 <PVRSRVBridgeRGXKickTA3D2+0x804>
   aa290: b940fa8a     	ldr	w10, [x20, #0xf8]
   aa294: 7110055f     	cmp	w10, #0x401
   aa298: 54003b62     	b.hs	0xaaa04 <PVRSRVBridgeRGXKickTA3D2+0x804>
   aa29c: b940c68b     	ldr	w11, [x20, #0xc4]
   aa2a0: 7110057f     	cmp	w11, #0x401
   aa2a4: 54003b02     	b.hs	0xaaa04 <PVRSRVBridgeRGXKickTA3D2+0x804>
   aa2a8: b940c28c     	ldr	w12, [x20, #0xc0]
   aa2ac: 7110059f     	cmp	w12, #0x401
   aa2b0: 54003aa2     	b.hs	0xaaa04 <PVRSRVBridgeRGXKickTA3D2+0x804>
   aa2b4: b940f68d     	ldr	w13, [x20, #0xf4]
   aa2b8: 710049bf     	cmp	w13, #0x12
   aa2bc: 54003a42     	b.hs	0xaaa04 <PVRSRVBridgeRGXKickTA3D2+0x804>
   aa2c0: 5280018e     	mov	w14, #0xc               // =12
   aa2c4: 5280030f     	mov	w15, #0x18              // =24
   aa2c8: 9b0e7d08     	mul	x8, x8, x14
   aa2cc: 9baf2aca     	umaddl	x10, w22, w15, x10
   aa2d0: 8b090d08     	add	x8, x8, x9, lsl #3
   aa2d4: 8b090908     	add	x8, x8, x9, lsl #2
   aa2d8: 8b0b0149     	add	x9, x10, x11
   aa2dc: 8b0d0d08     	add	x8, x8, x13, lsl #3
   aa2e0: 8b0c0129     	add	x9, x9, x12
   aa2e4: 8b0d0929     	add	x9, x9, x13, lsl #2
   aa2e8: 8b080528     	add	x8, x9, x8, lsl #1
   aa2ec: 91010118     	add	x24, x8, #0x40
   aa2f0: d360ff08     	lsr	x8, x24, #32
   aa2f4: b40001c8     	cbz	x8, 0xaa32c <PVRSRVBridgeRGXKickTA3D2+0x12c>
   aa2f8: aa1f03fc     	mov	x28, xzr
   aa2fc: a93bffbf     	stp	xzr, xzr, [x29, #-0x48]
   aa300: aa1f03f6     	mov	x22, xzr
   aa304: f81b03bf     	stur	xzr, [x29, #-0x50]
   aa308: aa1f03fa     	mov	x26, xzr
   aa30c: aa1f03f8     	mov	x24, xzr
   aa310: aa1f03f9     	mov	x25, xzr
   aa314: aa1f03fb     	mov	x27, xzr
   aa318: b81a43bf     	stur	wzr, [x29, #-0x5c]
   aa31c: 52802628     	mov	w8, #0x131              // =305
   aa320: f81803bf     	stur	xzr, [x29, #-0x80]
   aa324: b9000048     	str	w8, [x2]
   aa328: 140000df     	b	0xaa6a4 <PVRSRVBridgeRGXKickTA3D2+0x4a4>
   aa32c: a9370bb5     	stp	x21, x2, [x29, #-0x90]
   aa330: f81803b8     	stur	x24, [x29, #-0x80]
   aa334: 340000f8     	cbz	w24, 0xaa350 <PVRSRVBridgeRGXKickTA3D2+0x150>
   aa338: 5283e008     	mov	w8, #0x1f00             // =7936
   aa33c: 6b08031f     	cmp	w24, w8
   aa340: 540000c8     	b.hi	0xaa358 <PVRSRVBridgeRGXKickTA3D2+0x158>
   aa344: 9104029b     	add	x27, x20, #0x100
   aa348: 52800037     	mov	w23, #0x1               // =1
   aa34c: 14000009     	b	0xaa370 <PVRSRVBridgeRGXKickTA3D2+0x170>
   aa350: aa1f03fb     	mov	x27, xzr
   aa354: 14000006     	b	0xaa36c <PVRSRVBridgeRGXKickTA3D2+0x16c>
   aa358: 2a1803e0     	mov	w0, w24
   aa35c: 94000000     	bl	0xaa35c <PVRSRVBridgeRGXKickTA3D2+0x15c>   ; CALL OSAllocMemNoStats
   aa360: aa0003fb     	mov	x27, x0
   aa364: b4000b00     	cbz	x0, 0xaa4c4 <PVRSRVBridgeRGXKickTA3D2+0x2c4>
   aa368: b940ce96     	ldr	w22, [x20, #0xcc]
   aa36c: 2a1f03f7     	mov	w23, wzr
   aa370: d37df2c3     	lsl	x3, x22, #3
   aa374: 927d7068     	and	x8, x3, #0xfffffff8
   aa378: 8b080375     	add	x21, x27, x8
   aa37c: 710002df     	cmp	w22, #0x0
   aa380: 9a9b03fc     	csel	x28, xzr, x27, eq
   aa384: 9a9503fa     	csel	x26, xzr, x21, eq
   aa388: f81b83bb     	stur	x27, [x29, #-0x48]
   aa38c: b81a43b7     	stur	w23, [x29, #-0x5c]
   aa390: 34000296     	cbz	w22, 0xaa3e0 <PVRSRVBridgeRGXKickTA3D2+0x1e0>
   aa394: f9404e82     	ldr	x2, [x20, #0x98]
   aa398: aa1f03e0     	mov	x0, xzr
   aa39c: aa1a03f9     	mov	x25, x26
   aa3a0: aa1a03e1     	mov	x1, x26
   aa3a4: 94000000     	bl	0xaa3a4 <PVRSRVBridgeRGXKickTA3D2+0x1a4>   ; CALL OSCopyFromUser
   aa3a8: 34000560     	cbz	w0, 0xaa454 <PVRSRVBridgeRGXKickTA3D2+0x254>
   aa3ac: aa1f03f6     	mov	x22, xzr
   aa3b0: f81b03bf     	stur	xzr, [x29, #-0x50]
   aa3b4: aa1f03fa     	mov	x26, xzr
   aa3b8: aa1f03f8     	mov	x24, xzr
   aa3bc: aa1f03f9     	mov	x25, xzr
   aa3c0: aa1b03fc     	mov	x28, x27
   aa3c4: aa1f03fb     	mov	x27, xzr
   aa3c8: 52800068     	mov	w8, #0x3                // =3
   aa3cc: f81c03b5     	stur	x21, [x29, #-0x40]
   aa3d0: f85783a9     	ldur	x9, [x29, #-0x88]
   aa3d4: b9000128     	str	w8, [x9]
   aa3d8: f85703b5     	ldur	x21, [x29, #-0x90]
   aa3dc: 140000b2     	b	0xaa6a4 <PVRSRVBridgeRGXKickTA3D2+0x4a4>
   aa3e0: 2a1f03f9     	mov	w25, wzr
   aa3e4: a9357fbf     	stp	xzr, xzr, [x29, #-0xb0]
   aa3e8: b940d288     	ldr	w8, [x20, #0xd0]
   aa3ec: 8b39436a     	add	x10, x27, w25, uxtw
   aa3f0: d37df103     	lsl	x3, x8, #3
   aa3f4: 0b030329     	add	w9, w25, w3
   aa3f8: 7100011f     	cmp	w8, #0x0
   aa3fc: 8b09036b     	add	x11, x27, x9
   aa400: 0b030129     	add	w9, w9, w3
   aa404: 9a8a03f6     	csel	x22, xzr, x10, eq
   aa408: 9a8b03f7     	csel	x23, xzr, x11, eq
   aa40c: 1a890338     	csel	w24, w25, w9, eq
   aa410: f85703b5     	ldur	x21, [x29, #-0x90]
   aa414: f81c03ba     	stur	x26, [x29, #-0x40]
   aa418: 340004e8     	cbz	w8, 0xaa4b4 <PVRSRVBridgeRGXKickTA3D2+0x2b4>
   aa41c: a9362bab     	stp	x11, x10, [x29, #-0xa0]
   aa420: f9405282     	ldr	x2, [x20, #0xa0]
   aa424: aa1f03e0     	mov	x0, xzr
   aa428: aa1703e1     	mov	x1, x23
   aa42c: 94000000     	bl	0xaa42c <PVRSRVBridgeRGXKickTA3D2+0x22c>   ; CALL OSCopyFromUser
   aa430: 340005e0     	cbz	w0, 0xaa4ec <PVRSRVBridgeRGXKickTA3D2+0x2ec>
   aa434: aa1f03fa     	mov	x26, xzr
   aa438: aa1f03f8     	mov	x24, xzr
   aa43c: aa1f03f9     	mov	x25, xzr
   aa440: aa1f03fb     	mov	x27, xzr
   aa444: 52800068     	mov	w8, #0x3                // =3
   aa448: a9765ba9     	ldp	x9, x22, [x29, #-0xa0]
   aa44c: f81b03a9     	stur	x9, [x29, #-0x50]
   aa450: 14000093     	b	0xaa69c <PVRSRVBridgeRGXKickTA3D2+0x49c>
   aa454: aa1903fa     	mov	x26, x25
   aa458: b940ce88     	ldr	w8, [x20, #0xcc]
   aa45c: 531c6ec9     	lsl	w9, w22, #4
   aa460: 0b080936     	add	w22, w9, w8, lsl #2
   aa464: 340006a8     	cbz	w8, 0xaa538 <PVRSRVBridgeRGXKickTA3D2+0x338>
   aa468: f9402282     	ldr	x2, [x20, #0x40]
   aa46c: 8b294377     	add	x23, x27, w9, uxtw
   aa470: d37ef503     	lsl	x3, x8, #2
   aa474: aa1f03e0     	mov	x0, xzr
   aa478: aa1703e1     	mov	x1, x23
   aa47c: 94000000     	bl	0xaa47c <PVRSRVBridgeRGXKickTA3D2+0x27c>   ; CALL OSCopyFromUser
   aa480: 35fff960     	cbnz	w0, 0xaa3ac <PVRSRVBridgeRGXKickTA3D2+0x1ac>
   aa484: b940ce88     	ldr	w8, [x20, #0xcc]
   aa488: 0b080ad9     	add	w25, w22, w8, lsl #2
   aa48c: 34002208     	cbz	w8, 0xaa8cc <PVRSRVBridgeRGXKickTA3D2+0x6cc>
   aa490: f9402682     	ldr	x2, [x20, #0x48]
   aa494: 8b364376     	add	x22, x27, w22, uxtw
   aa498: d37ef503     	lsl	x3, x8, #2
   aa49c: aa1f03e0     	mov	x0, xzr
   aa4a0: aa1603e1     	mov	x1, x22
   aa4a4: 94000000     	bl	0xaa4a4 <PVRSRVBridgeRGXKickTA3D2+0x2a4>   ; CALL OSCopyFromUser
   aa4a8: 35fff820     	cbnz	w0, 0xaa3ac <PVRSRVBridgeRGXKickTA3D2+0x1ac>
   aa4ac: a9355fb6     	stp	x22, x23, [x29, #-0xb0]
   aa4b0: 17ffffce     	b	0xaa3e8 <PVRSRVBridgeRGXKickTA3D2+0x1e8>
   aa4b4: f81b03b7     	stur	x23, [x29, #-0x50]
   aa4b8: f81483bf     	stur	xzr, [x29, #-0xb8]
   aa4bc: f81603bf     	stur	xzr, [x29, #-0xa0]
   aa4c0: 14000025     	b	0xaa554 <PVRSRVBridgeRGXKickTA3D2+0x354>
   aa4c4: aa1f03fc     	mov	x28, xzr
   aa4c8: a93bffbf     	stp	xzr, xzr, [x29, #-0x48]
   aa4cc: aa1f03f6     	mov	x22, xzr
   aa4d0: f81b03bf     	stur	xzr, [x29, #-0x50]
   aa4d4: aa1f03fa     	mov	x26, xzr
   aa4d8: aa1f03f8     	mov	x24, xzr
   aa4dc: aa1f03f9     	mov	x25, xzr
   aa4e0: 52800028     	mov	w8, #0x1                // =1
   aa4e4: b81a43bf     	stur	wzr, [x29, #-0x5c]
   aa4e8: 1400006d     	b	0xaa69c <PVRSRVBridgeRGXKickTA3D2+0x49c>
   aa4ec: f81b03b7     	stur	x23, [x29, #-0x50]
   aa4f0: b940d288     	ldr	w8, [x20, #0xd0]
   aa4f4: 0b080b15     	add	w21, w24, w8, lsl #2
   aa4f8: 34000268     	cbz	w8, 0xaa544 <PVRSRVBridgeRGXKickTA3D2+0x344>
   aa4fc: f9402a82     	ldr	x2, [x20, #0x50]
   aa500: 8b384378     	add	x24, x27, w24, uxtw
   aa504: d37ef503     	lsl	x3, x8, #2
   aa508: aa1f03e0     	mov	x0, xzr
   aa50c: aa1803e1     	mov	x1, x24
   aa510: 94000000     	bl	0xaa510 <PVRSRVBridgeRGXKickTA3D2+0x310>   ; CALL OSCopyFromUser
   aa514: 340007a0     	cbz	w0, 0xaa608 <PVRSRVBridgeRGXKickTA3D2+0x408>
   aa518: aa1f03fa     	mov	x26, xzr
   aa51c: aa1f03f8     	mov	x24, xzr
   aa520: aa1f03f9     	mov	x25, xzr
   aa524: aa1f03fb     	mov	x27, xzr
   aa528: 52800068     	mov	w8, #0x3                // =3
   aa52c: a9765ba9     	ldp	x9, x22, [x29, #-0xa0]
   aa530: f81b03a9     	stur	x9, [x29, #-0x50]
   aa534: 17ffffa7     	b	0xaa3d0 <PVRSRVBridgeRGXKickTA3D2+0x1d0>
   aa538: a9357fbf     	stp	xzr, xzr, [x29, #-0xb0]
   aa53c: 2a1603f9     	mov	w25, w22
   aa540: 17ffffaa     	b	0xaa3e8 <PVRSRVBridgeRGXKickTA3D2+0x1e8>
   aa544: f81483bf     	stur	xzr, [x29, #-0xb8]
   aa548: f81603bf     	stur	xzr, [x29, #-0xa0]
   aa54c: 2a1503f9     	mov	w25, w21
   aa550: f85703b5     	ldur	x21, [x29, #-0x90]
   aa554: b940ca88     	ldr	w8, [x20, #0xc8]
   aa558: 8b394377     	add	x23, x27, w25, uxtw
   aa55c: d37df103     	lsl	x3, x8, #3
   aa560: 0b030329     	add	w9, w25, w3
   aa564: 7100011f     	cmp	w8, #0x0
   aa568: 8b09036a     	add	x10, x27, x9
   aa56c: 0b030129     	add	w9, w9, w3
   aa570: 9a9703fa     	csel	x26, xzr, x23, eq
   aa574: 9a8a03f8     	csel	x24, xzr, x10, eq
   aa578: 1a89033b     	csel	w27, w25, w9, eq
   aa57c: 340001a8     	cbz	w8, 0xaa5b0 <PVRSRVBridgeRGXKickTA3D2+0x3b0>
   aa580: f81683aa     	stur	x10, [x29, #-0x98]
   aa584: f9404a82     	ldr	x2, [x20, #0x90]
   aa588: aa1f03e0     	mov	x0, xzr
   aa58c: aa1803e1     	mov	x1, x24
   aa590: 94000000     	bl	0xaa590 <PVRSRVBridgeRGXKickTA3D2+0x390>   ; CALL OSCopyFromUser
   aa594: 34000160     	cbz	w0, 0xaa5c0 <PVRSRVBridgeRGXKickTA3D2+0x3c0>
   aa598: aa1f03f9     	mov	x25, xzr
   aa59c: aa1f03fb     	mov	x27, xzr
   aa5a0: 52800068     	mov	w8, #0x3                // =3
   aa5a4: aa1703fa     	mov	x26, x23
   aa5a8: f85683b8     	ldur	x24, [x29, #-0x98]
   aa5ac: 1400003c     	b	0xaa69c <PVRSRVBridgeRGXKickTA3D2+0x49c>
   aa5b0: f81683bf     	stur	xzr, [x29, #-0x98]
   aa5b4: f81403bf     	stur	xzr, [x29, #-0xc0]
   aa5b8: f85b83b7     	ldur	x23, [x29, #-0x48]
   aa5bc: 14000025     	b	0xaa650 <PVRSRVBridgeRGXKickTA3D2+0x450>
   aa5c0: b940ca88     	ldr	w8, [x20, #0xc8]
   aa5c4: 0b080b75     	add	w21, w27, w8, lsl #2
   aa5c8: 340003a8     	cbz	w8, 0xaa63c <PVRSRVBridgeRGXKickTA3D2+0x43c>
   aa5cc: f81383b7     	stur	x23, [x29, #-0xc8]
   aa5d0: f9401a82     	ldr	x2, [x20, #0x30]
   aa5d4: f85b83b7     	ldur	x23, [x29, #-0x48]
   aa5d8: 8b3b42f9     	add	x25, x23, w27, uxtw
   aa5dc: d37ef503     	lsl	x3, x8, #2
   aa5e0: aa1f03e0     	mov	x0, xzr
   aa5e4: aa1903e1     	mov	x1, x25
   aa5e8: 94000000     	bl	0xaa5e8 <PVRSRVBridgeRGXKickTA3D2+0x3e8>   ; CALL OSCopyFromUser
   aa5ec: 34001ec0     	cbz	w0, 0xaa9c4 <PVRSRVBridgeRGXKickTA3D2+0x7c4>
   aa5f0: aa1f03f9     	mov	x25, xzr
   aa5f4: aa1f03fb     	mov	x27, xzr
   aa5f8: 52800068     	mov	w8, #0x3                // =3
   aa5fc: f85383ba     	ldur	x26, [x29, #-0xc8]
   aa600: f85683b8     	ldur	x24, [x29, #-0x98]
   aa604: 17ffff73     	b	0xaa3d0 <PVRSRVBridgeRGXKickTA3D2+0x1d0>
   aa608: b940d288     	ldr	w8, [x20, #0xd0]
   aa60c: 0b080ab9     	add	w25, w21, w8, lsl #2
   aa610: 34001f48     	cbz	w8, 0xaa9f8 <PVRSRVBridgeRGXKickTA3D2+0x7f8>
   aa614: f9402e82     	ldr	x2, [x20, #0x58]
   aa618: 8b354375     	add	x21, x27, w21, uxtw
   aa61c: d37ef503     	lsl	x3, x8, #2
   aa620: aa1f03e0     	mov	x0, xzr
   aa624: aa1503e1     	mov	x1, x21
   aa628: 94000000     	bl	0xaa628 <PVRSRVBridgeRGXKickTA3D2+0x428>   ; CALL OSCopyFromUser
   aa62c: 35fff760     	cbnz	w0, 0xaa518 <PVRSRVBridgeRGXKickTA3D2+0x318>
   aa630: f81483b5     	stur	x21, [x29, #-0xb8]
   aa634: f81603b8     	stur	x24, [x29, #-0xa0]
   aa638: 17ffffc6     	b	0xaa550 <PVRSRVBridgeRGXKickTA3D2+0x350>
   aa63c: f81683bf     	stur	xzr, [x29, #-0x98]
   aa640: f81403bf     	stur	xzr, [x29, #-0xc0]
   aa644: 2a1503f9     	mov	w25, w21
   aa648: f85b83b7     	ldur	x23, [x29, #-0x48]
   aa64c: f85703b5     	ldur	x21, [x29, #-0x90]
   aa650: f9404282     	ldr	x2, [x20, #0x80]
   aa654: 8b3942fb     	add	x27, x23, w25, uxtw
   aa658: aa1f03e0     	mov	x0, xzr
   aa65c: aa1b03e1     	mov	x1, x27
   aa660: 52800403     	mov	w3, #0x20               // =32
   aa664: 94000000     	bl	0xaa664 <PVRSRVBridgeRGXKickTA3D2+0x464>   ; CALL OSCopyFromUser
   aa668: 35000140     	cbnz	w0, 0xaa690 <PVRSRVBridgeRGXKickTA3D2+0x490>
   aa66c: 39007f7f     	strb	wzr, [x27, #0x1f]
   aa670: 11008328     	add	w8, w25, #0x20
   aa674: f9404682     	ldr	x2, [x20, #0x88]
   aa678: 8b0802e1     	add	x1, x23, x8
   aa67c: aa1f03e0     	mov	x0, xzr
   aa680: f81383a1     	stur	x1, [x29, #-0xc8]
   aa684: 52800403     	mov	w3, #0x20               // =32
   aa688: 94000000     	bl	0xaa688 <PVRSRVBridgeRGXKickTA3D2+0x488>   ; CALL OSCopyFromUser
   aa68c: 34001240     	cbz	w0, 0xaa8d4 <PVRSRVBridgeRGXKickTA3D2+0x6d4>
   aa690: aa1f03f9     	mov	x25, xzr
   aa694: 52800068     	mov	w8, #0x3                // =3
   aa698: aa1f03fb     	mov	x27, xzr
   aa69c: f85783a9     	ldur	x9, [x29, #-0x88]
   aa6a0: b9000128     	str	w8, [x9]
   aa6a4: f9400260     	ldr	x0, [x19]
   aa6a8: 94000000     	bl	0xaa6a8 <PVRSRVBridgeRGXKickTA3D2+0x4a8>   ; CALL LockHandle
   aa6ac: f85e83a8     	ldur	x8, [x29, #-0x18]
   aa6b0: b40000a8     	cbz	x8, 0xaa6c4 <PVRSRVBridgeRGXKickTA3D2+0x4c4>
   aa6b4: f9400260     	ldr	x0, [x19]
   aa6b8: aa1503e1     	mov	x1, x21
   aa6bc: 52800202     	mov	w2, #0x10               // =16
   aa6c0: 94000000     	bl	0xaa6c0 <PVRSRVBridgeRGXKickTA3D2+0x4c0>   ; CALL PVRSRVReleaseHand[...]
   aa6c4: f85c03a8     	ldur	x8, [x29, #-0x40]
   aa6c8: b4000248     	cbz	x8, 0xaa710 <PVRSRVBridgeRGXKickTA3D2+0x510>
   aa6cc: b940ce88     	ldr	w8, [x20, #0xcc]
   aa6d0: 34000208     	cbz	w8, 0xaa710 <PVRSRVBridgeRGXKickTA3D2+0x510>
   aa6d4: aa1f03f5     	mov	x21, xzr
   aa6d8: 14000004     	b	0xaa6e8 <PVRSRVBridgeRGXKickTA3D2+0x4e8>
   aa6dc: 910006b5     	add	x21, x21, #0x1
   aa6e0: eb2842bf     	cmp	x21, w8, uxtw
   aa6e4: 54000162     	b.hs	0xaa710 <PVRSRVBridgeRGXKickTA3D2+0x510>
   aa6e8: b4ffffbc     	cbz	x28, 0xaa6dc <PVRSRVBridgeRGXKickTA3D2+0x4dc>
   aa6ec: f8757b89     	ldr	x9, [x28, x21, lsl #3]
   aa6f0: b4ffff69     	cbz	x9, 0xaa6dc <PVRSRVBridgeRGXKickTA3D2+0x4dc>
   aa6f4: f9400260     	ldr	x0, [x19]
   aa6f8: f85c03a8     	ldur	x8, [x29, #-0x40]
   aa6fc: f8757901     	ldr	x1, [x8, x21, lsl #3]
   aa700: 528002c2     	mov	w2, #0x16               // =22
   aa704: 94000000     	bl	0xaa704 <PVRSRVBridgeRGXKickTA3D2+0x504>   ; CALL PVRSRVReleaseHand[...]
   aa708: b940ce88     	ldr	w8, [x20, #0xcc]
   aa70c: 17fffff4     	b	0xaa6dc <PVRSRVBridgeRGXKickTA3D2+0x4dc>
   aa710: f85b03b7     	ldur	x23, [x29, #-0x50]
   aa714: b4000237     	cbz	x23, 0xaa758 <PVRSRVBridgeRGXKickTA3D2+0x558>
   aa718: b940d288     	ldr	w8, [x20, #0xd0]
   aa71c: 340001e8     	cbz	w8, 0xaa758 <PVRSRVBridgeRGXKickTA3D2+0x558>
   aa720: aa1f03f5     	mov	x21, xzr
   aa724: 14000004     	b	0xaa734 <PVRSRVBridgeRGXKickTA3D2+0x534>
   aa728: 910006b5     	add	x21, x21, #0x1
   aa72c: eb2842bf     	cmp	x21, w8, uxtw
   aa730: 54000142     	b.hs	0xaa758 <PVRSRVBridgeRGXKickTA3D2+0x558>
   aa734: b4ffffb6     	cbz	x22, 0xaa728 <PVRSRVBridgeRGXKickTA3D2+0x528>
   aa738: f8757ac9     	ldr	x9, [x22, x21, lsl #3]
   aa73c: b4ffff69     	cbz	x9, 0xaa728 <PVRSRVBridgeRGXKickTA3D2+0x528>
   aa740: f9400260     	ldr	x0, [x19]
   aa744: f8757ae1     	ldr	x1, [x23, x21, lsl #3]
   aa748: 528002c2     	mov	w2, #0x16               // =22
   aa74c: 94000000     	bl	0xaa74c <PVRSRVBridgeRGXKickTA3D2+0x54c>   ; CALL PVRSRVReleaseHand[...]
   aa750: b940d288     	ldr	w8, [x20, #0xd0]
   aa754: 17fffff5     	b	0xaa728 <PVRSRVBridgeRGXKickTA3D2+0x528>
   aa758: b4000238     	cbz	x24, 0xaa79c <PVRSRVBridgeRGXKickTA3D2+0x59c>
   aa75c: b940ca88     	ldr	w8, [x20, #0xc8]
   aa760: 340001e8     	cbz	w8, 0xaa79c <PVRSRVBridgeRGXKickTA3D2+0x59c>
   aa764: aa1f03f5     	mov	x21, xzr
   aa768: 14000004     	b	0xaa778 <PVRSRVBridgeRGXKickTA3D2+0x578>
   aa76c: 910006b5     	add	x21, x21, #0x1
   aa770: eb2842bf     	cmp	x21, w8, uxtw
   aa774: 54000142     	b.hs	0xaa79c <PVRSRVBridgeRGXKickTA3D2+0x59c>
   aa778: b4ffffba     	cbz	x26, 0xaa76c <PVRSRVBridgeRGXKickTA3D2+0x56c>
   aa77c: f8757b49     	ldr	x9, [x26, x21, lsl #3]
   aa780: b4ffff69     	cbz	x9, 0xaa76c <PVRSRVBridgeRGXKickTA3D2+0x56c>
   aa784: f9400260     	ldr	x0, [x19]
   aa788: f8757b01     	ldr	x1, [x24, x21, lsl #3]
   aa78c: 528002c2     	mov	w2, #0x16               // =22
   aa790: 94000000     	bl	0xaa790 <PVRSRVBridgeRGXKickTA3D2+0x590>   ; CALL PVRSRVReleaseHand[...]
   aa794: b940ca88     	ldr	w8, [x20, #0xc8]
   aa798: 17fffff5     	b	0xaa76c <PVRSRVBridgeRGXKickTA3D2+0x56c>
   aa79c: f85e03a8     	ldur	x8, [x29, #-0x20]
   aa7a0: b40000a8     	cbz	x8, 0xaa7b4 <PVRSRVBridgeRGXKickTA3D2+0x5b4>
   aa7a4: f9400260     	ldr	x0, [x19]
   aa7a8: f85a83a1     	ldur	x1, [x29, #-0x58]
   aa7ac: 528002c2     	mov	w2, #0x16               // =22
   aa7b0: 94000000     	bl	0xaa7b0 <PVRSRVBridgeRGXKickTA3D2+0x5b0>   ; CALL PVRSRVReleaseHand[...]
   aa7b4: f9400688     	ldr	x8, [x20, #0x8]
   aa7b8: b40000e8     	cbz	x8, 0xaa7d4 <PVRSRVBridgeRGXKickTA3D2+0x5d4>
   aa7bc: f85d83a8     	ldur	x8, [x29, #-0x28]
   aa7c0: b40000a8     	cbz	x8, 0xaa7d4 <PVRSRVBridgeRGXKickTA3D2+0x5d4>
   aa7c4: f9400260     	ldr	x0, [x19]
   aa7c8: f85983a1     	ldur	x1, [x29, #-0x68]
   aa7cc: 52800362     	mov	w2, #0x1b               // =27
   aa7d0: 94000000     	bl	0xaa7d0 <PVRSRVBridgeRGXKickTA3D2+0x5d0>   ; CALL PVRSRVReleaseHand[...]
   aa7d4: f9401688     	ldr	x8, [x20, #0x28]
   aa7d8: b40000e8     	cbz	x8, 0xaa7f4 <PVRSRVBridgeRGXKickTA3D2+0x5f4>
   aa7dc: f85d03a8     	ldur	x8, [x29, #-0x30]
   aa7e0: b40000a8     	cbz	x8, 0xaa7f4 <PVRSRVBridgeRGXKickTA3D2+0x5f4>
   aa7e4: f9400260     	ldr	x0, [x19]
   aa7e8: f85903a1     	ldur	x1, [x29, #-0x70]
   aa7ec: 52800382     	mov	w2, #0x1c               // =28
   aa7f0: 94000000     	bl	0xaa7f0 <PVRSRVBridgeRGXKickTA3D2+0x5f0>   ; CALL PVRSRVReleaseHand[...]
   aa7f4: f9400a88     	ldr	x8, [x20, #0x10]
   aa7f8: b40000e8     	cbz	x8, 0xaa814 <PVRSRVBridgeRGXKickTA3D2+0x614>
   aa7fc: f85c83a8     	ldur	x8, [x29, #-0x38]
   aa800: b40000a8     	cbz	x8, 0xaa814 <PVRSRVBridgeRGXKickTA3D2+0x614>
   aa804: f9400260     	ldr	x0, [x19]
   aa808: f85883a1     	ldur	x1, [x29, #-0x78]
   aa80c: 52800382     	mov	w2, #0x1c               // =28
   aa810: 94000000     	bl	0xaa810 <PVRSRVBridgeRGXKickTA3D2+0x610>   ; CALL PVRSRVReleaseHand[...]
   aa814: b400023b     	cbz	x27, 0xaa858 <PVRSRVBridgeRGXKickTA3D2+0x658>
   aa818: b940f688     	ldr	w8, [x20, #0xf4]
   aa81c: 340001e8     	cbz	w8, 0xaa858 <PVRSRVBridgeRGXKickTA3D2+0x658>
   aa820: aa1f03f5     	mov	x21, xzr
   aa824: 14000004     	b	0xaa834 <PVRSRVBridgeRGXKickTA3D2+0x634>
   aa828: 910006b5     	add	x21, x21, #0x1
   aa82c: eb2842bf     	cmp	x21, w8, uxtw
   aa830: 54000142     	b.hs	0xaa858 <PVRSRVBridgeRGXKickTA3D2+0x658>
   aa834: b4ffffb9     	cbz	x25, 0xaa828 <PVRSRVBridgeRGXKickTA3D2+0x628>
   aa838: f8757b29     	ldr	x9, [x25, x21, lsl #3]
   aa83c: b4ffff69     	cbz	x9, 0xaa828 <PVRSRVBridgeRGXKickTA3D2+0x628>
   aa840: f9400260     	ldr	x0, [x19]
   aa844: f8757b61     	ldr	x1, [x27, x21, lsl #3]
   aa848: 52800082     	mov	w2, #0x4                // =4
   aa84c: 94000000     	bl	0xaa84c <PVRSRVBridgeRGXKickTA3D2+0x64c>   ; CALL PVRSRVReleaseHand[...]
   aa850: b940f688     	ldr	w8, [x20, #0xf4]
   aa854: 17fffff5     	b	0xaa828 <PVRSRVBridgeRGXKickTA3D2+0x628>
   aa858: f9400260     	ldr	x0, [x19]
   aa85c: 94000000     	bl	0xaa85c <PVRSRVBridgeRGXKickTA3D2+0x65c>   ; CALL UnlockHandle
   aa860: f85b83a0     	ldur	x0, [x29, #-0x48]
   aa864: b4000120     	cbz	x0, 0xaa888 <PVRSRVBridgeRGXKickTA3D2+0x688>
   aa868: b85a43a8     	ldur	w8, [x29, #-0x5c]
   aa86c: 340000c8     	cbz	w8, 0xaa884 <PVRSRVBridgeRGXKickTA3D2+0x684>
   aa870: f85803a8     	ldur	x8, [x29, #-0x80]
   aa874: 92407d02     	and	x2, x8, #0xffffffff
   aa878: 2a1f03e1     	mov	w1, wzr
   aa87c: 94000000     	bl	0xaa87c <PVRSRVBridgeRGXKickTA3D2+0x67c>   ; CALL memset
   aa880: 14000002     	b	0xaa888 <PVRSRVBridgeRGXKickTA3D2+0x688>
   aa884: 94000000     	bl	0xaa884 <PVRSRVBridgeRGXKickTA3D2+0x684>   ; CALL OSFreeMemNoStats
   aa888: f85f03a8     	ldur	x8, [x29, #-0x10]
   aa88c: d2800009     	mov	x9, #0x0                // =0
   aa890: f2a00009     	movk	x9, #0x0, lsl #16
   aa894: f2c00009     	movk	x9, #0x0, lsl #32
   aa898: f2e00009     	movk	x9, #0x0, lsl #48
   aa89c: f9400129     	ldr	x9, [x9]
   aa8a0: eb08013f     	cmp	x9, x8
   aa8a4: 54002ca1     	b.ne	0xaae38 <PVRSRVBridgeRGXKickTA3D2+0xc38>
   aa8a8: aa1f03e0     	mov	x0, xzr
   aa8ac: 910983ff     	add	sp, sp, #0x260
   aa8b0: a9454ff4     	ldp	x20, x19, [sp, #0x50]
   aa8b4: a94457f6     	ldp	x22, x21, [sp, #0x40]
   aa8b8: a9435ff8     	ldp	x24, x23, [sp, #0x30]
   aa8bc: a94267fa     	ldp	x26, x25, [sp, #0x20]
   aa8c0: a9416ffc     	ldp	x28, x27, [sp, #0x10]
   aa8c4: a8c67bfd     	ldp	x29, x30, [sp], #0x60
   aa8c8: d65f03c0     	ret
   aa8cc: a9355fbf     	stp	xzr, x23, [x29, #-0xb0]
   aa8d0: 17fffec6     	b	0xaa3e8 <PVRSRVBridgeRGXKickTA3D2+0x1e8>
   aa8d4: f81303bb     	stur	x27, [x29, #-0xd0]
   aa8d8: f85383a9     	ldur	x9, [x29, #-0xc8]
   aa8dc: 39007d3f     	strb	wzr, [x9, #0x1f]
   aa8e0: b940fa9b     	ldr	w27, [x20, #0xf8]
   aa8e4: 11010335     	add	w21, w25, #0x40
   aa8e8: 8b3542e8     	add	x8, x23, w21, uxtw
   aa8ec: 7100037f     	cmp	w27, #0x0
   aa8f0: 9a8803f9     	csel	x25, xzr, x8, eq
   aa8f4: 340000fb     	cbz	w27, 0xaa910 <PVRSRVBridgeRGXKickTA3D2+0x710>
   aa8f8: f9403e82     	ldr	x2, [x20, #0x78]
   aa8fc: aa1f03e0     	mov	x0, xzr
   aa900: aa1903e1     	mov	x1, x25
   aa904: aa1b03e3     	mov	x3, x27
   aa908: 94000000     	bl	0xaa908 <PVRSRVBridgeRGXKickTA3D2+0x708>   ; CALL OSCopyFromUser
   aa90c: 35000540     	cbnz	w0, 0xaa9b4 <PVRSRVBridgeRGXKickTA3D2+0x7b4>
   aa910: b940c697     	ldr	w23, [x20, #0xc4]
   aa914: 0b150375     	add	w21, w27, w21
   aa918: f85b83a8     	ldur	x8, [x29, #-0x48]
   aa91c: 8b354108     	add	x8, x8, w21, uxtw
   aa920: 710002ff     	cmp	w23, #0x0
   aa924: 9a8803fb     	csel	x27, xzr, x8, eq
   aa928: 340000f7     	cbz	w23, 0xaa944 <PVRSRVBridgeRGXKickTA3D2+0x744>
   aa92c: f9403a82     	ldr	x2, [x20, #0x70]
   aa930: aa1f03e0     	mov	x0, xzr
   aa934: aa1b03e1     	mov	x1, x27
   aa938: aa1703e3     	mov	x3, x23
   aa93c: 94000000     	bl	0xaa93c <PVRSRVBridgeRGXKickTA3D2+0x73c>   ; CALL OSCopyFromUser
   aa940: 350003a0     	cbnz	w0, 0xaa9b4 <PVRSRVBridgeRGXKickTA3D2+0x7b4>
   aa944: a93267bb     	stp	x27, x25, [x29, #-0xe0]
   aa948: b940c29b     	ldr	w27, [x20, #0xc0]
   aa94c: 0b1502f9     	add	w25, w23, w21
   aa950: f85b83a8     	ldur	x8, [x29, #-0x48]
   aa954: 8b394108     	add	x8, x8, w25, uxtw
   aa958: 7100037f     	cmp	w27, #0x0
   aa95c: 9a8803f5     	csel	x21, xzr, x8, eq
   aa960: 340000fb     	cbz	w27, 0xaa97c <PVRSRVBridgeRGXKickTA3D2+0x77c>
   aa964: f9403682     	ldr	x2, [x20, #0x68]
   aa968: aa1f03e0     	mov	x0, xzr
   aa96c: aa1503e1     	mov	x1, x21
   aa970: aa1b03e3     	mov	x3, x27
   aa974: 94000000     	bl	0xaa974 <PVRSRVBridgeRGXKickTA3D2+0x774>   ; CALL OSCopyFromUser
   aa978: 350001e0     	cbnz	w0, 0xaa9b4 <PVRSRVBridgeRGXKickTA3D2+0x7b4>
   aa97c: f81183b5     	stur	x21, [x29, #-0xe8]
   aa980: b940f695     	ldr	w21, [x20, #0xf4]
   aa984: 0b190379     	add	w25, w27, w25
   aa988: f85b83bb     	ldur	x27, [x29, #-0x48]
   aa98c: 8b394368     	add	x8, x27, w25, uxtw
   aa990: 710002bf     	cmp	w21, #0x0
   aa994: 9a8803f7     	csel	x23, xzr, x8, eq
   aa998: 34000515     	cbz	w21, 0xaaa38 <PVRSRVBridgeRGXKickTA3D2+0x838>
   aa99c: f9403282     	ldr	x2, [x20, #0x60]
   aa9a0: d37ef6a3     	lsl	x3, x21, #2
   aa9a4: aa1f03e0     	mov	x0, xzr
   aa9a8: aa1703e1     	mov	x1, x23
   aa9ac: 94000000     	bl	0xaa9ac <PVRSRVBridgeRGXKickTA3D2+0x7ac>   ; CALL OSCopyFromUser
   aa9b0: 340004a0     	cbz	w0, 0xaaa44 <PVRSRVBridgeRGXKickTA3D2+0x844>
   aa9b4: aa1f03f9     	mov	x25, xzr
   aa9b8: 52800068     	mov	w8, #0x3                // =3
   aa9bc: aa1f03fb     	mov	x27, xzr
   aa9c0: 17fffe84     	b	0xaa3d0 <PVRSRVBridgeRGXKickTA3D2+0x1d0>
   aa9c4: f81403b9     	stur	x25, [x29, #-0xc0]
   aa9c8: b940ca88     	ldr	w8, [x20, #0xc8]
   aa9cc: 0b080ab9     	add	w25, w21, w8, lsl #2
   aa9d0: 34000308     	cbz	w8, 0xaaa30 <PVRSRVBridgeRGXKickTA3D2+0x830>
   aa9d4: f9401e82     	ldr	x2, [x20, #0x38]
   aa9d8: 8b3542f5     	add	x21, x23, w21, uxtw
   aa9dc: d37ef503     	lsl	x3, x8, #2
   aa9e0: aa1f03e0     	mov	x0, xzr
   aa9e4: aa1503e1     	mov	x1, x21
   aa9e8: 94000000     	bl	0xaa9e8 <PVRSRVBridgeRGXKickTA3D2+0x7e8>   ; CALL OSCopyFromUser
   aa9ec: 35ffe020     	cbnz	w0, 0xaa5f0 <PVRSRVBridgeRGXKickTA3D2+0x3f0>
   aa9f0: f81683b5     	stur	x21, [x29, #-0x98]
   aa9f4: 17ffff16     	b	0xaa64c <PVRSRVBridgeRGXKickTA3D2+0x44c>
   aa9f8: f81603b8     	stur	x24, [x29, #-0xa0]
   aa9fc: f81483bf     	stur	xzr, [x29, #-0xb8]
   aaa00: 17fffed4     	b	0xaa550 <PVRSRVBridgeRGXKickTA3D2+0x350>
   aaa04: aa1f03fc     	mov	x28, xzr
   aaa08: a93bffbf     	stp	xzr, xzr, [x29, #-0x48]
   aaa0c: aa1f03f6     	mov	x22, xzr
   aaa10: f81b03bf     	stur	xzr, [x29, #-0x50]
   aaa14: aa1f03fa     	mov	x26, xzr
   aaa18: aa1f03f8     	mov	x24, xzr
   aaa1c: aa1f03f9     	mov	x25, xzr
   aaa20: aa1f03fb     	mov	x27, xzr
   aaa24: b81a43bf     	stur	wzr, [x29, #-0x5c]
   aaa28: 52802b48     	mov	w8, #0x15a              // =346
   aaa2c: 17fffe3d     	b	0xaa320 <PVRSRVBridgeRGXKickTA3D2+0x120>
   aaa30: f81683bf     	stur	xzr, [x29, #-0x98]
   aaa34: 17ffff06     	b	0xaa64c <PVRSRVBridgeRGXKickTA3D2+0x44c>
   aaa38: f81103b7     	stur	x23, [x29, #-0xf0]
   aaa3c: 2a1f03e8     	mov	w8, wzr
   aaa40: 14000003     	b	0xaaa4c <PVRSRVBridgeRGXKickTA3D2+0x84c>
   aaa44: f81103b7     	stur	x23, [x29, #-0xf0]
   aaa48: b940f688     	ldr	w8, [x20, #0xf4]
   aaa4c: 0b150b29     	add	w9, w25, w21, lsl #2
   aaa50: 0b080d2a     	add	w10, w9, w8, lsl #3
   aaa54: 8b294377     	add	x23, x27, w9, uxtw
   aaa58: 8b0a0375     	add	x21, x27, x10
   aaa5c: 7100011f     	cmp	w8, #0x0
   aaa60: 9a9703f9     	csel	x25, xzr, x23, eq
   aaa64: 9a9503fb     	csel	x27, xzr, x21, eq
   aaa68: 34000188     	cbz	w8, 0xaaa98 <PVRSRVBridgeRGXKickTA3D2+0x898>
   aaa6c: f9405682     	ldr	x2, [x20, #0xa8]
   aaa70: 2a0803e8     	mov	w8, w8
   aaa74: d37df103     	lsl	x3, x8, #3
   aaa78: aa1f03e0     	mov	x0, xzr
   aaa7c: aa1b03e1     	mov	x1, x27
   aaa80: 94000000     	bl	0xaaa80 <PVRSRVBridgeRGXKickTA3D2+0x880>   ; CALL OSCopyFromUser
   aaa84: 340000a0     	cbz	w0, 0xaaa98 <PVRSRVBridgeRGXKickTA3D2+0x898>
   aaa88: 52800068     	mov	w8, #0x3                // =3
   aaa8c: aa1703f9     	mov	x25, x23
   aaa90: aa1503fb     	mov	x27, x21
   aaa94: 17fffe4f     	b	0xaa3d0 <PVRSRVBridgeRGXKickTA3D2+0x1d0>
   aaa98: f9400260     	ldr	x0, [x19]
   aaa9c: 94000000     	bl	0xaaa9c <PVRSRVBridgeRGXKickTA3D2+0x89c>   ; CALL LockHandle
   aaaa0: f9400260     	ldr	x0, [x19]
   aaaa4: d10063a1     	sub	x1, x29, #0x18
   aaaa8: f85703a2     	ldur	x2, [x29, #-0x90]
   aaaac: 52800203     	mov	w3, #0x10               // =16
   aaab0: 52800024     	mov	w4, #0x1                // =1
   aaab4: 94000000     	bl	0xaaab4 <PVRSRVBridgeRGXKickTA3D2+0x8b4>   ; CALL PVRSRVLookupHandl[...]
   aaab8: f85783a8     	ldur	x8, [x29, #-0x88]
   aaabc: b9000100     	str	w0, [x8]
   aaac0: 35001b60     	cbnz	w0, 0xaae2c <PVRSRVBridgeRGXKickTA3D2+0xc2c>
   aaac4: b940ce88     	ldr	w8, [x20, #0xcc]
   aaac8: f85c03a9     	ldur	x9, [x29, #-0x40]
   aaacc: 34000248     	cbz	w8, 0xaab14 <PVRSRVBridgeRGXKickTA3D2+0x914>
   aaad0: aa1f03f5     	mov	x21, xzr
   aaad4: aa1c03f7     	mov	x23, x28
   aaad8: f9400260     	ldr	x0, [x19]
   aaadc: f8757922     	ldr	x2, [x9, x21, lsl #3]
   aaae0: aa1703e1     	mov	x1, x23
   aaae4: 528002c3     	mov	w3, #0x16               // =22
   aaae8: 52800024     	mov	w4, #0x1                // =1
   aaaec: 94000000     	bl	0xaaaec <PVRSRVBridgeRGXKickTA3D2+0x8ec>   ; CALL PVRSRVLookupHandl[...]
   aaaf0: f85783a8     	ldur	x8, [x29, #-0x88]
   aaaf4: b9000100     	str	w0, [x8]
   aaaf8: 350019a0     	cbnz	w0, 0xaae2c <PVRSRVBridgeRGXKickTA3D2+0xc2c>
   aaafc: b940ce88     	ldr	w8, [x20, #0xcc]
   aab00: 910006b5     	add	x21, x21, #0x1
   aab04: 910022f7     	add	x23, x23, #0x8
   aab08: eb0802bf     	cmp	x21, x8
   aab0c: f85c03a9     	ldur	x9, [x29, #-0x40]
   aab10: 54fffe43     	b.lo	0xaaad8 <PVRSRVBridgeRGXKickTA3D2+0x8d8>
   aab14: b940d288     	ldr	w8, [x20, #0xd0]
   aab18: 34000248     	cbz	w8, 0xaab60 <PVRSRVBridgeRGXKickTA3D2+0x960>
   aab1c: aa1f03f5     	mov	x21, xzr
   aab20: aa1603f7     	mov	x23, x22
   aab24: f9400260     	ldr	x0, [x19]
   aab28: f85b03a8     	ldur	x8, [x29, #-0x50]
   aab2c: f8757902     	ldr	x2, [x8, x21, lsl #3]
   aab30: aa1703e1     	mov	x1, x23
   aab34: 528002c3     	mov	w3, #0x16               // =22
   aab38: 52800024     	mov	w4, #0x1                // =1
   aab3c: 94000000     	bl	0xaab3c <PVRSRVBridgeRGXKickTA3D2+0x93c>   ; CALL PVRSRVLookupHandl[...]
   aab40: f85783a8     	ldur	x8, [x29, #-0x88]
   aab44: b9000100     	str	w0, [x8]
   aab48: 35001720     	cbnz	w0, 0xaae2c <PVRSRVBridgeRGXKickTA3D2+0xc2c>
   aab4c: b940d288     	ldr	w8, [x20, #0xd0]
   aab50: 910006b5     	add	x21, x21, #0x1
   aab54: 910022f7     	add	x23, x23, #0x8
   aab58: eb0802bf     	cmp	x21, x8
   aab5c: 54fffe43     	b.lo	0xaab24 <PVRSRVBridgeRGXKickTA3D2+0x924>
   aab60: b940ca88     	ldr	w8, [x20, #0xc8]
   aab64: f9400260     	ldr	x0, [x19]
   aab68: 34000228     	cbz	w8, 0xaabac <PVRSRVBridgeRGXKickTA3D2+0x9ac>
   aab6c: aa1f03f5     	mov	x21, xzr
   aab70: aa1a03f7     	mov	x23, x26
   aab74: f8757b02     	ldr	x2, [x24, x21, lsl #3]
   aab78: aa1703e1     	mov	x1, x23
   aab7c: 528002c3     	mov	w3, #0x16               // =22
   aab80: 52800024     	mov	w4, #0x1                // =1
   aab84: 94000000     	bl	0xaab84 <PVRSRVBridgeRGXKickTA3D2+0x984>   ; CALL PVRSRVLookupHandl[...]
   aab88: f85783a8     	ldur	x8, [x29, #-0x88]
   aab8c: b9000100     	str	w0, [x8]
   aab90: 350014e0     	cbnz	w0, 0xaae2c <PVRSRVBridgeRGXKickTA3D2+0xc2c>
   aab94: b940ca88     	ldr	w8, [x20, #0xc8]
   aab98: f9400260     	ldr	x0, [x19]
   aab9c: 910006b5     	add	x21, x21, #0x1
   aaba0: 910022f7     	add	x23, x23, #0x8
   aaba4: eb0802bf     	cmp	x21, x8
   aaba8: 54fffe63     	b.lo	0xaab74 <PVRSRVBridgeRGXKickTA3D2+0x974>
   aabac: d10083a1     	sub	x1, x29, #0x20
   aabb0: f85a83a2     	ldur	x2, [x29, #-0x58]
   aabb4: 528002c3     	mov	w3, #0x16               // =22
   aabb8: 52800024     	mov	w4, #0x1                // =1
   aabbc: 94000000     	bl	0xaabbc <PVRSRVBridgeRGXKickTA3D2+0x9bc>   ; CALL PVRSRVLookupHandl[...]
   aabc0: f85783a8     	ldur	x8, [x29, #-0x88]
   aabc4: b9000100     	str	w0, [x8]
   aabc8: 35001320     	cbnz	w0, 0xaae2c <PVRSRVBridgeRGXKickTA3D2+0xc2c>
   aabcc: f9400688     	ldr	x8, [x20, #0x8]
   aabd0: b4000148     	cbz	x8, 0xaabf8 <PVRSRVBridgeRGXKickTA3D2+0x9f8>
   aabd4: f9400260     	ldr	x0, [x19]
   aabd8: d100a3a1     	sub	x1, x29, #0x28
   aabdc: f85983a2     	ldur	x2, [x29, #-0x68]
   aabe0: 52800363     	mov	w3, #0x1b               // =27
   aabe4: 52800024     	mov	w4, #0x1                // =1
   aabe8: 94000000     	bl	0xaabe8 <PVRSRVBridgeRGXKickTA3D2+0x9e8>   ; CALL PVRSRVLookupHandl[...]
   aabec: f85783a8     	ldur	x8, [x29, #-0x88]
   aabf0: b9000100     	str	w0, [x8]
   aabf4: 350011c0     	cbnz	w0, 0xaae2c <PVRSRVBridgeRGXKickTA3D2+0xc2c>
   aabf8: f9401688     	ldr	x8, [x20, #0x28]
   aabfc: b4000148     	cbz	x8, 0xaac24 <PVRSRVBridgeRGXKickTA3D2+0xa24>
   aac00: f9400260     	ldr	x0, [x19]
   aac04: d100c3a1     	sub	x1, x29, #0x30
   aac08: f85903a2     	ldur	x2, [x29, #-0x70]
   aac0c: 52800383     	mov	w3, #0x1c               // =28
   aac10: 52800024     	mov	w4, #0x1                // =1
   aac14: 94000000     	bl	0xaac14 <PVRSRVBridgeRGXKickTA3D2+0xa14>   ; CALL PVRSRVLookupHandl[...]
   aac18: f85783a8     	ldur	x8, [x29, #-0x88]
   aac1c: b9000100     	str	w0, [x8]
   aac20: 35001060     	cbnz	w0, 0xaae2c <PVRSRVBridgeRGXKickTA3D2+0xc2c>
   aac24: f9400a88     	ldr	x8, [x20, #0x10]
   aac28: b4000148     	cbz	x8, 0xaac50 <PVRSRVBridgeRGXKickTA3D2+0xa50>
   aac2c: f9400260     	ldr	x0, [x19]
   aac30: d100e3a1     	sub	x1, x29, #0x38
   aac34: f85883a2     	ldur	x2, [x29, #-0x78]
   aac38: 52800383     	mov	w3, #0x1c               // =28
   aac3c: 52800024     	mov	w4, #0x1                // =1
   aac40: 94000000     	bl	0xaac40 <PVRSRVBridgeRGXKickTA3D2+0xa40>   ; CALL PVRSRVLookupHandl[...]
   aac44: f85783a8     	ldur	x8, [x29, #-0x88]
   aac48: b9000100     	str	w0, [x8]
   aac4c: 35000f00     	cbnz	w0, 0xaae2c <PVRSRVBridgeRGXKickTA3D2+0xc2c>
   aac50: b940f688     	ldr	w8, [x20, #0xf4]
   aac54: f9400260     	ldr	x0, [x19]
   aac58: 34000228     	cbz	w8, 0xaac9c <PVRSRVBridgeRGXKickTA3D2+0xa9c>
   aac5c: aa1f03f5     	mov	x21, xzr
   aac60: aa1903f7     	mov	x23, x25
   aac64: f8757b62     	ldr	x2, [x27, x21, lsl #3]
   aac68: aa1703e1     	mov	x1, x23
   aac6c: 52800083     	mov	w3, #0x4                // =4
   aac70: 52800024     	mov	w4, #0x1                // =1
   aac74: 94000000     	bl	0xaac74 <PVRSRVBridgeRGXKickTA3D2+0xa74>   ; CALL PVRSRVLookupHandl[...]
   aac78: f85783a8     	ldur	x8, [x29, #-0x88]
   aac7c: b9000100     	str	w0, [x8]
   aac80: 35000d60     	cbnz	w0, 0xaae2c <PVRSRVBridgeRGXKickTA3D2+0xc2c>
   aac84: b940f688     	ldr	w8, [x20, #0xf4]
   aac88: f9400260     	ldr	x0, [x19]
   aac8c: 910006b5     	add	x21, x21, #0x1
   aac90: 910022f7     	add	x23, x23, #0x8
   aac94: eb0802bf     	cmp	x21, x8
   aac98: 54fffe63     	b.lo	0xaac64 <PVRSRVBridgeRGXKickTA3D2+0xa64>
   aac9c: 94000000     	bl	0xaac9c <PVRSRVBridgeRGXKickTA3D2+0xa9c>   ; CALL UnlockHandle
   aaca0: f85e83a0     	ldur	x0, [x29, #-0x18]
   aaca4: b940ce88     	ldr	w8, [x20, #0xcc]
   aaca8: b81083a8     	stur	w8, [x29, #-0xf8]
   aacac: 2958a285     	ldp	w5, w8, [x20, #0xc4]
   aacb0: b810c3a8     	stur	w8, [x29, #-0xf4]
   aacb4: f85e03a8     	ldur	x8, [x29, #-0x20]
   aacb8: f81003a8     	stur	x8, [x29, #-0x100]
   aacbc: b940ea88     	ldr	w8, [x20, #0xe8]
   aacc0: b9015be8     	str	w8, [sp, #0x158]
   aacc4: b940ee88     	ldr	w8, [x20, #0xec]
   aacc8: b90157e8     	str	w8, [sp, #0x154]
   aaccc: b940b288     	ldr	w8, [x20, #0xb0]
   aacd0: b90153e8     	str	w8, [sp, #0x150]
   aacd4: b940b688     	ldr	w8, [x20, #0xb4]
   aacd8: b9014be8     	str	w8, [sp, #0x148]
   aacdc: b940ba88     	ldr	w8, [x20, #0xb8]
   aace0: b9014fe8     	str	w8, [sp, #0x14c]
   aace4: 29578688     	ldp	w8, w1, [x20, #0xbc]
   aace8: b90147e8     	str	w8, [sp, #0x144]
   aacec: 295ea28e     	ldp	w14, w8, [x20, #0xf4]
   aacf0: b90143e8     	str	w8, [sp, #0x140]
   aacf4: 295a0a88     	ldp	w8, w2, [x20, #0xd0]
   aacf8: b9015fe8     	str	w8, [sp, #0x15c]
   aacfc: 3943fe83     	ldrb	w3, [x20, #0xff]
   aad00: 3943fa84     	ldrb	w4, [x20, #0xfe]
   aad04: 3943f686     	ldrb	w6, [x20, #0xfd]
   aad08: 3943f287     	ldrb	w7, [x20, #0xfc]
   aad0c: a97d43be     	ldp	x30, x16, [x29, #-0x30]
   aad10: f85c83af     	ldur	x15, [x29, #-0x38]
   aad14: b940f28d     	ldr	w13, [x20, #0xf0]
   aad18: 295b2a8b     	ldp	w11, w10, [x20, #0xd8]
   aad1c: 295c3289     	ldp	w9, w12, [x20, #0xe0]
   aad20: f9400288     	ldr	x8, [x20]
   aad24: f85783b5     	ldur	x21, [x29, #-0x88]
   aad28: 910012b2     	add	x18, x21, #0x4
   aad2c: 910022b1     	add	x17, x21, #0x8
   aad30: f9009be8     	str	x8, [sp, #0x130]
   aad34: b9012be9     	str	w9, [sp, #0x128]
   aad38: b90123ea     	str	w10, [sp, #0x120]
   aad3c: b9011beb     	str	w11, [sp, #0x118]
   aad40: b90113ed     	str	w13, [sp, #0x110]
   aad44: b900fbee     	str	w14, [sp, #0xf8]
   aad48: a90ebffe     	stp	x30, x15, [sp, #0xe8]
   aad4c: f90073f0     	str	x16, [sp, #0xe0]
   aad50: b900dbec     	str	w12, [sp, #0xd8]
   aad54: 390343e7     	strb	w7, [sp, #0xd0]
   aad58: 390323e6     	strb	w6, [sp, #0xc8]
   aad5c: 390303e4     	strb	w4, [sp, #0xc0]
   aad60: f90087f9     	str	x25, [sp, #0x108]
   aad64: f85103a8     	ldur	x8, [x29, #-0xf0]
   aad68: f90083e8     	str	x8, [sp, #0x100]
   aad6c: 3902e3e3     	strb	w3, [sp, #0xb8]
   aad70: b900b3e2     	str	w2, [sp, #0xb0]
   aad74: f85183a8     	ldur	x8, [x29, #-0xe8]
   aad78: f90057e8     	str	x8, [sp, #0xa8]
   aad7c: b900a3e1     	str	w1, [sp, #0xa0]
   aad80: f85203a8     	ldur	x8, [x29, #-0xe0]
   aad84: f9004fe8     	str	x8, [sp, #0x98]
   aad88: b90093e5     	str	w5, [sp, #0x90]
   aad8c: f85283a8     	ldur	x8, [x29, #-0xd8]
   aad90: f90047e8     	str	x8, [sp, #0x88]
   aad94: b94143e8     	ldr	w8, [sp, #0x140]
   aad98: b90083e8     	str	w8, [sp, #0x80]
   aad9c: f85383a8     	ldur	x8, [x29, #-0xc8]
   aada0: a90723f1     	stp	x17, x8, [sp, #0x70]
   aada4: b94147e8     	ldr	w8, [sp, #0x144]
   aada8: b9006be8     	str	w8, [sp, #0x68]
   aadac: b9414be8     	ldr	w8, [sp, #0x148]
   aadb0: b90063e8     	str	w8, [sp, #0x60]
   aadb4: f85303a8     	ldur	x8, [x29, #-0xd0]
   aadb8: a90523f2     	stp	x18, x8, [sp, #0x50]
   aadbc: b9414fe8     	ldr	w8, [sp, #0x14c]
   aadc0: b9004be8     	str	w8, [sp, #0x48]
   aadc4: b94153e8     	ldr	w8, [sp, #0x150]
   aadc8: b90043e8     	str	w8, [sp, #0x40]
   aadcc: b94157e8     	ldr	w8, [sp, #0x154]
   aadd0: b9003be8     	str	w8, [sp, #0x38]
   aadd4: b9415be8     	ldr	w8, [sp, #0x158]
   aadd8: b90033e8     	str	w8, [sp, #0x30]
   aaddc: f85003a8     	ldur	x8, [x29, #-0x100]
   aade0: f90017e8     	str	x8, [sp, #0x28]
   aade4: f85683a8     	ldur	x8, [x29, #-0x98]
   aade8: f90013e8     	str	x8, [sp, #0x20]
   aadec: f85403a8     	ldur	x8, [x29, #-0xc0]
   aadf0: f9000fe8     	str	x8, [sp, #0x18]
   aadf4: b85083a1     	ldur	w1, [x29, #-0xf8]
   aadf8: aa1c03e2     	mov	x2, x28
   aadfc: a9750fa4     	ldp	x4, x3, [x29, #-0xb0]
   aae00: b9415fe5     	ldr	w5, [sp, #0x15c]
   aae04: aa1603e6     	mov	x6, x22
   aae08: f85603a7     	ldur	x7, [x29, #-0xa0]
   aae0c: f9000bfa     	str	x26, [sp, #0x10]
   aae10: b850c3a8     	ldur	w8, [x29, #-0xf4]
   aae14: b9000be8     	str	w8, [sp, #0x8]
   aae18: f85483a8     	ldur	x8, [x29, #-0xb8]
   aae1c: f90003e8     	str	x8, [sp]
   aae20: 94000000     	bl	0xaae20 <PVRSRVBridgeRGXKickTA3D2+0xc20>   ; CALL PVRSRVRGXKickTA3DKM
   aae24: b90002a0     	str	w0, [x21]
   aae28: 17fffd6c     	b	0xaa3d8 <PVRSRVBridgeRGXKickTA3D2+0x1d8>
   aae2c: f9400260     	ldr	x0, [x19]
   aae30: 94000000     	bl	0xaae30 <PVRSRVBridgeRGXKickTA3D2+0xc30>   ; CALL UnlockHandle
   aae34: 17fffd69     	b	0xaa3d8 <PVRSRVBridgeRGXKickTA3D2+0x1d8>
   aae38: 94000000     	bl	0xaae38 <PVRSRVBridgeRGXKickTA3D2+0xc38>   ; CALL __stack_chk_fail
