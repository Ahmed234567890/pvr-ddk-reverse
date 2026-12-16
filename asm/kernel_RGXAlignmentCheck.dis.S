
pvrsrvkm.ko:	file format elf64-littleaarch64

Disassembly of section .text:

0000000000073394 <RGXAlignmentCheck>:
   73394: d10183ff     	sub	sp, sp, #0x60
   73398: a9017bfd     	stp	x29, x30, [sp, #0x10]
   7339c: a90267fa     	stp	x26, x25, [sp, #0x20]
   733a0: a9035ff8     	stp	x24, x23, [sp, #0x30]
   733a4: a90457f6     	stp	x22, x21, [sp, #0x40]
   733a8: a9054ff4     	stp	x20, x19, [sp, #0x50]
   733ac: 910043fd     	add	x29, sp, #0x10
   733b0: aa0203f4     	mov	x20, x2
   733b4: d2800008     	mov	x8, #0x0                // =0
		00000000000733b4:  R_AARCH64_MOVW_UABS_G0_NC	__stack_chk_guard
   733b8: f2a00008     	movk	x8, #0x0, lsl #16
		00000000000733b8:  R_AARCH64_MOVW_UABS_G1_NC	__stack_chk_guard
   733bc: f2c00008     	movk	x8, #0x0, lsl #32
		00000000000733bc:  R_AARCH64_MOVW_UABS_G2_NC	__stack_chk_guard
   733c0: f2e00008     	movk	x8, #0x0, lsl #48
		00000000000733c0:  R_AARCH64_MOVW_UABS_G3	__stack_chk_guard
   733c4: f9400108     	ldr	x8, [x8]
   733c8: f90007e8     	str	x8, [sp, #0x8]
   733cc: f940c019     	ldr	x25, [x0, #0x180]
   733d0: 2a0103f6     	mov	w22, w1
   733d4: f90003ff     	str	xzr, [sp]
   733d8: 94000000     	bl	0x733d8 <RGXAlignmentCheck+0x44>
		00000000000733d8:  R_AARCH64_CALL26	PVRSRVGetPVRSRVData
   733dc: b9400008     	ldr	w8, [x0]
   733e0: 7100051f     	cmp	w8, #0x1
   733e4: 54000061     	b.ne	0x733f0 <RGXAlignmentCheck+0x5c>
   733e8: 2a1f03f3     	mov	w19, wzr
   733ec: 14000074     	b	0x735bc <RGXAlignmentCheck+0x228>
   733f0: f9410720     	ldr	x0, [x25, #0x208]
   733f4: b40002c0     	cbz	x0, 0x7344c <RGXAlignmentCheck+0xb8>
   733f8: 910003e1     	mov	x1, sp
   733fc: 94000000     	bl	0x733fc <RGXAlignmentCheck+0x68>
		00000000000733fc:  R_AARCH64_CALL26	DevmemAcquireCpuVirtAddr
   73400: 34000480     	cbz	w0, 0x73490 <RGXAlignmentCheck+0xfc>
   73404: 2a0003f3     	mov	w19, w0
   73408: d2800001     	mov	x1, #0x0                // =0
		0000000000073408:  R_AARCH64_MOVW_UABS_G0_NC	.rodata.str1.1+0x329fa
   7340c: d2800003     	mov	x3, #0x0                // =0
		000000000007340c:  R_AARCH64_MOVW_UABS_G0_NC	.rodata.str1.1+0x2a30d
   73410: f2a00001     	movk	x1, #0x0, lsl #16
		0000000000073410:  R_AARCH64_MOVW_UABS_G1_NC	.rodata.str1.1+0x329fa
   73414: f2a00003     	movk	x3, #0x0, lsl #16
		0000000000073414:  R_AARCH64_MOVW_UABS_G1_NC	.rodata.str1.1+0x2a30d
   73418: f2c00001     	movk	x1, #0x0, lsl #32
		0000000000073418:  R_AARCH64_MOVW_UABS_G2_NC	.rodata.str1.1+0x329fa
   7341c: f2c00003     	movk	x3, #0x0, lsl #32
		000000000007341c:  R_AARCH64_MOVW_UABS_G2_NC	.rodata.str1.1+0x2a30d
   73420: d2800004     	mov	x4, #0x0                // =0
		0000000000073420:  R_AARCH64_MOVW_UABS_G0_NC	.rodata.str1.1+0xd44a
   73424: f2e00001     	movk	x1, #0x0, lsl #48
		0000000000073424:  R_AARCH64_MOVW_UABS_G3	.rodata.str1.1+0x329fa
   73428: f2a00004     	movk	x4, #0x0, lsl #16
		0000000000073428:  R_AARCH64_MOVW_UABS_G1_NC	.rodata.str1.1+0xd44a
   7342c: f2e00003     	movk	x3, #0x0, lsl #48
		000000000007342c:  R_AARCH64_MOVW_UABS_G3	.rodata.str1.1+0x2a30d
   73430: f2c00004     	movk	x4, #0x0, lsl #32
		0000000000073430:  R_AARCH64_MOVW_UABS_G2_NC	.rodata.str1.1+0xd44a
   73434: f2e00004     	movk	x4, #0x0, lsl #48
		0000000000073434:  R_AARCH64_MOVW_UABS_G3	.rodata.str1.1+0xd44a
   73438: 52800040     	mov	w0, #0x2                // =2
   7343c: 5280fa02     	mov	w2, #0x7d0              // =2000
   73440: 2a1303e5     	mov	w5, w19
   73444: 94000000     	bl	0x73444 <RGXAlignmentCheck+0xb0>
		0000000000073444:  R_AARCH64_CALL26	PVRSRVDebugPrintf
   73448: 1400005d     	b	0x735bc <RGXAlignmentCheck+0x228>
   7344c: d2800001     	mov	x1, #0x0                // =0
		000000000007344c:  R_AARCH64_MOVW_UABS_G0_NC	.rodata.str1.1+0x329fa
   73450: d2800003     	mov	x3, #0x0                // =0
		0000000000073450:  R_AARCH64_MOVW_UABS_G0_NC	.rodata.str1.1+0x1b080
   73454: d2800004     	mov	x4, #0x0                // =0
		0000000000073454:  R_AARCH64_MOVW_UABS_G0_NC	.rodata.str1.1+0xd44a
   73458: f2a00001     	movk	x1, #0x0, lsl #16
		0000000000073458:  R_AARCH64_MOVW_UABS_G1_NC	.rodata.str1.1+0x329fa
   7345c: f2a00003     	movk	x3, #0x0, lsl #16
		000000000007345c:  R_AARCH64_MOVW_UABS_G1_NC	.rodata.str1.1+0x1b080
   73460: f2c00001     	movk	x1, #0x0, lsl #32
		0000000000073460:  R_AARCH64_MOVW_UABS_G2_NC	.rodata.str1.1+0x329fa
   73464: f2a00004     	movk	x4, #0x0, lsl #16
		0000000000073464:  R_AARCH64_MOVW_UABS_G1_NC	.rodata.str1.1+0xd44a
   73468: f2e00001     	movk	x1, #0x0, lsl #48
		0000000000073468:  R_AARCH64_MOVW_UABS_G3	.rodata.str1.1+0x329fa
   7346c: f2c00003     	movk	x3, #0x0, lsl #32
		000000000007346c:  R_AARCH64_MOVW_UABS_G2_NC	.rodata.str1.1+0x1b080
   73470: f2c00004     	movk	x4, #0x0, lsl #32
		0000000000073470:  R_AARCH64_MOVW_UABS_G2_NC	.rodata.str1.1+0xd44a
   73474: f2e00003     	movk	x3, #0x0, lsl #48
		0000000000073474:  R_AARCH64_MOVW_UABS_G3	.rodata.str1.1+0x1b080
   73478: f2e00004     	movk	x4, #0x0, lsl #48
		0000000000073478:  R_AARCH64_MOVW_UABS_G3	.rodata.str1.1+0xd44a
   7347c: 52800040     	mov	w0, #0x2                // =2
   73480: 5280f8a2     	mov	w2, #0x7c5              // =1989
   73484: 94000000     	bl	0x73484 <RGXAlignmentCheck+0xf0>
		0000000000073484:  R_AARCH64_CALL26	PVRSRVDebugPrintf
   73488: 52802993     	mov	w19, #0x14c             // =332
   7348c: 1400004c     	b	0x735bc <RGXAlignmentCheck+0x228>
   73490: f94003e9     	ldr	x9, [sp]
   73494: 9101b128     	add	x8, x9, #0x6c
   73498: f90003e8     	str	x8, [sp]
   7349c: b9406929     	ldr	w9, [x9, #0x68]
   734a0: 6b16013f     	cmp	w9, w22
   734a4: 54000481     	b.ne	0x73534 <RGXAlignmentCheck+0x1a0>
   734a8: 34000856     	cbz	w22, 0x735b0 <RGXAlignmentCheck+0x21c>
   734ac: aa1f03f7     	mov	x23, xzr
   734b0: 2a1f03f3     	mov	w19, wzr
   734b4: d2800015     	mov	x21, #0x0               // =0
		00000000000734b4:  R_AARCH64_MOVW_UABS_G0_NC	.rodata.str1.1+0x329fa
   734b8: f2a00015     	movk	x21, #0x0, lsl #16
		00000000000734b8:  R_AARCH64_MOVW_UABS_G1_NC	.rodata.str1.1+0x329fa
   734bc: 2a1603e9     	mov	w9, w22
   734c0: f2c00015     	movk	x21, #0x0, lsl #32
		00000000000734c0:  R_AARCH64_MOVW_UABS_G2_NC	.rodata.str1.1+0x329fa
   734c4: d100053a     	sub	x26, x9, #0x1
   734c8: f2e00015     	movk	x21, #0x0, lsl #48
		00000000000734c8:  R_AARCH64_MOVW_UABS_G3	.rodata.str1.1+0x329fa
   734cc: d2800018     	mov	x24, #0x0               // =0
		00000000000734cc:  R_AARCH64_MOVW_UABS_G0_NC	.rodata.str1.1+0x2e5af
   734d0: d2800016     	mov	x22, #0x0               // =0
		00000000000734d0:  R_AARCH64_MOVW_UABS_G0_NC	.rodata.str1.1+0xd44a
   734d4: f2a00018     	movk	x24, #0x0, lsl #16
		00000000000734d4:  R_AARCH64_MOVW_UABS_G1_NC	.rodata.str1.1+0x2e5af
   734d8: f2a00016     	movk	x22, #0x0, lsl #16
		00000000000734d8:  R_AARCH64_MOVW_UABS_G1_NC	.rodata.str1.1+0xd44a
   734dc: f2c00018     	movk	x24, #0x0, lsl #32
		00000000000734dc:  R_AARCH64_MOVW_UABS_G2_NC	.rodata.str1.1+0x2e5af
   734e0: f2c00016     	movk	x22, #0x0, lsl #32
		00000000000734e0:  R_AARCH64_MOVW_UABS_G2_NC	.rodata.str1.1+0xd44a
   734e4: f2e00018     	movk	x24, #0x0, lsl #48
		00000000000734e4:  R_AARCH64_MOVW_UABS_G3	.rodata.str1.1+0x2e5af
   734e8: f2e00016     	movk	x22, #0x0, lsl #48
		00000000000734e8:  R_AARCH64_MOVW_UABS_G3	.rodata.str1.1+0xd44a
   734ec: d37ef6e9     	lsl	x9, x23, #2
   734f0: b8696a86     	ldr	w6, [x20, x9]
   734f4: b8696907     	ldr	w7, [x8, x9]
   734f8: 6b0700df     	cmp	w6, w7
   734fc: 54000120     	b.eq	0x73520 <RGXAlignmentCheck+0x18c>
   73500: 52800040     	mov	w0, #0x2                // =2
   73504: aa1503e1     	mov	x1, x21
   73508: 5280fce2     	mov	w2, #0x7e7              // =2023
   7350c: aa1803e3     	mov	x3, x24
   73510: aa1603e4     	mov	x4, x22
   73514: 2a1703e5     	mov	w5, w23
   73518: 94000000     	bl	0x73518 <RGXAlignmentCheck+0x184>
		0000000000073518:  R_AARCH64_CALL26	PVRSRVDebugPrintf
   7351c: 528027f3     	mov	w19, #0x13f             // =319
   73520: eb17035f     	cmp	x26, x23
   73524: 540002e0     	b.eq	0x73580 <RGXAlignmentCheck+0x1ec>
   73528: f94003e8     	ldr	x8, [sp]
   7352c: 910006f7     	add	x23, x23, #0x1
   73530: 17ffffef     	b	0x734ec <RGXAlignmentCheck+0x158>
   73534: b9400106     	ldr	w6, [x8]
   73538: d2800001     	mov	x1, #0x0                // =0
		0000000000073538:  R_AARCH64_MOVW_UABS_G0_NC	.rodata.str1.1+0x329fa
   7353c: d2800003     	mov	x3, #0x0                // =0
		000000000007353c:  R_AARCH64_MOVW_UABS_G0_NC	.rodata.str1.1+0x2e55e
   73540: d2800004     	mov	x4, #0x0                // =0
		0000000000073540:  R_AARCH64_MOVW_UABS_G0_NC	.rodata.str1.1+0xd44a
   73544: f2a00001     	movk	x1, #0x0, lsl #16
		0000000000073544:  R_AARCH64_MOVW_UABS_G1_NC	.rodata.str1.1+0x329fa
   73548: f2a00003     	movk	x3, #0x0, lsl #16
		0000000000073548:  R_AARCH64_MOVW_UABS_G1_NC	.rodata.str1.1+0x2e55e
   7354c: f2c00001     	movk	x1, #0x0, lsl #32
		000000000007354c:  R_AARCH64_MOVW_UABS_G2_NC	.rodata.str1.1+0x329fa
   73550: f2a00004     	movk	x4, #0x0, lsl #16
		0000000000073550:  R_AARCH64_MOVW_UABS_G1_NC	.rodata.str1.1+0xd44a
   73554: f2e00001     	movk	x1, #0x0, lsl #48
		0000000000073554:  R_AARCH64_MOVW_UABS_G3	.rodata.str1.1+0x329fa
   73558: f2c00003     	movk	x3, #0x0, lsl #32
		0000000000073558:  R_AARCH64_MOVW_UABS_G2_NC	.rodata.str1.1+0x2e55e
   7355c: f2c00004     	movk	x4, #0x0, lsl #32
		000000000007355c:  R_AARCH64_MOVW_UABS_G2_NC	.rodata.str1.1+0xd44a
   73560: f2e00003     	movk	x3, #0x0, lsl #48
		0000000000073560:  R_AARCH64_MOVW_UABS_G3	.rodata.str1.1+0x2e55e
   73564: f2e00004     	movk	x4, #0x0, lsl #48
		0000000000073564:  R_AARCH64_MOVW_UABS_G3	.rodata.str1.1+0xd44a
   73568: 52800040     	mov	w0, #0x2                // =2
   7356c: 5280fb82     	mov	w2, #0x7dc              // =2012
   73570: 2a1603e5     	mov	w5, w22
   73574: 94000000     	bl	0x73574 <RGXAlignmentCheck+0x1e0>
		0000000000073574:  R_AARCH64_CALL26	PVRSRVDebugPrintf
   73578: 528027f3     	mov	w19, #0x13f             // =319
   7357c: 1400000e     	b	0x735b4 <RGXAlignmentCheck+0x220>
   73580: 7104fe7f     	cmp	w19, #0x13f
   73584: 54000181     	b.ne	0x735b4 <RGXAlignmentCheck+0x220>
   73588: d2800003     	mov	x3, #0x0                // =0
		0000000000073588:  R_AARCH64_MOVW_UABS_G0_NC	.rodata.str1.1+0x26df1
   7358c: f2a00003     	movk	x3, #0x0, lsl #16
		000000000007358c:  R_AARCH64_MOVW_UABS_G1_NC	.rodata.str1.1+0x26df1
   73590: f2c00003     	movk	x3, #0x0, lsl #32
		0000000000073590:  R_AARCH64_MOVW_UABS_G2_NC	.rodata.str1.1+0x26df1
   73594: f2e00003     	movk	x3, #0x0, lsl #48
		0000000000073594:  R_AARCH64_MOVW_UABS_G3	.rodata.str1.1+0x26df1
   73598: 52800040     	mov	w0, #0x2                // =2
   7359c: aa1503e1     	mov	x1, x21
   735a0: 5280fde2     	mov	w2, #0x7ef              // =2031
   735a4: aa1603e4     	mov	x4, x22
   735a8: 94000000     	bl	0x735a8 <RGXAlignmentCheck+0x214>
		00000000000735a8:  R_AARCH64_CALL26	PVRSRVDebugPrintf
   735ac: 14000002     	b	0x735b4 <RGXAlignmentCheck+0x220>
   735b0: 2a1f03f3     	mov	w19, wzr
   735b4: f9410720     	ldr	x0, [x25, #0x208]
   735b8: 94000000     	bl	0x735b8 <RGXAlignmentCheck+0x224>
		00000000000735b8:  R_AARCH64_CALL26	DevmemReleaseCpuVirtAddr
   735bc: f94007e8     	ldr	x8, [sp, #0x8]
   735c0: d2800009     	mov	x9, #0x0                // =0
		00000000000735c0:  R_AARCH64_MOVW_UABS_G0_NC	__stack_chk_guard
   735c4: f2a00009     	movk	x9, #0x0, lsl #16
		00000000000735c4:  R_AARCH64_MOVW_UABS_G1_NC	__stack_chk_guard
   735c8: f2c00009     	movk	x9, #0x0, lsl #32
		00000000000735c8:  R_AARCH64_MOVW_UABS_G2_NC	__stack_chk_guard
   735cc: f2e00009     	movk	x9, #0x0, lsl #48
		00000000000735cc:  R_AARCH64_MOVW_UABS_G3	__stack_chk_guard
   735d0: f9400129     	ldr	x9, [x9]
   735d4: eb08013f     	cmp	x9, x8
   735d8: 54000121     	b.ne	0x735fc <RGXAlignmentCheck+0x268>
   735dc: 2a1303e0     	mov	w0, w19
   735e0: a9454ff4     	ldp	x20, x19, [sp, #0x50]
   735e4: a94457f6     	ldp	x22, x21, [sp, #0x40]
   735e8: a9435ff8     	ldp	x24, x23, [sp, #0x30]
   735ec: a94267fa     	ldp	x26, x25, [sp, #0x20]
   735f0: a9417bfd     	ldp	x29, x30, [sp, #0x10]
   735f4: 910183ff     	add	sp, sp, #0x60
   735f8: d65f03c0     	ret
   735fc: 94000000     	bl	0x735fc <RGXAlignmentCheck+0x268>
		00000000000735fc:  R_AARCH64_CALL26	__stack_chk_fail
