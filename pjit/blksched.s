	.cpu cortex-a8
	.arch armv7-a
	.fpu softvfp
	.arch_extension sec
	.eabi_attribute 20, 1
	.eabi_attribute 21, 1
	.eabi_attribute 23, 3
	.eabi_attribute 24, 1
	.eabi_attribute 25, 1
	.eabi_attribute 26, 1
	.eabi_attribute 30, 2
	.eabi_attribute 34, 1
	.eabi_attribute 18, 4
        .file "pjit/blksched.s"
	.text
	.align	2
	.global	blk_sched
	.syntax unified
	.arm
	.type	blk_sched, %function
blk_sched:
	@ args = 0, pretend = 0, frame = 72
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	sub	r10, r1, r0
	sub	sp, sp, #76
	asr	r1, r10, #2
	str	r3, [sp, #56]
	sub	r3, r1, #4
	cmp	r3, #60
	str	r1, [sp, #52]
	str	r2, [sp, #48]
	bhi	.L3
	sub	r3, r0, #4
	mov	fp, r0
	mov	r6, r2
	add	r0, r2, #2032
	str	fp, [sp, #68]
	mov	fp, r2
	add	r0, r0, #12
	add	r1, r2, r1, lsl #5
	mov	r8, #0
	str	r0, [sp]
	str	r1, [sp, #36]
	movw	r0, #:lower16:.LANCHOR0
	mvn	r1, #0
	movt	r0, #:upper16:.LANCHOR0
	str	r8, [sp, #40]
	str	r0, [sp, #32]
	mov	r0, #1008
	str	r3, [sp, #20]
	movt	r0, 4015
	str	r1, [r2, #4032]
	str	r0, [sp, #28]
	str	r10, [sp, #60]
	str	r3, [sp, #64]
.L134:
	ldr	r3, [sp, #20]
	ldr	r2, [r3, #4]!
	lsr	r5, r2, #28
	str	r3, [sp, #20]
	cmp	r5, #15
	beq	.L3
	movw	r3, #:lower16:.LANCHOR0
	ldr	r1, [sp, #28]
	movt	r3, #:upper16:.LANCHOR0
	b	.L7
.L5:
	ldr	r1, [r3, #12]!
	cmp	r1, #0
	beq	.L505
.L7:
	ldr	r0, [r3, #4]
	and	r1, r1, r2
	cmp	r1, r0
	bne	.L5
	ldr	r3, [r3, #8]
	cmp	r3, #0
	beq	.L3
	ubfx	r0, r3, #2, #2
	and	r1, r3, #1
.L6:
	ldr	ip, [sp]
	str	r2, [ip, #4]!
	str	r3, [ip, #256]
	str	ip, [sp]
	mvn	ip, #0
	str	r8, [r6, #20]
	str	r8, [r6, #16]
	str	r8, [r6, #12]
	str	r8, [r6, #8]
	str	r8, [r6, #4]
	str	r8, [r6]
	str	ip, [fp, #4036]
	subs	ip, r5, #14
	movne	ip, #1
	cmp	r0, #0
	addne	r0, r0, #1
	str	ip, [sp, #8]
	moveq	r0, r2
	lslne	r0, r0, #2
	lsrne	r0, r2, r0
	cmp	r1, #0
	and	r4, r0, #15
	beq	.L33
	cmp	r4, #15
	beq	.L3
	tst	r0, #12
	bne	.L34
	add	r1, fp, r4
	ldrb	r1, [r1, #4032]	@ zero_extendqisi2
	cmp	r1, #255
	beq	.L3
	cmp	r1, #31
	subhi	lr, r1, #32
	movls	ip, #1
	movhi	ip, #1
	lslls	ip, ip, r1
	mvn	r1, r1, lsl #24
	mvn	r1, r1, lsr #24
	lslhi	ip, ip, lr
	strls	ip, [r6]
	strhi	ip, [r6, #4]
.L37:
	tst	r3, #192
	lsr	ip, r3, #4
	str	ip, [sp, #4]
	ubfx	ip, r3, #6, #2
	addne	ip, ip, #1
	streq	r2, [sp, #4]
	lslne	ip, ip, #2
	lsrne	ip, r2, ip
	strne	ip, [sp, #4]
	lsr	ip, r3, #4
	tst	ip, #1
	ldr	ip, [sp, #4]
	and	r7, ip, #15
	str	r7, [sp, #16]
	beq	.L43
	cmp	r7, #15
	beq	.L3
	tst	ip, #12
	bne	.L40
	add	r7, fp, r7
	ldrb	r7, [r7, #4032]	@ zero_extendqisi2
	cmp	r7, #255
	beq	.L3
	cmp	r7, #31
	bfi	r1, r7, #8, #8
	subhi	r9, r7, #32
	ldrls	r9, [r6]
	movhi	r10, #1
	ldrhi	ip, [r6, #4]
	movls	r10, #1
	orrls	r9, r9, r10, lsl r7
	orrhi	r9, ip, r10, lsl r9
	strls	r9, [r6]
	strhi	r9, [r6, #4]
.L43:
	tst	r3, #3072
	lsr	r7, r3, #8
	str	r7, [sp, #12]
	ubfx	r7, r3, #10, #2
	addne	r7, r7, #1
	moveq	r9, r2
	streq	r2, [sp, #12]
	lslne	r7, r7, #2
	lsrne	r7, r2, r7
	strne	r7, [sp, #12]
	movne	r9, r7
	lsr	r7, r3, #8
	tst	r7, #1
	and	r7, r9, #15
	beq	.L49
	cmp	r7, #15
	beq	.L3
	tst	r9, #12
	bne	.L46
	add	r9, fp, r7
	ldrb	lr, [r9, #4032]	@ zero_extendqisi2
	cmp	lr, #255
	beq	.L3
	cmp	lr, #31
	bfi	r1, lr, #16, #8
	subhi	r10, lr, #32
	ldrhi	ip, [r6, #4]
	movls	r10, #1
	ldrls	ip, [r6]
	movhi	r9, #1
	orrhi	r10, ip, r9, lsl r10
	strhi	r10, [r6, #4]
	orrls	r10, ip, r10, lsl lr
	strls	r10, [r6]
.L49:
	tst	r3, #49152
	lsr	r9, r3, #12
	str	r9, [sp, #24]
	ubfx	r9, r3, #14, #2
	addne	r9, r9, #1
	streq	r2, [sp, #24]
	lslne	r9, r9, #2
	lsrne	r9, r2, r9
	strne	r9, [sp, #24]
	lsr	r9, r3, #12
	tst	r9, #1
	ldr	r9, [sp, #24]
	and	r10, r9, #15
	beq	.L55
	cmp	r10, #15
	beq	.L3
	tst	r9, #12
	bne	.L52
	add	r9, fp, r10
	ldrb	ip, [r9, #4032]	@ zero_extendqisi2
	cmp	ip, #255
	str	ip, [sp, #44]
	beq	.L3
	cmp	ip, #31
	subhi	ip, ip, #32
	movls	r9, ip
	ldrls	ip, [r6]
	ldrhi	lr, [r6, #4]
	movhi	r9, #1
	movls	lr, #1
	orrhi	ip, lr, r9, lsl ip
	orrls	ip, ip, lr, lsl r9
	strhi	ip, [r6, #4]
	strls	ip, [r6]
	ldr	ip, [sp, #44]
	bfi	r1, ip, #24, #8
.L55:
	tst	r3, #2
	beq	.L60
	cmp	r4, #15
	beq	.L3
	tst	r0, #12
	bne	.L57
	ldr	r9, [sp, #8]
	and	r0, r3, #1
	orrs	r0, r0, r9
	beq	.L506
	add	r4, fp, r4
	ldrb	r0, [r4, #4032]	@ zero_extendqisi2
	cmp	r0, #255
	beq	.L3
	cmp	r0, #31
	bls	.L65
	bic	r1, r1, #255
	ldr	ip, [r6, #4]
	sub	r9, r0, #32
	mov	r4, #1
	orr	r1, r1, r0
	lsl	r4, r4, r9
	str	r4, [r6, #16]
	orr	r4, ip, r4
	str	r4, [r6, #4]
.L60:
	lsr	ip, r3, #4
	tst	ip, #2
	beq	.L72
	ldr	r0, [sp, #16]
	cmp	r0, #15
	beq	.L3
	ldr	r0, [sp, #4]
	tst	r0, #12
	bne	.L69
	ldr	r0, [sp, #8]
	and	lr, ip, #1
	orrs	lr, lr, r0
	beq	.L507
	ldr	r0, [sp, #16]
	add	r0, fp, r0
	ldrb	r0, [r0, #4032]	@ zero_extendqisi2
	cmp	r0, #255
	beq	.L3
	cmp	r0, #31
	bls	.L77
	bic	r1, r1, #65280
	ldr	lr, [r6, #16]
	ldr	r9, [r6, #4]
	orr	r1, r1, r0, lsl #8
	sub	ip, r0, #32
	mov	r4, #1
	orr	lr, lr, r4, lsl ip
	orr	ip, r9, r4, lsl ip
	str	lr, [r6, #16]
	str	ip, [r6, #4]
.L72:
	lsr	r0, r3, #8
	tst	r0, #2
	beq	.L84
	cmp	r7, #15
	beq	.L3
	ldr	ip, [sp, #12]
	tst	ip, #12
	bne	.L81
	ldr	ip, [sp, #8]
	and	r0, r0, #1
	orrs	r0, r0, ip
	beq	.L508
	add	r7, fp, r7
	ldrb	r0, [r7, #4032]	@ zero_extendqisi2
	cmp	r0, #255
	beq	.L3
	cmp	r0, #31
	bls	.L90
	bic	r1, r1, #16711680
	ldr	lr, [r6, #16]
	ldr	r7, [r6, #4]
	orr	r1, r1, r0, lsl #16
	sub	ip, r0, #32
	mov	r4, #1
	orr	lr, lr, r4, lsl ip
	orr	ip, r7, r4, lsl ip
	str	lr, [r6, #16]
	str	ip, [r6, #4]
.L84:
	lsr	r0, r3, #12
	tst	r0, #2
	beq	.L96
	cmp	r10, #15
	beq	.L3
	ldr	ip, [sp, #24]
	tst	ip, #12
	bne	.L93
	ldr	ip, [sp, #8]
	and	r0, r0, #1
	orrs	r0, r0, ip
	beq	.L509
	add	r0, fp, r10
	ldrb	r0, [r0, #4032]	@ zero_extendqisi2
	cmp	r0, #255
	beq	.L3
	cmp	r0, #31
	bls	.L101
	ldr	lr, [r6, #16]
	sub	ip, r0, #32
	ldr	r7, [r6, #4]
	mov	r4, #1
	orr	lr, lr, r4, lsl ip
	str	lr, [r6, #16]
	orr	ip, r7, r4, lsl ip
	str	ip, [r6, #4]
.L103:
	bfi	r1, r0, #24, #8
.L96:
	ldrb	r0, [fp, #4036]	@ zero_extendqisi2
	ldr	ip, .L524
	cmp	r0, #255
	strbne	r0, [fp, #4032]
	ldrb	r0, [fp, #4037]	@ zero_extendqisi2
	cmp	r0, #255
	strbne	r0, [fp, #4033]
	ldrb	r0, [fp, #4038]	@ zero_extendqisi2
	cmp	r0, #255
	strbne	r0, [fp, #4034]
	ldrb	r0, [fp, #4039]	@ zero_extendqisi2
	cmp	r0, #255
	strbne	r0, [fp, #4035]
	ldr	r0, [sp]
	str	r1, [r0, #512]
	ldr	r1, [sp, #32]
	add	r1, r1, r5
	ldrb	lr, [r1, #168]	@ zero_extendqisi2
	ubfx	r1, r3, #16, #3
	mov	r0, lr
	cmp	r1, #6
	bhi	.L3
	add	ip, ip, r1
	ldrh	ip, [ip, r1]
	add	pc, pc, ip, lsl #2
.Lrtx109:
	nop
	.section	.rodata
	.align	1
.L109:
	.2byte	(.L115-.Lrtx109-4)/4
	.2byte	(.L114-.Lrtx109-4)/4
	.2byte	(.L113-.Lrtx109-4)/4
	.2byte	(.L112-.Lrtx109-4)/4
	.2byte	(.L111-.Lrtx109-4)/4
	.2byte	(.L222-.Lrtx109-4)/4
	.2byte	(.L108-.Lrtx109-4)/4
	.text
	.p2align 2
.L222:
	mov	r1, #0
	mov	r0, #31
	mov	ip, r1
.L110:
	cmp	r5, #14
	orrne	r0, r0, ip
.L115:
	ubfx	ip, r3, #19, #2
	str	ip, [r6, #28]
	cmp	ip, #1
	ldr	ip, [r6, #8]
	orr	r0, ip, r0, lsl #12
	ldr	ip, [r6, #20]
	str	r0, [r6, #8]
	orr	r1, r1, ip
	str	r1, [r6, #20]
	beq	.L510
.L119:
	ubfx	r3, r3, #23, #3
	str	r3, [r6, #24]
	ldr	r3, [sp, #36]
	add	r6, r6, #32
	cmp	r6, r3
	bne	.L134
	ldr	r1, [sp, #48]
	mov	lr, #1
	ldr	r3, [sp, #64]
	mov	r2, #0
	add	r0, r1, #4096
	ldr	r10, [sp, #60]
	ldr	fp, [sp, #68]
	add	r0, r0, #7
	mov	r7, r1
	str	r3, [sp, #16]
	strb	r2, [r7, #3584]!
	mov	r3, r1
	mov	ip, r7
	mov	r2, r0
	mov	r1, lr
	str	r10, [sp, #12]
	str	fp, [sp, #20]
.L140:
	ldr	r0, [r3, #32]
	mov	r5, #0
	ldr	r9, [r3, #44]
	mov	r6, r2
	ldr	r8, [r3, #48]
	mov	fp, r5
	str	r0, [sp, #8]
	ldr	r0, [r3, #36]
	ldr	r7, [r3, #52]
	str	ip, [sp, #24]
	str	r0, [sp, #4]
	ldr	r0, [r3, #40]
	str	r3, [sp, #28]
	str	r2, [sp, #32]
	str	r0, [sp]
	ldr	r0, [sp, #48]
.L139:
	ldr	r3, [r0, #4]
	ldr	r2, [r0]
	ldr	r4, [r0, #8]
	and	r3, r3, r8
	and	r2, r2, r9
	ldr	lr, [r0, #16]
	orr	r3, r3, r2
	and	r4, r4, r7
	orr	r3, r3, r4
	ldr	r4, [sp, #4]
	ldr	ip, [r0, #12]
	and	r10, lr, r4
	ldr	r4, [sp, #8]
	and	lr, lr, r8
	ldr	r2, [r0, #20]
	and	r4, ip, r4
	and	ip, ip, r9
	orr	ip, lr, ip
	ldr	lr, [sp]
	orr	r4, r10, r4
	and	lr, r2, lr
	and	r2, r2, r7
	orr	lr, r4, lr
	orr	r2, ip, r2
	orr	r3, r3, lr
	orrs	r3, r3, r2
	beq	.L135
	cmp	r2, #0
	moveq	r3, #1
	movne	r3, #2
	cmp	lr, #0
	mov	r2, r3
	beq	.L138
	ldr	r3, [r0, #24]
	add	r3, r3, #1
	cmp	r3, r2
	movcc	r3, r2
	uxtb	r3, r3
.L138:
	add	fp, fp, #1
.L135:
	add	r5, r5, #1
	add	r0, r0, #32
	cmp	r5, r1
	strb	r3, [r6, #1]!
	bcc	.L139
	ldr	r0, [sp, #52]
	add	r1, r1, #1
	ldr	ip, [sp, #24]
	ldr	r3, [sp, #28]
	cmp	r0, r1
	ldr	r2, [sp, #32]
	add	r3, r3, #32
	strb	fp, [ip, #1]!
	add	r2, r2, #64
	bne	.L140
	ldr	r10, [sp, #12]
	movw	r5, #4039
	ldr	r2, [sp, #48]
	mov	r8, r0
	add	r4, r10, #2816
	add	r0, r0, r5
	ldr	r3, [sp, #16]
	add	r4, r2, r4
	ldr	fp, [sp, #20]
	add	r0, r2, r0
	add	r5, r2, r5
	sub	r6, r2, #8
	add	r7, r2, #2816
	mov	lr, r8
.L144:
	cmp	r8, lr
	ldr	r9, [r6, lr, lsl #5]
	bls	.L229
	mov	r2, lr
	mov	ip, r9
.L143:
	ldrb	r1, [r0, r2, lsl #6]	@ zero_extendqisi2
	cmp	r1, #0
	beq	.L142
	ldr	r1, [r7, r2, lsl #2]
	add	r1, r9, r1
	cmp	ip, r1
	movcc	ip, r1
.L142:
	add	r2, r2, #1
	cmp	r8, r2
	bhi	.L143
.L141:
	sub	r0, r0, #1
	sub	lr, lr, #1
	cmp	r5, r0
	str	ip, [r4, #-4]!
	bne	.L144
	ldr	r2, [sp, #52]
	ldr	r0, [sp, #48]
	lsr	r1, r2, #2
	mov	r2, #0
	cmp	r1, #1
	str	r2, [r0, #3648]
	str	r2, [r0, #3072]
	str	r2, [r0, #3076]
	str	r2, [r0, #3080]
	str	r2, [r0, #3084]
	beq	.L145
	cmp	r1, #2
	str	r2, [r0, #3652]
	str	r2, [r0, #3088]
	str	r2, [r0, #3092]
	str	r2, [r0, #3096]
	str	r2, [r0, #3100]
	beq	.L145
	cmp	r1, #3
	str	r2, [r0, #3656]
	str	r2, [r0, #3104]
	str	r2, [r0, #3108]
	str	r2, [r0, #3112]
	str	r2, [r0, #3116]
	beq	.L145
	cmp	r1, #4
	str	r2, [r0, #3660]
	str	r2, [r0, #3120]
	str	r2, [r0, #3124]
	str	r2, [r0, #3128]
	str	r2, [r0, #3132]
	beq	.L145
	cmp	r1, #5
	str	r2, [r0, #3664]
	str	r2, [r0, #3136]
	str	r2, [r0, #3140]
	str	r2, [r0, #3144]
	str	r2, [r0, #3148]
	beq	.L145
	cmp	r1, #6
	str	r2, [r0, #3668]
	str	r2, [r0, #3152]
	str	r2, [r0, #3156]
	str	r2, [r0, #3160]
	str	r2, [r0, #3164]
	beq	.L145
	cmp	r1, #7
	str	r2, [r0, #3672]
	str	r2, [r0, #3168]
	str	r2, [r0, #3172]
	str	r2, [r0, #3176]
	str	r2, [r0, #3180]
	beq	.L145
	cmp	r1, #8
	str	r2, [r0, #3676]
	str	r2, [r0, #3184]
	str	r2, [r0, #3188]
	str	r2, [r0, #3192]
	str	r2, [r0, #3196]
	beq	.L145
	cmp	r1, #9
	str	r2, [r0, #3680]
	str	r2, [r0, #3200]
	str	r2, [r0, #3204]
	str	r2, [r0, #3208]
	str	r2, [r0, #3212]
	beq	.L145
	cmp	r1, #10
	str	r2, [r0, #3684]
	str	r2, [r0, #3216]
	str	r2, [r0, #3220]
	str	r2, [r0, #3224]
	str	r2, [r0, #3228]
	beq	.L145
	cmp	r1, #11
	str	r2, [r0, #3688]
	str	r2, [r0, #3232]
	str	r2, [r0, #3236]
	str	r2, [r0, #3240]
	str	r2, [r0, #3244]
	beq	.L145
	cmp	r1, #12
	str	r2, [r0, #3692]
	str	r2, [r0, #3248]
	str	r2, [r0, #3252]
	str	r2, [r0, #3256]
	str	r2, [r0, #3260]
	beq	.L145
	cmp	r1, #13
	str	r2, [r0, #3696]
	str	r2, [r0, #3264]
	str	r2, [r0, #3268]
	str	r2, [r0, #3272]
	str	r2, [r0, #3276]
	beq	.L145
	cmp	r1, #14
	str	r2, [r0, #3700]
	str	r2, [r0, #3280]
	str	r2, [r0, #3284]
	str	r2, [r0, #3288]
	str	r2, [r0, #3292]
	beq	.L145
	cmp	r1, #16
	str	r2, [r0, #3704]
	str	r2, [r0, #3296]
	str	r2, [r0, #3300]
	str	r2, [r0, #3304]
	str	r2, [r0, #3308]
	bne	.L145
	str	r2, [r0, #3708]
	str	r2, [r0, #3312]
	str	r2, [r0, #3316]
	str	r2, [r0, #3320]
	str	r2, [r0, #3324]
.L146:
	ldr	r1, [sp, #48]
	mov	r0, #0
	ldr	r6, [sp, #52]
	mov	r8, r0
	add	r9, r1, #28
	add	r2, r1, #3632
	str	r7, [sp, #16]
	mvn	r4, #0
	mov	r5, r0
	mov	r7, r1
	add	r2, r2, #15
	str	r10, [sp, #24]
	str	r2, [sp, #12]
	add	r2, r6, r6, lsl #2
	str	r3, [sp, #28]
	str	r2, [sp, #20]
	str	fp, [sp, #32]
.L147:
	add	r3, r8, #3696
	add	r3, r3, #15
	add	r3, r7, r3
	str	r3, [sp, #8]
	add	r3, r8, #2
	str	r3, [sp, #4]
	mov	r3, #0
	str	r3, [sp]
.L148:
	ldr	r3, [sp]
	mov	lr, #0
	ldr	r2, [sp, #16]
	mov	ip, lr
	and	r10, r3, #1
	ldr	r1, [sp, #12]
	mvn	r3, #0
	b	.L151
.L230:
	mov	lr, r0
.L151:
	ldrb	r0, [r1, #1]!	@ zero_extendqisi2
	cmp	r0, #0
	bne	.L149
	ldrb	r0, [r1, #-64]	@ zero_extendqisi2
	cmp	r0, #0
	bne	.L149
	ldr	r0, [r2, #256]
	cmp	r0, r5
	bhi	.L149
	ldr	fp, [r9, lr, lsl #5]
	cmp	fp, #1
	movne	r0, #0
	andeq	r0, r10, #1
	cmp	r0, #0
	bne	.L149
	cmn	r3, #1
	ldr	r0, [r2]
	beq	.L150
	cmp	ip, r0
	bcs	.L149
.L150:
	mov	ip, r0
	mov	r3, lr
.L149:
	add	r0, lr, #1
	add	r2, r2, #4
	cmp	r6, r0
	bne	.L230
	cmn	r3, #1
	beq	.L231
	add	r2, r7, r3
	mov	r1, #1
	add	r8, r8, #1
	strb	r1, [r2, #3648]
	ldr	r2, [sp, #8]
	ldr	r1, [sp]
	strb	r3, [r2, #1]!
	str	r2, [sp, #8]
	add	r2, r7, r3, lsl #5
	ldr	r2, [r2, #28]
	cmp	r2, #1
	orreq	r1, r1, #1
	str	r1, [sp]
	add	r1, r3, #1
	cmp	r1, r6
	bcs	.L158
	add	ip, r3, #768
	add	fp, r3, #4032
	add	ip, ip, #1
	add	r3, r3, #3584
	add	r3, r3, #1
	add	fp, fp, #8
	add	ip, r7, ip, lsl #2
	add	r3, r7, r3
	add	fp, r7, fp
.L157:
	ldrb	r2, [fp, r1, lsl #6]	@ zero_extendqisi2
	cmp	r2, #0
	beq	.L155
	ldrb	r10, [r3]	@ zero_extendqisi2
	add	r2, r2, r4
	sub	r10, r10, #1
	strb	r10, [r3]
	ldr	r10, [ip]
	cmp	r2, r10
	strhi	r2, [ip]
.L155:
	add	r1, r1, #1
	add	ip, ip, #4
	cmp	r1, r0
	add	r3, r3, #1
	bcc	.L157
.L158:
	ldr	r3, [sp, #4]
	cmp	r8, r3
	bne	.L148
.L152:
	ldr	r3, [sp, #4]
	add	r5, r5, #1
	cmp	r0, r3
	bls	.L511
	ldr	r3, [sp, #20]
	add	r4, r4, #1
	cmp	r5, r3
	bhi	.L3
	ldr	r8, [sp, #4]
	b	.L147
.L108:
	and	r1, r2, #4194304
	ubfx	ip, r2, #16, #2
	orrs	r1, r1, ip
	lsr	lr, r2, #16
	beq	.L512
.L3:
	mov	r0, #0
.L1:
	add	sp, sp, #76
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L505:
	ldr	r3, .L524+4
	ubfx	r0, r2, #25, #3
	cmp	r0, #3
	bhi	.L3
	add	r3, r3, r0
	ldrh	r3, [r3, r0]
	add	pc, pc, r3, lsl #2
.Lrtx10:
	nop
	.section	.rodata
	.align	1
.L10:
	.2byte	(.L13-.Lrtx10-4)/4
	.2byte	(.L12-.Lrtx10-4)/4
	.2byte	(.L11-.Lrtx10-4)/4
	.2byte	(.L9-.Lrtx10-4)/4
	.text
	.p2align 2
.L34:
	sub	ip, r4, #4
	mov	r1, #1
	lsl	r1, r1, ip
	str	r1, [r6, #8]
.L33:
	mvn	r1, #0
	b	.L37
.L506:
	add	r9, fp, r4
	ldrb	r0, [r9, #4036]	@ zero_extendqisi2
	cmp	r0, #255
	beq	.L61
.L64:
	cmp	r0, #31
	subhi	r9, r0, #32
	movhi	r4, #1
	movls	r4, #1
	lslhi	r4, r4, r9
	lslls	r4, r4, r0
	strhi	r4, [r6, #16]
	strls	r4, [r6, #12]
.L67:
	bic	r1, r1, #255
	orr	r1, r1, r0
	b	.L60
.L507:
	ldr	r0, [sp, #16]
	add	ip, fp, r0
	ldrb	r0, [ip, #4036]	@ zero_extendqisi2
	cmp	r0, #255
	beq	.L73
.L76:
	cmp	r0, #31
	subhi	ip, r0, #32
	ldrls	ip, [r6, #12]
	movhi	lr, #1
	ldrhi	r4, [r6, #16]
	movls	lr, #1
	orrls	ip, ip, lr, lsl r0
	orrhi	ip, r4, lr, lsl ip
	strls	ip, [r6, #12]
	strhi	ip, [r6, #16]
.L79:
	bic	r1, r1, #65280
	orr	r1, r1, r0, lsl #8
	b	.L72
.L508:
	add	ip, fp, r7
	ldrb	r0, [ip, #4036]	@ zero_extendqisi2
	cmp	r0, #255
	beq	.L85
.L89:
	cmp	r0, #31
	subhi	ip, r0, #32
	ldrls	ip, [r6, #12]
	movhi	lr, #1
	ldrhi	r4, [r6, #16]
	movls	lr, #1
	orrls	ip, ip, lr, lsl r0
	orrhi	ip, r4, lr, lsl ip
	strls	ip, [r6, #12]
	strhi	ip, [r6, #16]
.L88:
	bic	r1, r1, #16711680
	orr	r1, r1, r0, lsl #16
	b	.L84
.L509:
	add	ip, fp, r10
	ldrb	r0, [ip, #4036]	@ zero_extendqisi2
	cmp	r0, #255
	beq	.L97
.L100:
	cmp	r0, #31
	subhi	ip, r0, #32
	ldrls	ip, [r6, #12]
	movhi	lr, #1
	ldrhi	r4, [r6, #16]
	movls	lr, #1
	orrls	ip, ip, lr, lsl r0
	orrhi	ip, r4, lr, lsl ip
	strls	ip, [r6, #12]
	strhi	ip, [r6, #16]
	b	.L103
.L112:
	mov	r1, #65536
	mov	ip, #16
	b	.L110
.L113:
	ands	ip, r2, #1048576
	beq	.L225
	orr	r0, lr, #4
	mov	r1, #28672
	mov	ip, #7
	b	.L110
.L114:
	ubfx	r1, r2, #21, #4
	sub	ip, r1, #5
	cmp	ip, #2
	mov	ip, #240
	movt	ip, 3584
	orrls	r0, lr, #4
	and	ip, ip, r2
	cmp	ip, #96
	beq	.L513
.L117:
	ands	ip, r2, #1048576
	beq	.L225
	movw	ip, #3324
	asr	ip, ip, r1
	tst	ip, #1
	movne	r1, #61440
	movne	ip, #15
	orreq	r0, r0, #4
	moveq	r1, #28672
	moveq	ip, #7
	b	.L110
.L111:
	mov	r1, #0
	orr	r0, lr, #16
	mov	ip, r1
	b	.L110
.L225:
	mov	r1, ip
	b	.L110
.L40:
	ldr	r10, [r6, #8]
	sub	r7, r7, #4
	mov	r9, #1
	orr	r7, r10, r9, lsl r7
	str	r7, [r6, #8]
	b	.L43
.L46:
	ldr	ip, [r6, #8]
	sub	r9, r7, #4
	mov	r10, #1
	orr	r9, ip, r10, lsl r9
	str	r9, [r6, #8]
	b	.L49
.L52:
	ldr	ip, [r6, #8]
	sub	r9, r10, #4
	mov	lr, #1
	orr	r9, ip, lr, lsl r9
	str	r9, [r6, #8]
	b	.L55
.L57:
	sub	r4, r4, #4
	mov	r0, #1
	lsl	r0, r0, r4
	str	r0, [r6, #20]
	b	.L60
.L69:
	ldr	r0, [sp, #16]
	mov	ip, #1
	ldr	lr, [r6, #20]
	sub	r0, r0, #4
	orr	r0, lr, ip, lsl r0
	str	r0, [r6, #20]
	b	.L72
.L81:
	ldr	r0, [r6, #20]
	sub	r7, r7, #4
	mov	ip, #1
	orr	r0, r0, ip, lsl r7
	str	r0, [r6, #20]
	b	.L84
.L93:
	ldr	ip, [r6, #20]
	sub	r0, r10, #4
	mov	lr, #1
	orr	ip, ip, lr, lsl r0
	str	ip, [r6, #20]
	b	.L96
.L510:
	and	ip, r2, #983040
	cmp	ip, #327680
	and	ip, r3, #2097152
	orrne	r1, r1, #67108864
	orrne	r0, r0, ip, lsl #5
	beq	.L514
.L129:
	str	r0, [r6, #8]
	str	r1, [r6, #20]
	b	.L119
.L65:
	ldr	r9, [r6]
	mov	r4, #1
	lsl	r4, r4, r0
	str	r4, [r6, #12]
	orr	r4, r9, r4
	str	r4, [r6]
	b	.L67
.L77:
	ldr	lr, [r6, #12]
	mov	ip, #1
	ldr	r4, [r6]
	orr	lr, lr, ip, lsl r0
	str	lr, [r6, #12]
	orr	ip, r4, ip, lsl r0
	str	ip, [r6]
	b	.L79
.L90:
	ldr	lr, [r6, #12]
	mov	ip, #1
	ldr	r4, [r6]
	orr	lr, lr, ip, lsl r0
	str	lr, [r6, #12]
	orr	ip, r4, ip, lsl r0
	str	ip, [r6]
	b	.L88
.L101:
	ldr	lr, [r6, #12]
	mov	ip, #1
	ldr	r4, [r6]
	orr	lr, lr, ip, lsl r0
	str	lr, [r6, #12]
	orr	ip, r4, ip, lsl r0
	str	ip, [r6]
	b	.L103
.L9:
	ands	r1, r2, #16
	bne	.L3
	ubfx	r0, r2, #24, #1
	tst	r2, #1048576
	eor	r0, r0, #1
	orr	r0, r0, r2, lsr #21
	and	r0, r0, #1
	bne	.L30
	cmp	r0, #0
	movw	r1, #505
	movt	r1, 200
	movw	r3, #473
	movt	r3, 200
	movne	r3, r1
	mov	r1, #1
.L499:
	mov	r0, #2
	b	.L6
.L13:
	mov	r3, #240
	movt	r3, 4032
	and	r3, r3, r2
	cmp	r3, #144
	beq	.L515
	and	r3, r2, #144
	cmp	r3, #144
	beq	.L516
	and	r3, r2, #31457280
	cmp	r3, #12582912
	beq	.L517
.L21:
	and	r3, r2, #261095424
	cmp	r3, #16777216
	beq	.L3
	lsr	r3, r2, #21
	and	r1, r3, #13
	cmp	r1, #13
	moveq	r3, #8
	moveq	r1, #26
	bne	.L518
.L23:
	tst	r2, #16
	beq	.L27
.L501:
	mov	r0, #5
	orr	r1, r1, r0, lsl r3
.L27:
	orr	r3, r1, #8454144
	ubfx	r0, r1, #2, #2
	and	r1, r1, #1
	b	.L6
.L12:
	and	r3, r2, #261095424
	cmp	r3, #50331648
	beq	.L3
	lsr	r3, r2, #21
	and	r1, r3, #13
	cmp	r1, #13
	moveq	r3, #4
	moveq	r1, #10
	beq	.L26
	and	r3, r3, #15
	sub	r3, r3, #8
	cmp	r3, #4
	movcc	r3, #4
	movcs	r3, #8
	movcc	r1, #13
	movcs	r1, #173
.L26:
	tst	r2, #33554432
	bne	.L27
	tst	r2, #16
	mov	r0, #1
	orr	r1, r1, r0, lsl r3
	beq	.L27
	add	r3, r3, #4
	b	.L501
.L11:
	ubfx	ip, r2, #24, #1
	tst	r2, #1048576
	eor	ip, ip, #1
	orr	ip, ip, r2, lsr #21
	and	ip, ip, #1
	bne	.L28
	cmp	ip, #0
	mov	r1, #249
	movt	r1, 200
	mov	r3, #217
	movt	r3, 200
	movne	r3, r1
	mov	r1, #1
	b	.L6
.L512:
	ands	r4, lr, #8
	and	lr, lr, #4
	moveq	r7, r4
	moveq	r1, #65536
	moveq	ip, #16
	movne	r7, #61440
	movne	r1, #126976
	movne	ip, #31
	movne	r4, #15
	cmp	lr, #0
	moveq	r1, r7
	moveq	ip, r4
	b	.L110
.L513:
	tst	r2, #3968
	orreq	r0, r0, #4
	b	.L117
.L61:
	ldr	ip, [sp, #40]
	cmp	ip, #63
	bhi	.L3
	add	r0, fp, ip
	strb	ip, [r9, #4036]
	strb	r4, [r0, #3776]
	mov	r0, ip
	add	ip, ip, #1
	str	ip, [sp, #40]
	b	.L64
.L73:
	ldr	r0, [sp, #40]
	cmp	r0, #63
	bhi	.L3
	ldr	lr, [sp, #16]
	strb	r0, [ip, #4036]
	mov	ip, r0
	add	r0, fp, r0
	strb	lr, [r0, #3776]
	mov	r0, ip
	add	ip, ip, #1
	str	ip, [sp, #40]
	b	.L76
.L85:
	ldr	r0, [sp, #40]
	cmp	r0, #63
	bhi	.L3
	strb	r0, [ip, #4036]
	mov	ip, r0
	add	r0, fp, r0
	strb	r7, [r0, #3776]
	mov	r0, ip
	add	ip, ip, #1
	str	ip, [sp, #40]
	b	.L89
.L97:
	ldr	r0, [sp, #40]
	cmp	r0, #63
	bhi	.L3
	strb	r0, [ip, #4036]
	mov	ip, r0
	add	r0, fp, r0
	strb	r10, [r0, #3776]
	mov	r0, ip
	add	ip, ip, #1
	str	ip, [sp, #40]
	b	.L100
.L514:
	ubfx	lr, r2, #25, #3
	cmp	lr, #2
	ubfxeq	lr, r2, #0, #12
	beq	.L122
	cmp	lr, #0
	bne	.L123
	tst	r2, #4194304
	beq	.L123
	lsr	r4, r2, #4
	and	lr, r2, #15
	and	r4, r4, #240
	orr	lr, r4, lr
.L122:
	and	r4, r2, #18874368
	cmp	r4, #16777216
	beq	.L519
.L123:
	cmp	ip, #0
	orreq	r1, r1, #66846720
	orrne	r0, r0, #66846720
	orreq	r1, r1, #131072
	orrne	r0, r0, #131072
	b	.L129
.L28:
	cmp	ip, #0
	mov	lr, #250
	movt	lr, 296
	mov	r3, #218
	movt	r3, 296
	movne	r3, lr
	b	.L6
.L30:
	cmp	r0, #0
	movw	ip, #506
	movt	ip, 296
	movw	r3, #474
	movt	r3, 296
	movne	r3, ip
	b	.L499
.L518:
	and	r3, r3, #15
	movw	r1, #429
	sub	r3, r3, #8
	cmp	r3, #4
	movcc	r1, #29
	movcc	r3, #8
	movcs	r3, #12
	b	.L23
.L519:
	tst	r2, #8388608
	ldr	r2, [sp, #56]
	rsbeq	lr, lr, #0
	sub	lr, lr, r2
	cmp	lr, #31
	bhi	.L127
	cmp	ip, #0
	lsr	lr, lr, #2
	mov	r2, #131072
	lsl	r2, r2, lr
	orreq	r1, r1, r2
	orrne	r0, r0, r2
	b	.L129
.L229:
	mov	ip, r9
	b	.L141
.L517:
	lsr	r1, r2, #16
	and	r0, r2, #4080
	eor	r3, r1, r2, lsr #12
	eor	r1, r1, r2
	orr	r1, r3, r1
	and	r1, r1, #15
	orrs	r1, r1, r0
	bne	.L21
	movw	r3, #746
	movt	r3, 129
	b	.L499
.L515:
	ands	r1, r2, #2097152
	beq	.L204
	mov	r1, r0
	movw	r3, #38174
	mov	r0, #3
	movt	r3, 530
	b	.L6
.L231:
	str	r8, [sp, #4]
	b	.L152
.L145:
	ldr	r4, [sp, #52]
	tst	r4, #3
	bic	r2, r4, #3
	beq	.L146
	ldr	r5, [sp, #48]
	add	lr, r2, #1
	cmp	r4, lr
	mov	r1, #0
	add	r0, r5, r2
	add	ip, r5, r2, lsl #2
	strb	r1, [r0, #3648]
	str	r1, [ip, #3072]
	bls	.L146
	add	r2, r2, #2
	add	lr, r5, lr
	cmp	r4, r2
	addhi	r2, r5, r2
	strb	r1, [lr, #3648]
	str	r1, [ip, #3076]
	strbhi	r1, [r2, #3648]
	strhi	r1, [ip, #3080]
	b	.L146
.L516:
	tst	r2, #96
	beq	.L3
	ubfx	r3, r2, #24, #1
	tst	r2, #1048576
	eor	r3, r3, #1
	and	r1, r2, #4194304
	orr	r3, r3, r2, lsr #21
	and	r3, r3, #1
	beq	.L17
	cmp	r3, #0
	bne	.L18
	cmp	r1, #0
	movweq	r3, #474
	movteq	r3, 296
	movne	r3, #218
	movne	r1, r0
	movtne	r3, 296
	b	.L499
.L525:
	.align	2
.L524:
	.word	.L109
	.word	.L10
.L511:
	ldr	r2, [sp, #40]
	ldr	r10, [sp, #24]
	cmp	r2, #0
	ldr	r3, [sp, #28]
	ldr	fp, [sp, #32]
	beq	.L164
	mov	r1, r2
	sub	r2, r2, #1
	cmp	r2, #2
	bls	.L232
	ldr	ip, [sp, #48]
	lsr	r1, r1, #2
	cmp	r1, #1
	mvn	r2, #0
	str	r2, [ip, #3968]
	str	r2, [ip, #3840]
	beq	.L163
	cmp	r1, #2
	str	r2, [ip, #3972]
	str	r2, [ip, #3844]
	beq	.L163
	cmp	r1, #3
	str	r2, [ip, #3976]
	str	r2, [ip, #3848]
	beq	.L163
	cmp	r1, #4
	str	r2, [ip, #3980]
	str	r2, [ip, #3852]
	beq	.L163
	cmp	r1, #5
	str	r2, [ip, #3984]
	str	r2, [ip, #3856]
	beq	.L163
	cmp	r1, #6
	str	r2, [ip, #3988]
	str	r2, [ip, #3860]
	beq	.L163
	cmp	r1, #7
	str	r2, [ip, #3992]
	str	r2, [ip, #3864]
	beq	.L163
	cmp	r1, #8
	str	r2, [ip, #3996]
	str	r2, [ip, #3868]
	beq	.L163
	cmp	r1, #9
	str	r2, [ip, #4000]
	str	r2, [ip, #3872]
	beq	.L163
	cmp	r1, #10
	str	r2, [ip, #4004]
	str	r2, [ip, #3876]
	beq	.L163
	cmp	r1, #11
	str	r2, [ip, #4008]
	str	r2, [ip, #3880]
	beq	.L163
	cmp	r1, #12
	str	r2, [ip, #4012]
	str	r2, [ip, #3884]
	beq	.L163
	cmp	r1, #13
	str	r2, [ip, #4016]
	str	r2, [ip, #3888]
	beq	.L163
	cmp	r1, #14
	str	r2, [ip, #4020]
	str	r2, [ip, #3892]
	beq	.L163
	cmp	r1, #15
	str	r2, [ip, #4024]
	str	r2, [ip, #3896]
	strne	r2, [ip, #4028]
	strne	r2, [ip, #3900]
.L163:
	ldr	r2, [sp, #40]
	tst	r2, #3
	bic	r2, r2, #3
	beq	.L164
.L162:
	ldr	r6, [sp, #40]
	add	ip, r2, #1
	ldr	r5, [sp, #48]
	mvn	r1, #0
	cmp	ip, r6
	add	r4, r5, r2
	strb	r1, [r4, #3968]
	strb	r1, [r4, #3840]
	bcs	.L164
	add	r2, r2, #2
	add	ip, r5, ip
	cmp	r6, r2
	strb	r1, [ip, #3968]
	strb	r1, [ip, #3840]
	addhi	r2, r5, r2
	strbhi	r1, [r2, #3968]
	strbhi	r1, [r2, #3840]
.L164:
	ldr	r6, [sp, #48]
	mov	r1, #0
	add	ip, r6, #3696
	add	ip, ip, #15
	mov	r5, ip
.L161:
	ldrb	r2, [r5, #1]!	@ zero_extendqisi2
	add	r2, r2, #640
	ldr	r2, [r6, r2, lsl #2]
	uxtb	r4, r2
	cmp	r4, #255
	beq	.L166
	add	r4, r6, r4
	uxtb	r7, r1
	ldrb	r8, [r4, #3840]	@ zero_extendqisi2
	strb	r7, [r4, #3904]
	cmp	r8, #255
	strbeq	r7, [r4, #3840]
.L166:
	ubfx	r4, r2, #8, #8
	cmp	r4, #255
	beq	.L169
	add	r4, r6, r4
	uxtb	r7, r1
	ldrb	r8, [r4, #3840]	@ zero_extendqisi2
	strb	r7, [r4, #3904]
	cmp	r8, #255
	strbeq	r7, [r4, #3840]
.L169:
	ubfx	r4, r2, #16, #8
	cmp	r4, #255
	beq	.L172
	add	r4, r6, r4
	uxtb	r7, r1
	ldrb	r8, [r4, #3840]	@ zero_extendqisi2
	strb	r7, [r4, #3904]
	cmp	r8, #255
	strbeq	r7, [r4, #3840]
.L172:
	lsr	r2, r2, #24
	cmp	r2, #255
	beq	.L175
	add	r2, r6, r2
	uxtb	r4, r1
	ldrb	r7, [r2, #3840]	@ zero_extendqisi2
	strb	r4, [r2, #3904]
	cmp	r7, #255
	strbeq	r4, [r2, #3840]
.L175:
	cmp	r1, lr
	add	r1, r1, #1
	bne	.L161
	str	r10, [sp, #8]
	mov	r2, ip
	ldr	r10, [sp, #40]
	mov	r4, #0
	ldr	r6, [sp, #48]
	mov	r7, #15
	mov	r9, #1
	str	r3, [sp, #12]
	str	r0, [sp, #16]
.L185:
	ldrb	r3, [r2, #1]!	@ zero_extendqisi2
	mov	r1, lr
	mov	r0, #0
	add	r3, r3, #640
	mov	lr, r2
	ldr	r5, [r6, r3, lsl #2]
.L184:
	lsr	r3, r5, r0
	uxtb	r3, r3
	cmp	r3, #255
	beq	.L178
	add	r3, r6, r3
	ldrb	r2, [r3, #3840]	@ zero_extendqisi2
	cmp	r2, r4
	bne	.L178
	ldrb	r2, [r3, #3968]	@ zero_extendqisi2
	cmp	r2, #255
	beq	.L520
.L178:
	add	r0, r0, #8
	cmp	r0, #32
	bne	.L184
	cmp	r1, r4
	mov	r2, lr
	add	r4, r4, #1
	mov	lr, r1
	bne	.L185
	ldr	r4, [sp, #48]
	mov	r6, #15
	ldr	r10, [sp, #8]
	ldr	r3, [sp, #12]
	add	r7, r4, #3312
	add	r7, r7, #12
	ldr	r0, [sp, #16]
	str	r10, [sp]
	mov	r5, r7
	str	r3, [sp, #4]
	b	.L198
.L522:
	mvn	r10, #15
.L188:
	add	r8, r4, r8
	and	r10, r10, r3
	ldrb	r3, [r8, #3968]	@ zero_extendqisi2
	and	r3, r3, #3
	orr	r3, r10, r3, lsl r9
.L186:
	ubfx	r8, r1, #8, #8
	cmp	r8, #255
	beq	.L189
	tst	r2, #192
	ubfx	r9, r2, #6, #2
	bne	.L190
	mvn	r10, #15
.L191:
	add	r8, r4, r8
	and	r10, r10, r3
	ldrb	r3, [r8, #3968]	@ zero_extendqisi2
	and	r3, r3, #3
	orr	r3, r10, r3, lsl r9
.L189:
	ubfx	r8, r1, #16, #8
	cmp	r8, #255
	beq	.L192
	tst	r2, #3072
	ubfx	r9, r2, #10, #2
	bne	.L193
	mvn	r10, #15
.L194:
	add	r8, r4, r8
	and	r10, r10, r3
	ldrb	r3, [r8, #3968]	@ zero_extendqisi2
	and	r3, r3, #3
	orr	r3, r10, r3, lsl r9
.L192:
	lsr	r1, r1, #24
	cmp	r1, #255
	beq	.L195
	tst	r2, #49152
	ubfx	r2, r2, #14, #2
	bne	.L196
	mvn	r8, #15
.L197:
	add	r1, r4, r1
	and	r8, r8, r3
	ldrb	r3, [r1, #3968]	@ zero_extendqisi2
	and	r3, r3, #3
	orr	r3, r8, r3, lsl r2
.L195:
	sub	lr, lr, #3696
	str	r3, [r5, #4]!
	sub	lr, lr, #14
	sub	lr, lr, r4
	cmp	r0, lr
	bls	.L521
.L198:
	mov	lr, ip
	ldrb	r2, [ip, #1]!	@ zero_extendqisi2
	add	r2, r4, r2, lsl #2
	ldr	r1, [r2, #2560]
	ldr	r3, [r2, #2048]
	ldr	r2, [r2, #2304]
	uxtb	r8, r1
	cmp	r8, #255
	beq	.L186
	tst	r2, #12
	ubfx	r9, r2, #2, #2
	beq	.L522
	add	r9, r9, #1
	lsl	r9, r9, #2
	mvn	r10, r6, lsl r9
	b	.L188
.L520:
	cmp	r10, #0
	beq	.L179
	add	r2, r6, #3840
	str	r5, [sp]
	add	r8, r2, r10
	str	r1, [sp, #4]
	b	.L182
.L181:
	orr	r7, r7, r9, lsl r1
	orr	r1, r1, #16
	strb	r1, [r2, #128]
.L180:
	add	r2, r2, #1
	cmp	r8, r2
	beq	.L523
.L182:
	ldrb	r1, [r2, #128]	@ zero_extendqisi2
	cmp	r1, #3
	bhi	.L180
	ldrb	r5, [r2, #64]	@ zero_extendqisi2
	cmp	r5, r4
	bhi	.L180
	bne	.L181
	ldrb	r5, [r2]	@ zero_extendqisi2
	cmp	r5, r4
	bcc	.L181
	b	.L180
.L523:
	ldr	r5, [sp]
	ldr	r1, [sp, #4]
.L179:
	cmp	r7, #0
	beq	.L3
	ldrb	r2, [r3, #3776]	@ zero_extendqisi2
	ands	r8, r7, r9, lsl r2
	lsl	r8, r9, r2
	rbiteq	r2, r7
	clzeq	r2, r2
	lsleq	r8, r9, r2
	bic	r7, r7, r8
	uxtbeq	r2, r2
	strb	r2, [r3, #3968]
	b	.L178
.L190:
	add	r9, r9, #1
	lsl	r9, r9, #2
	mvn	r10, r6, lsl r9
	b	.L191
.L193:
	add	r9, r9, #1
	lsl	r9, r9, #2
	mvn	r10, r6, lsl r9
	b	.L194
.L196:
	add	r2, r2, #1
	lsl	r2, r2, #2
	mvn	r8, r6, lsl r2
	b	.L197
.L204:
	movw	r3, #1310
	mov	r0, #3
	movt	r3, 530
	b	.L6
.L521:
	ldr	r10, [sp]
	ldr	r3, [sp, #4]
	cmp	r10, #28
	bls	.L236
	ldr	r1, [sp, #48]
	add	r2, r1, #3328
	add	r2, r2, #4
	cmp	fp, r2
	beq	.L236
	lsr	lr, r0, #1
	add	r2, r1, #3328
	mov	r3, fp
	add	lr, fp, lr, lsl #3
.L200:
	ldr	ip, [r2]
	add	r3, r3, #8
	ldr	r1, [r2, #4]
	add	r2, r2, #8
	str	ip, [r3, #-8]
	str	r1, [r3, #-4]
	cmp	lr, r3
	bne	.L200
	tst	r0, #1
	beq	.L203
	bic	r0, r0, #1
	ldr	r2, [sp, #48]
	add	r3, r0, #832
	ldr	r3, [r2, r3, lsl #2]
	str	r3, [fp, r0, lsl #2]
.L203:
	mov	r0, #1
	b	.L1
.L127:
	cmp	ip, #0
	orreq	r1, r1, #33554432
	orrne	r0, r0, #33554432
	b	.L129
.L17:
	cmp	r3, #0
	beq	.L20
	cmp	r1, #0
	beq	.L207
	mov	r3, #249
	mov	r1, #1
	movt	r3, 200
	b	.L499
.L18:
	cmp	r1, #0
	movweq	r3, #506
	movteq	r3, 296
	movne	r3, #250
	movne	r1, r0
	movtne	r3, 296
	b	.L499
.L20:
	cmp	r1, #0
	beq	.L208
	mov	r3, #217
	mov	r1, #1
	movt	r3, 200
	b	.L499
.L236:
	mov	r2, #0
.L202:
	ldr	r1, [r7, #4]!
	add	r2, r2, #1
	cmp	r0, r2
	str	r1, [r3, #4]!
	bhi	.L202
	b	.L203
.L207:
	movw	r3, #505
	mov	r1, #1
	movt	r3, 200
	b	.L499
.L232:
	mov	r2, #0
	b	.L162
.L208:
	movw	r3, #473
	mov	r1, #1
	movt	r3, 200
	b	.L499
	.size	blk_sched, .-blk_sched
	.section	.rodata
	.align	2
	.set	.LANCHOR0,. + 0
	.type	sched_pat, %object
	.size	sched_pat, 168
sched_pat:
	.word	263128048
	.word	112132208
	.word	8388634
	.word	267386880
	.word	50331648
	.word	8388618
	.word	267386880
	.word	54525952
	.word	8388619
	.word	266338431
	.word	130023455
	.word	8388619
	.word	266338416
	.word	130023440
	.word	8388635
	.word	262144112
	.word	127926352
	.word	8388634
	.word	268374000
	.word	24055568
	.word	8388634
	.word	264179568
	.word	113184560
	.word	8388634
	.word	267390960
	.word	105910160
	.word	8585645
	.word	267390960
	.word	109055920
	.word	8651181
	.word	268374015
	.word	17760256
	.word	17104906
	.word	267452400
	.word	18935808
	.word	8781825
	.word	268435455
	.word	52490240
	.word	8388608
	.word	0
	.word	0
	.word	0
	.type	sched_cond_reads, %object
	.size	sched_cond_reads, 16
sched_cond_reads:
	.ascii	"\002\002\004\004\001\001\010\010\006\006\011\011\013"
	.ascii	"\013\000\000"
	.ident	"GCC: (15:14.2.rel1-1) 14.2.1 20241119"
