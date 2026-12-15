
/home/ahmed/Backups/phone-gpu-backup/pvr-bridge/bionic/lib/libsrv_um.so:	file format elf32-littlearm

Disassembly of section .text:

00036f7c <RGXKickCDM>:
   36f7c: af03b5f0     	svcge	#0x3b5f0
   36f80: 0f00e92d     	svceq	#0xe92d
   36f84: ed2db081     	stc	p0, c11, [sp, #-516]!
   36f88: f5ad8b04     	<unknown>
   36f8c: 92137d2c     	andsls	r7, r3, #44, #26
   36f90: f8df4604     	<unknown>
   36f94: 2c000720     	<unknown>
   36f98: 68004478     	stmdavs	r0, {r3, r4, r5, r6, r10, lr}
   36f9c: 90ab6800     	adcls	r6, r11, r0, lsl #16
   36fa0: 835af000     	cmphi	r10, #0
   36fa4: 2900468b     	stmdbhs	r0, {r0, r1, r3, r7, r9, r10, lr}
   36fa8: 8364f000     	msrhi	SPSR_s, #0
   36fac: 0000f8db     	<unknown>
   36fb0: f0002800     	<unknown>
   36fb4: 4620836d     	strtmi	r8, [r0], -sp, ror #6
   36fb8: 46982101     	ldrmi	r2, [r8], r1, lsl #2
   36fbc: fd46f7f1     	stc2l	p7, c15, [r6, #-964]
   36fc0: d50d0780     	strle	r0, [sp, #-0x780]
   36fc4: 21042000     	<unknown>
   36fc8: 0050e9cd     	subseq	lr, r0, sp, asr #19
   36fcc: f8dbaa4e     	<unknown>
   36fd0: 23100010     	tsths	r0, #16
   36fd4: 104ee9cd     	subne	lr, lr, sp, asr #19
   36fd8: 21014620     	<unknown>
   36fdc: fc24f7f1     	stc2	p7, c15, [r4], #-964
   36fe0: a000f8db     	<unknown>
   36fe4: 63fcf44f     	<unknown>
   36fe8: 0018f8db     	ldrsbeq	pc, [r8], -r11
   36fec: 3500f44f     	strlo	pc, [r0, #-0x44f]
   36ff0: f89a9411     	<unknown>
   36ff4: f8da202c     	<unknown>
   36ff8: f0211028     	<unknown>
   36ffc: e9c0010f     	stmib	r0, {r0, r1, r2, r3, r8} ^
   37000: f8db1206     	<unknown>
   37004: f8db000c     	<unknown>
   37008: f89a1018     	<unknown>
   3700c: f8da6030     	<unknown>
   37010: eb032118     	bl	0xff478 <_end+0x9a2e4>  @ imm = #0xc8460
   37014: f64f10c0     	<unknown>
   37018: 2e000300     	cdphs	p3, #0x0, c0, c0, c0, #0x0
   3701c: 030ff2c0     	movweq	pc, #0xf2c0
   37020: ea00bf08     	b	0x66c48 <_end+0x1ab4>   @ imm = #0x2fc20
   37024: ea450503     	b	0x1178438 <_end+0x11132a4> @ imm = #0x114140c
   37028: 62480002     	subvs	r0, r8, #2
   3702c: 0010f8db     	ldrsbeq	pc, [r0], -r11
   37030: e9db2500     	ldmib	r11, {r8, r10, sp} ^
   37034: f1b89601     	<unknown>
   37038: 90180f00     	andsls	r0, r8, r0, lsl #30
   3703c: 0014f8db     	ldrsbeq	pc, [r4], -r11
   37040: f8db9017     	<unknown>
   37044: 90160018     	andsls	r0, r6, r8, lsl r0
   37048: f88d954d     	<unknown>
   3704c: d00d528c     	andle	r5, sp, r12, lsl #5
   37050: 21204640     	<unknown>
   37054: eca4f02a     	stc	p0, c15, [r4], #168
   37058: a8a34604     	stmge	r3!, {r2, r9, r10, lr}
   3705c: 46224641     	strtmi	r4, [r2], -r1, asr #12
   37060: ec3ef02a     	ldc	p0, c15, [lr], #-168
   37064: bf082c20     	svclt	#0x82c20
   37068: 5505241f     	strpl	r2, [r5, #-0x41f]
   3706c: ab4d4ab3     	blge	0x1389b40 <_end+0x13249ac> @ imm = #0x1352acc
   37070: 46314648     	ldrtmi	r4, [r1], -r8, asr #12
   37074: f7ff447a     	<unknown>
   37078: b110f89b     	<unknown>
   3707c: 46819e11     	pkhbtmi	r9, r1, r1, lsl #28
   37080: f8cde29f     	<unknown>
   37084: f8dda034     	<unknown>
   37088: f1baa134     	<unknown>
   3708c: d1110f00     	tstle	r1, r0, lsl #30
   37090: f24049ab     	vmla.i8	d20, d16, d27
   37094: 4bab363b     	blmi	0xfeb04988 <_end+0xfffffffffea9f7f4> @ imm = #-0x1532714
   37098: 447948ab     	ldrbtmi	r4, [r9], #-2219
   3709c: 447b4aab     	ldrbtmi	r4, [r11], #-2731
   370a0: e9cd4478     	stmib	sp, {r3, r4, r5, r6, r10, lr} ^
   370a4: 447a0600     	ldrbtmi	r0, [r10], #-1536
   370a8: 20019202     	andhs	r9, r1, r2, lsl #4
   370ac: 323bf240     	eorslo	pc, r11, #64, #4
   370b0: fd8af01d     	stc2	p0, c15, [r10, #116]
   370b4: 9008f8da     	<unknown>
   370b8: 0020f8da     	<unknown>
   370bc: 0600eb09     	streq	lr, [r0], -r9, lsl #22
   370c0: 00b5964c     	adcseq	r9, r5, r12, asr #12
   370c4: f02a4628     	<unknown>
   370c8: 4680ec1c     	pkhbtmi	lr, r0, r12, lsl #24
   370cc: f02a4628     	<unknown>
   370d0: 4604ec18     	<unknown>
   370d4: f02a4628     	<unknown>
   370d8: f8daec14     	<unknown>
   370dc: aa4c1000     	bge	0x133b0e4 <_end+0x12d5f50> @ imm = #0x1304000
   370e0: 0414e9cd     	ldreq	lr, [r4], #-2509
   370e4: e9cd464b     	stmib	sp, {r0, r1, r3, r6, r9, r10, lr} ^
   370e8: 22006200     	andhs	r6, r0, #0, #4
   370ec: 46509004     	ldrbmi	r9, [r0], -r4
   370f0: 8402e9cd     	strhi	lr, [r2], #-2509
   370f4: f0092500     	<unknown>
   370f8: f8cdffc9     	<unknown>
   370fc: b1908048     	orrslt	r8, r0, r8, asr #32
   37100: 46814993     	pkhbtmi	r4, r1, r3, lsl #19
   37104: f2404b93     	vpadd.i8	d20, d16, d3
   37108: 4893324d     	ldmmi	r3, {r0, r2, r3, r6, r9, r12, sp}
   3710c: 447b4479     	ldrbtmi	r4, [r11], #-1145
   37110: 90004478     	andls	r4, r0, r8, ror r4
   37114: f01d2002     	<unknown>
   37118: f04ffd57     	<unknown>
   3711c: 9e1138ff     	mrcls	p8, #0x0, r3, c1, c15, #0x7
   37120: 4513e9dd     	ldrmi	lr, [r3, #-0x9dd]
   37124: a84ee22b     	stmdage	lr, {r0, r1, r3, r5, r9, sp, lr, pc} ^
   37128: a030f8cd     	eorsge	pc, r0, sp, asr #17
   3712c: 900e305c     	andls	r3, lr, r12, asr r0
   37130: 0038f108     	eorseq	pc, r8, r8, lsl #2
   37134: f1089005     	<unknown>
   37138: 90060030     	andls	r0, r6, r0, lsr r0
   3713c: 0028f108     	eoreq	pc, r8, r8, lsl #2
   37140: f1089007     	<unknown>
   37144: 90080020     	andls	r0, r8, r0, lsr #32
   37148: 0018f108     	andseq	pc, r8, r8, lsl #2
   3714c: f1089009     	<unknown>
   37150: 900a0010     	andls	r0, r10, r0, lsl r0
   37154: 0008f108     	andeq	pc, r8, r8, lsl #2
   37158: a88e900b     	stmge	lr, {r0, r1, r3, r12, pc}
   3715c: 8130f8dd     	ldrsbhi	pc, [r0, -sp]!
   37160: 900f303c     	andls	r3, pc, r12, lsr r0
   37164: ef809811     	svc	#0x809811
   37168: 9c138050     	<unknown>
   3716c: a034f8dd     	ldrsbtge	pc, [r4], -sp
   37170: 90196800     	andsls	r6, r9, r0, lsl #16
   37174: 30fff04f     	rscslo	pc, pc, pc, asr #32
   37178: 2c009010     	<unknown>
   3717c: f8dabf14     	<unknown>
   37180: f04f910c     	<unknown>
   37184: 981939ff     	ldmdals	r9, {r0, r1, r2, r3, r4, r5, r6, r7, r8, r11, r12, sp}
   37188: 6000f8da     	<unknown>
   3718c: 28207b00     	stmdahs	r0!, {r8, r9, r11, r12, sp, lr}
   37190: 2840bf18     	stmdahs	r0, {r3, r4, r8, r9, r10, r11, r12, sp, pc} ^
   37194: 2840d117     	stmdahs	r0, {r0, r1, r2, r4, r8, r12, lr, pc} ^
   37198: 2025d129     	eorhs	sp, r5, r9, lsr #2
   3719c: ea5f90a1     	b	0x181b428 <_end+0x17b6294> @ imm = #0x17e4284
   371a0: d05a00c8     	subsle	r0, r10, r8, asr #1
   371a4: ebacf02a     	bl	0xfeb73254 <_end+0xfffffffffeb0e0c0> @ imm = #-0x14c3f58
   371a8: 28004604     	stmdahs	r0, {r2, r9, r10, lr}
   371ac: 496bd156     	stmdbmi	r11!, {r1, r2, r4, r6, r8, r12, lr, pc} ^
   371b0: 4b6b2002     	blmi	0x1aff1c0 <_end+0x1a9a02c> @ imm = #0x1ac8008
   371b4: 2266f240     	rsbhs	pc, r6, #64, #4
   371b8: 447b4479     	ldrbtmi	r4, [r11], #-1145
   371bc: fd04f01d     	stc2	p0, c15, [r4, #-116]
   371c0: 90a12001     	adcls	r2, r1, r1
   371c4: 4967e0b1     	stmdbmi	r7!, {r0, r4, r5, r7, sp, lr, pc} ^
   371c8: 48684b67     	stmdami	r8!, {r0, r1, r2, r5, r6, r8, r9, r11, lr} ^
   371cc: 4a684479     	bmi	0x1a483b8 <_end+0x19e3224> @ imm = #0x1a111e4
   371d0: 4478447b     	ldrbtmi	r4, [r8], #-1147
   371d4: 447a9000     	ldrbtmi	r9, [r10], #-0
   371d8: e9cd2054     	stmib	sp, {r2, r4, r6, sp} ^
   371dc: 20010201     	andhs	r0, r1, r1, lsl #4
   371e0: f01d2254     	<unknown>
   371e4: 9819fcf1     	ldmdals	r9, {r0, r4, r5, r6, r7, r10, r11, r12, sp, lr, pc}
   371e8: 28407b00     	stmdahs	r0, {r8, r9, r11, r12, sp, lr} ^
   371ec: 980fd0d5     	stmdals	pc, {r0, r2, r4, r6, r7, r12, lr, pc}
   371f0: 2181ab8e     	orrhs	r10, r1, lr, lsl #23
   371f4: e9cd2205     	stmib	sp, {r0, r2, r9, sp} ^
   371f8: f900558e     	<unknown>
   371fc: a8a38a8f     	stmge	r3!, {r0, r1, r2, r3, r7, r9, r11, pc}
   37200: a82a9095     	stmdage	r10!, {r0, r2, r4, r7, r12, pc}
   37204: a83b9097     	ldmdage	r11!, {r0, r1, r2, r4, r7, r12, pc}
   37208: 20259093     	mlahs	r5, r3, r0, r9
   3720c: 9812908c     	ldmdals	r2, {r2, r3, r7, r12, pc}
   37210: 98179096     	ldmdals	r7, {r1, r2, r4, r7, r12, pc}
   37214: 98149098     	ldmdals	r4, {r3, r4, r7, r12, pc}
   37218: 98159092     	ldmdals	r5, {r1, r4, r7, r12, pc}
   3721c: 20309091     	mlashs	r0, r1, r0, r9
   37220: 9818909b     	ldmdals	r8, {r0, r1, r3, r4, r7, r12, pc}
   37224: 9816909c     	ldmdals	r6, {r2, r3, r4, r7, r12, pc}
   37228: 204c9094     	umaalhs	r9, r12, r4, r0
   3722c: a88c9000     	stmge	r12, {r12, pc}
   37230: 20089001     	andhs	r9, r8, r1
   37234: 98199002     	ldmdals	r9, {r1, r12, pc}
   37238: 8268f8cd     	rsbhi	pc, r8, #13434880
   3723c: f8cd9690     	<unknown>
   37240: f01d9264     	<unknown>
   37244: 2800fc05     	stmdahs	r0, {r0, r2, r10, r11, r12, sp, lr, pc}
   37248: 817cf040     	cmnhi	r12, r0, asr #32
   3724c: 908ce9dd     	ldrdls	lr, pc, [r12], sp
   37250: f1b99010     	<unknown>
   37254: d0900f19     	addsle	r0, r0, r9, lsl pc
   37258: 2400e111     	strhs	lr, [r0], #-273
   3725c: 0001f1a8     	andeq	pc, r1, r8, lsr #3
   37260: d81f2810     	ldmdale	pc, {r4, r11, sp}
   37264: 0f02f1b8     	svceq	#0x2f1b8
   37268: 9912d309     	ldmdbls	r2, {r0, r3, r8, r9, r12, lr, pc}
   3726c: 0088eb01     	addeq	lr, r8, r1, lsl #22
   37270: f0804284     	<unknown>
   37274: eb048083     	bl	0x157488 <_end+0xf22f4> @ imm = #0x12020c
   37278: 428800c8     	addmi	r0, r8, #200
   3727c: 2000d97e     	andhs	sp, r0, lr, ror r9
   37280: eba89912     	bl	0xfea5d6d0 <_end+0xfffffffffe9f853c> @ imm = #-0x15d9bb8
   37284: eb010200     	bl	0x77a8c <_end+0x128f8>  @ imm = #0x40800
   37288: 00c00180     	sbceq	r0, r0, r0, lsl #3
   3728c: 3b04f851     	bllo	0x1753d8 <_end+0x110244> @ imm = #0x13e144
   37290: 50233a01     	eorpl	r3, r3, r1, lsl #20
   37294: 0300eb04     	movweq	lr, #0xb04
   37298: 0008f100     	andeq	pc, r8, r0, lsl #2
   3729c: d1f5605d     	mvnsle	r6, sp, asr r0
   372a0: e0004621     	and	r4, r0, r1, lsr #12
   372a4: 980e2100     	stmdals	lr, {r8, sp}
   372a8: e9cdab4e     	stmib	sp, {r1, r2, r3, r6, r8, r9, r11, sp, pc} ^
   372ac: 2181155c     	orrhs	r1, r1, r12, asr r5
   372b0: e9cd2205     	stmib	sp, {r0, r2, r9, sp} ^
   372b4: f9006550     	<unknown>
   372b8: a8a38a8f     	stmge	r3!, {r0, r1, r2, r3, r7, r9, r11, pc}
   372bc: a83b905a     	ldmdage	r11!, {r1, r3, r4, r6, r12, pc}
   372c0: e9cd955b     	stmib	sp, {r0, r1, r3, r4, r6, r8, r10, r12, pc} ^
   372c4: 98145055     	ldmdals	r4, {r0, r2, r4, r6, r12, lr}
   372c8: e9cd9559     	stmib	sp, {r0, r3, r4, r6, r8, r10, r12, pc} ^
   372cc: e9cd555e     	stmib	sp, {r1, r2, r3, r4, r6, r8, r10, r12, lr} ^
   372d0: 98155053     	ldmdals	r5, {r0, r1, r4, r6, r12, lr}
   372d4: 98169052     	ldmdals	r6, {r1, r4, r6, r12, pc}
   372d8: 554ee9cd     	strbpl	lr, [lr, #-0x9cd]
   372dc: 9861e9cd     	stmdals	r1!, {r0, r2, r3, r6, r7, r8, r11, sp, lr, pc} ^
   372e0: 5057e9cd     	subspl	lr, r7, sp, asr #19
   372e4: 90609817     	rsbls	r9, r0, r7, lsl r8
   372e8: 90632030     	rsbls	r2, r3, r0, lsr r0
   372ec: 90649818     	rsbls	r9, r4, r8, lsl r8
   372f0: 9000206c     	andls	r2, r0, r12, rrx
   372f4: 9001a8a1     	andls	r10, r1, r1, lsr #17
   372f8: 90022008     	andls	r2, r2, r8
   372fc: f01d9819     	<unknown>
   37300: b158fba7     	cmplt	r8, r7, lsr #23
   37304: 2002491b     	andhs	r4, r2, r11, lsl r9
   37308: f2404b1b     	vpadd.i8	d20, d0, d11
   3730c: 4479229a     	ldrbtmi	r2, [r9], #-666
   37310: f01d447b     	<unknown>
   37314: 2025fc59     	eorhs	pc, r5, r9, asr r12
   37318: e00190a1     	and	r9, r1, r1, lsr #1
   3731c: 901098a2     	andsls	r9, r0, r2, lsr #17
   37320: bf1c2c00     	svclt	#0x1c2c00
   37324: f02a4620     	<unknown>
   37328: f8ddeae4     	<unknown>
   3732c: 9c139284     	<unknown>
   37330: 0f19f1b9     	svceq	#0x19f1b9
   37334: af21f43f     	svcge	#0x21f43f
   37338: bf00e0a1     	svclt	#0xe0a1
   3733c: fffdd381     	<unknown>
   37340: fffe0f53     	<unknown>
   37344: fffddffc     	<unknown>
   37348: fffdbcdf     	<unknown>
   3734c: fffde411     	<unknown>
   37350: fffe0ee1     	<unknown>
   37354: fffdb33a     	<unknown>
   37358: fffde3a7     	<unknown>
   3735c: fffe0e35     	<unknown>
   37360: fffd5f75     	<unknown>
   37364: fffe0e21     	<unknown>
   37368: fffddeca     	<unknown>
   3736c: fffd810b     	<unknown>
   37370: fffdfba4     	<unknown>
   37374: fffe0cdf     	<unknown>
   37378: fffd28c3     	<unknown>
   3737c: 0100e9d1     	ldrdeq	lr, pc, [r0, -r1]
   37380: 0128e9cd     	smlawteq	r8, sp, r9, lr
   37384: f960a828     	<unknown>
   37388: f028079f     	<unknown>
   3738c: 28020001     	stmdahs	r2, {r0}
   37390: 0a30ffe0     	beq	0xc77318 <_end+0xc12184> @ imm = #0xc3ff80
   37394: 0acff944     	beq	0xff4358ac <_end+0xffffffffff3d0718> @ imm = #-0xc01af0
   37398: 9b0bd06c     	blls	0x32b550 <_end+0x2c63bc> @ imm = #0x2f41b0
   3739c: 0110f104     	tsteq	r0, r4, lsl #2
   373a0: e9d32804     	ldmib	r3, {r2, r11, sp} ^
   373a4: e9cd2300     	stmib	sp, {r8, r9, sp} ^
   373a8: aa262326     	bge	0x9c0048 <_end+0x95aeb4> @ imm = #0x988c98
   373ac: 079ff962     	ldreq	pc, [pc, r2, ror #18]
   373b0: 0a30ffe0     	beq	0xc77338 <_end+0xc121a4> @ imm = #0xc3ff80
   373b4: 0acff941     	beq	0xff4358c0 <_end+0xffffffffff3d072c> @ imm = #-0xc01afc
   373b8: 9b0ad05c     	blls	0x2eb530 <_end+0x28639c> @ imm = #0x2b4170
   373bc: e9d32806     	ldmib	r3, {r1, r2, r11, sp} ^
   373c0: e9cd2300     	stmib	sp, {r8, r9, sp} ^
   373c4: aa242324     	bge	0x94005c <_end+0x8daec8> @ imm = #0x908c90
   373c8: 079ff962     	ldreq	pc, [pc, r2, ror #18]
   373cc: 0210f101     	andseq	pc, r0, #1073741824
   373d0: 0a30ffe0     	beq	0xc77358 <_end+0xc121c4> @ imm = #0xc3ff80
   373d4: 0acff942     	beq	0xff4358e4 <_end+0xffffffffff3d0750> @ imm = #-0xc01af8
   373d8: 9b09d04c     	blls	0x2ab510 <_end+0x24637c> @ imm = #0x274130
   373dc: e9d32808     	ldmib	r3, {r3, r11, sp} ^
   373e0: e9cd2300     	stmib	sp, {r8, r9, sp} ^
   373e4: aa222322     	bge	0x8c0074 <_end+0x85aee0> @ imm = #0x888c88
   373e8: 079ff962     	ldreq	pc, [pc, r2, ror #18]
   373ec: 0220f101     	eoreq	pc, r0, #1073741824
   373f0: 0a30ffe0     	beq	0xc77378 <_end+0xc121e4> @ imm = #0xc3ff80
   373f4: 0acff942     	beq	0xff435904 <_end+0xffffffffff3d0770> @ imm = #-0xc01af8
   373f8: 9b08d03c     	blls	0x26b4f0 <_end+0x20635c> @ imm = #0x2340f0
   373fc: e9d3280a     	ldmib	r3, {r1, r3, r11, sp} ^
   37400: e9cd2300     	stmib	sp, {r8, r9, sp} ^
   37404: aa202320     	bge	0x84008c <_end+0x7daef8> @ imm = #0x808c80
   37408: 079ff962     	ldreq	pc, [pc, r2, ror #18]
   3740c: 0230f101     	eorseq	pc, r0, #1073741824
   37410: 0a30ffe0     	beq	0xc77398 <_end+0xc12204> @ imm = #0xc3ff80
   37414: 0acff942     	beq	0xff435924 <_end+0xffffffffff3d0790> @ imm = #-0xc01af8
   37418: 9b07d02c     	blls	0x22b4d0 <_end+0x1c633c> @ imm = #0x1f40b0
   3741c: e9d3280c     	ldmib	r3, {r2, r3, r11, sp} ^
   37420: e9cd2300     	stmib	sp, {r8, r9, sp} ^
   37424: aa1e231e     	bge	0x7c00a4 <_end+0x75af10> @ imm = #0x788c78
   37428: 079ff962     	ldreq	pc, [pc, r2, ror #18]
   3742c: 0240f101     	subeq	pc, r0, #1073741824
   37430: 0a30ffe0     	beq	0xc773b8 <_end+0xc12224> @ imm = #0xc3ff80
   37434: 0acff942     	beq	0xff435944 <_end+0xffffffffff3d07b0> @ imm = #-0xc01af8
   37438: 9b06d01c     	blls	0x1eb4b0 <_end+0x18631c> @ imm = #0x1b4070
   3743c: e9d3280e     	ldmib	r3, {r1, r2, r3, r11, sp} ^
   37440: e9cd2300     	stmib	sp, {r8, r9, sp} ^
   37444: aa1c231c     	bge	0x7400bc <_end+0x6daf28> @ imm = #0x708c70
   37448: 079ff962     	ldreq	pc, [pc, r2, ror #18]
   3744c: 0250f101     	subseq	pc, r0, #1073741824
   37450: 0a30ffe0     	beq	0xc773d8 <_end+0xc12244> @ imm = #0xc3ff80
   37454: 0acff942     	beq	0xff435964 <_end+0xffffffffff3d07d0> @ imm = #-0xc01af8
   37458: 9b05d00c     	blls	0x1ab490 <_end+0x1462fc> @ imm = #0x174030
   3745c: e9d33160     	ldmib	r3, {r5, r6, r8, r12, sp} ^
   37460: e9cd2300     	stmib	sp, {r8, r9, sp} ^
   37464: aa1a231a     	bge	0x6c00d4 <_end+0x65af40> @ imm = #0x688c68
   37468: 079ff962     	ldreq	pc, [pc, r2, ror #18]
   3746c: 0a30ffe0     	beq	0xc773f4 <_end+0xc12260> @ imm = #0xc3ff80
   37470: 0acff941     	beq	0xff43597c <_end+0xffffffffff3d07e8> @ imm = #-0xc01afc
   37474: 46214540     	strtmi	r4, [r1], -r0, asr #10
   37478: af15f43f     	svcge	#0x15f43f
   3747c: f1b9e700     	<unknown>
   37480: d16a0f00     	<unknown>
   37484: 0108f89a     	swpeq	pc, r10, [r8]
   37488: a030f8dd     	ldrsbtge	pc, [r0], -sp
   3748c: 8040f8dd     	<unknown>
   37490: f0002800     	<unknown>
   37494: 9e1180cb     	cdpls	p0, #0x1, c8, c1, c11, #0x6
   37498: 9d142c00     	ldcls	p12, c2, [r4, #-0]
   3749c: 80cbf000     	sbchi	pc, r11, r0
   374a0: 0001f118     	andeq	pc, r1, r8, lsl r1
   374a4: 80d3f000     	sbcshi	pc, r3, r0
   374a8: 21014630     	<unknown>
   374ac: facef7f1     	blx	0xff3f5478 <_end+0xffffffffff3902e4> @ imm = #-0xc4203c
   374b0: d50f0640     	strle	r0, [pc, #-0x640]
   374b4: f8cd2000     	<unknown>
   374b8: 904e8140     	subls	r8, lr, r0, asr #2
   374bc: eac0f02a     	b	0xff07356c <_end+0xffffffffff00e3d8> @ imm = #-0xfc3f58
   374c0: 3188f241     	orrlo	pc, r8, r1, asr #4
   374c4: 9151aa4e     	cmpls	r1, lr, asr #20
   374c8: 904f2106     	subls	r2, pc, r6, lsl #2
   374cc: 23104630     	tsths	r0, #48, #12
   374d0: f9aaf7f1     	<unknown>
   374d4: 46414630     	<unknown>
   374d8: 3288f241     	addlo	pc, r8, #268435460
   374dc: fa58f01e     	blx	0x167355c <_end+0x160e3c8> @ imm = #0x163c078
   374e0: 46304682     	ldrtmi	r4, [r0], -r2, lsl #13
   374e4: f04f2101     	<unknown>
   374e8: f7f10901     	<unknown>
   374ec: 0640faaf     	strbeq	pc, [r0], -pc, lsr #21
   374f0: 2403d516     	strhs	sp, [r3], #-1302
   374f4: 8140f8cd     	smlalbthi	pc, r0, sp, r8
   374f8: 9138f8cd     	teqls	r8, sp, asr #17
   374fc: 0f09f1ba     	svceq	#0x9f1ba
   37500: 2401bf08     	strhs	r11, [r1], #-3848
   37504: 0f00f1ba     	svceq	#0xf1ba
   37508: 2402bf08     	strhs	r11, [r2], #-3848
   3750c: ea98f02a     	b	0xfe6735bc <_end+0xfffffffffe60e428> @ imm = #-0x19c3f58
   37510: 904faa4e     	subls	r10, pc, lr, asr #20
   37514: 21064630     	<unknown>
   37518: 94512310     	ldrbls	r2, [r1], #-784
   3751c: f984f7f1     	<unknown>
   37520: 0f00f1ba     	svceq	#0xf1ba
   37524: 4979d008     	ldmdbmi	r9!, {r3, r12, lr, pc} ^
   37528: 4b792002     	blmi	0x1e7f538 <_end+0x1e1a3a4> @ imm = #0x1e48008
   3752c: 32a9f240     	adclo	pc, r9, #64, #4
   37530: 447b4479     	ldrbtmi	r4, [r11], #-1145
   37534: fb48f01d     	blx	0x12735b2 <_end+0x120e41e> @ imm = #0x123c076
   37538: f04f9c13     	<unknown>
   3753c: f8dd0900     	<unknown>
   37540: e01ca030     	ands	r10, r12, r0, lsr r0
   37544: 2002496a     	andhs	r4, r2, r10, ror #18
   37548: f2404b6a     	<unknown>
   3754c: 44793202     	ldrbtmi	r3, [r9], #-514
   37550: f01d447b     	<unknown>
   37554: f04ffb39     	<unknown>
   37558: f8dd0925     	<unknown>
   3755c: f240a030     	vqadd.s8	d26, d0, d16
   37560: 9d143293     	ldcls	p2, c3, [r4, #-588]
   37564: 8040f8dd     	<unknown>
   37568: 4b644963     	blmi	0x1949afc <_end+0x18e4968> @ imm = #0x191258c
   3756c: 44794864     	ldrbtmi	r4, [r9], #-2148
   37570: 4478447b     	ldrbtmi	r4, [r8], #-1147
   37574: 20029000     	andhs	r9, r2, r0
   37578: fb26f01d     	blx	0x9f35f6 <_end+0x98e462> @ imm = #0x9bc076
   3757c: f1ba9e11     	<unknown>
   37580: d0080f00     	andle	r0, r8, r0, lsl #30
   37584: 0030f8da     	ldrsbteq	pc, [r0], -r10
   37588: bf182800     	svclt	#0x182800
   3758c: e9b0f02a     	ldmib	r0!, {r1, r3, r5, r12, sp, lr, pc}
   37590: f02a4650     	<unknown>
   37594: 9812e9ae     	ldmdals	r2, {r1, r2, r3, r5, r7, r8, r11, sp, lr, pc}
   37598: bf182800     	svclt	#0x182800
   3759c: e9a8f02a     	stmib	r8!, {r1, r3, r5, r12, sp, lr, pc}
   375a0: 28009815     	stmdahs	r0, {r0, r2, r4, r11, r12, pc}
   375a4: f02abf18     	<unknown>
   375a8: 2d00e9a4     	stchs	p9, c14, [r0, #-656]
   375ac: 4628bf1c     	qadd16mi	r11, r8, r12
   375b0: e99ef02a     	ldmib	lr, {r1, r3, r5, r12, sp, lr, pc}
   375b4: bf182c00     	svclt	#0x182c00
   375b8: 8000f8c4     	andhi	pc, r0, r4, asr #17
   375bc: 0f00f1b9     	svceq	#0xf1b9
   375c0: 4949d031     	stmdbmi	r9, {r0, r4, r5, r12, lr, pc} ^
   375c4: 4b492002     	blmi	0x127f5d4 <_end+0x121a440> @ imm = #0x1248008
   375c8: 22c6f240     	sbchs	pc, r6, #64, #4
   375cc: f8cd4479     	<unknown>
   375d0: 447b9000     	ldrbtmi	r9, [r11], #-0
   375d4: faf8f01d     	blx	0xffe73650 <_end+0xffffffffffe0e4bc> @ imm = #-0x1c3f8c
   375d8: 21014630     	<unknown>
   375dc: fa36f7f1     	blx	0xdf55a8 <_end+0xd90414> @ imm = #0xdbdfc4
   375e0: d50d0740     	strle	r0, [sp, #-0x740]
   375e4: 21042000     	<unknown>
   375e8: 0050e9cd     	subseq	lr, r0, sp, asr #19
   375ec: f8dbaa4e     	<unknown>
   375f0: 23100010     	tsths	r0, #16
   375f4: 104ee9cd     	subne	lr, lr, sp, asr #19
   375f8: 21024630     	<unknown>
   375fc: f914f7f1     	<unknown>
   37600: 494498ab     	stmdbmi	r4, {r0, r1, r3, r5, r7, r11, r12, pc} ^
   37604: 68094479     	stmdavs	r9, {r0, r3, r4, r5, r6, r10, lr}
   37608: 42816809     	addmi	r6, r1, #589824
   3760c: 4648bf01     	strbmi	r11, [r8], -r1, lsl #30
   37610: 7d2cf50d     	stcvc	p5, c15, [r12, #-52]!
   37614: 8b04ecbd     	blhi	0x172910 <_end+0x10d77c> @ imm = #0x13b2f4
   37618: bf04b001     	svclt	#0x4b001
   3761c: 0f00e8bd     	svceq	#0xe8bd
   37620: f02abdf0     	<unknown>
   37624: f04fec36     	<unknown>
   37628: e7d50900     	ldrb	r0, [r5, r0, lsl #18]
   3762c: 0900f04f     	stmdbeq	r0, {r0, r1, r2, r3, r6, r12, sp, lr, pc}
   37630: 9d149e11     	ldcls	p14, c9, [r4, #-68]
   37634: 4933e7a3     	ldmdbmi	r3!, {r0, r1, r5, r7, r8, r9, r10, sp, lr, pc}
   37638: 4b332002     	blmi	0xcff648 <_end+0xc9a4b4> @ imm = #0xcc8008
   3763c: 329ef240     	addslo	pc, lr, #64, #4
   37640: 447b4479     	ldrbtmi	r4, [r11], #-1145
   37644: fac0f01d     	blx	0xff0736c0 <_end+0xffffffffff00e52c> @ imm = #-0xfc3f8c
   37648: 0900f04f     	stmdbeq	r0, {r0, r1, r2, r3, r6, r12, sp, lr, pc}
   3764c: f04fe797     	<unknown>
   37650: f04f0900     	<unknown>
   37654: e79238ff     	<unknown>
   37658: 4b184917     	blmi	0x649abc <_end+0x5e4928> @ imm = #0x61245c
   3765c: 44794818     	ldrbtmi	r4, [r9], #-2072
   37660: 447b4a18     	ldrbtmi	r4, [r11], #-2584
   37664: 447a4478     	ldrbtmi	r4, [r10], #-1144
   37668: 0200e9cd     	andeq	lr, r0, #3358720
   3766c: f2402002     	vhadd.s8	d18, d0, d2
   37670: e01a228d     	ands	r2, r10, sp, lsl #5
   37674: 4b154914     	blmi	0x589acc <_end+0x524938> @ imm = #0x552450
   37678: 44794815     	ldrbtmi	r4, [r9], #-2069
   3767c: 447b4a15     	ldrbtmi	r4, [r11], #-2581
   37680: 447a4478     	ldrbtmi	r4, [r10], #-1144
   37684: 0200e9cd     	andeq	lr, r0, #3358720
   37688: f2402002     	vhadd.s8	d18, d0, d2
   3768c: e00c228e     	and	r2, r12, lr, lsl #5
   37690: 4b124911     	blmi	0x4c9adc <_end+0x464948> @ imm = #0x492444
   37694: 44794812     	ldrbtmi	r4, [r9], #-2066
   37698: 447b4a12     	ldrbtmi	r4, [r11], #-2578
   3769c: 447a4478     	ldrbtmi	r4, [r10], #-1144
   376a0: 0200e9cd     	andeq	lr, r0, #3358720
   376a4: f2402002     	vhadd.s8	d18, d0, d2
   376a8: f01d228f     	<unknown>
   376ac: f04ffa8d     	<unknown>
   376b0: e7a50903     	str	r0, [r5, r3, lsl #18]!
   376b4: 0002cbe8     	andeq	r12, r2, r8, ror #23
   376b8: fffe098f     	<unknown>
   376bc: fffdf742     	<unknown>
   376c0: fffd552a     	<unknown>
   376c4: fffd92e7     	<unknown>
   376c8: fffe0973     	<unknown>
   376cc: fffdf726     	<unknown>
   376d0: fffdcd63     	<unknown>
   376d4: fffd92cb     	<unknown>
   376d8: fffe0957     	<unknown>
   376dc: fffdf70a     	<unknown>
   376e0: fffdf339     	<unknown>
   376e4: fffd92af     	<unknown>
   376e8: fffe0a21     	<unknown>
   376ec: fffdc765     	<unknown>
   376f0: fffe0a9f     	<unknown>
   376f4: fffe15e3     	<unknown>
   376f8: fffe0a7f     	<unknown>
   376fc: fffdf4a2     	<unknown>
   37700: fffddf45     	<unknown>
   37704: fffe09ad     	<unknown>
   37708: fffe170d     	<unknown>
   3770c: fffe0abd     	<unknown>
   37710: fffd7d58     	<unknown>
   37714: 0002c57c     	andeq	r12, r2, r12, ror r5
