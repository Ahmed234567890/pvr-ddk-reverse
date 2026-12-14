
/home/ahmed/Backups/phone-gpu-backup/pvr-bridge/bionic/lib/libsrv_um.so:	file format elf32-littlearm

Disassembly of section .text:

00041230 <RGXKickTA>:
   41230: b5f0         	push	{r4, r5, r6, r7, lr}
   41232: af03         	add	r7, sp, #0xc
   41234: e92d 0f00    	push.w	{r8, r9, r10, r11}
   41238: b081         	sub	sp, #0x4
   4123a: ed2d 8b08    	vpush	{d8, d9, d10, d11}
   4123e: f5ad 6dc5    	sub.w	sp, sp, #0x628
   41242: 9239         	str	r2, [sp, #0xe4]
   41244: 4606         	mov	r6, r0
   41246: f8df 08c0    	ldr.w	r0, [pc, #0x8c0]        @ 0x41b08 <RGXKickTA+0x8d8>
   4124a: 2e00         	cmp	r6, #0x0
   4124c: 4478         	add	r0, pc
   4124e: 6800         	ldr	r0, [r0]
   41250: 6800         	ldr	r0, [r0]
   41252: f847 0c44    	str	r0, [r7, #-68]
   41256: f000 87af    	beq.w	0x421b8 <RGXKickTA+0xf88> @ imm = #0xf5e
   4125a: 2900         	cmp	r1, #0x0
   4125c: 4689         	mov	r9, r1
   4125e: bf1c         	itt	ne
   41260: f8d9 0020    	ldrne.w	r0, [r9, #0x20]
   41264: 2800         	cmpne	r0, #0x0
   41266: f000 8799    	beq.w	0x4219c <RGXKickTA+0xf6c> @ imm = #0xf32
   4126a: 4630         	mov	r0, r6
   4126c: 2101         	movs	r1, #0x1
   4126e: 4698         	mov	r8, r3
   41270: 2401         	movs	r4, #0x1
   41272: f7e7 fbeb    	bl	0x28a4c <PVRSRVGetClientEventFilter> @ imm = #-0x1882a
   41276: 0780         	lsls	r0, r0, #0x1e
   41278: d513         	bpl	0x412a2 <RGXKickTA+0x72> @ imm = #0x26
   4127a: f8d9 2020    	ldr.w	r2, [r9, #0x20]
   4127e: 2000         	movs	r0, #0x0
   41280: f8d9 1004    	ldr.w	r1, [r9, #0x4]
   41284: 2310         	movs	r3, #0x10
   41286: f8cd 24e8    	str.w	r2, [sp, #0x4e8]
   4128a: f50d 629c    	add.w	r2, sp, #0x4e0
   4128e: f8cd 04ec    	str.w	r0, [sp, #0x4ec]
   41292: 4630         	mov	r0, r6
   41294: f8cd 14e4    	str.w	r1, [sp, #0x4e4]
   41298: 2101         	movs	r1, #0x1
   4129a: f8cd 44e0    	str.w	r4, [sp, #0x4e0]
   4129e: f7e7 fac3    	bl	0x28828 <PVRSRVWriteClientEvent> @ imm = #-0x18a7a
   412a2: f50d 7a84    	add.w	r10, sp, #0x108
   412a6: ed99 8b44    	vldr	d8, [r9, #272]
   412aa: f10a 0008    	add.w	r0, r10, #0x8
   412ae: f8d9 4020    	ldr.w	r4, [r9, #0x20]
   412b2: f8d9 510c    	ldr.w	r5, [r9, #0x10c]
   412b6: f980 88bf    	vst1.32	{d8[1]}, [r0:32]
   412ba: f10a 0004    	add.w	r0, r10, #0x4
   412be: 2c00         	cmp	r4, #0x0
   412c0: f980 883f    	vst1.32	{d8[0]}, [r0:32]
   412c4: 9542         	str	r5, [sp, #0x108]
   412c6: f000 87b1    	beq.w	0x4222c <RGXKickTA+0xffc> @ imm = #0xf62
   412ca: ee18 1b10    	vmov.32	r1, d8[0]
   412ce: 9640         	str	r6, [sp, #0x100]
   412d0: f8d9 6000    	ldr.w	r6, [r9]
   412d4: f8d9 b01c    	ldr.w	r11, [r9, #0x1c]
   412d8: f8cd 9114    	str.w	r9, [sp, #0x114]
   412dc: 06f0         	lsls	r0, r6, #0x1b
   412de: 953c         	str	r5, [sp, #0xf0]
   412e0: 9136         	str	r1, [sp, #0xd8]
   412e2: d44b         	bmi	0x4137c <RGXKickTA+0x14c> @ imm = #0x96
   412e4: 2000         	movs	r0, #0x0
   412e6: f8d4 e000    	ldr.w	lr, [r4]
   412ea: 63a8         	str	r0, [r5, #0x38]
   412ec: f44f 4c7c    	mov.w	r12, #0xfc00
   412f0: f8d9 2000    	ldr.w	r2, [r9]
   412f4: f44f 0180    	mov.w	r1, #0x400000
   412f8: 6c63         	ldr	r3, [r4, #0x44]
   412fa: f002 0203    	and	r2, r2, #0x3
   412fe: 2a03         	cmp	r2, #0x3
   41300: bf08         	it	eq
   41302: f443 3300    	orreq	r3, r3, #0x20000
   41306: 626b         	str	r3, [r5, #0x24]
   41308: f8d9 2008    	ldr.w	r2, [r9, #0x8]
   4130c: f89b 301f    	ldrb.w	r3, [r11, #0x1f]
   41310: eb0c 3202    	add.w	r2, r12, r2, lsl #12
   41314: f240 0c00    	movw	r12, #0x0
   41318: f2c0 1cff    	movt	r12, #0x1ff
   4131c: 2b00         	cmp	r3, #0x0
   4131e: bf08         	it	eq
   41320: ea02 010c    	andeq.w	r1, r2, r12
   41324: 62e9         	str	r1, [r5, #0x2c]
   41326: ea5f 718e    	lsls.w	r1, lr, #0x1e
   4132a: bf5c         	itt	pl
   4132c: 2001         	movpl	r0, #0x1
   4132e: 63a8         	strpl	r0, [r5, #0x38]
   41330: f8d9 2000    	ldr.w	r2, [r9]
   41334: f006 0109    	and	r1, r6, #0x9
   41338: f002 0240    	and	r2, r2, #0x40
   4133c: ea40 3082    	orr.w	r0, r0, r2, lsl #14
   41340: 63a8         	str	r0, [r5, #0x38]
   41342: f8d9 2000    	ldr.w	r2, [r9]
   41346: 0513         	lsls	r3, r2, #0x14
   41348: bf42         	ittt	mi
   4134a: f040 0004    	orrmi	r0, r0, #0x4
   4134e: 63a8         	strmi	r0, [r5, #0x38]
   41350: f8d9 2000    	ldrmi.w	r2, [r9]
   41354: 9e40         	ldr	r6, [sp, #0x100]
   41356: f002 0208    	and	r2, r2, #0x8
   4135a: ea52 0301    	orrs.w	r3, r2, r1
   4135e: d006         	beq	0x4136e <RGXKickTA+0x13e> @ imm = #0xc
   41360: ea40 1042    	orr.w	r0, r0, r2, lsl #5
   41364: 2900         	cmp	r1, #0x0
   41366: bf18         	it	ne
   41368: f040 0002    	orrne	r0, r0, #0x2
   4136c: 63a8         	str	r0, [r5, #0x38]
   4136e: 9936         	ldr	r1, [sp, #0xd8]
   41370: 4648         	mov	r0, r9
   41372: 4622         	mov	r2, r4
   41374: 465b         	mov	r3, r11
   41376: f001 f8f5    	bl	0x42564 <RGXKickTA+0x1334> @ imm = #0x11ea
   4137a: e009         	b	0x41390 <RGXKickTA+0x160> @ imm = #0x12
   4137c: 4648         	mov	r0, r9
   4137e: 4622         	mov	r2, r4
   41380: 465b         	mov	r3, r11
   41382: f001 f8ef    	bl	0x42564 <RGXKickTA+0x1334> @ imm = #0x11de
   41386: f006 0030    	and	r0, r6, #0x30
   4138a: 9e40         	ldr	r6, [sp, #0x100]
   4138c: 2830         	cmp	r0, #0x30
   4138e: d007         	beq	0x413a0 <RGXKickTA+0x170> @ imm = #0xe
   41390: f8d9 1114    	ldr.w	r1, [r9, #0x114]
   41394: b121         	cbz	r1, 0x413a0 <RGXKickTA+0x170> @ imm = #0x8
   41396: 4648         	mov	r0, r9
   41398: 4622         	mov	r2, r4
   4139a: 465b         	mov	r3, r11
   4139c: f001 f8e2    	bl	0x42564 <RGXKickTA+0x1334> @ imm = #0x11c4
   413a0: e9d9 b000    	ldrd	r11, r0, [r9]
   413a4: f1b8 0f00    	cmp.w	r8, #0x0
   413a8: 68fc         	ldr	r4, [r7, #0xc]
   413aa: 9034         	str	r0, [sp, #0xd0]
   413ac: f8d9 001c    	ldr.w	r0, [r9, #0x1c]
   413b0: 9041         	str	r0, [sp, #0x104]
   413b2: 6830         	ldr	r0, [r6]
   413b4: f04f 0600    	mov.w	r6, #0x0
   413b8: 903d         	str	r0, [sp, #0xf4]
   413ba: f8cd b118    	str.w	r11, [sp, #0x118]
   413be: f8cd 6418    	str.w	r6, [sp, #0x418]
   413c2: 96d1         	str	r6, [sp, #0x344]
   413c4: 969d         	str	r6, [sp, #0x274]
   413c6: f807 6c64    	strb	r6, [r7, #-100]
   413ca: f807 6c84    	strb	r6, [r7, #-132]
   413ce: d00e         	beq	0x413ee <RGXKickTA+0x1be> @ imm = #0x1c
   413d0: 4640         	mov	r0, r8
   413d2: 2120         	movs	r1, #0x20
   413d4: f020 eae4    	blx	0x619a0 <strnlen@plt>   @ imm = #0x205c8
   413d8: 4605         	mov	r5, r0
   413da: f1a7 0064    	sub.w	r0, r7, #0x64
   413de: 4641         	mov	r1, r8
   413e0: 462a         	mov	r2, r5
   413e2: f020 ea7e    	blx	0x618e0 <strncpy@plt>   @ imm = #0x204fc
   413e6: 2d20         	cmp	r5, #0x20
   413e8: bf08         	it	eq
   413ea: 251f         	moveq	r5, #0x1f
   413ec: 5546         	strb	r6, [r0, r5]
   413ee: b17c         	cbz	r4, 0x41410 <RGXKickTA+0x1e0> @ imm = #0x1e
   413f0: 4620         	mov	r0, r4
   413f2: 2120         	movs	r1, #0x20
   413f4: f020 ead4    	blx	0x619a0 <strnlen@plt>   @ imm = #0x205a8
   413f8: 4605         	mov	r5, r0
   413fa: f1a7 0084    	sub.w	r0, r7, #0x84
   413fe: 4621         	mov	r1, r4
   41400: 462a         	mov	r2, r5
   41402: f020 ea6e    	blx	0x618e0 <strncpy@plt>   @ imm = #0x204dc
   41406: 2100         	movs	r1, #0x0
   41408: 2d20         	cmp	r5, #0x20
   4140a: bf08         	it	eq
   4140c: 251f         	moveq	r5, #0x1f
   4140e: 5541         	strb	r1, [r0, r5]
   41410: f8d9 5020    	ldr.w	r5, [r9, #0x20]
   41414: 6bac         	ldr	r4, [r5, #0x38]
   41416: eb05 0084    	add.w	r0, r5, r4, lsl #2
   4141a: f8d0 0080    	ldr.w	r0, [r0, #0x80]
   4141e: 9033         	str	r0, [sp, #0xcc]
   41420: b988         	cbnz	r0, 0x41446 <RGXKickTA+0x216> @ imm = #0x22
   41422: 4972         	ldr	r1, [pc, #0x1c8]        @ 0x415ec <RGXKickTA+0x3bc>
   41424: f240 46cd    	movw	r6, #0x4cd
   41428: 4b71         	ldr	r3, [pc, #0x1c4]        @ 0x415f0 <RGXKickTA+0x3c0>
   4142a: 4872         	ldr	r0, [pc, #0x1c8]        @ 0x415f4 <RGXKickTA+0x3c4>
   4142c: 4479         	add	r1, pc
   4142e: 4a72         	ldr	r2, [pc, #0x1c8]        @ 0x415f8 <RGXKickTA+0x3c8>
   41430: 447b         	add	r3, pc
   41432: 4478         	add	r0, pc
   41434: e9cd 0600    	strd	r0, r6, [sp]
   41438: 447a         	add	r2, pc
   4143a: 9202         	str	r2, [sp, #0x8]
   4143c: 2001         	movs	r0, #0x1
   4143e: f240 42cd    	movw	r2, #0x4cd
   41442: f013 fbc1    	bl	0x54bc8 <PVRSRVDebugPrintf> @ imm = #0x13782
   41446: eb04 0044    	add.w	r0, r4, r4, lsl #1
   4144a: f00b 0410    	and	r4, r11, #0x10
   4144e: ea5f 710b    	lsls.w	r1, r11, #0x1c
   41452: d401         	bmi	0x41458 <RGXKickTA+0x228> @ imm = #0x2
   41454: 2100         	movs	r1, #0x0
   41456: e005         	b	0x41464 <RGXKickTA+0x234> @ imm = #0xa
   41458: 7829         	ldrb	r1, [r5]
   4145a: 2201         	movs	r2, #0x1
   4145c: f001 0102    	and	r1, r1, #0x2
   41460: ea82 0151    	eor.w	r1, r2, r1, lsr #1
   41464: 913e         	str	r1, [sp, #0xf8]
   41466: eb05 08c0    	add.w	r8, r5, r0, lsl #3
   4146a: 9941         	ldr	r1, [sp, #0x104]
   4146c: b92c         	cbnz	r4, 0x4147a <RGXKickTA+0x24a> @ imm = #0xa
   4146e: 983c         	ldr	r0, [sp, #0xf0]
   41470: f890 0038    	ldrb.w	r0, [r0, #0x38]
   41474: f000 0001    	and	r0, r0, #0x1
   41478: e000         	b	0x4147c <RGXKickTA+0x24c> @ imm = #0x0
   4147a: 2000         	movs	r0, #0x0
   4147c: 9038         	str	r0, [sp, #0xe0]
   4147e: f00b 0020    	and	r0, r11, #0x20
   41482: 903f         	str	r0, [sp, #0xfc]
   41484: f10a 0614    	add.w	r6, r10, #0x14
   41488: 6988         	ldr	r0, [r1, #0x18]
   4148a: 902a         	str	r0, [sp, #0xa8]
   4148c: 4640         	mov	r0, r8
   4148e: f850 1f64    	ldr	r1, [r0, #100]!
   41492: 4633         	mov	r3, r6
   41494: 913b         	str	r1, [sp, #0xec]
   41496: f109 013c    	add.w	r1, r9, #0x3c
   4149a: 902d         	str	r0, [sp, #0xb4]
   4149c: f8d9 0034    	ldr.w	r0, [r9, #0x34]
   414a0: 4a56         	ldr	r2, [pc, #0x158]        @ 0x415fc <RGXKickTA+0x3cc>
   414a2: 447a         	add	r2, pc
   414a4: f7f4 fe84    	bl	0x361b0 <PVRSRVGetTFBCLossyGroup+0x48> @ imm = #-0xb2f8
   414a8: 2800         	cmp	r0, #0x0
   414aa: f040 86cd    	bne.w	0x42248 <RGXKickTA+0x1018> @ imm = #0xd9a
   414ae: 9838         	ldr	r0, [sp, #0xe0]
   414b0: 953a         	str	r5, [sp, #0xe8]
   414b2: 9437         	str	r4, [sp, #0xdc]
   414b4: b358         	cbz	r0, 0x4150e <RGXKickTA+0x2de> @ imm = #0x56
   414b6: 462c         	mov	r4, r5
   414b8: f854 0fb0    	ldr	r0, [r4, #176]!
   414bc: b190         	cbz	r0, 0x414e4 <RGXKickTA+0x2b4> @ imm = #0x24
   414be: 4950         	ldr	r1, [pc, #0x140]        @ 0x41600 <RGXKickTA+0x3d0>
   414c0: f44f 65a1    	mov.w	r5, #0x508
   414c4: 4b4f         	ldr	r3, [pc, #0x13c]        @ 0x41604 <RGXKickTA+0x3d4>
   414c6: 4850         	ldr	r0, [pc, #0x140]        @ 0x41608 <RGXKickTA+0x3d8>
   414c8: 4479         	add	r1, pc
   414ca: 4a50         	ldr	r2, [pc, #0x140]        @ 0x4160c <RGXKickTA+0x3dc>
   414cc: 447b         	add	r3, pc
   414ce: 4478         	add	r0, pc
   414d0: e9cd 0500    	strd	r0, r5, [sp]
   414d4: 447a         	add	r2, pc
   414d6: 9202         	str	r2, [sp, #0x8]
   414d8: 2001         	movs	r0, #0x1
   414da: f44f 62a1    	mov.w	r2, #0x508
   414de: 9d3a         	ldr	r5, [sp, #0xe8]
   414e0: f013 fb72    	bl	0x54bc8 <PVRSRVDebugPrintf> @ imm = #0x136e4
   414e4: 9945         	ldr	r1, [sp, #0x114]
   414e6: 4623         	mov	r3, r4
   414e8: 6b88         	ldr	r0, [r1, #0x38]
   414ea: 31a4         	adds	r1, #0xa4
   414ec: 4a48         	ldr	r2, [pc, #0x120]        @ 0x41610 <RGXKickTA+0x3e0>
   414ee: 447a         	add	r2, pc
   414f0: f7f4 fe5e    	bl	0x361b0 <PVRSRVGetTFBCLossyGroup+0x48> @ imm = #-0xb344
   414f4: 9c37         	ldr	r4, [sp, #0xdc]
   414f6: b1d0         	cbz	r0, 0x4152e <RGXKickTA+0x2fe> @ imm = #0x34
   414f8: 4946         	ldr	r1, [pc, #0x118]        @ 0x41614 <RGXKickTA+0x3e4>
   414fa: 4682         	mov	r10, r0
   414fc: 4b46         	ldr	r3, [pc, #0x118]        @ 0x41618 <RGXKickTA+0x3e8>
   414fe: f240 5217    	movw	r2, #0x517
   41502: 4846         	ldr	r0, [pc, #0x118]        @ 0x4161c <RGXKickTA+0x3ec>
   41504: 4479         	add	r1, pc
   41506: 447b         	add	r3, pc
   41508: 4478         	add	r0, pc
   4150a: f000 bf69    	b.w	0x423e0 <RGXKickTA+0x11b0> @ imm = #0xed2
   4150e: 9945         	ldr	r1, [sp, #0x114]
   41510: 6b88         	ldr	r0, [r1, #0x38]
   41512: b160         	cbz	r0, 0x4152e <RGXKickTA+0x2fe> @ imm = #0x18
   41514: 31a4         	adds	r1, #0xa4
   41516: 2200         	movs	r2, #0x0
   41518: 2300         	movs	r3, #0x0
   4151a: e9cd 0100    	strd	r0, r1, [sp]
   4151e: f105 00b0    	add.w	r0, r5, #0xb0
   41522: 2101         	movs	r1, #0x1
   41524: f7f4 fea0    	bl	0x36268 <PVRSRVGetTFBCLossyGroup+0x100> @ imm = #-0xb2c0
   41528: 2800         	cmp	r0, #0x0
   4152a: f040 86fb    	bne.w	0x42324 <RGXKickTA+0x10f4> @ imm = #0xdf6
   4152e: f50d 7a40    	add.w	r10, sp, #0x300
   41532: 2c00         	cmp	r4, #0x0
   41534: d146         	bne	0x415c4 <RGXKickTA+0x394> @ imm = #0x8c
   41536: efc0 0050    	vmov.i32	q8, #0x0
   4153a: f50d 6085    	add.w	r0, sp, #0x428
   4153e: 4644         	mov	r4, r8
   41540: f940 0acf    	vst1.64	{d16, d17}, [r0]
   41544: f854 0f60    	ldr	r0, [r4, #96]!
   41548: 2800         	cmp	r0, #0x0
   4154a: f000 8687    	beq.w	0x4225c <RGXKickTA+0x102c> @ imm = #0xd0e
   4154e: 6841         	ldr	r1, [r0, #0x4]
   41550: 2902         	cmp	r1, #0x2
   41552: d03b         	beq	0x415cc <RGXKickTA+0x39c> @ imm = #0x76
   41554: 2901         	cmp	r1, #0x1
   41556: d13c         	bne	0x415d2 <RGXKickTA+0x3a2> @ imm = #0x78
   41558: e9d0 1203    	ldrd	r1, r2, [r0, #12]
   4155c: 6940         	ldr	r0, [r0, #0x14]
   4155e: f8d1 a00c    	ldr.w	r10, [r1, #0xc]
   41562: e9d1 1306    	ldrd	r1, r3, [r1, #24]
   41566: 1a55         	subs	r5, r2, r1
   41568: 4198         	sbcs	r0, r3
   4156a: f1b5 31ff    	subs.w	r1, r5, #0xffffffff
   4156e: f170 0000    	sbcs	r0, r0, #0x0
   41572: d310         	blo	0x41596 <RGXKickTA+0x366> @ imm = #0x20
   41574: 492a         	ldr	r1, [pc, #0xa8]         @ 0x41620 <RGXKickTA+0x3f0>
   41576: f04f 0cff    	mov.w	r12, #0xff
   4157a: 4b2a         	ldr	r3, [pc, #0xa8]         @ 0x41624 <RGXKickTA+0x3f4>
   4157c: 482a         	ldr	r0, [pc, #0xa8]         @ 0x41628 <RGXKickTA+0x3f8>
   4157e: 4479         	add	r1, pc
   41580: 4a2a         	ldr	r2, [pc, #0xa8]         @ 0x4162c <RGXKickTA+0x3fc>
   41582: 447b         	add	r3, pc
   41584: 4478         	add	r0, pc
   41586: e9cd 0c00    	strd	r0, r12, [sp]
   4158a: 447a         	add	r2, pc
   4158c: 9202         	str	r2, [sp, #0x8]
   4158e: 2001         	movs	r0, #0x1
   41590: 22ff         	movs	r2, #0xff
   41592: f013 fb19    	bl	0x54bc8 <PVRSRVDebugPrintf> @ imm = #0x13632
   41596: 9a3c         	ldr	r2, [sp, #0xf0]
   41598: eb0a 0005    	add.w	r0, r10, r5
   4159c: 9b2d         	ldr	r3, [sp, #0xb4]
   4159e: 63d0         	str	r0, [r2, #0x3c]
   415a0: 6819         	ldr	r1, [r3]
   415a2: 6411         	str	r1, [r2, #0x40]
   415a4: f8cd 04d4    	str.w	r0, [sp, #0x4d4]
   415a8: 9938         	ldr	r1, [sp, #0xe0]
   415aa: 6820         	ldr	r0, [r4]
   415ac: 2900         	cmp	r1, #0x0
   415ae: d045         	beq	0x4163c <RGXKickTA+0x40c> @ imm = #0x8a
   415b0: 6801         	ldr	r1, [r0]
   415b2: 680a         	ldr	r2, [r1]
   415b4: 6819         	ldr	r1, [r3]
   415b6: 428a         	cmp	r2, r1
   415b8: bf1a         	itte	ne
   415ba: f8cd 14e8    	strne.w	r1, [sp, #0x4e8]
   415be: 2103         	movne	r1, #0x3
   415c0: 2102         	moveq	r1, #0x2
   415c2: e03c         	b	0x4163e <RGXKickTA+0x40e> @ imm = #0x78
   415c4: f8cd b0d4    	str.w	r11, [sp, #0xd4]
   415c8: 9e40         	ldr	r6, [sp, #0x100]
   415ca: e07c         	b	0x416c6 <RGXKickTA+0x496> @ imm = #0xf8
   415cc: f04f 0a14    	mov.w	r10, #0x14
   415d0: e001         	b	0x415d6 <RGXKickTA+0x3a6> @ imm = #0x2
   415d2: f04f 0af7    	mov.w	r10, #0xf7
   415d6: 9e40         	ldr	r6, [sp, #0x100]
   415d8: f240 524b    	movw	r2, #0x54b
   415dc: 4914         	ldr	r1, [pc, #0x50]         @ 0x41630 <RGXKickTA+0x400>
   415de: 4b15         	ldr	r3, [pc, #0x54]         @ 0x41634 <RGXKickTA+0x404>
   415e0: 4815         	ldr	r0, [pc, #0x54]         @ 0x41638 <RGXKickTA+0x408>
   415e2: 4479         	add	r1, pc
   415e4: 447b         	add	r3, pc
   415e6: 4478         	add	r0, pc
   415e8: f000 bd57    	b.w	0x4209a <RGXKickTA+0xe6a> @ imm = #0xaae
   415ec: 6bc1         	ldr	r1, [r0, #0x3c]
   415ee: fffd 3c6a    	<unknown>
   415f2: fffd 70c2    	<unknown>
   415f6: fffd f6c3    	<unknown>
   415fa: fffc f665    	<unknown>
   415fe: fffc 6b25    	vtbl.8	d22, {d12, d13, d14, d15}, d21
   41602: fffd 3bce    	vtbx.8	d19, {d29, d30, d31, fpinst2}, d14
   41606: fffd 7026    	<unknown>
   4160a: fffd f627    	<unknown>
   4160e: fffc 29a7    	vtbl.8	d18, {d28, d29}, d23
   41612: fffd 6ae9    	vtbx.8	d22, {d29, d30, d31}, d25
   41616: fffd 99d5    	<unknown>
   4161a: fffc f5f3    	<unknown>
   4161e: fffc 6a6f    	vtbx.8	d22, {d12, d13, d14}, d31
   41622: fffd 3b18    	<unknown>
   41626: fffd a4df    	<unknown>
   4162a: fffc df3a    	vcvt.u32.f32	d29, d26, #0x4
   4162e: fffc 6a0b    	vtbl.8	d22, {d12, d13, d14}, d11
   41632: fffd 92b5    	vrshr.u64	d25, d21, #0x3
   41636: fffc f515    	vsli.32	d31, d5, #0x1c
   4163a: fffc 2102    	<unknown>
   4163e: 9a3b         	ldr	r2, [sp, #0xec]
   41640: f50d 639c    	add.w	r3, sp, #0x4e0
   41644: f8cd 04e4    	str.w	r0, [sp, #0x4e4]
   41648: 2000         	movs	r0, #0x0
   4164a: 3201         	adds	r2, #0x1
   4164c: f8cd 14e0    	str.w	r1, [sp, #0x4e0]
   41650: e9cd 0000    	strd	r0, r0, [sp]
   41654: 4630         	mov	r0, r6
   41656: 923b         	str	r2, [sp, #0xec]
   41658: 2101         	movs	r1, #0x1
   4165a: f8cd 24ec    	str.w	r2, [sp, #0x4ec]
   4165e: 2201         	movs	r2, #0x1
   41660: f7f4 fe02    	bl	0x36268 <PVRSRVGetTFBCLossyGroup+0x100> @ imm = #-0xb3fc
   41664: 2800         	cmp	r0, #0x0
   41666: f040 8667    	bne.w	0x42338 <RGXKickTA+0x1108> @ imm = #0xcce
   4166a: 9c41         	ldr	r4, [sp, #0x104]
   4166c: 7f60         	ldrb	r0, [r4, #0x1d]
   4166e: 2800         	cmp	r0, #0x0
   41670: f040 866f    	bne.w	0x42352 <RGXKickTA+0x1122> @ imm = #0xcde
   41674: 9c47         	ldr	r4, [sp, #0x11c]
   41676: a8d2         	add	r0, sp, #0x348
   41678: a9e3         	add	r1, sp, #0x38c
   4167a: f50d 6283    	add.w	r2, sp, #0x418
   4167e: abf4         	add	r3, sp, #0x3d0
   41680: e9cd 1000    	strd	r1, r0, [sp]
   41684: 4620         	mov	r0, r4
   41686: 2111         	movs	r1, #0x11
   41688: 2511         	movs	r5, #0x11
   4168a: f7ff fca3    	bl	0x40fd4 <RGXGetSizeInTilesFromRenderTarget+0x74> @ imm = #-0x6ba
   4168e: 2800         	cmp	r0, #0x0
   41690: f040 868b    	bne.w	0x423aa <RGXKickTA+0x117a> @ imm = #0xd16
   41694: 6821         	ldr	r1, [r4]
   41696: aaaf         	add	r2, sp, #0x2bc
   41698: 68a3         	ldr	r3, [r4, #0x8]
   4169a: aed1         	add	r6, sp, #0x344
   4169c: a89e         	add	r0, sp, #0x278
   4169e: 9004         	str	r0, [sp, #0x10]
   416a0: e9cd 5600    	strd	r5, r6, [sp]
   416a4: aec0         	add	r6, sp, #0x300
   416a6: e9cd 6202    	strd	r6, r2, [sp, #8]
   416aa: 4620         	mov	r0, r4
   416ac: 2200         	movs	r2, #0x0
   416ae: f8cd b0d4    	str.w	r11, [sp, #0xd4]
   416b2: f7ff fceb    	bl	0x4108c <RGXGetSizeInTilesFromRenderTarget+0x12c> @ imm = #-0x62a
   416b6: 2800         	cmp	r0, #0x0
   416b8: f040 8680    	bne.w	0x423bc <RGXKickTA+0x118c> @ imm = #0xd00
   416bc: 9e40         	ldr	r6, [sp, #0x100]
   416be: f50d 7a40    	add.w	r10, sp, #0x300
   416c2: 9d3a         	ldr	r5, [sp, #0xe8]
   416c4: 9c37         	ldr	r4, [sp, #0xdc]
   416c6: 9a3f         	ldr	r2, [sp, #0xfc]
   416c8: fab4 f184    	clz	r1, r4
   416cc: f50d 7e0c    	add.w	lr, sp, #0x230
   416d0: fab2 f082    	clz	r0, r2
   416d4: 0949         	lsrs	r1, r1, #0x5
   416d6: 0940         	lsrs	r0, r0, #0x5
   416d8: 4308         	orrs	r0, r1
   416da: 902c         	str	r0, [sp, #0xb0]
   416dc: 983b         	ldr	r0, [sp, #0xec]
   416de: bf08         	it	eq
   416e0: f04f 30ff    	moveq.w	r0, #0xffffffff
   416e4: 902b         	str	r0, [sp, #0xac]
   416e6: 4610         	mov	r0, r2
   416e8: 2a00         	cmp	r2, #0x0
   416ea: bf18         	it	ne
   416ec: 2001         	movne	r0, #0x1
   416ee: 993e         	ldr	r1, [sp, #0xf8]
   416f0: 4308         	orrs	r0, r1
   416f2: 2801         	cmp	r0, #0x1
   416f4: d165         	bne	0x417c2 <RGXKickTA+0x592> @ imm = #0xca
   416f6: 4644         	mov	r4, r8
   416f8: 2100         	movs	r1, #0x0
   416fa: f854 0f60    	ldr	r0, [r4, #96]!
   416fe: f8cd 14d4    	str.w	r1, [sp, #0x4d4]
   41702: 2800         	cmp	r0, #0x0
   41704: f000 85fc    	beq.w	0x42300 <RGXKickTA+0x10d0> @ imm = #0xbf8
   41708: 6841         	ldr	r1, [r0, #0x4]
   4170a: 2902         	cmp	r1, #0x2
   4170c: f000 84b8    	beq.w	0x42080 <RGXKickTA+0xe50> @ imm = #0x970
   41710: 2901         	cmp	r1, #0x1
   41712: f040 84b8    	bne.w	0x42086 <RGXKickTA+0xe56> @ imm = #0x970
   41716: f100 030c    	add.w	r3, r0, #0xc
   4171a: cb0e         	ldm	r3, {r1, r2, r3}
   4171c: e9d1 1606    	ldrd	r1, r6, [r1, #24]
   41720: 1a51         	subs	r1, r2, r1
   41722: eb63 0206    	sbc.w	r2, r3, r6
   41726: f1b1 31ff    	subs.w	r1, r1, #0xffffffff
   4172a: f172 0100    	sbcs	r1, r2, #0x0
   4172e: d310         	blo	0x41752 <RGXKickTA+0x522> @ imm = #0x20
   41730: 49eb         	ldr	r1, [pc, #0x3ac]        @ 0x41ae0 <RGXKickTA+0x8b0>
   41732: 26ff         	movs	r6, #0xff
   41734: 4beb         	ldr	r3, [pc, #0x3ac]        @ 0x41ae4 <RGXKickTA+0x8b4>
   41736: 48ec         	ldr	r0, [pc, #0x3b0]        @ 0x41ae8 <RGXKickTA+0x8b8>
   41738: 4479         	add	r1, pc
   4173a: 4aec         	ldr	r2, [pc, #0x3b0]        @ 0x41aec <RGXKickTA+0x8bc>
   4173c: 447b         	add	r3, pc
   4173e: 4478         	add	r0, pc
   41740: e9cd 0600    	strd	r0, r6, [sp]
   41744: 447a         	add	r2, pc
   41746: 9202         	str	r2, [sp, #0x8]
   41748: 2001         	movs	r0, #0x1
   4174a: 22ff         	movs	r2, #0xff
   4174c: f013 fa3c    	bl	0x54bc8 <PVRSRVDebugPrintf> @ imm = #0x13478
   41750: 6820         	ldr	r0, [r4]
   41752: 993b         	ldr	r1, [sp, #0xec]
   41754: f105 04b0    	add.w	r4, r5, #0xb0
   41758: f8cd 04e4    	str.w	r0, [sp, #0x4e4]
   4175c: 2000         	movs	r0, #0x0
   4175e: 3101         	adds	r1, #0x1
   41760: 913b         	str	r1, [sp, #0xec]
   41762: f8cd 14ec    	str.w	r1, [sp, #0x4ec]
   41766: 2102         	movs	r1, #0x2
   41768: f50d 639c    	add.w	r3, sp, #0x4e0
   4176c: f8cd 14e0    	str.w	r1, [sp, #0x4e0]
   41770: e9cd 0000    	strd	r0, r0, [sp]
   41774: 4620         	mov	r0, r4
   41776: 2101         	movs	r1, #0x1
   41778: 2201         	movs	r2, #0x1
   4177a: f7f4 fd75    	bl	0x36268 <PVRSRVGetTFBCLossyGroup+0x100> @ imm = #-0xb516
   4177e: 2800         	cmp	r0, #0x0
   41780: f040 8625    	bne.w	0x423ce <RGXKickTA+0x119e> @ imm = #0xc4a
   41784: 9941         	ldr	r1, [sp, #0x104]
   41786: aa8c         	add	r2, sp, #0x230
   41788: 7f48         	ldrb	r0, [r1, #0x1d]
   4178a: 2800         	cmp	r0, #0x0
   4178c: f040 862f    	bne.w	0x423ee <RGXKickTA+0x11be> @ imm = #0xc5e
   41790: 6820         	ldr	r0, [r4]
   41792: ad9d         	add	r5, sp, #0x274
   41794: f10d 0e08    	add.w	lr, sp, #0x8
   41798: f50d 7cd4    	add.w	r12, sp, #0x1a8
   4179c: ae7b         	add	r6, sp, #0x1ec
   4179e: 2411         	movs	r4, #0x11
   417a0: 6801         	ldr	r1, [r0]
   417a2: 6883         	ldr	r3, [r0, #0x8]
   417a4: e88e 1044    	stm.w	lr, {r2, r6, r12}
   417a8: 2200         	movs	r2, #0x0
   417aa: e9cd 4500    	strd	r4, r5, [sp]
   417ae: f7ff fc6d    	bl	0x4108c <RGXGetSizeInTilesFromRenderTarget+0x12c> @ imm = #-0x726
   417b2: 2800         	cmp	r0, #0x0
   417b4: f040 8645    	bne.w	0x42442 <RGXKickTA+0x1212> @ imm = #0xc8a
   417b8: 9c37         	ldr	r4, [sp, #0xdc]
   417ba: f50d 7a40    	add.w	r10, sp, #0x300
   417be: f50d 7e0c    	add.w	lr, sp, #0x230
   417c2: f8cd 908c    	str.w	r9, [sp, #0x8c]
   417c6: ee38 6b10    	vmov.32	r6, d8[1]
   417ca: a8f4         	add	r0, sp, #0x3d0
   417cc: f100 0508    	add.w	r5, r0, #0x8
   417d0: 9835         	ldr	r0, [sp, #0xd4]
   417d2: f10e 0108    	add.w	r1, lr, #0x8
   417d6: f10a 0208    	add.w	r2, r10, #0x8
   417da: f000 0009    	and	r0, r0, #0x9
   417de: 901a         	str	r0, [sp, #0x68]
   417e0: 2001         	movs	r0, #0x1
   417e2: ffa0 8a18    	vmovl.u32	q4, d8
   417e6: ea80 1014    	eor.w	r0, r0, r4, lsr #4
   417ea: 9027         	str	r0, [sp, #0x9c]
   417ec: f8d7 c008    	ldr.w	r12, [r7, #0x8]
   417f0: ef80 a050    	vmov.i32	q5, #0x0
   417f4: f108 0360    	add.w	r3, r8, #0x60
   417f8: f04f 0900    	mov.w	r9, #0x0
   417fc: 9622         	str	r6, [sp, #0x88]
   417fe: 2e00         	cmp	r6, #0x0
   41800: bf18         	it	ne
   41802: f44f 76b0    	movne.w	r6, #0x160
   41806: 983c         	ldr	r0, [sp, #0xf0]
   41808: 9626         	str	r6, [sp, #0x98]
   4180a: 2800         	cmp	r0, #0x0
   4180c: bf18         	it	ne
   4180e: 2048         	movne	r0, #0x48
   41810: 9025         	str	r0, [sp, #0x94]
   41812: f50d 609c    	add.w	r0, sp, #0x4e0
   41816: 3068         	adds	r0, #0x68
   41818: 901f         	str	r0, [sp, #0x7c]
   4181a: f101 0030    	add.w	r0, r1, #0x30
   4181e: 9007         	str	r0, [sp, #0x1c]
   41820: f101 0028    	add.w	r0, r1, #0x28
   41824: 900a         	str	r0, [sp, #0x28]
   41826: f101 0020    	add.w	r0, r1, #0x20
   4182a: 900d         	str	r0, [sp, #0x34]
   4182c: f101 0018    	add.w	r0, r1, #0x18
   41830: 9010         	str	r0, [sp, #0x40]
   41832: f101 0010    	add.w	r0, r1, #0x10
   41836: 9013         	str	r0, [sp, #0x4c]
   41838: f101 0008    	add.w	r0, r1, #0x8
   4183c: 9016         	str	r0, [sp, #0x58]
   4183e: f102 0030    	add.w	r0, r2, #0x30
   41842: 9006         	str	r0, [sp, #0x18]
   41844: f102 0028    	add.w	r0, r2, #0x28
   41848: 9009         	str	r0, [sp, #0x24]
   4184a: f102 0020    	add.w	r0, r2, #0x20
   4184e: 900c         	str	r0, [sp, #0x30]
   41850: f102 0018    	add.w	r0, r2, #0x18
   41854: 900f         	str	r0, [sp, #0x3c]
   41856: f102 0010    	add.w	r0, r2, #0x10
   4185a: 9012         	str	r0, [sp, #0x48]
   4185c: f102 0008    	add.w	r0, r2, #0x8
   41860: 9015         	str	r0, [sp, #0x54]
   41862: f105 0030    	add.w	r0, r5, #0x30
   41866: 9005         	str	r0, [sp, #0x14]
   41868: f105 0028    	add.w	r0, r5, #0x28
   4186c: 9008         	str	r0, [sp, #0x20]
   4186e: f105 0020    	add.w	r0, r5, #0x20
   41872: 900b         	str	r0, [sp, #0x2c]
   41874: f105 0018    	add.w	r0, r5, #0x18
   41878: 900e         	str	r0, [sp, #0x38]
   4187a: f105 0010    	add.w	r0, r5, #0x10
   4187e: 9011         	str	r0, [sp, #0x44]
   41880: f105 0008    	add.w	r0, r5, #0x8
   41884: 9014         	str	r0, [sp, #0x50]
   41886: f50d 6085    	add.w	r0, sp, #0x428
   4188a: 9c39         	ldr	r4, [sp, #0xe4]
   4188c: 3084         	adds	r0, #0x84
   4188e: 9021         	str	r0, [sp, #0x84]
   41890: 983f         	ldr	r0, [sp, #0xfc]
   41892: 9119         	str	r1, [sp, #0x64]
   41894: 9218         	str	r2, [sp, #0x60]
   41896: 0940         	lsrs	r0, r0, #0x5
   41898: 9517         	str	r5, [sp, #0x5c]
   4189a: 9024         	str	r0, [sp, #0x90]
   4189c: f04f 30ff    	mov.w	r0, #0xffffffff
   418a0: 9029         	str	r0, [sp, #0xa4]
   418a2: f04f 30ff    	mov.w	r0, #0xffffffff
   418a6: 9028         	str	r0, [sp, #0xa0]
   418a8: 9320         	str	r3, [sp, #0x80]
   418aa: 6818         	ldr	r0, [r3]
   418ac: 2800         	cmp	r0, #0x0
   418ae: f000 8383    	beq.w	0x41fb8 <RGXKickTA+0xd88> @ imm = #0x706
   418b2: 6842         	ldr	r2, [r0, #0x4]
   418b4: 2a01         	cmp	r2, #0x1
   418b6: f040 838d    	bne.w	0x41fd4 <RGXKickTA+0xda4> @ imm = #0x71a
   418ba: e9d0 1003    	ldrd	r1, r0, [r0, #12]
   418be: 684a         	ldr	r2, [r1, #0x4]
   418c0: 6989         	ldr	r1, [r1, #0x18]
   418c2: 922f         	str	r2, [sp, #0xbc]
   418c4: 1a40         	subs	r0, r0, r1
   418c6: 902e         	str	r0, [sp, #0xb8]
   418c8: f8dd 1418    	ldr.w	r1, [sp, #0x418]
   418cc: 2c00         	cmp	r4, #0x0
   418ce: 9845         	ldr	r0, [sp, #0x114]
   418d0: 9132         	str	r1, [sp, #0xc8]
   418d2: 9941         	ldr	r1, [sp, #0x104]
   418d4: f8dd b274    	ldr.w	r11, [sp, #0x274]
   418d8: 9bd1         	ldr	r3, [sp, #0x344]
   418da: 680e         	ldr	r6, [r1]
   418dc: f8d0 802c    	ldr.w	r8, [r0, #0x2c]
   418e0: bf14         	ite	ne
   418e2: f8d1 21b8    	ldrne.w	r2, [r1, #0x1b8]
   418e6: f04f 32ff    	moveq.w	r2, #0xffffffff
   418ea: 9231         	str	r2, [sp, #0xc4]
   418ec: f1bc 0f00    	cmp.w	r12, #0x0
   418f0: 6b02         	ldr	r2, [r0, #0x30]
   418f2: 9230         	str	r2, [sp, #0xc0]
   418f4: bf14         	ite	ne
   418f6: f8d1 c1bc    	ldrne.w	r12, [r1, #0x1bc]
   418fa: f04f 3cff    	moveq.w	r12, #0xffffffff
   418fe: 6a41         	ldr	r1, [r0, #0x24]
   41900: 2900         	cmp	r1, #0x0
   41902: bf14         	ite	ne
   41904: 69cd         	ldrne	r5, [r1, #0x1c]
   41906: 2500         	moveq	r5, #0x0
   41908: 6a80         	ldr	r0, [r0, #0x28]
   4190a: 2800         	cmp	r0, #0x0
   4190c: bf14         	ite	ne
   4190e: 69c4         	ldrne	r4, [r0, #0x1c]
   41910: 2400         	moveq	r4, #0x0
   41912: 983d         	ldr	r0, [sp, #0xf4]
   41914: 9335         	str	r3, [sp, #0xd4]
   41916: 7b00         	ldrb	r0, [r0, #0xc]
   41918: 2820         	cmp	r0, #0x20
   4191a: bf18         	it	ne
   4191c: 2840         	cmpne	r0, #0x40
   4191e: d125         	bne	0x4196c <RGXKickTA+0x73c> @ imm = #0x4a
   41920: 2840         	cmp	r0, #0x40
   41922: d140         	bne	0x419a6 <RGXKickTA+0x776> @ imm = #0x80
   41924: e9cd 541d    	strd	r5, r4, [sp, #116]
   41928: 2025         	movs	r0, #0x25
   4192a: 9d32         	ldr	r5, [sp, #0xc8]
   4192c: 46b2         	mov	r10, r6
   4192e: f8cd 04d4    	str.w	r0, [sp, #0x4d4]
   41932: 1958         	adds	r0, r3, r5
   41934: e9cd c81b    	strd	r12, r8, [sp, #108]
   41938: 4458         	add	r0, r11
   4193a: 00c0         	lsls	r0, r0, #0x3
   4193c: f000 80e6    	beq.w	0x41b0c <RGXKickTA+0x8dc> @ imm = #0x1cc
   41940: f01f efde    	blx	0x61900 <malloc@plt>    @ imm = #0x1ffbc
   41944: 9b35         	ldr	r3, [sp, #0xd4]
   41946: 4606         	mov	r6, r0
   41948: 2800         	cmp	r0, #0x0
   4194a: f040 80e0    	bne.w	0x41b0e <RGXKickTA+0x8de> @ imm = #0x1c0
   4194e: 4968         	ldr	r1, [pc, #0x1a0]        @ 0x41af0 <RGXKickTA+0x8c0>
   41950: 2002         	movs	r0, #0x2
   41952: 4b68         	ldr	r3, [pc, #0x1a0]        @ 0x41af4 <RGXKickTA+0x8c4>
   41954: f44f 62ca    	mov.w	r2, #0x650
   41958: 4479         	add	r1, pc
   4195a: 447b         	add	r3, pc
   4195c: f013 f934    	bl	0x54bc8 <PVRSRVDebugPrintf> @ imm = #0x13268
   41960: 2001         	movs	r0, #0x1
   41962: e9dd 4539    	ldrd	r4, r5, [sp, #228]
   41966: f8cd 04d4    	str.w	r0, [sp, #0x4d4]
   4196a: e312         	b	0x41f92 <RGXKickTA+0xd62> @ imm = #0x624
   4196c: 4962         	ldr	r1, [pc, #0x188]        @ 0x41af8 <RGXKickTA+0x8c8>
   4196e: 46b2         	mov	r10, r6
   41970: 4b62         	ldr	r3, [pc, #0x188]        @ 0x41afc <RGXKickTA+0x8cc>
   41972: 4666         	mov	r6, r12
   41974: 4862         	ldr	r0, [pc, #0x188]        @ 0x41b00 <RGXKickTA+0x8d0>
   41976: 4479         	add	r1, pc
   41978: 4a62         	ldr	r2, [pc, #0x188]        @ 0x41b04 <RGXKickTA+0x8d4>
   4197a: 447b         	add	r3, pc
   4197c: 4478         	add	r0, pc
   4197e: 9000         	str	r0, [sp]
   41980: 447a         	add	r2, pc
   41982: 2054         	movs	r0, #0x54
   41984: e9cd 0201    	strd	r0, r2, [sp, #4]
   41988: 2001         	movs	r0, #0x1
   4198a: 2254         	movs	r2, #0x54
   4198c: f013 f91c    	bl	0x54bc8 <PVRSRVDebugPrintf> @ imm = #0x13238
   41990: 983d         	ldr	r0, [sp, #0xf4]
   41992: 46b4         	mov	r12, r6
   41994: 9b35         	ldr	r3, [sp, #0xd4]
   41996: 4656         	mov	r6, r10
   41998: f50d 7e0c    	add.w	lr, sp, #0x230
   4199c: f50d 7a40    	add.w	r10, sp, #0x300
   419a0: 7b00         	ldrb	r0, [r0, #0xc]
   419a2: 2840         	cmp	r0, #0x40
   419a4: d0be         	beq	0x41924 <RGXKickTA+0x6f4> @ imm = #-0x84
   419a6: a8f4         	add	r0, sp, #0x3d0
   419a8: f8cd 0478    	str.w	r0, [sp, #0x478]
   419ac: a8d2         	add	r0, sp, #0x348
   419ae: f8cd 0450    	str.w	r0, [sp, #0x450]
   419b2: a8e3         	add	r0, sp, #0x38c
   419b4: f8cd 044c    	str.w	r0, [sp, #0x44c]
   419b8: a89e         	add	r0, sp, #0x278
   419ba: f8cd 0458    	str.w	r0, [sp, #0x458]
   419be: a8af         	add	r0, sp, #0x2bc
   419c0: f8cd 0454    	str.w	r0, [sp, #0x454]
   419c4: a86a         	add	r0, sp, #0x1a8
   419c6: f8cd 0448    	str.w	r0, [sp, #0x448]
   419ca: a87b         	add	r0, sp, #0x1ec
   419cc: f8cd 0444    	str.w	r0, [sp, #0x444]
   419d0: 9832         	ldr	r0, [sp, #0xc8]
   419d2: 2182         	movs	r1, #0x82
   419d4: f8cd 04a0    	str.w	r0, [sp, #0x4a0]
   419d8: 2025         	movs	r0, #0x25
   419da: f8cd 041c    	str.w	r0, [sp, #0x41c]
   419de: 220c         	movs	r2, #0xc
   419e0: 982b         	ldr	r0, [sp, #0xac]
   419e2: f8cd 04c0    	str.w	r0, [sp, #0x4c0]
   419e6: 982e         	ldr	r0, [sp, #0xb8]
   419e8: f8cd 04bc    	str.w	r0, [sp, #0x4bc]
   419ec: 982f         	ldr	r0, [sp, #0xbc]
   419ee: f8cd 0438    	str.w	r0, [sp, #0x438]
   419f2: 9831         	ldr	r0, [sp, #0xc4]
   419f4: f8cd 048c    	str.w	r0, [sp, #0x48c]
   419f8: 9830         	ldr	r0, [sp, #0xc0]
   419fa: f8cd 0488    	str.w	r0, [sp, #0x488]
   419fe: f1a7 0064    	sub.w	r0, r7, #0x64
   41a02: f8cd 046c    	str.w	r0, [sp, #0x46c]
   41a06: f1a7 0084    	sub.w	r0, r7, #0x84
   41a0a: f8cd 0470    	str.w	r0, [sp, #0x470]
   41a0e: 9825         	ldr	r0, [sp, #0x94]
   41a10: f8cd 04cc    	str.w	r0, [sp, #0x4cc]
   41a14: 983c         	ldr	r0, [sp, #0xf0]
   41a16: f8cd 0468    	str.w	r0, [sp, #0x468]
   41a1a: 9826         	ldr	r0, [sp, #0x98]
   41a1c: f8cd 0498    	str.w	r0, [sp, #0x498]
   41a20: 9822         	ldr	r0, [sp, #0x88]
   41a22: f8cd 0464    	str.w	r0, [sp, #0x464]
   41a26: f44f 70b0    	mov.w	r0, #0x160
   41a2a: f8cd 0494    	str.w	r0, [sp, #0x494]
   41a2e: 9836         	ldr	r0, [sp, #0xd8]
   41a30: f8cd 0460    	str.w	r0, [sp, #0x460]
   41a34: 9834         	ldr	r0, [sp, #0xd0]
   41a36: f8cd 04a8    	str.w	r0, [sp, #0x4a8]
   41a3a: 9827         	ldr	r0, [sp, #0x9c]
   41a3c: f88d 04d3    	strb.w	r0, [sp, #0x4d3]
   41a40: 982c         	ldr	r0, [sp, #0xb0]
   41a42: f88d 04d2    	strb.w	r0, [sp, #0x4d2]
   41a46: 9824         	ldr	r0, [sp, #0x90]
   41a48: f88d 04d1    	strb.w	r0, [sp, #0x4d1]
   41a4c: 983e         	ldr	r0, [sp, #0xf8]
   41a4e: f88d 04d0    	strb.w	r0, [sp, #0x4d0]
   41a52: 9833         	ldr	r0, [sp, #0xcc]
   41a54: f8cd 0430    	str.w	r0, [sp, #0x430]
   41a58: 9821         	ldr	r0, [sp, #0x84]
   41a5a: f8cd 34a4    	str.w	r3, [sp, #0x4a4]
   41a5e: f50d 6385    	add.w	r3, sp, #0x428
   41a62: f8cd a47c    	str.w	r10, [sp, #0x47c]
   41a66: f900 aa8f    	vst1.32	{d10, d11}, [r0]
   41a6a: a848         	add	r0, sp, #0x120
   41a6c: f8cd 0480    	str.w	r0, [sp, #0x480]
   41a70: a859         	add	r0, sp, #0x164
   41a72: f8cd 045c    	str.w	r0, [sp, #0x45c]
   41a76: 20ac         	movs	r0, #0xac
   41a78: 9000         	str	r0, [sp]
   41a7a: f20d 401c    	addw	r0, sp, #0x41c
   41a7e: 9001         	str	r0, [sp, #0x4]
   41a80: 200c         	movs	r0, #0xc
   41a82: 9002         	str	r0, [sp, #0x8]
   41a84: 983d         	ldr	r0, [sp, #0xf4]
   41a86: f8cd e474    	str.w	lr, [sp, #0x474]
   41a8a: f8cd 643c    	str.w	r6, [sp, #0x43c]
   41a8e: f8cd b49c    	str.w	r11, [sp, #0x49c]
   41a92: f8cd 8484    	str.w	r8, [sp, #0x484]
   41a96: f8cd c490    	str.w	r12, [sp, #0x490]
   41a9a: f8cd 5440    	str.w	r5, [sp, #0x440]
   41a9e: f8cd 4434    	str.w	r4, [sp, #0x434]
   41aa2: f8cd 94c8    	str.w	r9, [sp, #0x4c8]
   41aa6: f8cd 94c4    	str.w	r9, [sp, #0x4c4]
   41aaa: f8cd 942c    	str.w	r9, [sp, #0x42c]
   41aae: f8cd 9428    	str.w	r9, [sp, #0x428]
   41ab2: f012 ffcd    	bl	0x54a50 <PVRSRVIsKernel64Bit+0x1ac> @ imm = #0x12f9a
   41ab6: 2800         	cmp	r0, #0x0
   41ab8: f040 8355    	bne.w	0x42166 <RGXKickTA+0xf36> @ imm = #0x6aa
   41abc: f8dd a41c    	ldr.w	r10, [sp, #0x41c]
   41ac0: e9dd 6140    	ldrd	r6, r1, [sp, #256]
   41ac4: e9dd 4539    	ldrd	r4, r5, [sp, #228]
   41ac8: f8dd 0420    	ldr.w	r0, [sp, #0x420]
   41acc: 9029         	str	r0, [sp, #0xa4]
   41ace: f8dd 0424    	ldr.w	r0, [sp, #0x424]
   41ad2: 9028         	str	r0, [sp, #0xa0]
   41ad4: f1ba 0f19    	cmp.w	r10, #0x19
   41ad8: f000 8262    	beq.w	0x41fa0 <RGXKickTA+0xd70> @ imm = #0x4c4
   41adc: e28e         	b	0x41ffc <RGXKickTA+0xdcc> @ imm = #0x51c
   41ade: bf00         	nop
   41ae0: 68b5         	ldr	r5, [r6, #0x8]
   41ae2: fffd 395e    	vqrshrn.u64	d19, q7, #0x3
   41ae6: fffd a325    	<unknown>
   41aea: fffc dd80    	<unknown>
   41aee: fffc 6695    	vqshlu.s64	d22, d5, #0x3c
   41af2: fffd ae1a    	vcvt.f32.u32	d26, d10, #0x3
   41af6: fffc 6677    	<unknown>
   41afa: fffd 3720    	<unknown>
   41afe: fffd d961    	vtbx.8	d29, {d13, d14}, d17
   41b02: fffc 53fa    	<unknown>
   41b06: fffd 2934    	vqshrn.u64	d18, q10, #0x3
   41b0a: 0002         	movs	r2, r0
   41b0c: 2600         	movs	r6, #0x0
   41b0e: 1e68         	subs	r0, r5, #0x1
   41b10: 2810         	cmp	r0, #0x10
   41b12: d863         	bhi	0x41bdc <RGXKickTA+0x9ac> @ imm = #0xc6
   41b14: 2d02         	cmp	r5, #0x2
   41b16: d365         	blo	0x41be4 <RGXKickTA+0x9b4> @ imm = #0xca
   41b18: a9f4         	add	r1, sp, #0x3d0
   41b1a: eb01 0085    	add.w	r0, r1, r5, lsl #2
   41b1e: 4286         	cmp	r6, r0
   41b20: bf3c         	itt	lo
   41b22: eb06 00c5    	addlo.w	r0, r6, r5, lsl #3
   41b26: 4281         	cmplo	r1, r0
   41b28: d35c         	blo	0x41be4 <RGXKickTA+0x9b4> @ imm = #0xb8
   41b2a: f961 079f    	vld1.32	{d16}, [r1:64]
   41b2e: f025 0101    	bic	r1, r5, #0x1
   41b32: 2902         	cmp	r1, #0x2
   41b34: ffe0 0a30    	vmovl.u32	q8, d16
   41b38: f946 0acf    	vst1.64	{d16, d17}, [r6]
   41b3c: d049         	beq	0x41bd2 <RGXKickTA+0x9a2> @ imm = #0x92
   41b3e: 9a17         	ldr	r2, [sp, #0x5c]
   41b40: f106 0010    	add.w	r0, r6, #0x10
   41b44: 2904         	cmp	r1, #0x4
   41b46: f962 079f    	vld1.32	{d16}, [r2:64]
   41b4a: ffe0 0a30    	vmovl.u32	q8, d16
   41b4e: f940 0acf    	vst1.64	{d16, d17}, [r0]
   41b52: d03e         	beq	0x41bd2 <RGXKickTA+0x9a2> @ imm = #0x7c
   41b54: 9a14         	ldr	r2, [sp, #0x50]
   41b56: 2906         	cmp	r1, #0x6
   41b58: f962 079f    	vld1.32	{d16}, [r2:64]
   41b5c: f100 0210    	add.w	r2, r0, #0x10
   41b60: ffe0 0a30    	vmovl.u32	q8, d16
   41b64: f942 0acf    	vst1.64	{d16, d17}, [r2]
   41b68: d033         	beq	0x41bd2 <RGXKickTA+0x9a2> @ imm = #0x66
   41b6a: 9a11         	ldr	r2, [sp, #0x44]
   41b6c: 2908         	cmp	r1, #0x8
   41b6e: f962 079f    	vld1.32	{d16}, [r2:64]
   41b72: f100 0220    	add.w	r2, r0, #0x20
   41b76: ffe0 0a30    	vmovl.u32	q8, d16
   41b7a: f942 0acf    	vst1.64	{d16, d17}, [r2]
   41b7e: d028         	beq	0x41bd2 <RGXKickTA+0x9a2> @ imm = #0x50
   41b80: 9a0e         	ldr	r2, [sp, #0x38]
   41b82: 290a         	cmp	r1, #0xa
   41b84: f962 079f    	vld1.32	{d16}, [r2:64]
   41b88: f100 0230    	add.w	r2, r0, #0x30
   41b8c: ffe0 0a30    	vmovl.u32	q8, d16
   41b90: f942 0acf    	vst1.64	{d16, d17}, [r2]
   41b94: d01d         	beq	0x41bd2 <RGXKickTA+0x9a2> @ imm = #0x3a
   41b96: 9a0b         	ldr	r2, [sp, #0x2c]
   41b98: 290c         	cmp	r1, #0xc
   41b9a: f962 079f    	vld1.32	{d16}, [r2:64]
   41b9e: f100 0240    	add.w	r2, r0, #0x40
   41ba2: ffe0 0a30    	vmovl.u32	q8, d16
   41ba6: f942 0acf    	vst1.64	{d16, d17}, [r2]
   41baa: d012         	beq	0x41bd2 <RGXKickTA+0x9a2> @ imm = #0x24
   41bac: 9a08         	ldr	r2, [sp, #0x20]
   41bae: 290e         	cmp	r1, #0xe
   41bb0: f962 079f    	vld1.32	{d16}, [r2:64]
   41bb4: f100 0250    	add.w	r2, r0, #0x50
   41bb8: ffe0 0a30    	vmovl.u32	q8, d16
   41bbc: f942 0acf    	vst1.64	{d16, d17}, [r2]
   41bc0: d007         	beq	0x41bd2 <RGXKickTA+0x9a2> @ imm = #0xe
   41bc2: 9a05         	ldr	r2, [sp, #0x14]
   41bc4: 3060         	adds	r0, #0x60
   41bc6: f962 079f    	vld1.32	{d16}, [r2:64]
   41bca: ffe0 0a30    	vmovl.u32	q8, d16
   41bce: f940 0acf    	vst1.64	{d16, d17}, [r0]
   41bd2: 42a9         	cmp	r1, r5
   41bd4: 462c         	mov	r4, r5
   41bd6: 46b0         	mov	r8, r6
   41bd8: d105         	bne	0x41be6 <RGXKickTA+0x9b6> @ imm = #0xa
   41bda: e015         	b	0x41c08 <RGXKickTA+0x9d8> @ imm = #0x2a
   41bdc: 2400         	movs	r4, #0x0
   41bde: f04f 0800    	mov.w	r8, #0x0
   41be2: e011         	b	0x41c08 <RGXKickTA+0x9d8> @ imm = #0x22
   41be4: 2100         	movs	r1, #0x0
   41be6: abf4         	add	r3, sp, #0x3d0
   41be8: 00c8         	lsls	r0, r1, #0x3
   41bea: f853 2021    	ldr.w	r2, [r3, r1, lsl #2]
   41bee: 3101         	adds	r1, #0x1
   41bf0: 428d         	cmp	r5, r1
   41bf2: 5032         	str	r2, [r6, r0]
   41bf4: eb06 0200    	add.w	r2, r6, r0
   41bf8: f100 0008    	add.w	r0, r0, #0x8
   41bfc: f8c2 9004    	str.w	r9, [r2, #0x4]
   41c00: d1f3         	bne	0x41bea <RGXKickTA+0x9ba> @ imm = #-0x1a
   41c02: 9b35         	ldr	r3, [sp, #0xd4]
   41c04: 462c         	mov	r4, r5
   41c06: 46b0         	mov	r8, r6
   41c08: 1e58         	subs	r0, r3, #0x1
   41c0a: 2810         	cmp	r0, #0x10
   41c0c: d866         	bhi	0x41cdc <RGXKickTA+0xaac> @ imm = #0xcc
   41c0e: eb06 0ec4    	add.w	lr, r6, r4, lsl #3
   41c12: 2b02         	cmp	r3, #0x2
   41c14: d366         	blo	0x41ce4 <RGXKickTA+0xab4> @ imm = #0xcc
   41c16: a9c0         	add	r1, sp, #0x300
   41c18: eb04 0c03    	add.w	r12, r4, r3
   41c1c: eb01 0083    	add.w	r0, r1, r3, lsl #2
   41c20: 4586         	cmp	lr, r0
   41c22: bf3c         	itt	lo
   41c24: eb06 00cc    	addlo.w	r0, r6, r12, lsl #3
   41c28: 4281         	cmplo	r1, r0
   41c2a: d35b         	blo	0x41ce4 <RGXKickTA+0xab4> @ imm = #0xb6
   41c2c: f961 079f    	vld1.32	{d16}, [r1:64]
   41c30: f023 0001    	bic	r0, r3, #0x1
   41c34: 2802         	cmp	r0, #0x2
   41c36: ffe0 0a30    	vmovl.u32	q8, d16
   41c3a: f94e 0acf    	vst1.64	{d16, d17}, [lr]
   41c3e: d04a         	beq	0x41cd6 <RGXKickTA+0xaa6> @ imm = #0x94
   41c40: 9918         	ldr	r1, [sp, #0x60]
   41c42: 2804         	cmp	r0, #0x4
   41c44: f961 079f    	vld1.32	{d16}, [r1:64]
   41c48: f10e 0110    	add.w	r1, lr, #0x10
   41c4c: ffe0 0a30    	vmovl.u32	q8, d16
   41c50: f941 0acf    	vst1.64	{d16, d17}, [r1]
   41c54: d03f         	beq	0x41cd6 <RGXKickTA+0xaa6> @ imm = #0x7e
   41c56: 9915         	ldr	r1, [sp, #0x54]
   41c58: 2806         	cmp	r0, #0x6
   41c5a: f961 079f    	vld1.32	{d16}, [r1:64]
   41c5e: f10e 0120    	add.w	r1, lr, #0x20
   41c62: ffe0 0a30    	vmovl.u32	q8, d16
   41c66: f941 0acf    	vst1.64	{d16, d17}, [r1]
   41c6a: d034         	beq	0x41cd6 <RGXKickTA+0xaa6> @ imm = #0x68
   41c6c: 9912         	ldr	r1, [sp, #0x48]
   41c6e: 2808         	cmp	r0, #0x8
   41c70: f961 079f    	vld1.32	{d16}, [r1:64]
   41c74: f10e 0130    	add.w	r1, lr, #0x30
   41c78: ffe0 0a30    	vmovl.u32	q8, d16
   41c7c: f941 0acf    	vst1.64	{d16, d17}, [r1]
   41c80: d029         	beq	0x41cd6 <RGXKickTA+0xaa6> @ imm = #0x52
   41c82: 990f         	ldr	r1, [sp, #0x3c]
   41c84: 280a         	cmp	r0, #0xa
   41c86: f961 079f    	vld1.32	{d16}, [r1:64]
   41c8a: f10e 0140    	add.w	r1, lr, #0x40
   41c8e: ffe0 0a30    	vmovl.u32	q8, d16
   41c92: f941 0acf    	vst1.64	{d16, d17}, [r1]
   41c96: d01e         	beq	0x41cd6 <RGXKickTA+0xaa6> @ imm = #0x3c
   41c98: 990c         	ldr	r1, [sp, #0x30]
   41c9a: 280c         	cmp	r0, #0xc
   41c9c: f961 079f    	vld1.32	{d16}, [r1:64]
   41ca0: f10e 0150    	add.w	r1, lr, #0x50
   41ca4: ffe0 0a30    	vmovl.u32	q8, d16
   41ca8: f941 0acf    	vst1.64	{d16, d17}, [r1]
   41cac: d013         	beq	0x41cd6 <RGXKickTA+0xaa6> @ imm = #0x26
   41cae: 9909         	ldr	r1, [sp, #0x24]
   41cb0: 280e         	cmp	r0, #0xe
   41cb2: f961 079f    	vld1.32	{d16}, [r1:64]
   41cb6: f10e 0160    	add.w	r1, lr, #0x60
   41cba: ffe0 0a30    	vmovl.u32	q8, d16
   41cbe: f941 0acf    	vst1.64	{d16, d17}, [r1]
   41cc2: d008         	beq	0x41cd6 <RGXKickTA+0xaa6> @ imm = #0x10
   41cc4: 9906         	ldr	r1, [sp, #0x18]
   41cc6: f961 079f    	vld1.32	{d16}, [r1:64]
   41cca: f10e 0170    	add.w	r1, lr, #0x70
   41cce: ffe0 0a30    	vmovl.u32	q8, d16
   41cd2: f941 0acf    	vst1.64	{d16, d17}, [r1]
   41cd6: 4298         	cmp	r0, r3
   41cd8: d105         	bne	0x41ce6 <RGXKickTA+0xab6> @ imm = #0xa
   41cda: e014         	b	0x41d06 <RGXKickTA+0xad6> @ imm = #0x28
   41cdc: f04f 0e00    	mov.w	lr, #0x0
   41ce0: 46a4         	mov	r12, r4
   41ce2: e010         	b	0x41d06 <RGXKickTA+0xad6> @ imm = #0x20
   41ce4: 2000         	movs	r0, #0x0
   41ce6: a9c0         	add	r1, sp, #0x300
   41ce8: 1a1a         	subs	r2, r3, r0
   41cea: eb01 0180    	add.w	r1, r1, r0, lsl #2
   41cee: 4420         	add	r0, r4
   41cf0: eb06 00c0    	add.w	r0, r6, r0, lsl #3
   41cf4: f851 3b04    	ldr	r3, [r1], #4
   41cf8: 3a01         	subs	r2, #0x1
   41cfa: e8e0 3902    	strd	r3, r9, [r0], #8
   41cfe: d1f9         	bne	0x41cf4 <RGXKickTA+0xac4> @ imm = #-0xe
   41d00: 9b35         	ldr	r3, [sp, #0xd4]
   41d02: eb04 0c03    	add.w	r12, r4, r3
   41d06: f1ab 0001    	sub.w	r0, r11, #0x1
   41d0a: 2810         	cmp	r0, #0x10
   41d0c: d867         	bhi	0x41dde <RGXKickTA+0xbae> @ imm = #0xce
   41d0e: eb06 04cc    	add.w	r4, r6, r12, lsl #3
   41d12: f1bb 0f02    	cmp.w	r11, #0x2
   41d16: d364         	blo	0x41de2 <RGXKickTA+0xbb2> @ imm = #0xc8
   41d18: a98c         	add	r1, sp, #0x230
   41d1a: eb01 008b    	add.w	r0, r1, r11, lsl #2
   41d1e: 4284         	cmp	r4, r0
   41d20: bf3e         	ittt	lo
   41d22: eb0c 000b    	addlo.w	r0, r12, r11
   41d26: eb06 00c0    	addlo.w	r0, r6, r0, lsl #3
   41d2a: 4281         	cmplo	r1, r0
   41d2c: d359         	blo	0x41de2 <RGXKickTA+0xbb2> @ imm = #0xb2
   41d2e: f961 079f    	vld1.32	{d16}, [r1:64]
   41d32: f02b 0001    	bic	r0, r11, #0x1
   41d36: 2802         	cmp	r0, #0x2
   41d38: ffe0 0a30    	vmovl.u32	q8, d16
   41d3c: f944 0acf    	vst1.64	{d16, d17}, [r4]
   41d40: d04a         	beq	0x41dd8 <RGXKickTA+0xba8> @ imm = #0x94
   41d42: 9919         	ldr	r1, [sp, #0x64]
   41d44: 2804         	cmp	r0, #0x4
   41d46: f961 079f    	vld1.32	{d16}, [r1:64]
   41d4a: f104 0110    	add.w	r1, r4, #0x10
   41d4e: ffe0 0a30    	vmovl.u32	q8, d16
   41d52: f941 0acf    	vst1.64	{d16, d17}, [r1]
   41d56: d03f         	beq	0x41dd8 <RGXKickTA+0xba8> @ imm = #0x7e
   41d58: 9916         	ldr	r1, [sp, #0x58]
   41d5a: 2806         	cmp	r0, #0x6
   41d5c: f961 079f    	vld1.32	{d16}, [r1:64]
   41d60: f104 0120    	add.w	r1, r4, #0x20
   41d64: ffe0 0a30    	vmovl.u32	q8, d16
   41d68: f941 0acf    	vst1.64	{d16, d17}, [r1]
   41d6c: d034         	beq	0x41dd8 <RGXKickTA+0xba8> @ imm = #0x68
   41d6e: 9913         	ldr	r1, [sp, #0x4c]
   41d70: 2808         	cmp	r0, #0x8
   41d72: f961 079f    	vld1.32	{d16}, [r1:64]
   41d76: f104 0130    	add.w	r1, r4, #0x30
   41d7a: ffe0 0a30    	vmovl.u32	q8, d16
   41d7e: f941 0acf    	vst1.64	{d16, d17}, [r1]
   41d82: d029         	beq	0x41dd8 <RGXKickTA+0xba8> @ imm = #0x52
   41d84: 9910         	ldr	r1, [sp, #0x40]
   41d86: 280a         	cmp	r0, #0xa
   41d88: f961 079f    	vld1.32	{d16}, [r1:64]
   41d8c: f104 0140    	add.w	r1, r4, #0x40
   41d90: ffe0 0a30    	vmovl.u32	q8, d16
   41d94: f941 0acf    	vst1.64	{d16, d17}, [r1]
   41d98: d01e         	beq	0x41dd8 <RGXKickTA+0xba8> @ imm = #0x3c
   41d9a: 990d         	ldr	r1, [sp, #0x34]
   41d9c: 280c         	cmp	r0, #0xc
   41d9e: f961 079f    	vld1.32	{d16}, [r1:64]
   41da2: f104 0150    	add.w	r1, r4, #0x50
   41da6: ffe0 0a30    	vmovl.u32	q8, d16
   41daa: f941 0acf    	vst1.64	{d16, d17}, [r1]
   41dae: d013         	beq	0x41dd8 <RGXKickTA+0xba8> @ imm = #0x26
   41db0: 990a         	ldr	r1, [sp, #0x28]
   41db2: 280e         	cmp	r0, #0xe
   41db4: f961 079f    	vld1.32	{d16}, [r1:64]
   41db8: f104 0160    	add.w	r1, r4, #0x60
   41dbc: ffe0 0a30    	vmovl.u32	q8, d16
   41dc0: f941 0acf    	vst1.64	{d16, d17}, [r1]
   41dc4: d008         	beq	0x41dd8 <RGXKickTA+0xba8> @ imm = #0x10
   41dc6: 9907         	ldr	r1, [sp, #0x1c]
   41dc8: f961 079f    	vld1.32	{d16}, [r1:64]
   41dcc: f104 0170    	add.w	r1, r4, #0x70
   41dd0: ffe0 0a30    	vmovl.u32	q8, d16
   41dd4: f941 0acf    	vst1.64	{d16, d17}, [r1]
   41dd8: 4558         	cmp	r0, r11
   41dda: d103         	bne	0x41de4 <RGXKickTA+0xbb4> @ imm = #0x6
   41ddc: e010         	b	0x41e00 <RGXKickTA+0xbd0> @ imm = #0x20
   41dde: 2400         	movs	r4, #0x0
   41de0: e00f         	b	0x41e02 <RGXKickTA+0xbd2> @ imm = #0x1e
   41de2: 2000         	movs	r0, #0x0
   41de4: aa8c         	add	r2, sp, #0x230
   41de6: ebab 0100    	sub.w	r1, r11, r0
   41dea: eb02 0280    	add.w	r2, r2, r0, lsl #2
   41dee: 4460         	add	r0, r12
   41df0: eb06 00c0    	add.w	r0, r6, r0, lsl #3
   41df4: f852 3b04    	ldr	r3, [r2], #4
   41df8: 3901         	subs	r1, #0x1
   41dfa: e8e0 3902    	strd	r3, r9, [r0], #8
   41dfe: d1f9         	bne	0x41df4 <RGXKickTA+0xbc4> @ imm = #-0xe
   41e00: 9b35         	ldr	r3, [sp, #0xd4]
   41e02: a8d2         	add	r0, sp, #0x348
   41e04: f8cd 0528    	str.w	r0, [sp, #0x528]
   41e08: a8e3         	add	r0, sp, #0x38c
   41e0a: f8cd 0520    	str.w	r0, [sp, #0x520]
   41e0e: a89e         	add	r0, sp, #0x278
   41e10: f8cd 0538    	str.w	r0, [sp, #0x538]
   41e14: a8af         	add	r0, sp, #0x2bc
   41e16: f8cd 0530    	str.w	r0, [sp, #0x530]
   41e1a: a86a         	add	r0, sp, #0x1a8
   41e1c: f8cd 0518    	str.w	r0, [sp, #0x518]
   41e20: a87b         	add	r0, sp, #0x1ec
   41e22: f8cd 0510    	str.w	r0, [sp, #0x510]
   41e26: f1a7 0064    	sub.w	r0, r7, #0x64
   41e2a: f8cd 0560    	str.w	r0, [sp, #0x560]
   41e2e: f50d 60af    	add.w	r0, sp, #0x578
   41e32: f8cd 35b0    	str.w	r3, [sp, #0x5b0]
   41e36: e880 4300    	stm.w	r0, {r8, r9, lr}
   41e3a: f50d 639c    	add.w	r3, sp, #0x4e0
   41e3e: 2182         	movs	r1, #0x82
   41e40: 982f         	ldr	r0, [sp, #0xbc]
   41e42: 220c         	movs	r2, #0xc
   41e44: f8cd 04f8    	str.w	r0, [sp, #0x4f8]
   41e48: 982b         	ldr	r0, [sp, #0xac]
   41e4a: f8cd 05cc    	str.w	r0, [sp, #0x5cc]
   41e4e: 982e         	ldr	r0, [sp, #0xb8]
   41e50: f8cd 05c8    	str.w	r0, [sp, #0x5c8]
   41e54: 9831         	ldr	r0, [sp, #0xc4]
   41e56: f8cd 0598    	str.w	r0, [sp, #0x598]
   41e5a: 981c         	ldr	r0, [sp, #0x70]
   41e5c: f8cd 0590    	str.w	r0, [sp, #0x590]
   41e60: 981b         	ldr	r0, [sp, #0x6c]
   41e62: f8cd 059c    	str.w	r0, [sp, #0x59c]
   41e66: 9830         	ldr	r0, [sp, #0xc0]
   41e68: f8cd 0594    	str.w	r0, [sp, #0x594]
   41e6c: 981f         	ldr	r0, [sp, #0x7c]
   41e6e: f8cd 9504    	str.w	r9, [sp, #0x504]
   41e72: f8cd a500    	str.w	r10, [sp, #0x500]
   41e76: f900 8acf    	vst1.64	{d8, d9}, [r0]
   41e7a: f1a7 0084    	sub.w	r0, r7, #0x84
   41e7e: f8cd 0568    	str.w	r0, [sp, #0x568]
   41e82: 9825         	ldr	r0, [sp, #0x94]
   41e84: f8cd 05d8    	str.w	r0, [sp, #0x5d8]
   41e88: 9826         	ldr	r0, [sp, #0x98]
   41e8a: f8cd 05a4    	str.w	r0, [sp, #0x5a4]
   41e8e: 983c         	ldr	r0, [sp, #0xf0]
   41e90: f8cd 0558    	str.w	r0, [sp, #0x558]
   41e94: f44f 70b0    	mov.w	r0, #0x160
   41e98: f8cd 05a0    	str.w	r0, [sp, #0x5a0]
   41e9c: 9834         	ldr	r0, [sp, #0xd0]
   41e9e: f8cd 05b4    	str.w	r0, [sp, #0x5b4]
   41ea2: 9827         	ldr	r0, [sp, #0x9c]
   41ea4: f88d 05df    	strb.w	r0, [sp, #0x5df]
   41ea8: 982c         	ldr	r0, [sp, #0xb0]
   41eaa: f88d 05de    	strb.w	r0, [sp, #0x5de]
   41eae: 9824         	ldr	r0, [sp, #0x90]
   41eb0: f88d 05dd    	strb.w	r0, [sp, #0x5dd]
   41eb4: 983e         	ldr	r0, [sp, #0xf8]
   41eb6: f88d 05dc    	strb.w	r0, [sp, #0x5dc]
   41eba: 981d         	ldr	r0, [sp, #0x74]
   41ebc: f8cd 0508    	str.w	r0, [sp, #0x508]
   41ec0: 9833         	ldr	r0, [sp, #0xcc]
   41ec2: f8cd 04e8    	str.w	r0, [sp, #0x4e8]
   41ec6: 981e         	ldr	r0, [sp, #0x78]
   41ec8: f8cd 04f0    	str.w	r0, [sp, #0x4f0]
   41ecc: a859         	add	r0, sp, #0x164
   41ece: f8cd 0540    	str.w	r0, [sp, #0x540]
   41ed2: f44f 7080    	mov.w	r0, #0x100
   41ed6: 9000         	str	r0, [sp]
   41ed8: f20d 40d4    	addw	r0, sp, #0x4d4
   41edc: 9001         	str	r0, [sp, #0x4]
   41ede: 200c         	movs	r0, #0xc
   41ee0: 9002         	str	r0, [sp, #0x8]
   41ee2: 983d         	ldr	r0, [sp, #0xf4]
   41ee4: f8cd 952c    	str.w	r9, [sp, #0x52c]
   41ee8: f8cd 9524    	str.w	r9, [sp, #0x524]
   41eec: f8cd 9584    	str.w	r9, [sp, #0x584]
   41ef0: f8cd 953c    	str.w	r9, [sp, #0x53c]
   41ef4: f8cd 9534    	str.w	r9, [sp, #0x534]
   41ef8: f8cd 9574    	str.w	r9, [sp, #0x574]
   41efc: f8cd 4570    	str.w	r4, [sp, #0x570]
   41f00: f8cd 951c    	str.w	r9, [sp, #0x51c]
   41f04: f8cd 9514    	str.w	r9, [sp, #0x514]
   41f08: f8cd 94fc    	str.w	r9, [sp, #0x4fc]
   41f0c: f8cd 9564    	str.w	r9, [sp, #0x564]
   41f10: f8cd 55ac    	str.w	r5, [sp, #0x5ac]
   41f14: f8cd b5a8    	str.w	r11, [sp, #0x5a8]
   41f18: f8cd 956c    	str.w	r9, [sp, #0x56c]
   41f1c: f8cd 955c    	str.w	r9, [sp, #0x55c]
   41f20: f8cd 95c4    	str.w	r9, [sp, #0x5c4]
   41f24: f8cd 950c    	str.w	r9, [sp, #0x50c]
   41f28: f8cd 94ec    	str.w	r9, [sp, #0x4ec]
   41f2c: f8cd 94f4    	str.w	r9, [sp, #0x4f4]
   41f30: f8cd 95d4    	str.w	r9, [sp, #0x5d4]
   41f34: f8cd 95d0    	str.w	r9, [sp, #0x5d0]
   41f38: f8cd 9588    	str.w	r9, [sp, #0x588]
   41f3c: f8cd 958c    	str.w	r9, [sp, #0x58c]
   41f40: f8cd 9544    	str.w	r9, [sp, #0x544]
   41f44: f8cd 95c0    	str.w	r9, [sp, #0x5c0]
   41f48: f8cd 95bc    	str.w	r9, [sp, #0x5bc]
   41f4c: f8cd 95b8    	str.w	r9, [sp, #0x5b8]
   41f50: f8cd 94e4    	str.w	r9, [sp, #0x4e4]
   41f54: f8cd 94e0    	str.w	r9, [sp, #0x4e0]
   41f58: f012 fd7a    	bl	0x54a50 <PVRSRVIsKernel64Bit+0x1ac> @ imm = #0x12af4
   41f5c: b160         	cbz	r0, 0x41f78 <RGXKickTA+0xd48> @ imm = #0x18
   41f5e: 499f         	ldr	r1, [pc, #0x27c]        @ 0x421dc <RGXKickTA+0xfac>
   41f60: 2002         	movs	r0, #0x2
   41f62: 4b9f         	ldr	r3, [pc, #0x27c]        @ 0x421e0 <RGXKickTA+0xfb0>
   41f64: f240 62ba    	movw	r2, #0x6ba
   41f68: 4479         	add	r1, pc
   41f6a: 447b         	add	r3, pc
   41f6c: f012 fe2c    	bl	0x54bc8 <PVRSRVDebugPrintf> @ imm = #0x12c58
   41f70: 2025         	movs	r0, #0x25
   41f72: f8cd 04d4    	str.w	r0, [sp, #0x4d4]
   41f76: e005         	b	0x41f84 <RGXKickTA+0xd54> @ imm = #0xa
   41f78: f8dd 04d8    	ldr.w	r0, [sp, #0x4d8]
   41f7c: 9029         	str	r0, [sp, #0xa4]
   41f7e: f8dd 04dc    	ldr.w	r0, [sp, #0x4dc]
   41f82: 9028         	str	r0, [sp, #0xa0]
   41f84: 2e00         	cmp	r6, #0x0
   41f86: e9dd 4539    	ldrd	r4, r5, [sp, #228]
   41f8a: bf1c         	itt	ne
   41f8c: 4630         	movne	r0, r6
   41f8e: f01f ecb0    	blxne	0x618f0 <free@plt>      @ imm = #0x1f960
   41f92: f8dd a4d4    	ldr.w	r10, [sp, #0x4d4]
   41f96: e9dd 6140    	ldrd	r6, r1, [sp, #256]
   41f9a: f1ba 0f19    	cmp.w	r10, #0x19
   41f9e: d12d         	bne	0x41ffc <RGXKickTA+0xdcc> @ imm = #0x5a
   41fa0: 6889         	ldr	r1, [r1, #0x8]
   41fa2: 4630         	mov	r0, r6
   41fa4: f7f3 faf4    	bl	0x35590 <PVRSRVEventObjectWait> @ imm = #-0xca18
   41fa8: f50d 7a40    	add.w	r10, sp, #0x300
   41fac: f50d 7e0c    	add.w	lr, sp, #0x230
   41fb0: f8d7 c008    	ldr.w	r12, [r7, #0x8]
   41fb4: 9b20         	ldr	r3, [sp, #0x80]
   41fb6: e478         	b	0x418aa <RGXKickTA+0x67a> @ imm = #-0x710
   41fb8: 498a         	ldr	r1, [pc, #0x228]        @ 0x421e4 <RGXKickTA+0xfb4>
   41fba: 4b8b         	ldr	r3, [pc, #0x22c]        @ 0x421e8 <RGXKickTA+0xfb8>
   41fbc: 488b         	ldr	r0, [pc, #0x22c]        @ 0x421ec <RGXKickTA+0xfbc>
   41fbe: 4479         	add	r1, pc
   41fc0: 4a8b         	ldr	r2, [pc, #0x22c]        @ 0x421f0 <RGXKickTA+0xfc0>
   41fc2: 447b         	add	r3, pc
   41fc4: 4478         	add	r0, pc
   41fc6: 447a         	add	r2, pc
   41fc8: e9cd 0200    	strd	r0, r2, [sp]
   41fcc: 2002         	movs	r0, #0x2
   41fce: f44f 722d    	mov.w	r2, #0x2b4
   41fd2: e00a         	b	0x41fea <RGXKickTA+0xdba> @ imm = #0x14
   41fd4: 4987         	ldr	r1, [pc, #0x21c]        @ 0x421f4 <RGXKickTA+0xfc4>
   41fd6: 4b88         	ldr	r3, [pc, #0x220]        @ 0x421f8 <RGXKickTA+0xfc8>
   41fd8: 4888         	ldr	r0, [pc, #0x220]        @ 0x421fc <RGXKickTA+0xfcc>
   41fda: 4479         	add	r1, pc
   41fdc: 447b         	add	r3, pc
   41fde: 4478         	add	r0, pc
   41fe0: e9cd 0200    	strd	r0, r2, [sp]
   41fe4: 2002         	movs	r0, #0x2
   41fe6: f240 22c2    	movw	r2, #0x2c2
   41fea: f012 fded    	bl	0x54bc8 <PVRSRVDebugPrintf> @ imm = #0x12bda
   41fee: f8d7 c008    	ldr.w	r12, [r7, #0x8]
   41ff2: f50d 7e0c    	add.w	lr, sp, #0x230
   41ff6: f50d 7a40    	add.w	r10, sp, #0x300
   41ffa: e465         	b	0x418c8 <RGXKickTA+0x698> @ imm = #-0x736
   41ffc: f1ba 0f00    	cmp.w	r10, #0x0
   42000: f040 813f    	bne.w	0x42282 <RGXKickTA+0x1052> @ imm = #0x27e
   42004: 982d         	ldr	r0, [sp, #0xb4]
   42006: 9a3b         	ldr	r2, [sp, #0xec]
   42008: f8dd 908c    	ldr.w	r9, [sp, #0x8c]
   4200c: 6002         	str	r2, [r0]
   4200e: 982a         	ldr	r0, [sp, #0xa8]
   42010: 6188         	str	r0, [r1, #0x18]
   42012: 983f         	ldr	r0, [sp, #0xfc]
   42014: b300         	cbz	r0, 0x42058 <RGXKickTA+0xe28> @ imm = #0x40
   42016: 9837         	ldr	r0, [sp, #0xdc]
   42018: 991a         	ldr	r1, [sp, #0x68]
   4201a: 4308         	orrs	r0, r1
   4201c: d112         	bne	0x42044 <RGXKickTA+0xe14> @ imm = #0x24
   4201e: 4978         	ldr	r1, [pc, #0x1e0]        @ 0x42200 <RGXKickTA+0xfd0>
   42020: f240 66df    	movw	r6, #0x6df
   42024: 4b77         	ldr	r3, [pc, #0x1dc]        @ 0x42204 <RGXKickTA+0xfd4>
   42026: 4878         	ldr	r0, [pc, #0x1e0]        @ 0x42208 <RGXKickTA+0xfd8>
   42028: 4479         	add	r1, pc
   4202a: 4a78         	ldr	r2, [pc, #0x1e0]        @ 0x4220c <RGXKickTA+0xfdc>
   4202c: 447b         	add	r3, pc
   4202e: 4478         	add	r0, pc
   42030: e9cd 0600    	strd	r0, r6, [sp]
   42034: 447a         	add	r2, pc
   42036: 9202         	str	r2, [sp, #0x8]
   42038: 2001         	movs	r0, #0x1
   4203a: f240 62df    	movw	r2, #0x6df
   4203e: 9e40         	ldr	r6, [sp, #0x100]
   42040: f012 fdc2    	bl	0x54bc8 <PVRSRVDebugPrintf> @ imm = #0x12b84
   42044: 6828         	ldr	r0, [r5]
   42046: 6ba9         	ldr	r1, [r5, #0x38]
   42048: f020 0002    	bic	r0, r0, #0x2
   4204c: 6028         	str	r0, [r5]
   4204e: 2001         	movs	r0, #0x1
   42050: 4388         	bics	r0, r1
   42052: 63a8         	str	r0, [r5, #0x38]
   42054: 9941         	ldr	r1, [sp, #0x104]
   42056: e003         	b	0x42060 <RGXKickTA+0xe30> @ imm = #0x6
   42058: 6828         	ldr	r0, [r5]
   4205a: f040 0002    	orr	r0, r0, #0x2
   4205e: 6028         	str	r0, [r5]
   42060: 68b8         	ldr	r0, [r7, #0x8]
   42062: 2c00         	cmp	r4, #0x0
   42064: bf1c         	itt	ne
   42066: 9a29         	ldrne	r2, [sp, #0xa4]
   42068: 6022         	strne	r2, [r4]
   4206a: 2800         	cmp	r0, #0x0
   4206c: bf1c         	itt	ne
   4206e: 9a28         	ldrne	r2, [sp, #0xa0]
   42070: 6002         	strne	r2, [r0]
   42072: 7f08         	ldrb	r0, [r1, #0x1c]
   42074: 2800         	cmp	r0, #0x0
   42076: f040 8121    	bne.w	0x422bc <RGXKickTA+0x108c> @ imm = #0x242
   4207a: f04f 0a00    	mov.w	r10, #0x0
   4207e: e011         	b	0x420a4 <RGXKickTA+0xe74> @ imm = #0x22
   42080: f04f 0a14    	mov.w	r10, #0x14
   42084: e001         	b	0x4208a <RGXKickTA+0xe5a> @ imm = #0x2
   42086: f04f 0af7    	mov.w	r10, #0xf7
   4208a: 4961         	ldr	r1, [pc, #0x184]        @ 0x42210 <RGXKickTA+0xfe0>
   4208c: f44f 62be    	mov.w	r2, #0x5f0
   42090: 4b60         	ldr	r3, [pc, #0x180]        @ 0x42214 <RGXKickTA+0xfe4>
   42092: 4861         	ldr	r0, [pc, #0x184]        @ 0x42218 <RGXKickTA+0xfe8>
   42094: 4479         	add	r1, pc
   42096: 447b         	add	r3, pc
   42098: 4478         	add	r0, pc
   4209a: e9cd 0a00    	strd	r0, r10, [sp]
   4209e: 2002         	movs	r0, #0x2
   420a0: f012 fd92    	bl	0x54bc8 <PVRSRVDebugPrintf> @ imm = #0x12b24
   420a4: 9c47         	ldr	r4, [sp, #0x11c]
   420a6: b13c         	cbz	r4, 0x420b8 <RGXKickTA+0xe88> @ imm = #0xe
   420a8: 6b20         	ldr	r0, [r4, #0x30]
   420aa: 2800         	cmp	r0, #0x0
   420ac: bf18         	it	ne
   420ae: f01f ec20    	blxne	0x618f0 <free@plt>      @ imm = #0x1f840
   420b2: 4620         	mov	r0, r4
   420b4: f01f ec1c    	blx	0x618f0 <free@plt>      @ imm = #0x1f838
   420b8: 993f         	ldr	r1, [sp, #0xfc]
   420ba: 2900         	cmp	r1, #0x0
   420bc: bf18         	it	ne
   420be: 2101         	movne	r1, #0x1
   420c0: 983e         	ldr	r0, [sp, #0xf8]
   420c2: 4308         	orrs	r0, r1
   420c4: 2801         	cmp	r0, #0x1
   420c6: d10d         	bne	0x420e4 <RGXKickTA+0xeb4> @ imm = #0x1a
   420c8: f8d5 40b0    	ldr.w	r4, [r5, #0xb0]
   420cc: b13c         	cbz	r4, 0x420de <RGXKickTA+0xeae> @ imm = #0xe
   420ce: 6b20         	ldr	r0, [r4, #0x30]
   420d0: 2800         	cmp	r0, #0x0
   420d2: bf18         	it	ne
   420d4: f01f ec0c    	blxne	0x618f0 <free@plt>      @ imm = #0x1f818
   420d8: 4620         	mov	r0, r4
   420da: f01f ec0a    	blx	0x618f0 <free@plt>      @ imm = #0x1f814
   420de: 2000         	movs	r0, #0x0
   420e0: f8c5 00b0    	str.w	r0, [r5, #0xb0]
   420e4: f1ba 0f00    	cmp.w	r10, #0x0
   420e8: d00b         	beq	0x42102 <RGXKickTA+0xed2> @ imm = #0x16
   420ea: 494c         	ldr	r1, [pc, #0x130]        @ 0x4221c <RGXKickTA+0xfec>
   420ec: 2002         	movs	r0, #0x2
   420ee: 4b4c         	ldr	r3, [pc, #0x130]        @ 0x42220 <RGXKickTA+0xff0>
   420f0: f240 723b    	movw	r2, #0x73b
   420f4: 4479         	add	r1, pc
   420f6: f8cd a000    	str.w	r10, [sp]
   420fa: 447b         	add	r3, pc
   420fc: f012 fd64    	bl	0x54bc8 <PVRSRVDebugPrintf> @ imm = #0x12ac8
   42100: e001         	b	0x42106 <RGXKickTA+0xed6> @ imm = #0x2
   42102: f04f 0a00    	mov.w	r10, #0x0
   42106: 4630         	mov	r0, r6
   42108: 2101         	movs	r1, #0x1
   4210a: 2401         	movs	r4, #0x1
   4210c: f7e6 fc9e    	bl	0x28a4c <PVRSRVGetClientEventFilter> @ imm = #-0x196c4
   42110: 0740         	lsls	r0, r0, #0x1d
   42112: d513         	bpl	0x4213c <RGXKickTA+0xf0c> @ imm = #0x26
   42114: f8d9 2020    	ldr.w	r2, [r9, #0x20]
   42118: 2000         	movs	r0, #0x0
   4211a: f8d9 1004    	ldr.w	r1, [r9, #0x4]
   4211e: 2310         	movs	r3, #0x10
   42120: f8cd 24e8    	str.w	r2, [sp, #0x4e8]
   42124: f50d 629c    	add.w	r2, sp, #0x4e0
   42128: f8cd 04ec    	str.w	r0, [sp, #0x4ec]
   4212c: 4630         	mov	r0, r6
   4212e: f8cd 14e4    	str.w	r1, [sp, #0x4e4]
   42132: 2102         	movs	r1, #0x2
   42134: f8cd 44e0    	str.w	r4, [sp, #0x4e0]
   42138: f7e6 fb76    	bl	0x28828 <PVRSRVWriteClientEvent> @ imm = #-0x19914
   4213c: f857 0c44    	ldr	r0, [r7, #-68]
   42140: f8df 1414    	ldr.w	r1, [pc, #0x414]        @ 0x42558 <RGXKickTA+0x1328>
   42144: 4479         	add	r1, pc
   42146: 6809         	ldr	r1, [r1]
   42148: 6809         	ldr	r1, [r1]
   4214a: 4281         	cmp	r1, r0
   4214c: bf01         	itttt	eq
   4214e: 4650         	moveq	r0, r10
   42150: f50d 6dc5    	addeq.w	sp, sp, #0x628
   42154: ecbd 8b08    	vpopeq	{d8, d9, d10, d11}
   42158: b001         	addeq	sp, #0x4
   4215a: bf04         	itt	eq
   4215c: e8bd 0f00    	popeq.w	{r8, r9, r10, r11}
   42160: bdf0         	popeq	{r4, r5, r6, r7, pc}
   42162: f01f ee96    	blx	0x61e90 <__stack_chk_fail@plt> @ imm = #0x1fd2c
   42166: 4c2f         	ldr	r4, [pc, #0xbc]         @ 0x42224 <RGXKickTA+0xff4>
   42168: 2002         	movs	r0, #0x2
   4216a: 4b2f         	ldr	r3, [pc, #0xbc]         @ 0x42228 <RGXKickTA+0xff8>
   4216c: f240 7276    	movw	r2, #0x776
   42170: 447c         	add	r4, pc
   42172: 447b         	add	r3, pc
   42174: 4621         	mov	r1, r4
   42176: f012 fd27    	bl	0x54bc8 <PVRSRVDebugPrintf> @ imm = #0x12a4e
   4217a: 4bf0         	ldr	r3, [pc, #0x3c0]        @ 0x4253c <RGXKickTA+0x130c>
   4217c: f04f 0a25    	mov.w	r10, #0x25
   42180: 2002         	movs	r0, #0x2
   42182: 4621         	mov	r1, r4
   42184: 447b         	add	r3, pc
   42186: f240 62ba    	movw	r2, #0x6ba
   4218a: f8cd a000    	str.w	r10, [sp]
   4218e: f012 fd1b    	bl	0x54bc8 <PVRSRVDebugPrintf> @ imm = #0x12a36
   42192: 9d3a         	ldr	r5, [sp, #0xe8]
   42194: f8dd 908c    	ldr.w	r9, [sp, #0x8c]
   42198: 9e40         	ldr	r6, [sp, #0x100]
   4219a: e783         	b	0x420a4 <RGXKickTA+0xe74> @ imm = #-0xfa
   4219c: 49bd         	ldr	r1, [pc, #0x2f4]        @ 0x42494 <RGXKickTA+0x1264>
   4219e: 4bbe         	ldr	r3, [pc, #0x2f8]        @ 0x42498 <RGXKickTA+0x1268>
   421a0: 48be         	ldr	r0, [pc, #0x2f8]        @ 0x4249c <RGXKickTA+0x126c>
   421a2: 4479         	add	r1, pc
   421a4: 4abe         	ldr	r2, [pc, #0x2f8]        @ 0x424a0 <RGXKickTA+0x1270>
   421a6: 447b         	add	r3, pc
   421a8: 4478         	add	r0, pc
   421aa: 447a         	add	r2, pc
   421ac: e9cd 0200    	strd	r0, r2, [sp]
   421b0: 2002         	movs	r0, #0x2
   421b2: f240 7226    	movw	r2, #0x726
   421b6: e00c         	b	0x421d2 <RGXKickTA+0xfa2> @ imm = #0x18
   421b8: 49b2         	ldr	r1, [pc, #0x2c8]        @ 0x42484 <RGXKickTA+0x1254>
   421ba: 4bb3         	ldr	r3, [pc, #0x2cc]        @ 0x42488 <RGXKickTA+0x1258>
   421bc: 48b3         	ldr	r0, [pc, #0x2cc]        @ 0x4248c <RGXKickTA+0x125c>
   421be: 4479         	add	r1, pc
   421c0: 4ab3         	ldr	r2, [pc, #0x2cc]        @ 0x42490 <RGXKickTA+0x1260>
   421c2: 447b         	add	r3, pc
   421c4: 4478         	add	r0, pc
   421c6: 447a         	add	r2, pc
   421c8: e9cd 0200    	strd	r0, r2, [sp]
   421cc: 2002         	movs	r0, #0x2
   421ce: f240 7225    	movw	r2, #0x725
   421d2: f012 fcf9    	bl	0x54bc8 <PVRSRVDebugPrintf> @ imm = #0x129f2
   421d6: f04f 0a03    	mov.w	r10, #0x3
   421da: e7af         	b	0x4213c <RGXKickTA+0xf0c> @ imm = #-0xa2
   421dc: 6085         	str	r5, [r0, #0x8]
   421de: fffd f0eb    	<unknown>
   421e2: fffc 602f    	<unknown>
   421e6: fffd 8338    	vrsra.u32	d24, d24, #0x3
   421ea: fffd 407c    	vshr.u32	q10, q14, #0x3
   421ee: fffd e52d    	<unknown>
   421f2: fffc 6013    	vshr.u32	d22, d3, #0x4
   421f6: fffd 5f35    	vcvt.u32.f32	d21, d21, #0x3
   421fa: fffd e515    	vsli.32	d30, d5, #0x1d
   421fe: fffc 5fc5    	<unknown>
   42202: fffd 306e    	<unknown>
   42206: fffd 64c6    	<unknown>
   4220a: fffd eac7    	vtbx.8	d30, {d29, d30, d31}, d7
   4220e: fffc 5f59    	<unknown>
   42212: fffd 8803    	vtbl.8	d24, {d13}, d3
   42216: fffc ea63    	vtbx.8	d30, {d12, d13, d14}, d19
   4221a: fffc 5ef9    	<unknown>
   4221e: fffd 5b5a    	<unknown>
   42222: fffd 5e7d    	<unknown>
   42226: fffd 38cb    	vtbx.8	d19, {d29}, d11
   4222a: fffd 49cb    	vtbx.8	d20, {d29, d30}, d11
   4222e: f04f 0a03    	mov.w	r10, #0x3
   42232: 4bcb         	ldr	r3, [pc, #0x32c]        @ 0x42560 <RGXKickTA+0x1330>
   42234: 2002         	movs	r0, #0x2
   42236: 4479         	add	r1, pc
   42238: f240 722e    	movw	r2, #0x72e
   4223c: 447b         	add	r3, pc
   4223e: f8cd a000    	str.w	r10, [sp]
   42242: f012 fcc1    	bl	0x54bc8 <PVRSRVDebugPrintf> @ imm = #0x12982
   42246: e75e         	b	0x42106 <RGXKickTA+0xed6> @ imm = #-0x144
   42248: 4996         	ldr	r1, [pc, #0x258]        @ 0x424a4 <RGXKickTA+0x1274>
   4224a: 4682         	mov	r10, r0
   4224c: 4b96         	ldr	r3, [pc, #0x258]        @ 0x424a8 <RGXKickTA+0x1278>
   4224e: f240 42ef    	movw	r2, #0x4ef
   42252: 4896         	ldr	r0, [pc, #0x258]        @ 0x424ac <RGXKickTA+0x127c>
   42254: 4479         	add	r1, pc
   42256: 447b         	add	r3, pc
   42258: 4478         	add	r0, pc
   4225a: e0c1         	b	0x423e0 <RGXKickTA+0x11b0> @ imm = #0x182
   4225c: 4997         	ldr	r1, [pc, #0x25c]        @ 0x424bc <RGXKickTA+0x128c>
   4225e: 4b98         	ldr	r3, [pc, #0x260]        @ 0x424c0 <RGXKickTA+0x1290>
   42260: 4898         	ldr	r0, [pc, #0x260]        @ 0x424c4 <RGXKickTA+0x1294>
   42262: 4479         	add	r1, pc
   42264: 4a98         	ldr	r2, [pc, #0x260]        @ 0x424c8 <RGXKickTA+0x1298>
   42266: 447b         	add	r3, pc
   42268: 4478         	add	r0, pc
   4226a: 447a         	add	r2, pc
   4226c: e9cd 0200    	strd	r0, r2, [sp]
   42270: 2002         	movs	r0, #0x2
   42272: f240 22d1    	movw	r2, #0x2d1
   42276: f012 fca7    	bl	0x54bc8 <PVRSRVDebugPrintf> @ imm = #0x1294e
   4227a: f04f 0a03    	mov.w	r10, #0x3
   4227e: f7ff b9aa    	b.w	0x415d6 <RGXKickTA+0x3a6> @ imm = #-0xcac
   42282: 49af         	ldr	r1, [pc, #0x2bc]        @ 0x42540 <RGXKickTA+0x1310>
   42284: 2002         	movs	r0, #0x2
   42286: 4baf         	ldr	r3, [pc, #0x2bc]        @ 0x42544 <RGXKickTA+0x1314>
   42288: f240 62ba    	movw	r2, #0x6ba
   4228c: 4479         	add	r1, pc
   4228e: f8cd a000    	str.w	r10, [sp]
   42292: 447b         	add	r3, pc
   42294: f012 fc98    	bl	0x54bc8 <PVRSRVDebugPrintf> @ imm = #0x12930
   42298: f1ba 00cb    	subs.w	r0, r10, #0xcb
   4229c: bf18         	it	ne
   4229e: 2001         	movne	r0, #0x1
   422a0: 9938         	ldr	r1, [sp, #0xe0]
   422a2: f8dd 908c    	ldr.w	r9, [sp, #0x8c]
   422a6: 4308         	orrs	r0, r1
   422a8: f47f aefc    	bne.w	0x420a4 <RGXKickTA+0xe74> @ imm = #-0x208
   422ac: 9847         	ldr	r0, [sp, #0x11c]
   422ae: 2800         	cmp	r0, #0x0
   422b0: bf18         	it	ne
   422b2: f7f4 f8f3    	blne	0x3649c <PVRSRVGetTFBCLossyGroup+0x334> @ imm = #-0xbe1a
   422b6: f04f 0acb    	mov.w	r10, #0xcb
   422ba: e716         	b	0x420ea <RGXKickTA+0xeba> @ imm = #-0x1d4
   422bc: 460a         	mov	r2, r1
   422be: 6889         	ldr	r1, [r1, #0x8]
   422c0: e9d2 0305    	ldrd	r0, r3, [r2, #20]
   422c4: 6802         	ldr	r2, [r0]
   422c6: f04f 30ff    	mov.w	r0, #0xffffffff
   422ca: 9000         	str	r0, [sp]
   422cc: 4630         	mov	r0, r6
   422ce: f7f1 f8f1    	bl	0x334b4 <PVRSRVWaitForValue> @ imm = #-0xee1e
   422d2: 2800         	cmp	r0, #0x0
   422d4: f43f aed1    	beq.w	0x4207a <RGXKickTA+0xe4a> @ imm = #-0x25e
   422d8: 499b         	ldr	r1, [pc, #0x26c]        @ 0x42548 <RGXKickTA+0x1318>
   422da: f240 460d    	movw	r6, #0x40d
   422de: 4b9b         	ldr	r3, [pc, #0x26c]        @ 0x4254c <RGXKickTA+0x131c>
   422e0: 489b         	ldr	r0, [pc, #0x26c]        @ 0x42550 <RGXKickTA+0x1320>
   422e2: 4479         	add	r1, pc
   422e4: 4a9b         	ldr	r2, [pc, #0x26c]        @ 0x42554 <RGXKickTA+0x1324>
   422e6: 447b         	add	r3, pc
   422e8: 4478         	add	r0, pc
   422ea: e9cd 0600    	strd	r0, r6, [sp]
   422ee: 447a         	add	r2, pc
   422f0: 9202         	str	r2, [sp, #0x8]
   422f2: 2001         	movs	r0, #0x1
   422f4: f240 420d    	movw	r2, #0x40d
   422f8: 9e40         	ldr	r6, [sp, #0x100]
   422fa: f012 fc65    	bl	0x54bc8 <PVRSRVDebugPrintf> @ imm = #0x128ca
   422fe: e6bc         	b	0x4207a <RGXKickTA+0xe4a> @ imm = #-0x288
   42300: 497f         	ldr	r1, [pc, #0x1fc]        @ 0x42500 <RGXKickTA+0x12d0>
   42302: 4b80         	ldr	r3, [pc, #0x200]        @ 0x42504 <RGXKickTA+0x12d4>
   42304: 4880         	ldr	r0, [pc, #0x200]        @ 0x42508 <RGXKickTA+0x12d8>
   42306: 4479         	add	r1, pc
   42308: 4a80         	ldr	r2, [pc, #0x200]        @ 0x4250c <RGXKickTA+0x12dc>
   4230a: 447b         	add	r3, pc
   4230c: 4478         	add	r0, pc
   4230e: 447a         	add	r2, pc
   42310: e9cd 0200    	strd	r0, r2, [sp]
   42314: 2002         	movs	r0, #0x2
   42316: f240 22d1    	movw	r2, #0x2d1
   4231a: f012 fc55    	bl	0x54bc8 <PVRSRVDebugPrintf> @ imm = #0x128aa
   4231e: f04f 0a03    	mov.w	r10, #0x3
   42322: e6b2         	b	0x4208a <RGXKickTA+0xe5a> @ imm = #-0x29c
   42324: 4962         	ldr	r1, [pc, #0x188]        @ 0x424b0 <RGXKickTA+0x1280>
   42326: 4682         	mov	r10, r0
   42328: 4b62         	ldr	r3, [pc, #0x188]        @ 0x424b4 <RGXKickTA+0x1284>
   4232a: f240 522e    	movw	r2, #0x52e
   4232e: 4862         	ldr	r0, [pc, #0x188]        @ 0x424b8 <RGXKickTA+0x1288>
   42330: 4479         	add	r1, pc
   42332: 447b         	add	r3, pc
   42334: 4478         	add	r0, pc
   42336: e053         	b	0x423e0 <RGXKickTA+0x11b0> @ imm = #0xa6
   42338: 4964         	ldr	r1, [pc, #0x190]        @ 0x424cc <RGXKickTA+0x129c>
   4233a: 4682         	mov	r10, r0
   4233c: 4b64         	ldr	r3, [pc, #0x190]        @ 0x424d0 <RGXKickTA+0x12a0>
   4233e: f240 527c    	movw	r2, #0x57c
   42342: 4864         	ldr	r0, [pc, #0x190]        @ 0x424d4 <RGXKickTA+0x12a4>
   42344: 4479         	add	r1, pc
   42346: 447b         	add	r3, pc
   42348: 4478         	add	r0, pc
   4234a: e9cd 0a00    	strd	r0, r10, [sp]
   4234e: 2002         	movs	r0, #0x2
   42350: e07f         	b	0x42452 <RGXKickTA+0x1222> @ imm = #0xfe
   42352: 6960         	ldr	r0, [r4, #0x14]
   42354: f20d 41d4    	addw	r1, sp, #0x4d4
   42358: f01a fc62    	bl	0x5cc20 <PVRSRVGetErrorString+0x290c> @ imm = #0x1a8c4
   4235c: 2800         	cmp	r0, #0x0
   4235e: d17d         	bne	0x4245c <RGXKickTA+0x122c> @ imm = #0xfa
   42360: 2203         	movs	r2, #0x3
   42362: e9d4 0105    	ldrd	r0, r1, [r4, #20]
   42366: f8cd 2428    	str.w	r2, [sp, #0x428]
   4236a: f50d 6385    	add.w	r3, sp, #0x428
   4236e: 9a2a         	ldr	r2, [sp, #0xa8]
   42370: f8cd 042c    	str.w	r0, [sp, #0x42c]
   42374: 2000         	movs	r0, #0x0
   42376: 3201         	adds	r2, #0x1
   42378: f8cd 1430    	str.w	r1, [sp, #0x430]
   4237c: e9cd 0000    	strd	r0, r0, [sp]
   42380: 4630         	mov	r0, r6
   42382: 922a         	str	r2, [sp, #0xa8]
   42384: 2101         	movs	r1, #0x1
   42386: f8cd 2434    	str.w	r2, [sp, #0x434]
   4238a: 2201         	movs	r2, #0x1
   4238c: f7f3 ff6c    	bl	0x36268 <PVRSRVGetTFBCLossyGroup+0x100> @ imm = #-0xc128
   42390: 2800         	cmp	r0, #0x0
   42392: f43f a96f    	beq.w	0x41674 <RGXKickTA+0x444> @ imm = #-0xd22
   42396: 4953         	ldr	r1, [pc, #0x14c]        @ 0x424e4 <RGXKickTA+0x12b4>
   42398: 4682         	mov	r10, r0
   4239a: 4b53         	ldr	r3, [pc, #0x14c]        @ 0x424e8 <RGXKickTA+0x12b8>
   4239c: f240 52a3    	movw	r2, #0x5a3
   423a0: 4852         	ldr	r0, [pc, #0x148]        @ 0x424ec <RGXKickTA+0x12bc>
   423a2: 4479         	add	r1, pc
   423a4: 447b         	add	r3, pc
   423a6: 4478         	add	r0, pc
   423a8: e7cf         	b	0x4234a <RGXKickTA+0x111a> @ imm = #-0x62
   423aa: 4951         	ldr	r1, [pc, #0x144]        @ 0x424f0 <RGXKickTA+0x12c0>
   423ac: 4682         	mov	r10, r0
   423ae: 4b51         	ldr	r3, [pc, #0x144]        @ 0x424f4 <RGXKickTA+0x12c4>
   423b0: 2002         	movs	r0, #0x2
   423b2: 4479         	add	r1, pc
   423b4: f240 52b5    	movw	r2, #0x5b5
   423b8: 447b         	add	r3, pc
   423ba: e04a         	b	0x42452 <RGXKickTA+0x1222> @ imm = #0x94
   423bc: 494e         	ldr	r1, [pc, #0x138]        @ 0x424f8 <RGXKickTA+0x12c8>
   423be: 4682         	mov	r10, r0
   423c0: 4b4e         	ldr	r3, [pc, #0x138]        @ 0x424fc <RGXKickTA+0x12cc>
   423c2: 2002         	movs	r0, #0x2
   423c4: 4479         	add	r1, pc
   423c6: f240 52c2    	movw	r2, #0x5c2
   423ca: 447b         	add	r3, pc
   423cc: e041         	b	0x42452 <RGXKickTA+0x1222> @ imm = #0x82
   423ce: 4950         	ldr	r1, [pc, #0x140]        @ 0x42510 <RGXKickTA+0x12e0>
   423d0: 4682         	mov	r10, r0
   423d2: 4b50         	ldr	r3, [pc, #0x140]        @ 0x42514 <RGXKickTA+0x12e4>
   423d4: f240 6204    	movw	r2, #0x604
   423d8: 484f         	ldr	r0, [pc, #0x13c]        @ 0x42518 <RGXKickTA+0x12e8>
   423da: 4479         	add	r1, pc
   423dc: 447b         	add	r3, pc
   423de: 4478         	add	r0, pc
   423e0: e9cd 0a00    	strd	r0, r10, [sp]
   423e4: 2002         	movs	r0, #0x2
   423e6: f012 fbef    	bl	0x54bc8 <PVRSRVDebugPrintf> @ imm = #0x127de
   423ea: 9e40         	ldr	r6, [sp, #0x100]
   423ec: e65a         	b	0x420a4 <RGXKickTA+0xe74> @ imm = #-0x34c
   423ee: 6948         	ldr	r0, [r1, #0x14]
   423f0: f20d 41d4    	addw	r1, sp, #0x4d4
   423f4: f01a fc14    	bl	0x5cc20 <PVRSRVGetErrorString+0x290c> @ imm = #0x1a828
   423f8: bbd0         	cbnz	r0, 0x42470 <RGXKickTA+0x1240> @ imm = #0x74
   423fa: 982a         	ldr	r0, [sp, #0xa8]
   423fc: 2102         	movs	r1, #0x2
   423fe: f50d 6385    	add.w	r3, sp, #0x428
   42402: f8cd 1428    	str.w	r1, [sp, #0x428]
   42406: 3001         	adds	r0, #0x1
   42408: 902a         	str	r0, [sp, #0xa8]
   4240a: f8cd 0434    	str.w	r0, [sp, #0x434]
   4240e: 2101         	movs	r1, #0x1
   42410: 9841         	ldr	r0, [sp, #0x104]
   42412: 2201         	movs	r2, #0x1
   42414: 6940         	ldr	r0, [r0, #0x14]
   42416: f8cd 042c    	str.w	r0, [sp, #0x42c]
   4241a: 2000         	movs	r0, #0x0
   4241c: e9cd 0000    	strd	r0, r0, [sp]
   42420: 4620         	mov	r0, r4
   42422: f7f3 ff21    	bl	0x36268 <PVRSRVGetTFBCLossyGroup+0x100> @ imm = #-0xc1be
   42426: aa8c         	add	r2, sp, #0x230
   42428: 2800         	cmp	r0, #0x0
   4242a: f43f a9b1    	beq.w	0x41790 <RGXKickTA+0x560> @ imm = #-0xc9e
   4242e: 493e         	ldr	r1, [pc, #0xf8]         @ 0x42528 <RGXKickTA+0x12f8>
   42430: 4682         	mov	r10, r0
   42432: 4b3e         	ldr	r3, [pc, #0xf8]         @ 0x4252c <RGXKickTA+0x12fc>
   42434: f240 6227    	movw	r2, #0x627
   42438: 483d         	ldr	r0, [pc, #0xf4]         @ 0x42530 <RGXKickTA+0x1300>
   4243a: 4479         	add	r1, pc
   4243c: 447b         	add	r3, pc
   4243e: 4478         	add	r0, pc
   42440: e783         	b	0x4234a <RGXKickTA+0x111a> @ imm = #-0xfa
   42442: 493c         	ldr	r1, [pc, #0xf0]         @ 0x42534 <RGXKickTA+0x1304>
   42444: 4682         	mov	r10, r0
   42446: 4b3c         	ldr	r3, [pc, #0xf0]         @ 0x42538 <RGXKickTA+0x1308>
   42448: 2002         	movs	r0, #0x2
   4244a: 4479         	add	r1, pc
   4244c: f240 6235    	movw	r2, #0x635
   42450: 447b         	add	r3, pc
   42452: f012 fbb9    	bl	0x54bc8 <PVRSRVDebugPrintf> @ imm = #0x12772
   42456: 9e40         	ldr	r6, [sp, #0x100]
   42458: 9d3a         	ldr	r5, [sp, #0xe8]
   4245a: e623         	b	0x420a4 <RGXKickTA+0xe74> @ imm = #-0x3ba
   4245c: 491e         	ldr	r1, [pc, #0x78]         @ 0x424d8 <RGXKickTA+0x12a8>
   4245e: 4682         	mov	r10, r0
   42460: 4b1e         	ldr	r3, [pc, #0x78]         @ 0x424dc <RGXKickTA+0x12ac>
   42462: f240 5289    	movw	r2, #0x589
   42466: 481e         	ldr	r0, [pc, #0x78]         @ 0x424e0 <RGXKickTA+0x12b0>
   42468: 4479         	add	r1, pc
   4246a: 447b         	add	r3, pc
   4246c: 4478         	add	r0, pc
   4246e: e76c         	b	0x4234a <RGXKickTA+0x111a> @ imm = #-0x128
   42470: 492a         	ldr	r1, [pc, #0xa8]         @ 0x4251c <RGXKickTA+0x12ec>
   42472: 4682         	mov	r10, r0
   42474: 4b2a         	ldr	r3, [pc, #0xa8]         @ 0x42520 <RGXKickTA+0x12f0>
   42476: f240 6213    	movw	r2, #0x613
   4247a: 482a         	ldr	r0, [pc, #0xa8]         @ 0x42524 <RGXKickTA+0x12f4>
   4247c: 4479         	add	r1, pc
   4247e: 447b         	add	r3, pc
   42480: 4478         	add	r0, pc
   42482: e762         	b	0x4234a <RGXKickTA+0x111a> @ imm = #-0x13c
   42484: 5e2f         	ldrsh	r7, [r5, r0]
   42486: fffd 4be2    	vtbx.8	d20, {d29, d30, d31, fpinst2}, d18
   4248a: fffd a9ca    	vtbx.8	d26, {d29, d30}, d10
   4248e: fffc d7ba    	vqshl.u64	d29, d26, #0x3c
   42492: fffc 5e4b    	<unknown>
   42496: fffd 4bfe    	<unknown>
   4249a: fffd 86e0    	<unknown>
   4249e: fffc d7d6    	<unknown>
   424a2: fffc 5d99    	<unknown>
   424a6: fffd efc9    	<unknown>
   424aa: fffc e8a3    	vtbl.8	d30, {d28}, d19
   424ae: fffc 5cbd    	<unknown>
   424b2: fffd 40d5    	<unknown>
   424b6: fffd e7c7    	<unknown>
   424ba: fffc 5d8b    	<unknown>
   424be: fffd 8094    	vshr.u64	d24, d4, #0x3
   424c2: fffd 3dd8    	<unknown>
   424c6: fffd 7953    	<unknown>
   424ca: fffd 5ca9    	<unknown>
   424ce: fffd b15c    	<unknown>
   424d2: fffc e7b3    	vqshl.u64	d30, d19, #0x3c
   424d6: fffc 5b85    	vtbl.8	d21, {d28, d29, d30, d31}, d5
   424da: fffd b8c8    	vtbx.8	d27, {d29}, d8
   424de: fffc e68f    	<unknown>
   424e2: fffc 5c4b    	<unknown>
   424e6: fffd 2905    	vtbl.8	d18, {d13, d14}, d5
   424ea: fffd e755    	<unknown>
   424ee: fffc 5c3b    	<unknown>
   424f2: fffd 7c2c    	vdup.8	d23, d28[6]
   424f6: fffd 5c29    	vdup.8	d21, d25[6]
   424fa: fffd c05e    	vshr.u32	q14, q7, #0x3
   424fe: fffc 5ce7    	<unknown>
   42502: fffd 7ff0    	<unknown>
   42506: fffd 3d34    	<unknown>
   4250a: fffd 78af    	vtbl.8	d23, {d29}, d31
   4250e: fffd 5c13    	<unknown>
   42512: fffd a6d4    	vqshlu.s64	q13, q2, #0x3d
   42516: fffc e71d    	vqshl.u32	d30, d13, #0x1c
   4251a: fffc 5b71    	<unknown>
   4251e: fffd 7b87    	vtbl.8	d23, {d29, d30, d31, fpinst2}, d7
   42522: fffd e67b    	<unknown>
   42526: fffc 5bb3    	<unknown>
   4252a: fffd 8acd    	vtbx.8	d24, {d29, d30, d31}, d13
   4252e: fffc e6bd    	vqshlu.s64	d30, d29, #0x3c
   42532: fffc 5ba3    	vtbl.8	d21, {d28, d29, d30, d31}, d19
   42536: fffd 736c    	<unknown>
   4253a: fffd bbda    	<unknown>
   4253e: fffc 5d61    	<unknown>
   42542: fffd bacc    	vtbx.8	d27, {d29, d30, d31}, d12
   42546: fffc 5d0b    	<unknown>
   4254a: fffd 2db4    	<unknown>
   4254e: fffd 620c    	<unknown>
   42552: fffd a7ed    	<unknown>
   42556: fffc 1a3c    	<unknown>
   4255a: 0002         	movs	r2, r0
   4255c: 5db7         	ldrb	r7, [r6, r6]
   4255e: fffd e86b    	vtbx.8	d30, {d13}, d27
