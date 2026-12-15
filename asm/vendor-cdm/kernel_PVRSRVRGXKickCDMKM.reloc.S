
pvrsrvkm.ko:	file format elf64-littleaarch64

Disassembly of section .text:

000000000008aa84 <PVRSRVRGXKickCDMKM>:
   8aa84: a9ba7bfd     	stp	x29, x30, [sp, #-0x60]!
   8aa88: a9016ffc     	stp	x28, x27, [sp, #0x10]
   8aa8c: a90267fa     	stp	x26, x25, [sp, #0x20]
   8aa90: a9035ff8     	stp	x24, x23, [sp, #0x30]
   8aa94: a90457f6     	stp	x22, x21, [sp, #0x40]
   8aa98: a9054ff4     	stp	x20, x19, [sp, #0x50]
   8aa9c: 910003fd     	mov	x29, sp
   8aaa0: d10803ff     	sub	sp, sp, #0x200
   8aaa4: aa0703f4     	mov	x20, x7
   8aaa8: 2a0603fa     	mov	w26, w6
   8aaac: 2a0503f9     	mov	w25, w5
   8aab0: aa0403f5     	mov	x21, x4
   8aab4: aa0303f7     	mov	x23, x3
   8aab8: aa0203fb     	mov	x27, x2
   8aabc: aa0003f3     	mov	x19, x0
   8aac0: d2800008     	mov	x8, #0x0                // =0
		000000000008aac0:  R_AARCH64_MOVW_UABS_G0_NC	__stack_chk_guard
   8aac4: f2a00008     	movk	x8, #0x0, lsl #16
		000000000008aac4:  R_AARCH64_MOVW_UABS_G1_NC	__stack_chk_guard
   8aac8: f2c00008     	movk	x8, #0x0, lsl #32
		000000000008aac8:  R_AARCH64_MOVW_UABS_G2_NC	__stack_chk_guard
   8aacc: f2e00008     	movk	x8, #0x0, lsl #48
		000000000008aacc:  R_AARCH64_MOVW_UABS_G3	__stack_chk_guard
   8aad0: f9400108     	ldr	x8, [x8]
   8aad4: f81f03a8     	stur	x8, [x29, #-0x10]
   8aad8: a93e7fbf     	stp	xzr, xzr, [x29, #-0x20]
   8aadc: a93d7fbf     	stp	xzr, xzr, [x29, #-0x30]
   8aae0: a93c7fbf     	stp	xzr, xzr, [x29, #-0x40]
   8aae4: a93b7fbf     	stp	xzr, xzr, [x29, #-0x50]
   8aae8: a93a7fbf     	stp	xzr, xzr, [x29, #-0x60]
   8aaec: a9397fbf     	stp	xzr, xzr, [x29, #-0x70]
   8aaf0: a9387fbf     	stp	xzr, xzr, [x29, #-0x80]
   8aaf4: a9377fbf     	stp	xzr, xzr, [x29, #-0x90]
   8aaf8: a9367fbf     	stp	xzr, xzr, [x29, #-0xa0]
   8aafc: a9357fbf     	stp	xzr, xzr, [x29, #-0xb0]
   8ab00: a9347fbf     	stp	xzr, xzr, [x29, #-0xc0]
   8ab04: a9337fbf     	stp	xzr, xzr, [x29, #-0xd0]
   8ab08: a9327fbf     	stp	xzr, xzr, [x29, #-0xe0]
   8ab0c: f9400400     	ldr	x0, [x0, #0x8]
   8ab10: 2a0103f8     	mov	w24, w1
   8ab14: 94000000     	bl	0x8ab14 <PVRSRVRGXKickCDMKM+0x90>
		000000000008ab14:  R_AARCH64_CALL26	FWCommonContextGetRGXDevInfo
   8ab18: f9400668     	ldr	x8, [x19, #0x8]
   8ab1c: aa0003f6     	mov	x22, x0
   8ab20: aa0803e0     	mov	x0, x8
   8ab24: 94000000     	bl	0x8ab24 <PVRSRVRGXKickCDMKM+0xa0>
		000000000008ab24:  R_AARCH64_CALL26	FWCommonContextGetClientCCB
   8ab28: aa0003e2     	mov	x2, x0
   8ab2c: 9116f2c1     	add	x1, x22, #0x5bc
   8ab30: 12800008     	mov	w8, #-0x1               // =-1
   8ab34: 52800020     	mov	w0, #0x1                // =1
   8ab38: 94000000     	bl	0x8ab38 <PVRSRVRGXKickCDMKM+0xb4>
		000000000008ab38:  R_AARCH64_CALL26	__ll_sc_atomic_add_return
   8ab3c: d503201f     	nop
   8ab40: b81183bf     	stur	wzr, [x29, #-0xe8]
   8ab44: b81103bf     	stur	wzr, [x29, #-0xf0]
   8ab48: 2920ffa8     	stp	w8, wzr, [x29, #-0xfc]
   8ab4c: a90f7fff     	stp	xzr, xzr, [sp, #0xf0]
   8ab50: a90e7fff     	stp	xzr, xzr, [sp, #0xe0]
   8ab54: b900dfff     	str	wzr, [sp, #0xdc]
   8ab58: f9006bff     	str	xzr, [sp, #0xd0]
   8ab5c: b900cfff     	str	wzr, [sp, #0xcc]
   8ab60: f90063ff     	str	xzr, [sp, #0xc0]
   8ab64: 37f8009a     	tbnz	w26, #0x1f, 0x8ab74 <PVRSRVRGXKickCDMKM+0xf0>
   8ab68: b5000074     	cbnz	x20, 0x8ab74 <PVRSRVRGXKickCDMKM+0xf0>
   8ab6c: 52800079     	mov	w25, #0x3               // =3
   8ab70: 14000022     	b	0x8abf8 <PVRSRVRGXKickCDMKM+0x174>
   8ab74: 34000058     	cbz	w24, 0x8ab7c <PVRSRVRGXKickCDMKM+0xf8>
   8ab78: b4002eb5     	cbz	x21, 0x8b14c <PVRSRVRGXKickCDMKM+0x6c8>
   8ab7c: a90a8bf4     	stp	x20, x2, [sp, #0xa8]
   8ab80: 291767e0     	stp	w0, w25, [sp, #0xb8]
   8ab84: f94033b4     	ldr	x20, [x29, #0x60]
   8ab88: 39007e9f     	strb	wzr, [x20, #0x1f]
   8ab8c: f9402e60     	ldr	x0, [x19, #0x58]
   8ab90: 94000000     	bl	0x8ab90 <PVRSRVRGXKickCDMKM+0x10c>
		000000000008ab90:  R_AARCH64_CALL26	mutex_lock
   8ab94: 9100e27c     	add	x28, x19, #0x38
   8ab98: aa1c03e0     	mov	x0, x28
   8ab9c: 2a1f03e1     	mov	w1, wzr
   8aba0: aa1f03e2     	mov	x2, xzr
   8aba4: aa1f03e3     	mov	x3, xzr
   8aba8: 94000000     	bl	0x8aba8 <PVRSRVRGXKickCDMKM+0x124>
		000000000008aba8:  R_AARCH64_CALL26	SyncAddrListPopulate
   8abac: 35000120     	cbnz	w0, 0x8abd0 <PVRSRVRGXKickCDMKM+0x14c>
   8abb0: a909d3fc     	stp	x28, x20, [sp, #0x98]
   8abb4: 9101227c     	add	x28, x19, #0x48
   8abb8: aa1c03e0     	mov	x0, x28
   8abbc: 2a1803e1     	mov	w1, w24
   8abc0: aa1b03e2     	mov	x2, x27
   8abc4: aa1703e3     	mov	x3, x23
   8abc8: 94000000     	bl	0x8abc8 <PVRSRVRGXKickCDMKM+0x144>
		000000000008abc8:  R_AARCH64_CALL26	SyncAddrListPopulate
   8abcc: 34000380     	cbz	w0, 0x8ac3c <PVRSRVRGXKickCDMKM+0x1b8>
   8abd0: 2a0003f9     	mov	w25, w0
   8abd4: aa1f03f7     	mov	x23, xzr
   8abd8: f94073e0     	ldr	x0, [sp, #0xe0]
   8abdc: b4000040     	cbz	x0, 0x8abe4 <PVRSRVRGXKickCDMKM+0x160>
   8abe0: 94000000     	bl	0x8abe0 <PVRSRVRGXKickCDMKM+0x15c>
		000000000008abe0:  R_AARCH64_CALL26	SyncCheckpointFreeCheckpointListMem
   8abe4: b4000077     	cbz	x23, 0x8abf0 <PVRSRVRGXKickCDMKM+0x16c>
   8abe8: aa1703e0     	mov	x0, x23
   8abec: 94000000     	bl	0x8abec <PVRSRVRGXKickCDMKM+0x168>
		000000000008abec:  R_AARCH64_CALL26	OSFreeMem
   8abf0: f9402e60     	ldr	x0, [x19, #0x58]
   8abf4: 94000000     	bl	0x8abf4 <PVRSRVRGXKickCDMKM+0x170>
		000000000008abf4:  R_AARCH64_CALL26	mutex_unlock
   8abf8: f85f03a8     	ldur	x8, [x29, #-0x10]
   8abfc: d2800009     	mov	x9, #0x0                // =0
		000000000008abfc:  R_AARCH64_MOVW_UABS_G0_NC	__stack_chk_guard
   8ac00: f2a00009     	movk	x9, #0x0, lsl #16
		000000000008ac00:  R_AARCH64_MOVW_UABS_G1_NC	__stack_chk_guard
   8ac04: f2c00009     	movk	x9, #0x0, lsl #32
		000000000008ac04:  R_AARCH64_MOVW_UABS_G2_NC	__stack_chk_guard
   8ac08: f2e00009     	movk	x9, #0x0, lsl #48
		000000000008ac08:  R_AARCH64_MOVW_UABS_G3	__stack_chk_guard
   8ac0c: f9400129     	ldr	x9, [x9]
   8ac10: eb08013f     	cmp	x9, x8
   8ac14: 54002c61     	b.ne	0x8b1a0 <PVRSRVRGXKickCDMKM+0x71c>
   8ac18: 2a1903e0     	mov	w0, w25
   8ac1c: 910803ff     	add	sp, sp, #0x200
   8ac20: a9454ff4     	ldp	x20, x19, [sp, #0x50]
   8ac24: a94457f6     	ldp	x22, x21, [sp, #0x40]
   8ac28: a9435ff8     	ldp	x24, x23, [sp, #0x30]
   8ac2c: a94267fa     	ldp	x26, x25, [sp, #0x20]
   8ac30: a9416ffc     	ldp	x28, x27, [sp, #0x10]
   8ac34: a8c67bfd     	ldp	x29, x30, [sp], #0x60
   8ac38: d65f03c0     	ret
   8ac3c: b9408ba5     	ldr	w5, [x29, #0x88]
   8ac40: 340002d8     	cbz	w24, 0x8ac98 <PVRSRVRGXKickCDMKM+0x214>
   8ac44: f9402a7b     	ldr	x27, [x19, #0x50]
   8ac48: f94053f7     	ldr	x23, [sp, #0xa0]
   8ac4c: 340002c5     	cbz	w5, 0x8aca4 <PVRSRVRGXKickCDMKM+0x220>
   8ac50: d2800001     	mov	x1, #0x0                // =0
		000000000008ac50:  R_AARCH64_MOVW_UABS_G0_NC	.rodata.str1.1+0x329fa
   8ac54: d2800003     	mov	x3, #0x0                // =0
		000000000008ac54:  R_AARCH64_MOVW_UABS_G0_NC	.rodata.str1.1+0x892b
   8ac58: f2a00001     	movk	x1, #0x0, lsl #16
		000000000008ac58:  R_AARCH64_MOVW_UABS_G1_NC	.rodata.str1.1+0x329fa
   8ac5c: f2a00003     	movk	x3, #0x0, lsl #16
		000000000008ac5c:  R_AARCH64_MOVW_UABS_G1_NC	.rodata.str1.1+0x892b
   8ac60: f2c00001     	movk	x1, #0x0, lsl #32
		000000000008ac60:  R_AARCH64_MOVW_UABS_G2_NC	.rodata.str1.1+0x329fa
   8ac64: f2c00003     	movk	x3, #0x0, lsl #32
		000000000008ac64:  R_AARCH64_MOVW_UABS_G2_NC	.rodata.str1.1+0x892b
   8ac68: d2800004     	mov	x4, #0x0                // =0
		000000000008ac68:  R_AARCH64_MOVW_UABS_G0_NC	.rodata.str1.1+0x1ab91
   8ac6c: f2e00001     	movk	x1, #0x0, lsl #48
		000000000008ac6c:  R_AARCH64_MOVW_UABS_G3	.rodata.str1.1+0x329fa
   8ac70: f2a00004     	movk	x4, #0x0, lsl #16
		000000000008ac70:  R_AARCH64_MOVW_UABS_G1_NC	.rodata.str1.1+0x1ab91
   8ac74: f2e00003     	movk	x3, #0x0, lsl #48
		000000000008ac74:  R_AARCH64_MOVW_UABS_G3	.rodata.str1.1+0x892b
   8ac78: f2c00004     	movk	x4, #0x0, lsl #32
		000000000008ac78:  R_AARCH64_MOVW_UABS_G2_NC	.rodata.str1.1+0x1ab91
   8ac7c: f2e00004     	movk	x4, #0x0, lsl #48
		000000000008ac7c:  R_AARCH64_MOVW_UABS_G3	.rodata.str1.1+0x1ab91
   8ac80: 52800040     	mov	w0, #0x2                // =2
   8ac84: 52804aa2     	mov	w2, #0x255              // =597
   8ac88: 94000000     	bl	0x8ac88 <PVRSRVRGXKickCDMKM+0x204>
		000000000008ac88:  R_AARCH64_CALL26	PVRSRVDebugPrintf
   8ac8c: aa1f03f7     	mov	x23, xzr
   8ac90: 52800079     	mov	w25, #0x3               // =3
   8ac94: 17ffffd1     	b	0x8abd8 <PVRSRVRGXKickCDMKM+0x154>
   8ac98: aa1f03fb     	mov	x27, xzr
   8ac9c: f94053f7     	ldr	x23, [sp, #0xa0]
   8aca0: 35fffd85     	cbnz	w5, 0x8ac50 <PVRSRVRGXKickCDMKM+0x1cc>
   8aca4: f9400268     	ldr	x8, [x19]
   8aca8: b9407bb4     	ldr	w20, [x29, #0x78]
   8acac: f9498d00     	ldr	x0, [x8, #0x1318]
   8acb0: 910373e2     	add	x2, sp, #0xdc
   8acb4: 910383e3     	add	x3, sp, #0xe0
   8acb8: 9103e3e4     	add	x4, sp, #0xf8
   8acbc: b940bfe1     	ldr	w1, [sp, #0xbc]
   8acc0: 2a1403e5     	mov	w5, w20
   8acc4: 94000000     	bl	0x8acc4 <PVRSRVRGXKickCDMKM+0x240>
		000000000008acc4:  R_AARCH64_CALL26	SyncCheckpointResolveFence
   8acc8: 35fff840     	cbnz	w0, 0x8abd0 <PVRSRVRGXKickCDMKM+0x14c>
   8accc: 3100075f     	cmn	w26, #0x1
   8acd0: 540005e0     	b.eq	0x8ad8c <PVRSRVRGXKickCDMKM+0x308>
   8acd4: f9400260     	ldr	x0, [x19]
   8acd8: f9498c03     	ldr	x3, [x0, #0x1318]
   8acdc: 910333e8     	add	x8, sp, #0xcc
   8ace0: 910343e9     	add	x9, sp, #0xd0
   8ace4: d103f3a4     	sub	x4, x29, #0xfc
   8ace8: 9103c3e5     	add	x5, sp, #0xf0
   8acec: 910303e6     	add	x6, sp, #0xc0
   8acf0: 9103a3e7     	add	x7, sp, #0xe8
   8acf4: aa1703e1     	mov	x1, x23
   8acf8: 2a1a03e2     	mov	w2, w26
   8acfc: b90013f4     	str	w20, [sp, #0x10]
   8ad00: a90023e9     	stp	x9, x8, [sp]
   8ad04: 94000000     	bl	0x8ad04 <PVRSRVRGXKickCDMKM+0x280>
		000000000008ad04:  R_AARCH64_CALL26	SyncCheckpointCreateFence
   8ad08: 34000080     	cbz	w0, 0x8ad18 <PVRSRVRGXKickCDMKM+0x294>
   8ad0c: 2a0003f9     	mov	w25, w0
   8ad10: aa1f03f7     	mov	x23, xzr
   8ad14: 140000ea     	b	0x8b0bc <PVRSRVRGXKickCDMKM+0x638>
   8ad18: f9406be8     	ldr	x8, [sp, #0xd0]
   8ad1c: b4000388     	cbz	x8, 0x8ad8c <PVRSRVRGXKickCDMKM+0x308>
   8ad20: f9004bfb     	str	x27, [sp, #0x90]
   8ad24: 1100071b     	add	w27, w24, #0x1
   8ad28: d37ef779     	lsl	x25, x27, #2
   8ad2c: 2a1903e0     	mov	w0, w25
   8ad30: 94000000     	bl	0x8ad30 <PVRSRVRGXKickCDMKM+0x2ac>
		000000000008ad30:  R_AARCH64_CALL26	OSAllocMem
   8ad34: aa0003f7     	mov	x23, x0
   8ad38: b4002060     	cbz	x0, 0x8b144 <PVRSRVRGXKickCDMKM+0x6c0>
   8ad3c: aa1703e0     	mov	x0, x23
   8ad40: 52801761     	mov	w1, #0xbb               // =187
   8ad44: aa1903e2     	mov	x2, x25
   8ad48: 94000000     	bl	0x8ad48 <PVRSRVRGXKickCDMKM+0x2c4>
		000000000008ad48:  R_AARCH64_CALL26	memset
   8ad4c: 2a1803f8     	mov	w24, w24
   8ad50: b40000b5     	cbz	x21, 0x8ad64 <PVRSRVRGXKickCDMKM+0x2e0>
   8ad54: d37ef702     	lsl	x2, x24, #2
   8ad58: aa1703e0     	mov	x0, x23
   8ad5c: aa1503e1     	mov	x1, x21
   8ad60: 94000000     	bl	0x8ad60 <PVRSRVRGXKickCDMKM+0x2dc>
		000000000008ad60:  R_AARCH64_CALL26	memcpy
   8ad64: f9404ff9     	ldr	x25, [sp, #0x98]
   8ad68: b940cfe8     	ldr	w8, [sp, #0xcc]
   8ad6c: b8387ae8     	str	w8, [x23, x24, lsl #2]
   8ad70: f9406be1     	ldr	x1, [sp, #0xd0]
   8ad74: aa1c03e0     	mov	x0, x28
   8ad78: 94000000     	bl	0x8ad78 <PVRSRVRGXKickCDMKM+0x2f4>
		000000000008ad78:  R_AARCH64_CALL26	SyncAddrListAppendSyncPrim
   8ad7c: 2a1b03f8     	mov	w24, w27
   8ad80: aa1703f5     	mov	x21, x23
   8ad84: f9404bfb     	ldr	x27, [sp, #0x90]
   8ad88: 14000003     	b	0x8ad94 <PVRSRVRGXKickCDMKM+0x310>
   8ad8c: aa1f03f7     	mov	x23, xzr
   8ad90: f9404ff9     	ldr	x25, [sp, #0x98]
   8ad94: b940dfe1     	ldr	w1, [sp, #0xdc]
   8ad98: f9403ba8     	ldr	x8, [x29, #0x70]
   8ad9c: f90047e8     	str	x8, [sp, #0x88]
   8ada0: 34000121     	cbz	w1, 0x8adc4 <PVRSRVRGXKickCDMKM+0x340>
   8ada4: f94073e2     	ldr	x2, [sp, #0xe0]
   8ada8: aa1903e0     	mov	x0, x25
   8adac: 94000000     	bl	0x8adac <PVRSRVRGXKickCDMKM+0x328>
		000000000008adac:  R_AARCH64_CALL26	SyncAddrListAppendCheckpoints
   8adb0: f9402268     	ldr	x8, [x19, #0x40]
   8adb4: f90043e8     	str	x8, [sp, #0x80]
   8adb8: b940dfe8     	ldr	w8, [sp, #0xdc]
   8adbc: b9007fe8     	str	w8, [sp, #0x7c]
   8adc0: 14000003     	b	0x8adcc <PVRSRVRGXKickCDMKM+0x348>
   8adc4: b9007fff     	str	wzr, [sp, #0x7c]
   8adc8: f90043ff     	str	xzr, [sp, #0x80]
   8adcc: b94083a8     	ldr	w8, [x29, #0x80]
   8add0: b90093e8     	str	w8, [sp, #0x90]
   8add4: f94077e8     	ldr	x8, [sp, #0xe8]
   8add8: b9406ba9     	ldr	w9, [x29, #0x68]
   8addc: b9007be9     	str	w9, [sp, #0x78]
   8ade0: b4000148     	cbz	x8, 0x8ae08 <PVRSRVRGXKickCDMKM+0x384>
   8ade4: 9103a3e2     	add	x2, sp, #0xe8
   8ade8: aa1c03e0     	mov	x0, x28
   8adec: 52800021     	mov	w1, #0x1                // =1
   8adf0: 94000000     	bl	0x8adf0 <PVRSRVRGXKickCDMKM+0x36c>
		000000000008adf0:  R_AARCH64_CALL26	SyncAddrListAppendCheckpoints
   8adf4: b500005b     	cbnz	x27, 0x8adfc <PVRSRVRGXKickCDMKM+0x378>
   8adf8: f9402a7b     	ldr	x27, [x19, #0x50]
   8adfc: aa1b03f9     	mov	x25, x27
   8ae00: 11000718     	add	w24, w24, #0x1
   8ae04: 14000002     	b	0x8ae0c <PVRSRVRGXKickCDMKM+0x388>
   8ae08: aa1b03f9     	mov	x25, x27
   8ae0c: f9400268     	ldr	x8, [x19]
   8ae10: f940c100     	ldr	x0, [x8, #0x180]
   8ae14: d103a3a1     	sub	x1, x29, #0xe8
   8ae18: d103c3a2     	sub	x2, x29, #0xf0
   8ae1c: d103e3a3     	sub	x3, x29, #0xf8
   8ae20: d103e3bb     	sub	x27, x29, #0xf8
   8ae24: 94000000     	bl	0x8ae24 <PVRSRVRGXKickCDMKM+0x3a0>
		000000000008ae24:  R_AARCH64_CALL26	RGX_GetTimestampCmdHelper
   8ae28: aa1f03e2     	mov	x2, xzr
   8ae2c: aa1f03e5     	mov	x5, xzr
   8ae30: d10383a8     	sub	x8, x29, #0xe0
   8ae34: d2800009     	mov	x9, #0x0                // =0
		000000000008ae34:  R_AARCH64_MOVW_UABS_G0_NC	.rodata.str1.1+0xe776
   8ae38: 529019aa     	mov	w10, #0x80cd            // =32973
   8ae3c: 72a5578a     	movk	w10, #0x2abc, lsl #16
   8ae40: f2a00009     	movk	x9, #0x0, lsl #16
		000000000008ae40:  R_AARCH64_MOVW_UABS_G1_NC	.rodata.str1.1+0xe776
   8ae44: f90037e8     	str	x8, [sp, #0x68]
   8ae48: f2c00009     	movk	x9, #0x0, lsl #32
		000000000008ae48:  R_AARCH64_MOVW_UABS_G2_NC	.rodata.str1.1+0xe776
   8ae4c: b90033ea     	str	w10, [sp, #0x30]
   8ae50: f2e00009     	movk	x9, #0x0, lsl #48
		000000000008ae50:  R_AARCH64_MOVW_UABS_G3	.rodata.str1.1+0xe776
   8ae54: 390183ff     	strb	wzr, [sp, #0x60]
   8ae58: b9004bf4     	str	w20, [sp, #0x48]
   8ae5c: a90527ff     	stp	xzr, x9, [sp, #0x50]
   8ae60: b940bbe8     	ldr	w8, [sp, #0xb8]
   8ae64: b90043e8     	str	w8, [sp, #0x40]
   8ae68: b94093e8     	ldr	w8, [sp, #0x90]
   8ae6c: b9003be8     	str	w8, [sp, #0x38]
   8ae70: d103c3a8     	sub	x8, x29, #0xf0
   8ae74: a9026fe8     	stp	x8, x27, [sp, #0x20]
   8ae78: d103a3a8     	sub	x8, x29, #0xe8
   8ae7c: aa1603e0     	mov	x0, x22
   8ae80: f9405bfb     	ldr	x27, [sp, #0xb0]
   8ae84: aa1b03e1     	mov	x1, x27
   8ae88: a9485be4     	ldp	x4, x22, [sp, #0x80]
   8ae8c: 2a1803e6     	mov	w6, w24
   8ae90: aa1903e7     	mov	x7, x25
   8ae94: a90123f6     	stp	x22, x8, [sp, #0x10]
   8ae98: 294f0fe8     	ldp	w8, w3, [sp, #0x78]
   8ae9c: b9000be8     	str	w8, [sp, #0x8]
   8aea0: f90003f5     	str	x21, [sp]
   8aea4: 94000000     	bl	0x8aea4 <PVRSRVRGXKickCDMKM+0x420>
		000000000008aea4:  R_AARCH64_CALL26	RGXCmdHelperInitCmdCCB
   8aea8: d10383a1     	sub	x1, x29, #0xe0
   8aeac: 52800020     	mov	w0, #0x1                // =1
   8aeb0: 94000000     	bl	0x8aeb0 <PVRSRVRGXKickCDMKM+0x42c>
		000000000008aeb0:  R_AARCH64_CALL26	RGXCmdHelperAcquireCmdCCB
   8aeb4: 2a0003f9     	mov	w25, w0
   8aeb8: 35000ec0     	cbnz	w0, 0x8b090 <PVRSRVRGXKickCDMKM+0x60c>
   8aebc: aa1b03e0     	mov	x0, x27
   8aec0: 94000000     	bl	0x8aec0 <PVRSRVRGXKickCDMKM+0x43c>
		000000000008aec0:  R_AARCH64_CALL26	RGXGetHostWriteOffsetCCB
   8aec4: f9400668     	ldr	x8, [x19, #0x8]
   8aec8: 2a0003f5     	mov	w21, w0
   8aecc: aa0803e0     	mov	x0, x8
   8aed0: 94000000     	bl	0x8aed0 <PVRSRVRGXKickCDMKM+0x44c>
		000000000008aed0:  R_AARCH64_CALL26	FWCommonContextGetFWAddress
   8aed4: aa0003e3     	mov	x3, x0
   8aed8: d2800002     	mov	x2, #0x0                // =0
		000000000008aed8:  R_AARCH64_MOVW_UABS_G0_NC	.rodata.str1.1+0x1ae15
   8aedc: f2a00002     	movk	x2, #0x0, lsl #16
		000000000008aedc:  R_AARCH64_MOVW_UABS_G1_NC	.rodata.str1.1+0x1ae15
   8aee0: f2c00002     	movk	x2, #0x0, lsl #32
		000000000008aee0:  R_AARCH64_MOVW_UABS_G2_NC	.rodata.str1.1+0x1ae15
   8aee4: f2e00002     	movk	x2, #0x0, lsl #48
		000000000008aee4:  R_AARCH64_MOVW_UABS_G3	.rodata.str1.1+0x1ae15
   8aee8: d10383a1     	sub	x1, x29, #0xe0
   8aeec: 52800020     	mov	w0, #0x1                // =1
   8aef0: 94000000     	bl	0x8aef0 <PVRSRVRGXKickCDMKM+0x46c>
		000000000008aef0:  R_AARCH64_CALL26	RGXCmdHelperReleaseCmdCCB
   8aef4: 52800ca8     	mov	w8, #0x65               // =101
   8aef8: 72a55788     	movk	w8, #0x2abc, lsl #16
   8aefc: b81b03a8     	stur	w8, [x29, #-0x50]
   8af00: f9400660     	ldr	x0, [x19, #0x8]
   8af04: 94000000     	bl	0x8af04 <PVRSRVRGXKickCDMKM+0x480>
		000000000008af04:  R_AARCH64_CALL26	FWCommonContextGetFWAddress
   8af08: aa0003f8     	mov	x24, x0
   8af0c: b81b83b8     	stur	w24, [x29, #-0x48]
   8af10: aa1b03e0     	mov	x0, x27
   8af14: 94000000     	bl	0x8af14 <PVRSRVRGXKickCDMKM+0x490>
		000000000008af14:  R_AARCH64_CALL26	RGXGetHostWriteOffsetCCB
   8af18: b81bc3a0     	stur	w0, [x29, #-0x44]
   8af1c: aa1b03e0     	mov	x0, x27
   8af20: 94000000     	bl	0x8af20 <PVRSRVRGXKickCDMKM+0x49c>
		000000000008af20:  R_AARCH64_CALL26	RGXGetWrapMaskCCB
   8af24: 29387fa0     	stp	w0, wzr, [x29, #-0x40]
   8af28: f9400660     	ldr	x0, [x19, #0x8]
   8af2c: 94000000     	bl	0x8af2c <PVRSRVRGXKickCDMKM+0x4a8>
		000000000008af2c:  R_AARCH64_CALL26	FWCommonContextGetFWAddress
   8af30: aa0003fb     	mov	x27, x0
   8af34: b94093f9     	ldr	w25, [sp, #0x90]
   8af38: b4000236     	cbz	x22, 0x8af7c <PVRSRVRGXKickCDMKM+0x4f8>
   8af3c: d2800008     	mov	x8, #0x0                // =0
		000000000008af3c:  R_AARCH64_MOVW_UABS_G0_NC	g_auiHTBGroupEnable
   8af40: f2a00008     	movk	x8, #0x0, lsl #16
		000000000008af40:  R_AARCH64_MOVW_UABS_G1_NC	g_auiHTBGroupEnable
   8af44: f2c00008     	movk	x8, #0x0, lsl #32
		000000000008af44:  R_AARCH64_MOVW_UABS_G2_NC	g_auiHTBGroupEnable
   8af48: f2e00008     	movk	x8, #0x0, lsl #48
		000000000008af48:  R_AARCH64_MOVW_UABS_G3	g_auiHTBGroupEnable
   8af4c: 39400108     	ldrb	w8, [x8]
   8af50: 36180168     	tbz	w8, #0x3, 0x8af7c <PVRSRVRGXKickCDMKM+0x4f8>
   8af54: f94047e8     	ldr	x8, [sp, #0x88]
   8af58: b9400104     	ldr	w4, [x8]
   8af5c: 92407f02     	and	x2, x24, #0xffffffff
   8af60: aa1f03e0     	mov	x0, xzr
   8af64: 528801a1     	mov	w1, #0x400d             // =16397
   8af68: 72ae00a1     	movk	w1, #0x7005, lsl #16
   8af6c: 2a1503e3     	mov	w3, w21
   8af70: 2a1903e5     	mov	w5, w25
   8af74: b940bbe6     	ldr	w6, [sp, #0xb8]
   8af78: 94000000     	bl	0x8af78 <PVRSRVRGXKickCDMKM+0x4f4>
		000000000008af78:  R_AARCH64_CALL26	HTBLogSimple
   8af7c: f9400268     	ldr	x8, [x19]
   8af80: f940c116     	ldr	x22, [x8, #0x180]
   8af84: 394c62c8     	ldrb	w8, [x22, #0x318]
   8af88: 360801e8     	tbz	w8, #0x1, 0x8afc4 <PVRSRVRGXKickCDMKM+0x540>
   8af8c: 94000000     	bl	0x8af8c <PVRSRVRGXKickCDMKM+0x508>
		000000000008af8c:  R_AARCH64_CALL26	OSGetCurrentClientProcessIDKM
   8af90: b85043a7     	ldur	w7, [x29, #-0xfc]
   8af94: a94f23e9     	ldp	x9, x8, [sp, #0xf0]
   8af98: 2a0003e2     	mov	w2, w0
   8af9c: b90023ff     	str	wzr, [sp, #0x20]
   8afa0: a9017fe9     	stp	x9, xzr, [sp, #0x10]
   8afa4: aa1603e0     	mov	x0, x22
   8afa8: 52800281     	mov	w1, #0x14               // =20
   8afac: 2a1b03e3     	mov	w3, w27
   8afb0: 2a1903e4     	mov	w4, w25
   8afb4: 29571be5     	ldp	w5, w6, [sp, #0xb8]
   8afb8: f90007e8     	str	x8, [sp, #0x8]
   8afbc: b90003fa     	str	w26, [sp]
   8afc0: 94000000     	bl	0x8afc0 <PVRSRVRGXKickCDMKM+0x53c>
		000000000008afc0:  R_AARCH64_CALL26	RGXHWPerfHostPostEnqEvent
   8afc4: aa1b03f5     	mov	x21, x27
   8afc8: 94000000     	bl	0x8afc8 <PVRSRVRGXKickCDMKM+0x544>
		000000000008afc8:  R_AARCH64_CALL26	OSClockus
   8afcc: 2a0003f6     	mov	w22, w0
   8afd0: 2a1f03f9     	mov	w25, wzr
   8afd4: 2a1f03f8     	mov	w24, wzr
   8afd8: 11000400     	add	w0, w0, #0x1
   8afdc: 5280003a     	mov	w26, #0x1               // =1
   8afe0: 5294241b     	mov	w27, #0xa120            // =41248
   8afe4: 72a000fb     	movk	w27, #0x7, lsl #16
   8afe8: 4b160308     	sub	w8, w24, w22
   8afec: 0b000108     	add	w8, w8, w0
   8aff0: 6b1b011f     	cmp	w8, w27
   8aff4: 54000063     	b.lo	0x8b000 <PVRSRVRGXKickCDMKM+0x57c>
   8aff8: 3400027a     	cbz	w26, 0x8b044 <PVRSRVRGXKickCDMKM+0x5c0>
   8affc: 5100075a     	sub	w26, w26, #0x1
   8b000: f9400268     	ldr	x8, [x19]
   8b004: f940c100     	ldr	x0, [x8, #0x180]
   8b008: d10143a2     	sub	x2, x29, #0x50
   8b00c: 52800081     	mov	w1, #0x4                // =4
   8b010: 2a1403e3     	mov	w3, w20
   8b014: aa1f03e4     	mov	x4, xzr
   8b018: 94000000     	bl	0x8b018 <PVRSRVRGXKickCDMKM+0x594>
		000000000008b018:  R_AARCH64_CALL26	RGXScheduleCommandAndGetKCCBSlot
   8b01c: 2a0003f9     	mov	w25, w0
   8b020: 7100641f     	cmp	w0, #0x19
   8b024: 54000101     	b.ne	0x8b044 <PVRSRVRGXKickCDMKM+0x5c0>
   8b028: 52800640     	mov	w0, #0x32               // =50
   8b02c: 94000000     	bl	0x8b02c <PVRSRVRGXKickCDMKM+0x5a8>
		000000000008b02c:  R_AARCH64_CALL26	OSWaitus
   8b030: 94000000     	bl	0x8b030 <PVRSRVRGXKickCDMKM+0x5ac>
		000000000008b030:  R_AARCH64_CALL26	OSClockus
   8b034: 6b16001f     	cmp	w0, w22
   8b038: 5a962318     	csinv	w24, w24, w22, hs
   8b03c: 1a9633f6     	csel	w22, wzr, w22, lo
   8b040: 17ffffea     	b	0x8afe8 <PVRSRVRGXKickCDMKM+0x564>
   8b044: 34000459     	cbz	w25, 0x8b0cc <PVRSRVRGXKickCDMKM+0x648>
   8b048: 2a1903e0     	mov	w0, w25
   8b04c: 94000000     	bl	0x8b04c <PVRSRVRGXKickCDMKM+0x5c8>
		000000000008b04c:  R_AARCH64_CALL26	PVRSRVGetErrorString
   8b050: aa0003e5     	mov	x5, x0
   8b054: d2800001     	mov	x1, #0x0                // =0
		000000000008b054:  R_AARCH64_MOVW_UABS_G0_NC	.rodata.str1.1+0x329fa
   8b058: d2800003     	mov	x3, #0x0                // =0
		000000000008b058:  R_AARCH64_MOVW_UABS_G0_NC	.rodata.str1.1+0x2c919
   8b05c: f2a00001     	movk	x1, #0x0, lsl #16
		000000000008b05c:  R_AARCH64_MOVW_UABS_G1_NC	.rodata.str1.1+0x329fa
   8b060: f2a00003     	movk	x3, #0x0, lsl #16
		000000000008b060:  R_AARCH64_MOVW_UABS_G1_NC	.rodata.str1.1+0x2c919
   8b064: f2c00001     	movk	x1, #0x0, lsl #32
		000000000008b064:  R_AARCH64_MOVW_UABS_G2_NC	.rodata.str1.1+0x329fa
   8b068: f2c00003     	movk	x3, #0x0, lsl #32
		000000000008b068:  R_AARCH64_MOVW_UABS_G2_NC	.rodata.str1.1+0x2c919
   8b06c: d2800004     	mov	x4, #0x0                // =0
		000000000008b06c:  R_AARCH64_MOVW_UABS_G0_NC	.rodata.str1.1+0x1ab91
   8b070: f2e00001     	movk	x1, #0x0, lsl #48
		000000000008b070:  R_AARCH64_MOVW_UABS_G3	.rodata.str1.1+0x329fa
   8b074: f2a00004     	movk	x4, #0x0, lsl #16
		000000000008b074:  R_AARCH64_MOVW_UABS_G1_NC	.rodata.str1.1+0x1ab91
   8b078: f2e00003     	movk	x3, #0x0, lsl #48
		000000000008b078:  R_AARCH64_MOVW_UABS_G3	.rodata.str1.1+0x2c919
   8b07c: f2c00004     	movk	x4, #0x0, lsl #32
		000000000008b07c:  R_AARCH64_MOVW_UABS_G2_NC	.rodata.str1.1+0x1ab91
   8b080: f2e00004     	movk	x4, #0x0, lsl #48
		000000000008b080:  R_AARCH64_MOVW_UABS_G3	.rodata.str1.1+0x1ab91
   8b084: 52800040     	mov	w0, #0x2                // =2
   8b088: 52807bc2     	mov	w2, #0x3de              // =990
   8b08c: 94000000     	bl	0x8b08c <PVRSRVRGXKickCDMKM+0x608>
		000000000008b08c:  R_AARCH64_CALL26	PVRSRVDebugPrintf
   8b090: f9400260     	ldr	x0, [x19]
   8b094: f9404fe1     	ldr	x1, [sp, #0x98]
   8b098: 94000000     	bl	0x8b098 <PVRSRVRGXKickCDMKM+0x614>
		000000000008b098:  R_AARCH64_CALL26	SyncAddrListRollbackCheckpoints
   8b09c: f9400260     	ldr	x0, [x19]
   8b0a0: aa1c03e1     	mov	x1, x28
   8b0a4: 94000000     	bl	0x8b0a4 <PVRSRVRGXKickCDMKM+0x620>
		000000000008b0a4:  R_AARCH64_CALL26	SyncAddrListRollbackCheckpoints
   8b0a8: b85043a0     	ldur	w0, [x29, #-0xfc]
   8b0ac: 3100041f     	cmn	w0, #0x1
   8b0b0: 54000060     	b.eq	0x8b0bc <PVRSRVRGXKickCDMKM+0x638>
   8b0b4: f94063e1     	ldr	x1, [sp, #0xc0]
   8b0b8: 94000000     	bl	0x8b0b8 <PVRSRVRGXKickCDMKM+0x634>
		000000000008b0b8:  R_AARCH64_CALL26	SyncCheckpointRollbackFenceData
   8b0bc: b940dfe0     	ldr	w0, [sp, #0xdc]
   8b0c0: f94073e1     	ldr	x1, [sp, #0xe0]
   8b0c4: 94000000     	bl	0x8b0c4 <PVRSRVRGXKickCDMKM+0x640>
		000000000008b0c4:  R_AARCH64_CALL26	SyncAddrListDeRefCheckpoints
   8b0c8: 17fffec4     	b	0x8abd8 <PVRSRVRGXKickCDMKM+0x154>
   8b0cc: f9400260     	ldr	x0, [x19]
   8b0d0: 2a1503e1     	mov	w1, w21
   8b0d4: b94093e2     	ldr	w2, [sp, #0x90]
   8b0d8: b940bbe3     	ldr	w3, [sp, #0xb8]
   8b0dc: 52800284     	mov	w4, #0x14               // =20
   8b0e0: 94000000     	bl	0x8b0e0 <PVRSRVRGXKickCDMKM+0x65c>
		000000000008b0e0:  R_AARCH64_CALL26	PVRGpuTraceEnqueueEvent
   8b0e4: b85043a1     	ldur	w1, [x29, #-0xfc]
   8b0e8: 3100043f     	cmn	w1, #0x1
   8b0ec: f94057e8     	ldr	x8, [sp, #0xa8]
   8b0f0: b9000101     	str	w1, [x8]
   8b0f4: 540000e0     	b.eq	0x8b110 <PVRSRVRGXKickCDMKM+0x68c>
   8b0f8: f94063e2     	ldr	x2, [sp, #0xc0]
   8b0fc: b40000a2     	cbz	x2, 0x8b110 <PVRSRVRGXKickCDMKM+0x68c>
   8b100: f9400260     	ldr	x0, [x19]
   8b104: f94077e3     	ldr	x3, [sp, #0xe8]
   8b108: f94053e4     	ldr	x4, [sp, #0xa0]
   8b10c: 94000000     	bl	0x8b10c <PVRSRVRGXKickCDMKM+0x688>
		000000000008b10c:  R_AARCH64_CALL26	SyncCheckpointFinaliseFence
   8b110: b940dfe0     	ldr	w0, [sp, #0xdc]
   8b114: f94073e1     	ldr	x1, [sp, #0xe0]
   8b118: 94000000     	bl	0x8b118 <PVRSRVRGXKickCDMKM+0x694>
		000000000008b118:  R_AARCH64_CALL26	SyncAddrListDeRefCheckpoints
   8b11c: f94073e0     	ldr	x0, [sp, #0xe0]
   8b120: b4000040     	cbz	x0, 0x8b128 <PVRSRVRGXKickCDMKM+0x6a4>
   8b124: 94000000     	bl	0x8b124 <PVRSRVRGXKickCDMKM+0x6a0>
		000000000008b124:  R_AARCH64_CALL26	SyncCheckpointFreeCheckpointListMem
   8b128: b4000077     	cbz	x23, 0x8b134 <PVRSRVRGXKickCDMKM+0x6b0>
   8b12c: aa1703e0     	mov	x0, x23
   8b130: 94000000     	bl	0x8b130 <PVRSRVRGXKickCDMKM+0x6ac>
		000000000008b130:  R_AARCH64_CALL26	OSFreeMem
   8b134: f9402e60     	ldr	x0, [x19, #0x58]
   8b138: 94000000     	bl	0x8b138 <PVRSRVRGXKickCDMKM+0x6b4>
		000000000008b138:  R_AARCH64_CALL26	mutex_unlock
   8b13c: 2a1f03f9     	mov	w25, wzr
   8b140: 17fffeae     	b	0x8abf8 <PVRSRVRGXKickCDMKM+0x174>
   8b144: 52800039     	mov	w25, #0x1               // =1
   8b148: 17ffffd8     	b	0x8b0a8 <PVRSRVRGXKickCDMKM+0x624>
   8b14c: d2800001     	mov	x1, #0x0                // =0
		000000000008b14c:  R_AARCH64_MOVW_UABS_G0_NC	.rodata.str1.1+0x329fa
   8b150: d2800003     	mov	x3, #0x0                // =0
		000000000008b150:  R_AARCH64_MOVW_UABS_G0_NC	.rodata.str1.1+0x2fa6d
   8b154: f2a00001     	movk	x1, #0x0, lsl #16
		000000000008b154:  R_AARCH64_MOVW_UABS_G1_NC	.rodata.str1.1+0x329fa
   8b158: f2a00003     	movk	x3, #0x0, lsl #16
		000000000008b158:  R_AARCH64_MOVW_UABS_G1_NC	.rodata.str1.1+0x2fa6d
   8b15c: f2c00001     	movk	x1, #0x0, lsl #32
		000000000008b15c:  R_AARCH64_MOVW_UABS_G2_NC	.rodata.str1.1+0x329fa
   8b160: f2c00003     	movk	x3, #0x0, lsl #32
		000000000008b160:  R_AARCH64_MOVW_UABS_G2_NC	.rodata.str1.1+0x2fa6d
   8b164: f2e00001     	movk	x1, #0x0, lsl #48
		000000000008b164:  R_AARCH64_MOVW_UABS_G3	.rodata.str1.1+0x329fa
   8b168: f2e00003     	movk	x3, #0x0, lsl #48
		000000000008b168:  R_AARCH64_MOVW_UABS_G3	.rodata.str1.1+0x2fa6d
   8b16c: d2800004     	mov	x4, #0x0                // =0
		000000000008b16c:  R_AARCH64_MOVW_UABS_G0_NC	.rodata.str1.1+0x2518b
   8b170: d2800005     	mov	x5, #0x0                // =0
		000000000008b170:  R_AARCH64_MOVW_UABS_G0_NC	.rodata.str1.1+0x1ab91
   8b174: f2a00004     	movk	x4, #0x0, lsl #16
		000000000008b174:  R_AARCH64_MOVW_UABS_G1_NC	.rodata.str1.1+0x2518b
   8b178: f2a00005     	movk	x5, #0x0, lsl #16
		000000000008b178:  R_AARCH64_MOVW_UABS_G1_NC	.rodata.str1.1+0x1ab91
   8b17c: f2c00004     	movk	x4, #0x0, lsl #32
		000000000008b17c:  R_AARCH64_MOVW_UABS_G2_NC	.rodata.str1.1+0x2518b
   8b180: f2c00005     	movk	x5, #0x0, lsl #32
		000000000008b180:  R_AARCH64_MOVW_UABS_G2_NC	.rodata.str1.1+0x1ab91
   8b184: f2e00004     	movk	x4, #0x0, lsl #48
		000000000008b184:  R_AARCH64_MOVW_UABS_G3	.rodata.str1.1+0x2518b
   8b188: f2e00005     	movk	x5, #0x0, lsl #48
		000000000008b188:  R_AARCH64_MOVW_UABS_G3	.rodata.str1.1+0x1ab91
   8b18c: 52800040     	mov	w0, #0x2                // =2
   8b190: 52803cc2     	mov	w2, #0x1e6              // =486
   8b194: 94000000     	bl	0x8b194 <PVRSRVRGXKickCDMKM+0x710>
		000000000008b194:  R_AARCH64_CALL26	PVRSRVDebugPrintf
   8b198: 52800079     	mov	w25, #0x3               // =3
   8b19c: 17fffe97     	b	0x8abf8 <PVRSRVRGXKickCDMKM+0x174>
   8b1a0: 94000000     	bl	0x8b1a0 <PVRSRVRGXKickCDMKM+0x71c>
		000000000008b1a0:  R_AARCH64_CALL26	__stack_chk_fail
