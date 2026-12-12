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
        .file "pjit/blktrans.s"
	.text
	.align	2
	.syntax unified
	.arm
	.type	loadc, %function
loadc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	cmp	r0, #255
	bls	.L7
	ror	r3, r0, #30
	cmp	r3, #255
	bls	.L8
	ror	r3, r0, #28
	lsl	r2, r0, #4
	cmp	r3, #255
	bls	.L9
	ror	r3, r0, #26
	cmp	r3, #255
	bls	.L10
	ror	r3, r0, #24
	cmp	r3, #255
	bls	.L11
	ror	r3, r0, #22
	cmp	r3, #255
	bls	.L12
	ror	r3, r0, #20
	cmp	r3, #255
	bls	.L13
	ror	r3, r0, #18
	cmp	r3, #255
	bls	.L14
	ror	r3, r0, #16
	lsr	ip, r0, #16
	cmp	r3, #255
	bls	.L15
	ror	r3, r0, #14
	cmp	r3, #255
	bls	.L16
	ror	r3, r0, #12
	cmp	r3, #255
	bls	.L17
	ror	r3, r0, #10
	cmp	r3, #255
	bls	.L18
	ror	r3, r0, #8
	cmp	r3, #255
	bls	.L19
	ror	r3, r0, #6
	cmp	r3, #255
	bls	.L20
	ror	r3, r0, #4
	cmp	r3, #255
	bls	.L21
	ror	r3, r0, #2
	cmp	r3, #255
	movls	r0, r3
	movls	r3, #15
	bls	.L2
	mvn	r3, r0
	cmp	r3, #255
	str	lr, [sp, #-4]!
	bls	.L22
	ror	lr, r3, #30
	cmp	lr, #255
	bls	.L23
	ror	lr, r3, #28
	cmp	lr, #255
	bls	.L24
	ror	lr, r3, #26
	cmp	lr, #255
	bls	.L25
	ror	lr, r3, #24
	cmp	lr, #255
	bls	.L26
	ror	lr, r3, #22
	cmp	lr, #255
	bls	.L27
	ror	lr, r3, #20
	cmp	lr, #255
	bls	.L28
	ror	lr, r3, #18
	cmp	lr, #255
	bls	.L29
	ror	lr, r3, #16
	cmp	lr, #255
	bls	.L30
	ror	lr, r3, #14
	cmp	lr, #255
	bls	.L31
	ror	lr, r3, #12
	cmp	lr, #255
	bls	.L32
	ror	lr, r3, #10
	cmp	lr, #255
	bls	.L33
	ror	lr, r3, #8
	cmp	lr, #255
	bls	.L34
	ror	lr, r3, #6
	cmp	lr, #255
	bls	.L35
	ror	lr, r3, #4
	cmp	lr, #255
	bls	.L36
	ror	r3, r3, #2
	cmp	r3, #255
	movls	ip, #15
	bls	.L5
	lsl	r1, r1, #12
	and	r3, r2, #983040
	movw	lr, #:lower16:.LANCHOR0
	movt	lr, #:upper16:.LANCHOR0
	ubfx	r0, r0, #0, #12
	orr	r3, r3, r1
	orr	r3, r3, r0
	ldr	r0, [lr]
	cmp	ip, #0
	orr	r3, r3, #-486539264
	str	r3, [r0]
	add	r3, r0, #4
	str	r3, [lr]
	ldreq	pc, [sp], #4
	add	r3, r0, #8
	str	r3, [lr]
	lsl	r3, ip, #4
	ubfx	ip, ip, #0, #12
	and	r3, r3, #983040
	orr	r3, r3, r1
	orr	r3, r3, ip
	orr	r3, r3, #-486539264
	orr	r3, r3, #4194304
	str	r3, [r0, #4]
	ldr	pc, [sp], #4
.L7:
	mov	r3, #0
.L2:
	movw	r2, #:lower16:.LANCHOR0
	movt	r2, #:upper16:.LANCHOR0
	lsl	r3, r3, #8
	orr	r3, r3, r1, lsl #12
	ldr	r1, [r2]
	orr	r3, r3, r0
	orr	r3, r3, #-486539264
	add	r0, r1, #4
	orr	r3, r3, #10485760
	str	r0, [r2]
	str	r3, [r1]
	bx	lr
.L22:
	mov	ip, #0
.L5:
	movw	r0, #:lower16:.LANCHOR0
	movt	r0, #:upper16:.LANCHOR0
	lsl	r2, r1, #12
	orr	r2, r2, ip, lsl #8
	ldr	r1, [r0]
	orr	r3, r2, r3
	orr	r3, r3, #-486539264
	add	r2, r1, #4
	orr	r3, r3, #14680064
	str	r2, [r0]
	str	r3, [r1]
	ldr	pc, [sp], #4
.L8:
	mov	r0, r3
	mov	r3, #1
	b	.L2
.L19:
	mov	r0, r3
	mov	r3, #12
	b	.L2
.L9:
	mov	r0, r3
	mov	r3, #2
	b	.L2
.L10:
	mov	r0, r3
	mov	r3, #3
	b	.L2
.L11:
	mov	r0, r3
	mov	r3, #4
	b	.L2
.L12:
	mov	r0, r3
	mov	r3, #5
	b	.L2
.L13:
	mov	r0, r3
	mov	r3, #6
	b	.L2
.L14:
	mov	r0, r3
	mov	r3, #7
	b	.L2
.L15:
	mov	r0, r3
	mov	r3, #8
	b	.L2
.L16:
	mov	r0, r3
	mov	r3, #9
	b	.L2
.L17:
	mov	r0, r3
	mov	r3, #10
	b	.L2
.L18:
	mov	r0, r3
	mov	r3, #11
	b	.L2
.L20:
	mov	r0, r3
	mov	r3, #13
	b	.L2
.L23:
	mov	r3, lr
	mov	ip, #1
	b	.L5
.L21:
	mov	r0, r3
	mov	r3, #14
	b	.L2
.L24:
	mov	r3, lr
	mov	ip, #2
	b	.L5
.L25:
	mov	r3, lr
	mov	ip, #3
	b	.L5
.L26:
	mov	r3, lr
	mov	ip, #4
	b	.L5
.L27:
	mov	r3, lr
	mov	ip, #5
	b	.L5
.L28:
	mov	r3, lr
	mov	ip, #6
	b	.L5
.L29:
	mov	r3, lr
	mov	ip, #7
	b	.L5
.L30:
	mov	r3, lr
	mov	ip, #8
	b	.L5
.L31:
	mov	r3, lr
	mov	ip, #9
	b	.L5
.L32:
	mov	r3, lr
	mov	ip, #10
	b	.L5
.L33:
	mov	r3, lr
	mov	ip, #11
	b	.L5
.L35:
	mov	r3, lr
	mov	ip, #13
	b	.L5
.L34:
	mov	r3, lr
	mov	ip, #12
	b	.L5
.L36:
	mov	r3, lr
	mov	ip, #14
	b	.L5
	.size	loadc, .-loadc
	.align	2
	.syntax unified
	.arm
	.type	prefix, %function
prefix:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	ip, .L98
	sub	r3, r0, #1
	push	{r4, r5, r6, lr}
	mov	r4, r2
	mov	r5, r1
	ldr	r2, [r2]
	cmp	r3, #4
	bhi	.L44
	ldrb	r3, [ip, r3]
	add	pc, pc, r3, lsl #2
.Lrtx47:
	nop
	.section	.rodata
.L47:
	.byte	(.L50-.Lrtx47-4)/4
	.byte	(.L49-.Lrtx47-4)/4
	.byte	(.L46-.Lrtx47-4)/4
	.byte	(.L48-.Lrtx47-4)/4
	.byte	(.L46-.Lrtx47-4)/4
	.text
	.p2align 2
.L46:
	mov	r1, r2
	cmp	r0, #5
	ldrh	r3, [r1], #2
	ubfx	lr, r3, #7, #1
	ubfx	ip, r3, #3, #1
	str	r1, [r4]
	movw	r1, #:lower16:blk_xtab
	add	ip, ip, lr, lsl #1
	sub	lr, r5, #1
	movt	r1, #:upper16:blk_xtab
	movw	r4, #:lower16:.LANCHOR0
	add	lr, lr, ip, lsl #1
	ubfx	ip, r3, #4, #3
	movt	r4, #:upper16:.LANCHOR0
	rev16	r3, r3
	add	ip, ip, lr, lsl #3
	uxth	r3, r3
	ldr	ip, [r1, ip, lsl #2]
	ldr	r1, [r4]
	str	ip, [r1]
	add	ip, r1, #4
	str	ip, [r4]
	bne	.L96
	sxtab	r2, r2, r3
	cmp	r2, #0
	popeq	{r4, r5, r6, pc}
	ble	.L54
	cmp	r2, #255
	bls	.L58
	ror	r3, r2, #30
	cmp	r3, #255
	bls	.L59
	ror	r3, r2, #28
	cmp	r3, #255
	bls	.L60
	ror	r3, r2, #26
	cmp	r3, #255
	bls	.L61
	ror	r3, r2, #24
	cmp	r3, #255
	bls	.L62
	ror	r3, r2, #22
	cmp	r3, #255
	bls	.L52
	ror	r3, r2, #20
	cmp	r3, #255
	bls	.L63
	ror	r3, r2, #18
	cmp	r3, #255
	bls	.L64
	ror	r3, r2, #16
	cmp	r3, #255
	bls	.L65
	ror	r3, r2, #14
	cmp	r3, #255
	bls	.L66
	ror	r3, r2, #12
	cmp	r3, #255
	bls	.L67
	ror	r3, r2, #10
	cmp	r3, #255
	bls	.L68
	ror	r3, r2, #8
	cmp	r3, #255
	bls	.L69
	ror	r3, r2, #6
	cmp	r3, #255
	bls	.L70
	ror	r3, r2, #4
	cmp	r3, #255
	bls	.L71
	ror	r3, r2, #2
	cmp	r3, #255
	movls	r0, #15
	bls	.L52
.L55:
	mov	r0, r2
	mov	r1, #3
	bl	loadc
	mov	r3, #69632
	mul	r5, r3, r5
	ldr	r3, [r4]
	add	r2, r3, #4
	str	r2, [r4]
	orr	r5, r5, #-536870909
	orr	r5, r5, #8388608
	str	r5, [r3]
.L44:
	pop	{r4, r5, r6, pc}
.L49:
	ldrh	r3, [r2, #2]
	ldrh	r0, [r2]
	rev16	r3, r3
	rev16	r0, r0
	uxth	r3, r3
	orr	r0, r3, r0, lsl #16
	bl	loadc
	ldr	r3, [r4]
	add	r3, r3, #4
	str	r3, [r4]
	pop	{r4, r5, r6, pc}
.L50:
	ldrh	r0, [r2]
	revsh	r0, r0
	bl	loadc
	ldr	r3, [r4]
	add	r3, r3, #2
	str	r3, [r4]
	pop	{r4, r5, r6, pc}
.L48:
	ldrh	r0, [r2]
	revsh	r0, r0
	add	r0, r0, r2
	bl	loadc
	ldr	r3, [r4]
	add	r3, r3, #2
	str	r3, [r4]
	pop	{r4, r5, r6, pc}
.L96:
	sxtb	r3, r3
	cmp	r3, #0
	popeq	{r4, r5, r6, pc}
	ble	.L97
.L95:
	mov	r0, #0
.L52:
	mov	r2, #69632
	add	r1, r1, #8
	mul	r2, r2, r5
	orr	r2, r2, r0, lsl #8
	orr	r3, r2, r3
	orr	r3, r3, #-503316480
	orr	r3, r3, #8388608
	str	r3, [r1, #-4]
	str	r1, [r4]
	pop	{r4, r5, r6, pc}
.L97:
	rsb	r3, r3, #0
	mov	r0, #0
.L56:
	mov	r2, #69632
	add	r1, r1, #8
	mul	r2, r2, r5
	orr	r2, r2, r0, lsl #8
	orr	r3, r2, r3
	orr	r3, r3, #-503316480
	orr	r3, r3, #4194304
	str	r3, [r1, #-4]
	str	r1, [r4]
	pop	{r4, r5, r6, pc}
.L54:
	rsb	ip, r2, #0
	cmp	ip, #255
	bls	.L72
	ror	r3, ip, #30
	cmp	r3, #255
	bls	.L73
	ror	r3, ip, #28
	cmp	r3, #255
	bls	.L74
	ror	r3, ip, #26
	cmp	r3, #255
	bls	.L75
	ror	r3, ip, #24
	cmp	r3, #255
	bls	.L76
	ror	r3, ip, #22
	cmp	r3, #255
	bls	.L56
	ror	r3, ip, #20
	cmp	r3, #255
	bls	.L77
	ror	r3, ip, #18
	cmp	r3, #255
	bls	.L78
	ror	r3, ip, #16
	cmp	r3, #255
	bls	.L79
	ror	r3, ip, #14
	cmp	r3, #255
	bls	.L80
	ror	r3, ip, #12
	cmp	r3, #255
	bls	.L81
	ror	r3, ip, #10
	cmp	r3, #255
	bls	.L82
	ror	r3, ip, #8
	cmp	r3, #255
	bls	.L83
	ror	r3, ip, #6
	cmp	r3, #255
	bls	.L84
	ror	r3, ip, #4
	cmp	r3, #255
	bls	.L85
	ror	r3, ip, #2
	cmp	r3, #255
	movls	r0, #15
	bhi	.L55
	b	.L56
.L59:
	mov	r0, #1
	b	.L52
.L60:
	mov	r0, #2
	b	.L52
.L61:
	mov	r0, #3
	b	.L52
.L62:
	mov	r0, #4
	b	.L52
.L63:
	mov	r0, #6
	b	.L52
.L64:
	mov	r0, #7
	b	.L52
.L73:
	mov	r0, #1
	b	.L56
.L65:
	mov	r0, #8
	b	.L52
.L74:
	mov	r0, #2
	b	.L56
.L66:
	mov	r0, #9
	b	.L52
.L75:
	mov	r0, #3
	b	.L56
.L67:
	mov	r0, #10
	b	.L52
.L76:
	mov	r0, #4
	b	.L56
.L68:
	mov	r0, #11
	b	.L52
.L69:
	mov	r0, #12
	b	.L52
.L70:
	mov	r0, #13
	b	.L52
.L77:
	mov	r0, #6
	b	.L56
.L78:
	mov	r0, #7
	b	.L56
.L79:
	mov	r0, #8
	b	.L56
.L71:
	mov	r0, #14
	b	.L52
.L80:
	mov	r0, #9
	b	.L56
.L81:
	mov	r0, #10
	b	.L56
.L82:
	mov	r0, #11
	b	.L56
.L83:
	mov	r0, #12
	b	.L56
.L85:
	mov	r0, #14
	b	.L56
.L84:
	mov	r0, #13
	b	.L56
.L58:
	mov	r3, r2
	b	.L95
.L72:
	mov	r3, ip
	mov	r0, #0
	b	.L56
.L99:
	.align	2
.L98:
	.word	.L47
	.size	prefix, .-prefix
	.align	2
	.syntax unified
	.arm
	.type	finish.constprop.0, %function
finish.constprop.0:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	movw	r4, #:lower16:pjit_blk
	movt	r4, #:upper16:pjit_blk
	sub	sp, sp, #20
	movw	r5, #:lower16:.LANCHOR0
	movt	r5, #:upper16:.LANCHOR0
	ldr	lr, [r4, #120]
	ldr	r2, [r5]
	cmp	lr, #0
	ldr	r7, [r4, #124]
	str	r1, [sp, #8]
	beq	.L101
	cmp	lr, #1
	beq	.L177
	lsr	r1, lr, #1
	mov	r3, #0
	cmp	r1, #1
	str	r3, [r4, #320]
	str	r3, [r4, #324]
	beq	.L105
	cmp	r1, #2
	str	r3, [r4, #328]
	str	r3, [r4, #332]
	beq	.L105
	cmp	r1, #3
	str	r3, [r4, #336]
	str	r3, [r4, #340]
	beq	.L105
	cmp	r1, #4
	str	r3, [r4, #344]
	str	r3, [r4, #348]
	beq	.L105
	cmp	r1, #5
	str	r3, [r4, #352]
	str	r3, [r4, #356]
	beq	.L105
	cmp	r1, #6
	str	r3, [r4, #360]
	str	r3, [r4, #364]
	beq	.L105
	cmp	r1, #7
	str	r3, [r4, #368]
	str	r3, [r4, #372]
	beq	.L105
	cmp	r1, #8
	str	r3, [r4, #376]
	str	r3, [r4, #380]
	beq	.L105
	cmp	r1, #9
	str	r3, [r4, #384]
	str	r3, [r4, #388]
	beq	.L105
	cmp	r1, #10
	add	ip, r4, #400
	str	r3, [r4, #392]
	str	r3, [r4, #396]
	beq	.L105
	cmp	r1, #11
	str	r3, [r4, #400]
	strne	r3, [ip, #8]
	str	r3, [ip, #4]
	strne	r3, [ip, #12]
.L105:
	tst	lr, #1
	bicne	r3, lr, #1
	movne	r1, #0
	addne	r3, r3, #80
	strne	r1, [r4, r3, lsl #2]
.L106:
	cmp	r7, #0
	beq	.L104
.L103:
	ldr	ip, .L180
	mov	r1, #0
.L108:
	ldr	r3, [ip, #4]!
	add	r1, r1, #1
	add	r3, r3, #80
	ldr	r6, [r4, r3, lsl #2]
	cmp	r6, #0
	ldreq	r6, [ip, #-192]
	streq	r6, [r4, r3, lsl #2]
	cmp	r1, r7
	bcc	.L108
	cmp	lr, #0
	beq	.L109
.L104:
	ldr	r3, .L180+4
	movw	r10, #:lower16:pjit_blk_exit_one
	movt	r10, #:upper16:pjit_blk_exit_one
	movw	r1, #:lower16:pjit_blk_gcall_exit
	movw	r6, #:lower16:pjit_blk_call_exit
	movt	r1, #:upper16:pjit_blk_gcall_exit
	movt	r6, #:upper16:pjit_blk_call_exit
	sub	r1, r1, #8
	movw	r7, #57359
	movw	r9, #:lower16:pjit_blk_exit
	movw	r8, #:lower16:pjit_blk_exit_b
	mov	fp, #0
	str	r0, [sp, #12]
	add	lr, r3, lr, lsl #2
	sub	r6, r6, #8
	movt	r7, 57760
	movt	r9, #:upper16:pjit_blk_exit
	movt	r8, #:upper16:pjit_blk_exit_b
	movt	fp, 57760
	mov	r0, r10
	str	r1, [sp, #4]
	b	.L118
.L112:
	cmp	ip, #4
	beq	.L178
	cmp	ip, #1
	str	r7, [r2]
	moveq	r1, r0
	beq	.L117
	cmp	ip, #3
	movne	r1, r9
	moveq	r1, r8
.L117:
	sub	r1, r1, r10
	add	r2, r2, #16
	sub	r1, r1, #8
	ubfx	r1, r1, #2, #24
	orr	r1, r1, #-369098752
	str	r1, [r2, #-12]
	ldr	r1, [r3]
	str	r1, [r2, #-8]
	ldr	r1, [r3, #192]
	str	r1, [r2, #-4]
.L113:
	add	r3, r3, #4
	cmp	r3, lr
	beq	.L179
.L118:
	ldr	ip, [r3, #96]
	add	r10, r2, #4
	str	r2, [r3, #96]
	cmp	ip, #2
	bne	.L112
	ldr	r10, [r3]
	add	r1, r2, #8
	sub	r1, r6, r1
	add	r2, r2, #16
	ubfx	r1, r1, #2, #24
	add	r3, r3, #4
	lsl	ip, r10, #4
	ubfx	r10, r10, #0, #12
	and	ip, ip, #983040
	orr	r1, r1, #-352321536
	orr	ip, ip, r10
	orr	ip, ip, #-486539264
	str	ip, [r2, #-16]
	ldrh	ip, [r3, #-2]
	str	r1, [r2, #-8]
	ubfx	r1, ip, #0, #12
	lsl	ip, ip, #4
	and	ip, ip, #983040
	orr	ip, ip, r1
	orr	ip, ip, #-486539264
	orr	ip, ip, #4194304
	str	ip, [r2, #-12]
	ldr	r1, [r3, #188]
	cmp	r3, lr
	str	r1, [r2, #-4]
	bne	.L118
.L179:
	ldr	r3, [r4, #124]
	ldr	r0, [sp, #12]
	cmp	r3, #0
	str	r2, [r5]
	beq	.L107
.L109:
	ldr	r6, .L180+8
	mov	lr, #0
.L119:
	ldr	r1, [r6, #4]!
	add	lr, lr, #1
	ldr	r3, [r6, #192]
	ldr	ip, [r1]
	add	r3, r3, #56
	and	ip, ip, #-16777216
	ldr	r3, [r4, r3, lsl #2]
	sub	r3, r3, r1
	sub	r3, r3, #8
	ubfx	r3, r3, #2, #24
	orr	r3, r3, ip
	str	r3, [r1]
	ldr	r3, [r4, #124]
	cmp	lr, r3
	bcc	.L119
.L107:
	ldr	r6, [sp, #8]
	mov	r1, r0
	movw	r0, #:lower16:pjit_blk
	movt	r0, #:upper16:pjit_blk
	sub	r2, r2, r6
	bl	bc_commit
	ldr	r2, [r4, #1604]
	bic	r3, r6, #63
	add	r2, r2, #1
	str	r2, [r4, #1604]
	ldr	r2, [r5]
	cmp	r2, r3
	movhi	r2, r3
	bls	.L123
.L120:
	.syntax divided
@ 11 "platform/armv7.h" 1
	mcr p15, 0, r2, c7, c11, 1
@ 0 "" 2
	.arm
	.syntax unified
	ldr	r1, [r5]
	add	r2, r2, #64
	cmp	r1, r2
	bhi	.L120
.L123:
	.syntax divided
@ 20 "platform/armv7.h" 1
	dsb
@ 0 "" 2
	.arm
	.syntax unified
	ldr	r2, [r5]
	cmp	r2, r3
	bls	.L122
.L121:
	.syntax divided
@ 14 "platform/armv7.h" 1
	mcr p15, 0, r3, c7, c5, 1
@ 0 "" 2
	.arm
	.syntax unified
	ldr	r2, [r5]
	add	r3, r3, #64
	cmp	r2, r3
	bhi	.L121
.L122:
	.syntax divided
@ 20 "platform/armv7.h" 1
	dsb
@ 0 "" 2
@ 23 "platform/armv7.h" 1
	isb
@ 0 "" 2
	.arm
	.syntax unified
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L178:
	ldr	r1, [sp, #4]
	add	r2, r2, #12
	str	fp, [r2, #-12]
	sub	r10, r1, r10
	mov	r1, #16777216
	ubfx	r10, r10, #2, #24
	str	r1, [r2, #-4]
	orr	r10, r10, #-352321536
	str	r10, [r2, #-8]
	b	.L113
.L101:
	cmp	r7, #0
	bne	.L103
	b	.L107
.L177:
	cmp	r7, #0
	mov	r3, #0
	str	r3, [r4, #320]
	bne	.L103
	b	.L104
.L181:
	.align	2
.L180:
	.word	pjit_blk+604
	.word	pjit_blk+128
	.word	pjit_blk+412
	.size	finish.constprop.0, .-finish.constprop.0
	.align	2
	.syntax unified
	.arm
	.type	fwd_slot.constprop.0, %function
fwd_slot.constprop.0:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ands	ip, r1, #128
	and	r2, r1, #64
	push	{r4, r5, r6, r7, r8, lr}
	lsr	r4, r1, #8
	bne	.L280
	cmp	r2, #0
	and	r5, r1, #7
	bne	.L197
	movw	r3, #:lower16:.LANCHOR0
	movt	r3, #:upper16:.LANCHOR0
	movw	lr, #:lower16:pjit_blk
	movt	lr, #:upper16:pjit_blk
	ldr	ip, [r3]
	ldr	r6, [lr, #1632]
	add	ip, ip, #4
	add	r6, r6, #1
	str	r6, [lr, #1632]
	str	r0, [ip, #-4]
	str	ip, [r3]
	ldr	r3, [lr, #800]
	ands	r0, r3, #255
	beq	.L198
	cmp	r5, r0, lsr #4
	biceq	r3, r3, #255
	moveq	r0, #1
	movne	r0, r2
.L198:
	tst	r3, #65280
	ubfx	r2, r3, #8, #8
	beq	.L199
	cmp	r5, r2, lsr #4
	bne	.L199
	bic	r3, r3, #65280
	tst	r3, #16711680
	ubfx	r2, r3, #16, #8
	beq	.L279
	cmp	r5, r2, lsr #4
	beq	.L201
	lsrs	r2, r3, #24
	beq	.L203
	cmp	r5, r3, lsr #28
	mov	r0, #1
	beq	.L206
.L207:
	cmp	r0, #0
	beq	.L208
.L203:
	tst	r1, #3072
	str	r3, [lr, #800]
	popne	{r4, r5, r6, r7, r8, pc}
	b	.L281
.L197:
	movw	lr, #:lower16:pjit_blk
	movt	lr, #:upper16:pjit_blk
	ubfx	r7, r1, #3, #3
	ldr	r2, [lr, #1628]
	ldr	r3, [lr, #800]
	add	r2, r2, #1
	str	r2, [lr, #1628]
	ands	r2, r3, #255
	beq	.L209
	cmp	r5, r2, lsr #4
	bne	.L209
	sub	r6, r7, #1
	movw	r2, #:lower16:.LANCHOR1
	movt	r2, #:upper16:.LANCHOR1
	and	r8, r3, #15
	add	r6, r2, r6, lsl #3
	ldrb	r6, [r6, r8]	@ zero_extendqisi2
	cmp	r6, #0
	bne	.L210
.L209:
	tst	r3, #65280
	lsr	r2, r3, #8
	ubfx	ip, r3, #8, #8
	beq	.L211
	cmp	r5, ip, lsr #4
	bne	.L211
	sub	r6, r7, #1
	and	ip, r2, #15
	movw	r2, #:lower16:.LANCHOR1
	movt	r2, #:upper16:.LANCHOR1
	add	r6, r2, r6, lsl #3
	ldrb	r6, [r6, ip]	@ zero_extendqisi2
	cmp	r6, #0
	bne	.L225
.L211:
	tst	r3, #16711680
	lsr	r2, r3, #16
	ubfx	ip, r3, #16, #8
	beq	.L212
	cmp	r5, ip, lsr #4
	bne	.L212
	sub	r6, r7, #1
	and	ip, r2, #15
	movw	r2, #:lower16:.LANCHOR1
	movt	r2, #:upper16:.LANCHOR1
	add	r6, r2, r6, lsl #3
	ldrb	r6, [r6, ip]	@ zero_extendqisi2
	cmp	r6, #0
	bne	.L226
.L212:
	lsrs	r2, r3, #24
	bne	.L282
.L213:
	movw	r3, #:lower16:.LANCHOR0
	movt	r3, #:upper16:.LANCHOR0
	ldr	r2, [r3]
	add	r2, r2, #4
	str	r0, [r2, #-4]
	str	r2, [r3]
.L208:
	tst	r1, #3072
	popne	{r4, r5, r6, r7, r8, pc}
.L281:
	lsl	r2, r1, #4
	ldr	r3, [lr, #800]
	ubfx	r1, r1, #3, #3
	and	r2, r2, #112
	lsl	r4, r4, #3
	orr	r2, r2, r1
	mov	r1, #255
	bic	r3, r3, r1, lsl r4
	orr	r3, r3, r2, lsl r4
	str	r3, [lr, #800]
	pop	{r4, r5, r6, r7, r8, pc}
.L199:
	tst	r3, #16711680
	ubfx	r2, r3, #16, #8
	beq	.L205
	cmp	r5, r2, lsr #4
	beq	.L201
.L205:
	lsrs	r2, r3, #24
	beq	.L207
	cmp	r5, r3, lsr #28
	bne	.L207
	b	.L206
.L280:
	cmp	r2, #0
	bne	.L283
	movw	lr, #:lower16:pjit_blk
	movt	lr, #:upper16:pjit_blk
	and	r1, r1, #7
	ldr	r3, [lr, #800]
	ands	ip, r3, #255
	beq	.L186
	cmp	r1, ip, lsr #4
	biceq	r3, r3, #255
	moveq	ip, #1
	movne	ip, r2
.L186:
	tst	r3, #65280
	ubfx	r2, r3, #8, #8
	beq	.L187
	cmp	r1, r2, lsr #4
	beq	.L284
.L187:
	tst	r3, #16711680
	ubfx	r2, r3, #16, #8
	beq	.L193
	cmp	r1, r2, lsr #4
	beq	.L189
.L193:
	lsrs	r2, r3, #24
	beq	.L195
.L190:
	cmp	r1, r3, lsr #28
	beq	.L194
.L195:
	cmp	ip, #0
	beq	.L185
.L191:
	str	r3, [lr, #800]
	b	.L185
.L283:
	tst	r4, #12
	bne	.L185
	movw	r3, #:lower16:pjit_blk
	movt	r3, #:upper16:pjit_blk
	lsl	r4, r4, #3
	mov	r1, #255
	ldr	r2, [r3, #800]
	bic	r2, r2, r1, lsl r4
	str	r2, [r3, #800]
.L185:
	movw	r3, #:lower16:.LANCHOR0
	movt	r3, #:upper16:.LANCHOR0
	ldr	r2, [r3]
	add	r1, r2, #4
	str	r1, [r3]
	str	r0, [r2]
	pop	{r4, r5, r6, r7, r8, pc}
.L282:
	cmp	r5, r3, lsr #28
	bne	.L213
	sub	r7, r7, #1
	and	r3, r2, #15
	movw	r2, #:lower16:.LANCHOR1
	movt	r2, #:upper16:.LANCHOR1
	add	r7, r2, r7, lsl #3
	ldrb	r6, [r7, r3]	@ zero_extendqisi2
	cmp	r6, #0
	movne	ip, #3
	beq	.L213
.L210:
	cmp	r6, #1
	beq	.L285
	add	r2, r2, r6, lsl #2
	orr	ip, ip, r4, lsl #12
	tst	r1, #3072
	ldr	r3, [r2, #32]
	orr	ip, ip, r3
	movw	r3, #:lower16:.LANCHOR0
	movt	r3, #:upper16:.LANCHOR0
	ldr	r2, [r3]
	add	r2, r2, #4
	str	ip, [r2, #-4]
	str	r2, [r3]
	ldr	r3, [lr, #1620]
	add	r3, r3, #1
	str	r3, [lr, #1620]
	popne	{r4, r5, r6, r7, r8, pc}
	b	.L281
.L201:
	bic	r3, r3, #16711680
.L279:
	lsrs	r2, r3, #24
	beq	.L203
	cmp	r5, r3, lsr #28
	bne	.L203
.L206:
	bic	r3, r3, #-16777216
	b	.L203
.L285:
	cmp	r4, ip
	beq	.L216
	movw	r3, #:lower16:.LANCHOR0
	movt	r3, #:upper16:.LANCHOR0
	orr	ip, ip, r4, lsl #12
	ldr	r2, [r3]
	orr	ip, ip, #-520093696
	orr	ip, ip, #10485760
	add	r2, r2, #4
	str	ip, [r2, #-4]
	str	r2, [r3]
	ldr	r3, [lr, #1616]
	add	r3, r3, #1
	str	r3, [lr, #1616]
	b	.L208
.L216:
	ldr	r3, [lr, #808]
	tst	r3, #2
	beq	.L217
	movw	r3, #:lower16:.LANCHOR0
	movt	r3, #:upper16:.LANCHOR0
	mov	r0, #61440
	movt	r0, 58144
	ldr	r2, [r3]
	add	r2, r2, #4
	str	r0, [r2, #-4]
	str	r2, [r3]
	b	.L208
.L189:
	bic	r3, r3, #16711680
.L276:
	lsrs	r2, r3, #24
	beq	.L191
	cmp	r1, r3, lsr #28
	bne	.L191
.L194:
	bic	r3, r3, #-16777216
	b	.L191
.L225:
	mov	ip, #1
	b	.L210
.L226:
	mov	ip, #2
	b	.L210
.L284:
	bic	r3, r3, #65280
	tst	r3, #16711680
	ubfx	r2, r3, #16, #8
	beq	.L276
	cmp	r1, r2, lsr #4
	beq	.L189
	lsrs	r2, r3, #24
	beq	.L191
	mov	ip, #1
	b	.L190
.L217:
	ldr	r3, [lr, #1624]
	add	r3, r3, #1
	str	r3, [lr, #1624]
	b	.L208
	.size	fwd_slot.constprop.0, .-fwd_slot.constprop.0
	.align	2
	.syntax unified
	.arm
	.type	fwd_word.constprop.0, %function
fwd_word.constprop.0:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	movw	r2, #:lower16:pjit_blk
	movt	r2, #:upper16:pjit_blk
	ldr	r3, [r2, #808]
	ands	ip, r3, #1
	bne	.L380
	tst	r1, #16
	bne	.L381
	bic	r3, r0, #61440
	and	ip, r0, #15
	bic	r3, r3, #-268435441
	cmp	r3, #27262976
	push	{r4, r5, lr}
	beq	.L382
	cmp	ip, #4
	beq	.L383
.L293:
	bic	lr, r0, #-268435441
	movw	r3, #16400
	movt	r3, 1991
	cmp	lr, r3
	beq	.L325
	movw	r3, #16400
	movt	r3, 1999
	cmp	lr, r3
	beq	.L326
.L292:
	and	lr, r0, #983040
	cmp	lr, #327680
	bne	.L294
	and	r3, r0, #18874368
	cmp	r3, #16777216
	bne	.L295
	and	r3, r0, #234881024
	ubfx	r4, r0, #20, #1
	cmp	r3, #67108864
	beq	.L384
	cmp	r3, #0
	bne	.L295
	mov	r3, #144
	movt	r3, 64
	ubfx	r5, r0, #5, #2
	bics	r3, r3, r0
	movne	r3, #1
	moveq	r3, #0
	tst	r0, #96
	orreq	r3, r3, #1
	cmp	r3, #0
	bne	.L295
	lsr	lr, r0, #4
	cmp	r5, #1
	and	lr, lr, #240
	orr	lr, lr, ip
	beq	.L385
	cmp	r4, #0
	beq	.L295
	cmp	r5, #2
	movne	r3, #24
	moveq	r3, #40
	movne	ip, #2
	moveq	ip, #3
.L297:
	tst	r0, #8388608
	bne	.L295
	rsb	lr, lr, #64
	cmp	lr, #31
	bhi	.L295
	and	r5, lr, #3
	cmp	r5, ip
	bne	.L295
	orr	r3, r3, r4, lsl #6
	ubfx	ip, r0, #12, #4
	orr	r1, r3, lr, lsr #2
.L291:
	lsr	r2, r0, #28
	cmp	r2, #14
	orrne	r1, r1, #128
	pop	{r4, r5, lr}
	orr	r1, r1, ip, lsl #8
	b	fwd_slot.constprop.0
.L381:
	movw	r1, #:lower16:.LANCHOR0
	movt	r1, #:upper16:.LANCHOR0
	orr	r3, r3, #1
	str	r3, [r2, #808]
	ldr	r3, [r1]
	str	ip, [r2, #800]
	add	r2, r3, #4
	str	r2, [r1]
	str	r0, [r3]
	bx	lr
.L380:
	movw	r3, #:lower16:.LANCHOR0
	movt	r3, #:upper16:.LANCHOR0
	ldr	r2, [r3]
	add	r1, r2, #4
	str	r1, [r3]
	str	r0, [r2]
	bx	lr
.L383:
	and	lr, r0, #61440
	cmp	lr, #16384
	beq	.L293
	mov	lr, #112
	movt	lr, 1711
	cmp	r3, lr
	ubfx	r4, r0, #12, #4
	beq	.L321
	mov	lr, #112
	movt	lr, 1775
	cmp	r3, lr
	beq	.L322
	mov	lr, #112
	movt	lr, 1727
	cmp	r3, lr
	beq	.L323
	mov	lr, #112
	movt	lr, 1791
	cmp	r3, lr
	bne	.L293
	mov	ip, r4
	mov	r1, #80
	b	.L291
.L325:
	mov	r1, #56
	b	.L291
.L294:
	movw	r3, #:lower16:.LANCHOR0
	movt	r3, #:upper16:.LANCHOR0
	and	ip, r0, #61440
	cmp	ip, #16384
	ldr	ip, [r3]
	add	ip, ip, #4
	str	r0, [ip, #-4]
	str	ip, [r3]
	beq	.L311
	cmp	lr, #262144
	bne	.L379
.L311:
	ldr	r3, [r2, #800]
	ands	ip, r3, #255
	moveq	r0, r3
	beq	.L301
	lsrs	ip, ip, #4
	biceq	r0, r3, #255
	moveq	ip, #1
	movne	r0, r3
	movne	ip, #0
.L301:
	tst	r0, #65280
	ubfx	lr, r0, #8, #8
	beq	.L302
	lsrs	lr, lr, #4
	beq	.L386
.L302:
	tst	r0, #16711680
	ubfx	lr, r0, #16, #8
	beq	.L308
	lsrs	lr, lr, #4
	beq	.L304
.L308:
	lsrs	lr, r0, #24
	beq	.L310
.L305:
	lsrs	lr, r0, #28
	beq	.L309
.L310:
	cmp	ip, #0
	bne	.L378
.L312:
	ands	r0, r1, #1
	and	ip, r1, #15
	bicne	r3, r3, #255
	movne	r0, #1
	tst	r1, #2
	bicne	r3, r3, #65280
	movne	r0, #1
	tst	r1, #4
	beq	.L315
	lsrs	ip, ip, #3
	bic	r3, r3, #16711680
	beq	.L317
.L316:
	bic	r3, r3, #-16777216
.L317:
	str	r3, [r2, #800]
	pop	{r4, r5, pc}
.L382:
	sub	lr, ip, #4
	ubfx	r3, r0, #12, #4
	clz	lr, lr
	cmp	r3, #4
	lsr	lr, lr, #5
	moveq	lr, #0
	cmp	lr, #0
	bne	.L319
	subs	lr, ip, #4
	movne	lr, #1
	cmp	r3, #4
	movne	lr, #0
	cmp	lr, #0
	beq	.L292
	mov	r1, #8
	b	.L291
.L315:
	lsrs	ip, ip, #3
	bne	.L316
	cmp	r0, #0
	popeq	{r4, r5, pc}
	b	.L317
.L295:
	movw	r3, #:lower16:.LANCHOR0
	movt	r3, #:upper16:.LANCHOR0
	ldr	ip, [r3]
	add	ip, ip, #4
	str	r0, [ip, #-4]
	and	r0, r0, #61440
	cmp	r0, #16384
	str	ip, [r3]
	beq	.L311
.L379:
	ldr	r3, [r2, #800]
	b	.L312
.L384:
	ands	ip, r0, #4194304
	ubfx	lr, r0, #0, #12
	moveq	r3, #8
	beq	.L297
	cmp	r4, #0
	mov	ip, #3
	moveq	r3, #56
	movne	r3, #32
	b	.L297
.L303:
	lsrs	r3, r0, #24
	beq	.L378
	lsrs	r3, r0, #28
	beq	.L309
.L378:
	mov	r3, r0
.L306:
	str	r3, [r2, #800]
	b	.L312
.L319:
	mov	ip, r3
	mov	r1, #72
	b	.L291
.L304:
	lsrs	r3, r0, #24
	bic	r3, r0, #16711680
	beq	.L306
	lsrs	r0, r3, #28
	bne	.L306
	mov	r0, r3
.L309:
	bic	r3, r0, #-16777216
	b	.L306
.L322:
	mov	ip, r4
	mov	r1, #96
	b	.L291
.L385:
	cmp	r4, #0
	mov	ip, #2
	moveq	r3, #48
	movne	r3, #16
	b	.L297
.L326:
	mov	r1, #48
	b	.L291
.L386:
	bic	r0, r0, #65280
	tst	r0, #16711680
	ubfx	ip, r0, #16, #8
	beq	.L303
	lsrs	ip, ip, #4
	beq	.L304
	lsrs	ip, r0, #24
	beq	.L378
	mov	ip, #1
	b	.L305
.L321:
	mov	ip, r4
	mov	r1, #104
	b	.L291
.L323:
	mov	ip, r4
	mov	r1, #88
	b	.L291
	.size	fwd_word.constprop.0, .-fwd_word.constprop.0
	.align	2
	.global	blk_translate
	.syntax unified
	.arm
	.type	blk_translate, %function
blk_translate:
	@ args = 0, pretend = 0, frame = 56
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	movw	fp, #:lower16:pjit_blk
	sub	sp, sp, #60
	movt	fp, #:upper16:pjit_blk
	mov	ip, #0
	add	r10, fp, #832
	movw	r7, #:lower16:pjit_bt
	movw	r3, #:lower16:pjit_arena
	movt	r7, #:upper16:pjit_bt
	movt	r3, #:upper16:pjit_arena
	add	r4, r10, #4
	str	r3, [sp, #8]
	mov	lr, r0
	movw	r3, #2344
	mov	r8, ip
	movt	r3, 16
	mov	r5, ip
	str	r3, [sp, #12]
	str	r0, [sp]
	movw	r3, #:lower16:.LANCHOR1
	str	ip, [fp, #124]
	movt	r3, #:upper16:.LANCHOR1
	str	ip, [fp, #120]
	str	r3, [sp, #16]
	str	r7, [sp, #4]
	b	.L388
.L748:
	cmp	r6, #7
	add	r5, r5, #1
	add	ip, ip, #2
	str	r5, [fp, #120]
	str	ip, [fp, #124]
	beq	.L392
	cmp	r6, #4
	bhi	.L393
	cmp	r6, #3
	orreq	r3, r3, #262144
	addeq	lr, lr, #4
	streq	r3, [r10, #4]
	bne	.L747
.L398:
	ldr	r5, [fp, #120]
	add	r10, r10, #4
	cmp	r5, #20
	bhi	.L389
.L751:
	ldr	ip, [fp, #124]
	mov	r4, r2
	mov	r8, r0
.L388:
	ldr	r3, [sp]
	cmp	ip, #43
	sub	r1, lr, r3
	bhi	.L574
	ldr	r3, .L775
	sub	r3, r4, r3
	cmp	r3, #756
	bgt	.L574
	ldr	r3, [fp, #64]
	cmp	r3, r1
	bls	.L574
	ldrh	r9, [lr]
	ldr	r2, [sp, #4]
	rev16	r3, r9
	uxth	r3, r3
	add	r2, r2, r3, lsl #3
	ldr	r2, [r2, #4]
	lsrs	r6, r2, #29
	beq	.L573
	ldr	r7, [fp, #60]
	ubfx	r2, r2, #23, #6
	add	r0, r8, #40
	sub	r7, r7, #480
	add	r0, r2, r0
	cmp	r0, r7, lsr #2
	bhi	.L574
	cmp	r6, #1
	add	r2, r4, #4
	bne	.L748
.L391:
	ldr	r1, [sp, #8]
	cmp	r6, #1
	ldr	ip, [sp, #12]
	add	r1, r1, r3
	ldr	r4, [sp, #16]
	ldrb	r1, [r1, ip]	@ zero_extendqisi2
	and	ip, r1, #15
	add	ip, r4, ip
	add	r1, r4, r1, lsr #4
	ldrb	ip, [ip, #56]	@ zero_extendqisi2
	ldrb	r1, [r1, #56]	@ zero_extendqisi2
	add	r1, r1, ip
	add	r1, r1, #1
	orr	r3, r3, r1, lsl #17
	add	lr, lr, r1, lsl #1
	str	r3, [r10, #4]
	bne	.L403
	ldr	r1, .L775
	cmp	r10, r1
	bcc	.L398
	ldr	r1, [r10]
	tst	r1, #134217728
	bne	.L398
	lsr	r3, r3, #16
	uxtb	ip, r3
	and	r3, r1, #61440
	cmp	r3, #24576
	ubfx	r3, r1, #16, #8
	sub	r3, lr, r3
	sub	r3, r3, ip
	beq	.L749
.L405:
	ldr	r4, [sp, #4]
	uxth	ip, r1
	add	ip, r4, ip, lsl #3
	ldr	ip, [ip, #4]
	lsr	ip, ip, #29
	cmp	ip, #1
	bne	.L398
	ldr	ip, .L775
	sub	r4, r2, #12
	cmp	r4, ip
	bcc	.L398
	ldr	ip, [r10, #-4]
	and	r5, ip, #61440
	cmp	r5, #24576
	bne	.L398
	tst	ip, #3072
	beq	.L398
	sxtb	r5, ip
	ubfx	ip, ip, #16, #8
	cmp	r5, #0
	rsb	ip, ip, #2
	add	r6, ip, r3
	ldrheq	r5, [ip, r3]
	revsheq	r5, r5
	add	r5, r5, r6
	cmp	lr, r5
	bne	.L398
	orr	r1, r1, #134217728
	str	r1, [r10]
	b	.L407
.L747:
	lsrs	r1, r9, #8
	orrne	r1, r3, #131072
	orreq	r1, r3, #262144
	addne	lr, lr, #2
	addeq	lr, lr, #4
	cmp	r6, #2
	str	r1, [r10, #4]
	bne	.L398
	tst	r9, #15
	beq	.L750
	ldr	r1, .L775
	sub	r1, r2, r1
	cmp	r1, #4
	ble	.L398
	ldr	ip, [r10]
	uxth	r4, ip
	sub	r1, r4, #45056
	cmp	r1, #4096
	movcc	r4, r1
	bcc	.L413
	sub	r1, r4, #3072
	cmp	r1, #255
	bhi	.L398
	add	r4, r4, #1024
.L413:
	movw	r1, #:lower16:pjit_bn
	movt	r1, #:upper16:pjit_bn
	add	r1, r1, r4, lsl #3
	ldr	r1, [r1, #4]
	cmp	r1, #0
	beq	.L398
	ldr	r4, [r10, #4]
	sxtb	r3, r3
	cmp	r3, #0
	ubfx	r1, r4, #16, #8
	rsb	r1, r1, #2
	add	r5, r1, lr
	bne	.L414
	ldrh	r3, [r1, lr]
	revsh	r3, r3
	add	r1, r3, #4096
	cmp	r1, #8192
	bcs	.L398
.L414:
	add	r1, r3, r5
	tst	r1, #1
	bne	.L398
	ldrh	r3, [r3, r5]
	movw	r1, #:lower16:pjit_bfr
	movt	r1, #:upper16:pjit_bfr
	rev16	r5, r3
	ubfx	r3, r3, #8, #3
	uxth	r5, r5
	ldrb	r5, [r1, r5, lsr #3]	@ zero_extendqisi2
	asr	r5, r5, r3
	tst	r5, #1
	bne	.L398
	ldrh	r3, [lr]
	rev16	r5, r3
	ubfx	r3, r3, #8, #3
	uxth	r5, r5
	ldrb	r1, [r1, r5, lsr #3]	@ zero_extendqisi2
	asr	r3, r1, r3
	tst	r3, #1
	bne	.L398
	orr	ip, ip, #67108864
	orr	r4, r4, #67108864
	str	ip, [r10]
	add	r10, r10, #4
	str	r4, [r10]
	ldr	r5, [fp, #120]
	ldr	r3, [fp, #1644]
	cmp	r5, #20
	add	r3, r3, #1
	str	r3, [fp, #1644]
	bls	.L751
.L389:
	ldr	r3, [sp]
	mov	r4, r2
	mov	r8, r0
	sub	r1, lr, r3
	mov	r3, #0
	str	r3, [sp, #8]
	b	.L390
.L393:
	ubfx	r1, r9, #8, #6
	lsr	r9, r9, #8
	cmp	r1, #57
	beq	.L401
	and	r9, r9, #61
	cmp	r9, #56
	bne	.L391
	cmp	r6, #5
	orr	r3, r3, #262144
	add	lr, lr, #4
	str	r3, [r10, #4]
	movne	r6, #0
	mvneq	r6, #0
	cmp	r6, #1
	bhi	.L398
.L399:
	ldr	r3, [sp]
	mov	r4, r2
	mov	r8, r0
	sub	r1, lr, r3
	mov	r3, #2
	str	r3, [sp, #8]
	b	.L390
.L401:
	add	lr, lr, #6
	orr	r3, r3, #393216
	str	r3, [r10, #4]
.L403:
	cmp	r6, #5
	movne	r6, #0
	mvneq	r6, #0
	cmp	r6, #1
	bhi	.L398
	b	.L399
.L392:
	orr	r3, r3, #131072
	str	r3, [r4]
	ldr	r3, [sp]
	mov	r8, r0
	mov	r4, r2
	rsb	r1, r3, #2
	mov	r3, #2
	add	r1, r1, lr
	str	r3, [sp, #8]
.L390:
	ldr	r0, [sp]
	str	r3, [fp, #816]
	str	r4, [fp, #812]
	bl	pjit_platform_code
	add	r1, r8, #120
	movw	r0, #:lower16:pjit_blk
	movt	r0, #:upper16:pjit_blk
	lsl	r1, r1, #2
	bl	bc_reserve
	subs	r9, r0, #0
	beq	.L415
	ldr	r3, .L775
	cmp	r4, r3
	bls	.L420
	ldr	r3, .L775
	movw	ip, #:lower16:pjit_bt
	movw	lr, #:lower16:pjit_bv
	movt	ip, #:upper16:pjit_bt
	sub	r0, r3, r4
	movt	lr, #:upper16:pjit_bv
	bic	r0, r0, #3
	mov	r1, #3
	add	r0, r4, r0
.L419:
	ldr	r3, [r4, #-4]!
	uxth	r5, r3
	add	r2, ip, r5, lsl #3
	ldr	r2, [r2, #4]
	lsr	r2, r2, #29
	cmp	r2, #1
	biceq	r3, r3, #50331648
	ldrbeq	r2, [lr, r5, lsl #2]	@ zero_extendqisi2
	orreq	r3, r3, r1, lsl #24
	lsleq	r1, r1, #1
	streq	r3, [r4]
	movne	r1, #3
	lsreq	r3, r2, r1
	andeq	r1, r3, #3
	cmp	r4, r0
	bne	.L419
.L420:
	movw	r6, #:lower16:.LANCHOR0
	movt	r6, #:upper16:.LANCHOR0
	mov	r3, #0
	add	r2, r9, #4
	ldr	r10, .L775
	str	r2, [r6]
	movw	r2, #16448
	movt	r2, 58645
	str	r2, [r9]
	str	r3, [fp, #124]
	str	r3, [fp, #120]
	str	r3, [fp, #820]
	str	r3, [fp, #808]
	str	r3, [fp, #800]
	movw	r3, #:lower16:pjit_bt
	movt	r3, #:upper16:pjit_bt
	str	r3, [sp, #16]
	movw	r3, #:lower16:pjit_bv
	movt	r3, #:upper16:pjit_bv
	str	r3, [sp, #28]
	ldr	r3, [sp]
	str	r6, [sp, #24]
	str	r9, [sp, #32]
	str	r3, [sp, #4]
.L417:
	ldr	r1, [fp, #824]
	cmp	r1, #0
	beq	.L421
	ldr	r3, [r10, #-4]
	tst	r3, #536870912
	bne	.L752
.L421:
	ldr	r3, [fp, #812]
	ldr	r0, [fp, #820]
	cmp	r10, r3
	bcs	.L463
	ldr	r5, [r10]
	ldr	r2, [sp, #16]
	uxth	r4, r5
	add	r3, r2, r4, lsl #3
	ldr	r7, [r3, #4]
	ldr	r3, [r2, r4, lsl #3]
	lsr	r8, r7, #29
	cmp	r8, #1
	str	r3, [sp, #12]
	beq	.L464
	cmp	r0, #0
	beq	.L466
	ldr	r1, [r6]
	mov	r3, #0
	str	r3, [fp, #820]
	sub	r3, r1, r0
	cmp	r3, #12
	ble	.L466
	ldr	r3, [fp, #828]
	movw	r2, #16960
	movt	r2, 15
	cmp	r3, r2
	add	r3, r3, #1
	str	r3, [fp, #828]
	bcc	.L753
.L466:
	mov	r3, #0
	str	r3, [fp, #800]
.L468:
	ldr	r1, .L775+4
	sub	r3, r8, #1
	ubfx	r2, r4, #8, #4
	cmp	r3, #6
	bhi	.L481
	add	r3, r3, r3
	ldrh	r3, [r1, r3]
	add	pc, pc, r3, lsl #2
.Lrtx483:
	nop
	.section	.rodata
	.align	1
.L483:
	.2byte	(.L488-.Lrtx483-4)/4
	.2byte	(.L487-.Lrtx483-4)/4
	.2byte	(.L486-.Lrtx483-4)/4
	.2byte	(.L485-.Lrtx483-4)/4
	.2byte	(.L484-.Lrtx483-4)/4
	.2byte	(.L484-.Lrtx483-4)/4
	.2byte	(.L482-.Lrtx483-4)/4
	.text
	.p2align 2
.L415:
	.syntax divided
@ 132 "pjit/blktrans.c" 1
	bkpt #1
@ 0 "" 2
@ 132 "pjit/blktrans.c" 1
	bkpt #1
@ 0 "" 2
	.arm
	.syntax unified
	b	.L415
.L464:
	ldr	r3, [sp, #28]
	lsr	r9, r5, #24
	ldr	r8, [r3, r4, lsl #2]
	ands	r3, r9, #4
	str	r3, [sp, #20]
	beq	.L469
	sub	r3, r4, #45056
	cmp	r3, #4096
	bcc	.L471
	sub	r3, r4, #3072
	cmp	r3, #255
	addls	r3, r4, #1024
	mvnhi	r3, #0
.L471:
	movw	r2, #:lower16:pjit_bn
	movt	r2, #:upper16:pjit_bn
	add	r1, r2, r3, lsl #3
	ldr	r3, [r2, r3, lsl #3]
	ldr	r7, [r1, #4]
	str	r3, [sp, #12]
.L469:
	cmn	r8, #-1073741823
	bhi	.L754
	and	r3, r5, #134217728
	orrs	r3, r3, r0
	beq	.L755
.L477:
	ldr	r3, [sp, #20]
	cmp	r3, #0
	and	r3, r8, #805306368
	str	r3, [fp, #804]
	bne	.L740
	and	r9, r9, #7
	ubfx	r8, r8, #8, #20
	cmp	r9, #3
	cmpne	r8, #0
	beq	.L740
	sub	r8, r8, #1
	movw	r3, #:lower16:pjit_bvarf
	movt	r3, #:upper16:pjit_bvarf
	ldrb	r2, [r3, r8]	@ zero_extendqisi2
	add	r8, r8, r8, lsl #1
	add	r3, r8, r9
	lsl	r9, r9, #1
	asr	r2, r2, r9
	lsl	r2, r2, #28
	and	r2, r2, #805306368
	str	r2, [fp, #804]
	movw	r2, #:lower16:pjit_bvar
	movt	r2, #:upper16:pjit_bvar
	add	r1, r2, r3, lsl #3
	ldr	r3, [r2, r3, lsl #3]
	ldr	r7, [r1, #4]
	str	r3, [sp, #12]
.L740:
	lsr	r8, r7, #29
	b	.L468
.L574:
	mov	r3, #0
	str	r3, [sp, #8]
	b	.L390
.L749:
	tst	r1, #3072
	beq	.L405
	sxtb	ip, r1
	add	r4, r3, #2
	cmp	ip, #0
	ldrheq	ip, [r3, #2]
	revsheq	ip, ip
	add	ip, ip, r4
	cmp	lr, ip
	bne	.L405
	mov	r4, r10
.L407:
	ldr	r3, [r4]
	orr	r3, r3, #268435456
	str	r3, [r4]
	ldr	r3, [r10, #4]
	orr	r3, r3, #671088640
	str	r3, [r10, #4]
	b	.L398
.L484:
	and	r5, r5, #63
	ldr	r3, [sp, #4]
	cmp	r5, #57
	add	r2, r3, #2
	beq	.L548
	cmp	r5, #58
	beq	.L549
	cmp	r5, #56
	beq	.L756
	movw	r3, #:lower16:pjit_arena
	movt	r3, #:upper16:pjit_arena
	add	r3, r3, r4
	str	r2, [sp, #52]
	movw	r2, #2344
	movt	r2, 16
	mov	r1, #1
	ldrb	r0, [r3, r2]	@ zero_extendqisi2
	add	r2, sp, #52
	lsr	r0, r0, #4
	bl	prefix
	ubfx	r2, r7, #0, #18
	tst	r7, #528482304
	movw	r3, #:lower16:pjit_bbody
	movt	r3, #:upper16:pjit_bbody
	ldr	ip, [r6]
	add	r3, r3, r2, lsl #2
	ubfx	r7, r7, #23, #6
	beq	.L553
	movw	r5, #:lower16:pjit_bt_helpers
	sub	r1, ip, #4
	movt	r5, #:upper16:pjit_bt_helpers
	add	r4, r3, r7, lsl #2
	mov	r2, r3
	mvn	r9, #11
.L559:
	ldr	r3, [r2], #4
	lsr	r0, r3, #24
	sub	lr, r0, #235
	cmp	lr, #1
	bhi	.L557
	uxtb	r3, r3
	cmp	r0, #235
	ldr	r0, [r5, r3, lsl #2]
	sub	r3, r9, r1
	add	r3, r3, r0
	movne	r0, #-369098752
	ubfx	r3, r3, #2, #24
	moveq	r0, #-352321536
	orr	r3, r3, r0
.L557:
	cmp	r4, r2
	str	r3, [r1, #4]!
	bne	.L559
	add	ip, ip, r7, lsl #2
.L553:
	cmp	r8, #5
	add	r3, ip, #4
	beq	.L757
	ldr	r2, [sp, #24]
	mov	r6, #0
	mov	r5, #4
	ldr	r9, [sp, #32]
	mov	lr, #-369098752
	ldr	r0, [sp]
	str	r3, [r2]
	ldr	r3, [fp, #120]
	mov	r1, r9
	ldr	r2, [fp, #124]
	add	r4, r3, #32
	str	r6, [fp, r4, lsl #2]
	add	r4, r3, #56
	str	r5, [fp, r4, lsl #2]
	add	r4, r2, #104
	str	ip, [fp, r4, lsl #2]
	add	r4, r2, #152
	add	r2, r2, #1
	str	r2, [fp, #124]
	str	r3, [fp, r4, lsl #2]
	add	r3, r3, #1
	str	r3, [fp, #120]
	str	lr, [ip]
	b	.L743
.L752:
	ldr	r8, [r6]
	add	r0, r1, #4
	mov	r2, #0
	mov	r3, r1
	cmp	r0, r8
	str	r2, [fp, #824]
	str	r2, [fp, #800]
	bcs	.L422
	mov	r9, r2
	movw	r2, #4095
	mov	lr, r9
	movt	r2, 4031
	str	r2, [sp, #36]
	mov	r2, r9
	movt	r2, 271
	str	r2, [sp, #40]
	mov	r2, #4080
	movt	r2, 512
	str	r2, [sp, #44]
	mov	r2, r0
	str	r1, [sp, #12]
	str	r0, [sp, #20]
.L455:
	ldr	r1, [r2]
	ubfx	r0, r1, #25, #3
	ubfx	ip, r1, #16, #4
	lsr	r4, r1, #28
	lsr	r5, r1, #25
	cmp	r0, #4
	cmpls	r4, #14
	ubfx	r4, r1, #21, #4
	bne	.L422
	cmp	r0, #4
	beq	.L758
	cmp	r0, #3
	ubfx	r7, r1, #12, #4
	beq	.L759
	tst	r1, #201326592
	bne	.L431
	cmp	r0, #0
	bne	.L433
	and	r0, r1, #144
	cmp	r0, #144
	beq	.L760
.L433:
	and	r0, r1, #26214400
	cmp	r0, #16777216
	beq	.L761
.L437:
	cmp	ip, #15
	beq	.L422
	sub	r0, r4, #8
	cmp	r0, #3
	bls	.L440
	cmp	r7, #15
	beq	.L422
	tst	r1, #1048576
	mov	r0, #1
	lsl	r5, r0, r7
	beq	.L762
	cmp	lr, #0
	bne	.L422
	add	r0, r2, #4
	cmp	r8, r0
	beq	.L742
	and	lr, r1, #267386880
	sub	lr, lr, #38797312
	bic	lr, lr, #4194304
	cmp	lr, #0
	bne	.L448
	lsls	r1, r1, #20
	movne	r1, #1
	cmp	ip, r7
	orrne	r1, r1, #1
	cmp	r1, #0
	bne	.L422
.L739:
	mov	lr, r2
	mov	r9, r5
	mov	r2, r0
	b	.L427
.L754:
	cmp	r0, #0
	beq	.L474
	ldr	r1, [r6]
	mov	r3, #0
	str	r3, [fp, #820]
	sub	r3, r1, r0
	cmp	r3, #12
	ble	.L474
	ldr	r3, [fp, #828]
	movw	r2, #16960
	movt	r2, 15
	cmp	r3, r2
	add	r3, r3, #1
	str	r3, [fp, #828]
	bcc	.L763
.L474:
	cmp	r8, #0
	mov	r1, #0
	str	r1, [fp, #800]
	bge	.L477
	ldr	r3, [sp, #4]
	ubfx	r0, r5, #16, #8
	add	r0, r0, r3
	bl	loadc
	ldr	r2, [r6]
	mov	ip, #168
	movw	r0, #16448
	movt	ip, 58629
	movt	r0, 58629
	mov	r3, r2
	mov	r1, #0
	str	ip, [r3], #8
	str	r1, [fp, #800]
	str	r3, [r6]
	str	r0, [r2, #4]
	b	.L477
.L755:
	ldr	r3, [r6]
	str	r3, [fp, #820]
	b	.L477
.L482:
	ldr	lr, [sp, #24]
	movw	ip, #:lower16:pjit_blk_goto
	movt	ip, #:upper16:pjit_blk_goto
	mov	r2, #4
	movt	r2, 58525
	ldr	r9, [sp, #32]
	ldr	r3, [lr]
	ldr	r0, [sp]
	sub	ip, ip, r3
	mov	r1, r9
	sub	ip, ip, #48
	str	r2, [r3]
	movw	r2, #:lower16:blk_rtstpl
	movt	r2, #:upper16:blk_rtstpl
	ubfx	ip, ip, #2, #24
	orr	ip, ip, #-369098752
	str	ip, [r3, #40]
	ldr	ip, [r2]
	str	ip, [r3, #4]
	ldr	ip, [r2, #4]
	str	ip, [r3, #8]
	ldr	ip, [r2, #8]
	str	ip, [r3, #12]
	ldr	ip, [r2, #12]
	str	ip, [r3, #16]
	ldr	ip, [r2, #16]
	str	ip, [r3, #20]
	ldr	ip, [r2, #20]
	str	ip, [r3, #24]
	ldr	ip, [r2, #24]
	str	ip, [r3, #28]
	ldr	ip, [r2, #28]
	ldr	r2, [r2, #32]
	str	ip, [r3, #32]
	str	r2, [r3, #36]
	add	r2, r3, #48
	str	r2, [lr]
	movw	r2, #65310
	movt	r2, 57647
	str	r2, [r3, #44]
.L743:
	add	sp, sp, #60
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	b	finish.constprop.0
.L488:
	ldr	r3, [sp, #4]
	movw	r2, #2344
	movt	r2, 16
	add	r3, r3, #2
	str	r3, [sp, #4]
	str	r3, [sp, #52]
	movw	r3, #:lower16:pjit_arena
	movt	r3, #:upper16:pjit_arena
	add	r3, r3, r4
	ldrb	r4, [r3, r2]	@ zero_extendqisi2
	cmp	r4, #0
	beq	.L489
	ldr	r3, [fp, #804]
	lsr	r0, r4, #4
	and	r5, r4, #15
	cmp	r3, #0
	beq	.L490
	ldr	r2, [sp, #12]
	and	r2, r2, #15
	cmp	r2, #1
	beq	.L764
	cmp	r2, #2
	bne	.L490
	tst	r3, #536870912
	beq	.L490
	movw	r3, #:lower16:.LANCHOR1
	movt	r3, #:upper16:.LANCHOR1
	add	r3, r3, r0
	ldrb	r1, [r3, #56]	@ zero_extendqisi2
	ldr	r3, [sp, #4]
	smlabb	r1, r1, r2, r3
	mov	r3, r5
.L492:
	cmp	r3, #2
	beq	.L495
	cmp	r3, #4
	beq	.L496
	cmp	r3, #1
	bne	.L490
	ldrh	r3, [r1]
	revsh	r3, r3
.L498:
	cmp	r3, #0
	ldr	ip, [sp, #12]
	rsblt	r3, r3, #0
	movlt	r1, #0
	movge	r1, #8388608
	tst	ip, #67108864
	beq	.L500
	cmp	r3, #4096
	bcs	.L490
	cmp	r2, #1
	mov	r2, #61440
	movt	r2, 61535
	and	ip, ip, r2
	orr	r2, ip, r1
	orr	r3, r2, r3
	orr	r3, r3, #83886080
	str	r3, [sp, #12]
	beq	.L502
.L741:
	add	r2, sp, #52
	mov	r1, #1
	bl	prefix
	movw	r3, #:lower16:.LANCHOR1
	movt	r3, #:upper16:.LANCHOR1
	add	r3, r3, r5
	ldrb	r2, [r3, #56]	@ zero_extendqisi2
	ldr	r3, [sp, #52]
	add	r3, r3, r2, lsl #1
	str	r3, [sp, #4]
	str	r3, [sp, #52]
.L507:
	cmp	r4, #15
	ldr	r3, [fp, #800]
	bhi	.L765
.L508:
	bic	r3, r3, #16711680
.L509:
	bic	r3, r3, #-16777216
	str	r3, [fp, #800]
.L489:
	ubfx	r3, r7, #0, #18
	tst	r7, #528482304
	movw	r4, #:lower16:pjit_bbody
	movt	r4, #:upper16:pjit_bbody
	lsl	r5, r3, #2
	ubfx	r8, r7, #23, #6
	add	r4, r5, r4
	bne	.L510
	ldr	r3, [sp, #12]
	str	r8, [fp, #808]
	cmp	r3, #0
	beq	.L531
	ubfx	r1, r7, #18, #5
	mov	r0, r3
	bl	fwd_word.constprop.0
	b	.L531
.L487:
	ldr	ip, [r6]
	sxtb	r4, r4
	ldr	r1, [sp, #4]
	tst	r5, #268435456
	ldr	lr, [fp, #120]
	add	r3, r1, #2
	strne	ip, [fp, #824]
	cmp	r4, #0
	strne	r3, [sp, #4]
	addeq	r1, r1, #4
	streq	r1, [sp, #4]
	ldrheq	r4, [r3]
	revsheq	r4, r4
	add	r4, r4, r3
	ldr	r3, [sp, #4]
	cmp	r4, r3
	add	r3, lr, #32
	movcc	r1, #3
	movcs	r1, #0
	str	r4, [fp, r3, lsl #2]
	cmp	r2, #0
	add	r3, lr, #56
	str	r1, [fp, r3, lsl #2]
	add	r3, lr, #1
	add	r1, ip, #4
	str	r3, [fp, #120]
	beq	.L766
	tst	r5, #67108864
	beq	.L536
	movw	r3, #:lower16:.LANCHOR1
	movt	r3, #:upper16:.LANCHOR1
	add	r3, r3, r2
	ldr	r2, [fp, #124]
	str	r1, [r6]
	ldrb	r3, [r3, #72]	@ zero_extendqisi2
	add	r1, r2, #104
	str	ip, [fp, r1, lsl #2]
	add	r1, r2, #152
	lsl	r3, r3, #28
	add	r2, r2, #1
	orr	r3, r3, #167772160
	str	lr, [fp, r1, lsl #2]
	str	r2, [fp, #124]
	str	r3, [ip]
.L531:
	add	r10, r10, #4
	b	.L417
.L486:
	ldr	ip, [sp, #4]
	ldr	r1, [fp, #120]
	add	r0, ip, #2
	ldrh	r3, [ip, #2]
	revsh	r3, r3
	add	r3, r3, r0
	add	r0, ip, #4
	cmp	r3, r0
	str	r0, [sp, #4]
	add	r0, r1, #32
	movcs	r8, #0
	str	r3, [fp, r0, lsl #2]
	add	r3, r1, #56
	ldr	r0, .L775+8
	str	r8, [fp, r3, lsl #2]
	add	r3, r1, #1
	str	r3, [fp, #120]
	ldr	r3, [r6]
	cmp	r2, #3
	bhi	.L541
	add	r0, r0, r2
	ldrh	r0, [r0, r2]
	add	pc, pc, r0, lsl #2
.Lrtx543:
	nop
	.section	.rodata
	.align	1
.L543:
	.2byte	(.L546-.Lrtx543-4)/4
	.2byte	(.L545-.Lrtx543-4)/4
	.2byte	(.L544-.Lrtx543-4)/4
	.2byte	(.L542-.Lrtx543-4)/4
	.text
	.p2align 2
.L485:
	ldr	r2, [sp, #4]
	sxtb	r4, r4
	cmp	r4, #0
	mov	r0, #2
	add	r3, r2, #2
	strne	r3, [sp, #4]
	ldrheq	r4, [r3]
	addeq	r2, r2, #4
	streq	r2, [sp, #4]
	movw	r2, #:lower16:blk_ctpl_a
	revsheq	r4, r4
	movt	r2, #:upper16:blk_ctpl_a
	add	r3, r4, r3
	ldr	r4, [fp, #120]
	ldr	r1, [r2]
	add	ip, r4, #32
	ldr	r2, [r6]
	str	r3, [fp, ip, lsl #2]
	add	r3, r4, #56
	str	r0, [fp, r3, lsl #2]
	add	r3, r4, #1
	str	r3, [fp, #120]
	add	r3, r2, #4
	str	r1, [r2]
	str	r3, [r6]
.L736:
	ldr	r0, [sp, #4]
	mov	r1, #0
	bl	loadc
	movw	r3, #:lower16:blk_ctpl_b
	movt	r3, #:upper16:blk_ctpl_b
	mov	r2, #-352321536
	ldrd	r0, [r3, #12]
	ldr	ip, [r3, #8]
	ldr	lr, [r3, #4]
	ldr	r5, [r3]
	ldr	r3, [r6]
	str	ip, [r3, #8]
	add	ip, r3, #20
	strd	r0, [r3, #12]
	add	r0, r3, #24
	stm	r3, {r5, lr}
	ldr	r1, [fp, #124]
	str	r0, [r6]
	add	r0, r1, #104
	str	ip, [fp, r0, lsl #2]
	add	r0, r1, #152
	add	r1, r1, #1
	str	r4, [fp, r0, lsl #2]
	str	r1, [fp, #124]
	str	r2, [r3, #20]
	b	.L531
.L753:
	mvn	r3, #63
	ldr	r2, .L775+12
	bl	blk_sched
	cmp	r0, #0
	ldrne	r3, [fp, #832]
	addne	r3, r3, #1
	strne	r3, [fp, #832]
	b	.L466
.L542:
	mov	r2, r3
	mov	r0, #9
	movt	r0, 10752
	str	r0, [r2], #8
	mov	r0, #8
	movt	r0, 2560
	str	r0, [r3, #4]
	mov	r3, r2
.L545:
	and	r5, r5, #7
	movw	r0, #:lower16:blk_dbtpl
	movt	r0, #:upper16:blk_dbtpl
	add	ip, r3, #32
	add	r2, r0, r5, lsl #5
	ldr	r0, [r0, r5, lsl #5]
	str	r0, [r3]
	ldr	r0, [r2, #4]
	str	r0, [r3, #4]
	ldr	r0, [r2, #8]
	str	r0, [r3, #8]
	ldr	r0, [r2, #12]
	str	r0, [r3, #12]
	ldr	r0, [r2, #16]
	str	r0, [r3, #16]
	ldr	r0, [r2, #20]
	str	r0, [r3, #20]
	ldr	r0, [r2, #24]
	str	r0, [r3, #24]
	add	r0, r3, #36
	ldr	r2, [r2, #28]
	str	r0, [r6]
	str	r2, [r3, #28]
	ldr	r2, [fp, #124]
	add	r0, r2, #104
	str	ip, [fp, r0, lsl #2]
	add	r0, r2, #152
	add	r2, r2, #1
	str	r2, [fp, #124]
	str	r1, [fp, r0, lsl #2]
	mov	r2, #-369098752
	str	r2, [r3, #32]
	b	.L531
.L490:
	add	r8, sp, #52
	mov	r1, #1
	mov	r2, r8
	bl	prefix
.L506:
	mov	r2, r8
	mov	r1, #2
	mov	r0, r5
	bl	prefix
	ldr	r3, [sp, #52]
	str	r3, [sp, #4]
	b	.L507
.L758:
	cmp	ip, #15
	beq	.L422
	and	r0, r1, #1081344
	cmp	r0, #1081344
	beq	.L422
	ands	r0, r1, #1048576
	and	r7, r1, #2097152
	bne	.L424
	cmp	r7, #0
	bne	.L444
.L746:
	cmp	lr, #0
	beq	.L567
.L426:
	tst	r5, #6
	beq	.L450
.L567:
	add	r2, r2, #4
.L427:
	cmp	r8, r2
	bhi	.L455
	ldr	r1, [sp, #12]
	cmp	lr, #0
	ldr	r0, [sp, #20]
	moveq	ip, lr
	ldr	r2, [r1]
	moveq	r1, r3
	and	r2, r2, #-268435456
	eor	r2, r2, #268435456
	beq	.L461
	b	.L569
.L431:
	cmp	ip, #15
	beq	.L422
	ands	r0, r1, #1048576
	beq	.L767
	cmp	r7, #15
	beq	.L422
	and	r0, r1, #18874368
	cmp	r0, #16777216
	mov	r0, #1
	lsl	r0, r0, r7
	beq	.L428
.L444:
	mov	r7, #1
	orr	r0, r0, r7, lsl ip
.L428:
	cmp	lr, #0
	beq	.L567
	tst	r0, r9
	beq	.L426
.L422:
	ldr	r3, [fp, #1652]
	add	r3, r3, #1
	str	r3, [fp, #1652]
	b	.L421
.L762:
	cmp	lr, #0
	beq	.L567
	tst	r5, r9
	bne	.L422
.L450:
	sub	r4, r4, #5
	cmp	r4, #2
	bls	.L422
	ldr	r0, [sp, #36]
	ldr	ip, [sp, #40]
	and	r0, r1, r0
	cmp	r0, ip
	beq	.L422
	ldr	r0, [sp, #44]
	and	r1, r1, r0
	cmp	r1, #96
	bne	.L567
	b	.L422
.L759:
	tst	r1, #16
	movne	r0, #1
	lslne	r0, r0, r7
	bne	.L428
	tst	r1, #201326592
	bne	.L431
	and	r0, r1, #26214400
	cmp	r0, #16777216
	bne	.L437
.L568:
	movw	r0, #4095
	movt	r0, 4031
	and	r0, r0, r1
	mov	r1, #0
	movt	r1, 271
	cmp	r0, r1
	bne	.L422
	cmp	lr, #0
	bne	.L422
	b	.L567
.L573:
	mov	r3, #1
	str	r3, [sp, #8]
	b	.L390
.L424:
	cmp	r7, #0
	uxth	r0, r1
	beq	.L428
	b	.L444
.L510:
	movw	r9, #:lower16:pjit_binfo
	movt	r9, #:upper16:pjit_binfo
	ldr	r2, [sp, #12]
	ldr	r3, [r9, r3, lsl #2]
	cmp	r2, #0
	lsr	r3, r3, #31
	lsl	r3, r3, #1
	str	r3, [fp, #808]
	bne	.L513
.L566:
	sub	r5, r5, #4
	movw	r7, #:lower16:pjit_bt_helpers
	add	r5, r9, r5
	add	r8, r4, r8, lsl #2
	movt	r7, #:upper16:pjit_bt_helpers
	mvn	r9, #7
	b	.L529
.L776:
	.align	2
.L775:
	.word	pjit_blk+836
	.word	.L483
	.word	.L543
	.word	pjit_blk+2252
.L768:
	uxtb	r3, r0
	ldr	r2, [r6]
	lsr	r0, r0, #24
	cmp	r0, #235
	ldr	r0, [r7, r3, lsl #2]
	sub	r3, r9, r2
	add	r2, r2, #4
	add	r3, r3, r0
	movne	r1, #-369098752
	ubfx	r3, r3, #2, #24
	moveq	r1, #-352321536
	orr	r3, r3, r1
	str	r3, [r2, #-4]
	mov	r3, #0
	str	r3, [fp, #800]
	ldr	r3, [fp, #808]
	str	r2, [r6]
	orr	r3, r3, #1
	str	r3, [fp, #808]
.L516:
	cmp	r4, r8
	beq	.L531
.L529:
	ldr	r1, [r5, #4]!
	ldr	r0, [r4], #4
	tst	r1, #1073741824
	bne	.L768
	ldr	r3, [fp, #808]
	tst	r3, #1
	beq	.L517
	ldr	r3, [r6]
	add	r3, r3, #4
	str	r0, [r3, #-4]
	str	r3, [r6]
	b	.L516
.L517:
	tst	r1, #80
	beq	.L769
	tst	r1, #16
	bne	.L528
	ubfx	r1, r1, #8, #12
	bl	fwd_slot.constprop.0
	b	.L516
.L528:
	and	r1, r1, #63
	bl	fwd_word.constprop.0
	b	.L516
.L769:
	ldr	r3, [r6]
	tst	r1, #536870912
	add	r3, r3, #4
	str	r0, [r3, #-4]
	str	r3, [r6]
	bne	.L770
.L520:
	tst	r1, #1
	ldrne	r3, [fp, #800]
	bicne	r3, r3, #255
	strne	r3, [fp, #800]
	tst	r1, #2
	ldrne	r3, [fp, #800]
	bicne	r3, r3, #65280
	strne	r3, [fp, #800]
	tst	r1, #4
	ldrne	r3, [fp, #800]
	bicne	r3, r3, #16711680
	strne	r3, [fp, #800]
	tst	r1, #8
	ldrne	r3, [fp, #800]
	bicne	r3, r3, #-16777216
	strne	r3, [fp, #800]
	b	.L516
.L536:
	cmp	r2, #2
	beq	.L771
	ldr	r3, [fp, #124]
	cmp	r2, #3
	add	r0, r3, #1
	str	r0, [fp, #124]
	beq	.L772
	str	r1, [r6]
	movw	r1, #:lower16:.LANCHOR1
	movt	r1, #:upper16:.LANCHOR1
	add	r1, r1, r2
	ldrb	r2, [r1, #88]	@ zero_extendqisi2
	add	r1, r3, #104
	add	r3, r3, #152
	str	ip, [fp, r1, lsl #2]
	lsl	r2, r2, #28
	str	lr, [fp, r3, lsl #2]
	orr	r2, r2, #167772160
	str	r2, [ip]
	b	.L531
.L766:
	ldr	r3, [sp, #24]
	mov	r2, #-369098752
	ldr	r9, [sp, #32]
	ldr	r0, [sp]
	str	r1, [r3]
	ldr	r3, [fp, #124]
	mov	r1, r9
	add	r4, r3, #104
	str	ip, [fp, r4, lsl #2]
	add	r4, r3, #152
	add	r3, r3, #1
	str	r3, [fp, #124]
	str	lr, [fp, r4, lsl #2]
	str	r2, [ip]
	b	.L743
.L763:
	mvn	r3, #63
	ldr	r2, .L775+12
	bl	blk_sched
	cmp	r0, #0
	ldrne	r3, [fp, #832]
	addne	r3, r3, #1
	strne	r3, [fp, #832]
	b	.L474
.L756:
	ldrh	r3, [r3, #2]
	mov	r2, #4
	revsh	r3, r3
.L551:
	ldr	r1, [sp, #4]
	cmp	r8, #5
	ldr	r4, [fp, #120]
	add	r2, r1, r2
	str	r2, [sp, #4]
	ldr	r2, [r6]
	add	r1, r4, #1
	add	r0, r2, #4
	beq	.L773
	ldr	ip, [sp, #24]
	add	r5, r4, #32
	str	r1, [fp, #120]
	ldr	r1, [sp, #4]
	str	r0, [ip]
	cmp	r1, r3
	ldr	ip, [fp, #124]
	str	r3, [fp, r5, lsl #2]
	add	r3, r4, #56
	ldr	r9, [sp, #32]
	movhi	lr, #3
	movls	lr, #0
	str	lr, [fp, r3, lsl #2]
	add	r3, ip, #104
	ldr	r0, [sp]
	mov	r1, r9
	str	r2, [fp, r3, lsl #2]
	add	r3, ip, #152
	add	ip, ip, #1
	str	ip, [fp, #124]
	str	r4, [fp, r3, lsl #2]
.L744:
	mov	r3, #-369098752
	str	r3, [r2]
	add	sp, sp, #60
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	b	finish.constprop.0
.L544:
	mov	r2, r3
	mov	r0, #704643072
	str	r0, [r2], #8
	mov	r0, #8
	movt	r0, 6656
	str	r0, [r3, #4]
	mov	r3, r2
	b	.L545
.L546:
	mov	r2, #8
	movt	r2, 59904
	str	r2, [r3], #4
	b	.L545
.L771:
	mov	r3, ip
	mov	r2, #704643072
	str	r2, [r3], #8
	mov	r2, #436207616
	str	r3, [r6]
	ldr	r3, [fp, #124]
.L737:
	add	r0, r3, #104
	str	r1, [fp, r0, lsl #2]
	add	r1, r3, #152
	add	r3, r3, #1
	str	lr, [fp, r1, lsl #2]
	str	r3, [fp, #124]
	str	r2, [ip, #4]
	b	.L531
.L767:
	and	r7, r1, #18874368
	cmp	r7, #16777216
	bne	.L444
	b	.L746
.L440:
	cmp	lr, #0
	bne	.L422
	add	r0, r2, #4
	cmp	r8, r0
	beq	.L742
	tst	r1, #33554432
	mov	lr, #1
	lsl	r9, lr, ip
	bne	.L577
	tst	r1, #16
	bne	.L422
	and	r1, r1, #15
	orr	r9, r9, lr, lsl r1
	mov	lr, r2
	mov	r2, r0
	b	.L427
.L761:
	bic	r0, r1, #61440
	mov	ip, #3856
	bic	r0, r0, #-268435441
	movt	ip, 367
	cmp	r0, ip
	bne	.L568
	cmp	lr, #0
	beq	.L567
	mov	r0, #1
	ands	r0, r9, r0, lsl r7
	beq	.L450
	b	.L422
.L750:
	ldr	r3, [sp]
	mov	r4, r2
	mov	r8, r0
	str	r6, [sp, #8]
	sub	r1, lr, r3
	mov	r3, r6
	b	.L390
.L548:
	mov	r2, r3
	ldrh	r3, [r3, #4]
	ldrh	r2, [r2, #2]
	rev16	r3, r3
	rev16	r2, r2
	uxth	r3, r3
	orr	r3, r3, r2, lsl #16
	mov	r2, #6
	b	.L551
.L549:
	ldrh	r3, [r2]
	revsh	r3, r3
	add	r3, r3, r2
	mov	r2, #4
	b	.L551
.L760:
	tst	r1, #96
	bne	.L431
	cmp	ip, #15
	beq	.L422
	mov	r0, #1
	tst	r1, #8388608
	lsl	ip, r0, ip
	orrne	ip, ip, r0, lsl r7
	tst	r1, #1048576
	beq	.L774
.L435:
	cmp	lr, #0
	ldr	r1, [sp, #12]
	ldr	r0, [sp, #20]
	bne	.L422
	add	ip, r2, #4
	cmp	r8, ip
	bne	.L422
.L445:
	ldr	r1, [r1]
	mov	lr, r2
	and	r2, r1, #-268435456
	eor	r2, r2, #268435456
.L569:
	ldr	ip, [lr]
	mov	r1, r3
.L461:
	cmp	r0, lr
	beq	.L457
	ldr	r3, [r0], #4
	cmp	r0, r8
	bic	r3, r3, #-268435456
	orr	r3, r3, r2
	str	r3, [r1], #4
	bcc	.L461
	cmp	lr, #0
	beq	.L462
.L460:
	bic	r3, ip, #-268435456
	orr	r3, r3, r2
	str	r3, [r1]
.L462:
	sub	r3, r8, #4
	str	r3, [r6]
	ldr	r3, [fp, #120]
	sub	r3, r3, #1
	str	r3, [fp, #120]
	ldr	r3, [fp, #124]
	sub	r3, r3, #1
	str	r3, [fp, #124]
	ldr	r3, [fp, #1648]
	add	r3, r3, #1
	str	r3, [fp, #1648]
	b	.L421
.L773:
	str	r1, [fp, #120]
	movw	r1, #:lower16:blk_ctpl_a
	movt	r1, #:upper16:blk_ctpl_a
	str	r0, [r6]
	add	r0, r4, #32
	ldr	r1, [r1]
	str	r3, [fp, r0, lsl #2]
	add	r3, r4, #56
	mov	r0, #2
	str	r0, [fp, r3, lsl #2]
	str	r1, [r2]
	b	.L736
.L513:
	ubfx	r1, r7, #18, #5
	mov	r0, r2
	bl	fwd_word.constprop.0
	b	.L566
.L765:
	cmp	r5, #0
	bic	r3, r3, #65280
	beq	.L509
	b	.L508
.L770:
	ldr	r3, [fp, #800]
	ands	r2, r3, #255
	beq	.L521
	lsrs	r2, r2, #4
	biceq	r3, r3, #255
	streq	r3, [fp, #800]
.L521:
	tst	r3, #65280
	ubfx	r2, r3, #8, #8
	beq	.L522
	lsrs	r2, r2, #4
	biceq	r3, r3, #65280
	streq	r3, [fp, #800]
.L522:
	tst	r3, #16711680
	ubfx	r2, r3, #16, #8
	beq	.L523
	lsrs	r2, r2, #4
	biceq	r3, r3, #16711680
	streq	r3, [fp, #800]
.L523:
	lsrs	r2, r3, #24
	beq	.L520
	lsrs	r2, r3, #28
	biceq	r3, r3, #-16777216
	streq	r3, [fp, #800]
	b	.L520
.L457:
	add	r0, r0, #4
	cmp	r8, r0
	bhi	.L461
	b	.L460
.L463:
	ldr	r4, [sp, #24]
	cmp	r0, #0
	ldr	r9, [sp, #32]
	ldr	r2, [r4]
	beq	.L563
	sub	r3, r2, r0
	cmp	r3, #12
	mov	r3, #0
	str	r3, [fp, #820]
	ble	.L563
	ldr	r3, [fp, #828]
	movw	r1, #16960
	movt	r1, 15
	cmp	r3, r1
	add	r3, r3, #1
	str	r3, [fp, #828]
	bcs	.L563
	mvn	r3, #63
	mov	r1, r2
	ldr	r2, .L775+12
	bl	blk_sched
	cmp	r0, #0
	ldrne	r3, [sp, #24]
	ldreq	r2, [r4]
	ldrne	r2, [r3]
	ldrne	r3, [fp, #832]
	addne	r3, r3, #1
	strne	r3, [fp, #832]
.L563:
	ldr	r5, [sp, #24]
	add	r4, r2, #4
	ldr	ip, [fp, #120]
	mov	r1, r9
	ldr	r3, [sp, #8]
	str	r4, [r5]
	add	r4, ip, #32
	ldr	r5, [sp, #4]
	sub	r3, r3, #1
	ldr	lr, [fp, #124]
	clz	r3, r3
	ldr	r0, [sp]
	str	r5, [fp, r4, lsl #2]
	add	r4, ip, #56
	lsr	r3, r3, #5
	str	r3, [fp, r4, lsl #2]
	add	r3, lr, #104
	str	r2, [fp, r3, lsl #2]
	add	r3, lr, #152
	add	lr, lr, #1
	str	lr, [fp, #124]
	str	ip, [fp, r3, lsl #2]
	add	ip, ip, #1
	str	ip, [fp, #120]
	b	.L744
.L448:
	bic	ip, r1, #61440
	bic	ip, ip, #-268435441
	cmp	ip, #28311552
	bne	.L422
	and	r1, r1, #15
	cmp	r7, r1
	bne	.L422
	b	.L739
.L742:
	ldr	r1, [sp, #12]
	ldr	r0, [sp, #20]
	b	.L445
.L774:
	cmp	lr, #0
	beq	.L567
	tst	ip, r9
	bne	.L422
	sub	r4, r4, #5
	cmp	r4, #2
	bhi	.L567
	b	.L422
.L500:
	cmp	r3, #255
	bhi	.L490
	mov	lr, ip
	cmp	r2, #1
	lsl	ip, r3, #4
	movw	r2, #61680
	movt	r2, 61471
	and	ip, ip, #3840
	and	lr, lr, r2
	and	r3, r3, #15
	orr	r2, lr, ip
	orr	r2, r2, r1
	orr	r3, r2, r3
	orr	r3, r3, #20971520
	str	r3, [sp, #12]
	bne	.L741
.L502:
	movw	r3, #:lower16:.LANCHOR1
	movt	r3, #:upper16:.LANCHOR1
	add	r3, r3, r0
	ldr	r2, [sp, #4]
	add	r8, sp, #52
	ldrb	r3, [r3, #56]	@ zero_extendqisi2
	add	r3, r2, r3, lsl #1
	str	r3, [sp, #52]
	b	.L506
.L577:
	mov	lr, r2
	mov	r2, r0
	b	.L427
.L764:
	tst	r3, #268435456
	beq	.L490
	ldr	r1, [sp, #4]
	mov	r3, r0
	b	.L492
.L757:
	str	r3, [r6]
	movw	r3, #:lower16:blk_dtpl_a
	movt	r3, #:upper16:blk_dtpl_a
	ldr	r2, [sp, #52]
	mov	r1, #3
	ldr	r3, [r3]
	mov	r0, r2
	str	r2, [sp, #4]
	str	r3, [ip]
	bl	loadc
	movw	r3, #:lower16:blk_dtpl_b
	movt	r3, #:upper16:blk_dtpl_b
	mov	r0, #0
	mov	r1, #4
	mov	r2, #-352321536
	ldmib	r3, {r4, lr}
	ldr	ip, [r3, #12]
	ldr	r5, [r3]
	ldr	r7, [r3, #16]
	ldr	r3, [r6]
	str	r5, [r3]
	str	ip, [r3, #12]
	str	r7, [r3, #16]
	stmib	r3, {r4, lr}
	add	r4, r3, #20
	ldr	ip, [fp, #120]
	add	r3, r3, #24
	ldr	lr, [fp, #124]
	add	r5, ip, #32
	str	r0, [fp, r5, lsl #2]
	add	r0, ip, #56
	str	r1, [fp, r0, lsl #2]
	add	r1, lr, #104
	str	r4, [fp, r1, lsl #2]
	add	r1, lr, #152
	add	lr, lr, #1
	str	lr, [fp, #124]
	str	ip, [fp, r1, lsl #2]
	add	ip, ip, #1
	str	ip, [fp, #120]
	str	r2, [r3, #-4]
	str	r3, [r6]
	b	.L531
.L772:
	add	r2, r3, #104
	add	r3, r3, #152
	str	lr, [fp, r3, lsl #2]
	mov	r3, ip
	str	ip, [fp, r2, lsl #2]
	mov	r2, #704643072
	str	r2, [r3], #8
	mov	r2, #167772160
	str	r3, [r6]
	ldr	r3, [fp, #124]
	b	.L737
.L495:
	ldrh	r3, [r1, #2]
	ldrh	r1, [r1]
	rev16	r3, r3
	rev16	r1, r1
	uxth	r3, r3
	orr	r3, r3, r1, lsl #16
	b	.L498
.L496:
	ldrh	r3, [r1]
	revsh	r3, r3
	add	r3, r3, r1
	b	.L498
.L481:
	.syntax divided
@ 132 "pjit/blktrans.c" 1
	bkpt #1
@ 0 "" 2
	.arm
	.syntax unified
	b	.L481
.L541:
	movw	r0, #:lower16:.LANCHOR1
	movt	r0, #:upper16:.LANCHOR1
	add	r0, r0, r2
	mov	r2, #8
	movt	r2, 2560
	ldrb	r0, [r0, #88]	@ zero_extendqisi2
	orr	r2, r2, r0, lsl #28
	str	r2, [r3], #4
	b	.L545
	.size	blk_translate, .-blk_translate
	.bss
	.align	2
	.set	.LANCHOR0,. + 0
	.type	out, %object
	.size	out, 4
out:
	.space	4
	.section	.rodata
	.align	2
	.set	.LANCHOR1,. + 0
	.type	rules, %object
	.size	rules, 40
rules:
	.ascii	"\000\001\000\000\000\000\000\000"
	.ascii	"\000\002\001\002\000\000\002\000"
	.ascii	"\000\003\003\001\000\000\003\000"
	.ascii	"\000\004\004\004\001\004\004\004"
	.ascii	"\000\005\005\005\005\001\005\005"
	.type	extw, %object
	.size	extw, 16
extw:
	.word	-419495824
	.word	-423690128
	.word	-420544400
	.word	-424738704
	.type	extn, %object
	.size	extn, 16
extn:
	.ascii	"\000\001\002\001\001\001\001\000"
	.space	8
	.type	ccn, %object
	.size	ccn, 16
ccn:
	.ascii	"\016\016\010\011\002\003\001\000\007\006\005\004\012"
	.ascii	"\013\014\015"
	.type	cc, %object
	.size	cc, 16
cc:
	.ascii	"\016\016\000\000\003\002\001\000\007\006\005\004\012"
	.ascii	"\013\014\015"
	.ident	"GCC: (15:14.2.rel1-1) 14.2.1 20241119"
