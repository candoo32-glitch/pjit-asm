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
        .file "pjit/bcache.s"
	.text
	.align	2
	.syntax unified
	.arm
	.type	turnover, %function
turnover:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	ldr	r4, [r0, #32]
	ldrb	r3, [r4, r1]	@ zero_extendqisi2
	add	r3, r3, #1
	strb	r3, [r4, r1]
	ldr	ip, [r0, #48]
	ldr	r3, [r0, #28]
	lsl	r2, r1, ip
	add	r1, r3, r1, lsl ip
	mov	ip, #0
	ldr	r5, [r2, r3]
	str	ip, [r2, r3]
	cmp	r5, ip
	beq	.L2
	movw	r6, #57359
	add	ip, r1, #4
	movt	r6, 57760
	mov	lr, #1
	mvn	r7, #7
	b	.L14
.L33:
	str	r6, [r2, r9]
	.syntax divided
@ 11 "platform/armv7.h" 1
	mcr p15, 0, r1, c7, c11, 1
@ 0 "" 2
@ 14 "platform/armv7.h" 1
	mcr p15, 0, r1, c7, c5, 1
@ 0 "" 2
	.arm
	.syntax unified
	cmp	r3, #0
	beq	.L4
.L12:
	ldr	r2, [r1, #12]
	cmp	r2, #0
	beq	.L4
.L30:
	ldr	r8, [r2]
	sub	r3, r1, #8
	sub	r3, r3, r2
	and	r1, r8, #-16777216
	ubfx	r3, r3, #2, #24
	orr	r3, r3, r1
	str	r3, [r2]
	.syntax divided
@ 11 "platform/armv7.h" 1
	mcr p15, 0, r2, c7, c11, 1
@ 0 "" 2
@ 14 "platform/armv7.h" 1
	mcr p15, 0, r2, c7, c5, 1
@ 0 "" 2
	.arm
	.syntax unified
.L4:
	add	lr, lr, #1
	add	ip, ip, #4
	cmp	r5, lr
	bcc	.L32
.L14:
	ldr	r3, [ip]
	ldr	r1, [r0, #24]
	lsl	r2, r3, #2
	bic	r2, r2, #-67108861
	lsr	r1, r2, r1
	ldrb	r1, [r4, r1]	@ zero_extendqisi2
	eor	r1, r1, r3, lsr #27
	tst	r1, #31
	bne	.L4
	ldr	r9, [r0, #8]
	tst	r3, #50331648
	ubfx	r10, r3, #24, #2
	and	r3, r3, #67108864
	add	r1, r2, r9
	beq	.L33
	cmp	r10, #1
	ldreq	fp, [r0, #40]
	beq	.L9
	cmp	r10, #3
	ldreq	fp, [r0, #56]
	ldrne	fp, [r0, #36]
.L9:
	sub	r8, r7, r1
	add	r8, r8, fp
	ubfx	r8, r8, #2, #24
	orr	r8, r8, #-352321536
	str	r8, [r2, r9]
	.syntax divided
@ 11 "platform/armv7.h" 1
	mcr p15, 0, r1, c7, c11, 1
@ 0 "" 2
@ 14 "platform/armv7.h" 1
	mcr p15, 0, r1, c7, c5, 1
@ 0 "" 2
	.arm
	.syntax unified
	cmp	r3, #0
	beq	.L4
	cmp	r10, #1
	bne	.L12
	ldr	r2, [r1, #4]
	cmp	r2, #0
	beq	.L4
	sub	r1, r1, #8
	b	.L30
.L32:
	.syntax divided
@ 20 "platform/armv7.h" 1
	dsb
@ 0 "" 2
	.arm
	.syntax unified
	mov	r3, #0
	.syntax divided
@ 17 "platform/armv7.h" 1
	mcr p15, 0, r3, c7, c5, 6
@ 0 "" 2
@ 20 "platform/armv7.h" 1
	dsb
@ 0 "" 2
@ 23 "platform/armv7.h" 1
	isb
@ 0 "" 2
	.arm
	.syntax unified
.L2:
	ldr	r3, [r0, #44]
	cmp	r3, #0
	popeq	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	bx	r3	@ indirect register sibling call
	.size	turnover, .-turnover
	.align	2
	.global	bc_lookup
	.syntax unified
	.arm
	.type	bc_lookup, %function
bc_lookup:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r2, [r0, #20]
	ldr	ip, [r0, #16]
	and	r2, r2, r1, lsr #1
	push	{r4, lr}
	add	r3, ip, r2, lsl #5
	ldr	r2, [ip, r2, lsl #5]
	ldr	ip, [r0, #4]
	cmp	r1, r2
	ldr	r2, [r0, #12]
	beq	.L44
.L35:
	ldr	lr, [r3, #8]
	cmp	r1, lr
	beq	.L45
	ldr	lr, [r3, #16]
	cmp	r1, lr
	beq	.L46
.L38:
	ldr	lr, [r3, #24]
	cmp	r1, lr
	beq	.L47
.L41:
	mov	r0, #0
	pop	{r4, pc}
.L44:
	ldr	lr, [r3, #4]
	sub	r4, ip, lr
	cmp	r2, r4
	bcc	.L35
.L36:
	ldr	r3, [r0, #8]
	and	r2, r2, lr
	add	r0, r2, r3
	pop	{r4, pc}
.L45:
	ldr	lr, [r3, #12]
	sub	r4, ip, lr
	cmp	r2, r4
	bcs	.L36
	ldr	lr, [r3, #16]
	cmp	r1, lr
	bne	.L38
.L46:
	ldr	lr, [r3, #20]
	sub	r4, ip, lr
	cmp	r2, r4
	bcs	.L36
	ldr	lr, [r3, #24]
	cmp	r1, lr
	bne	.L41
.L47:
	ldr	lr, [r3, #28]
	sub	ip, ip, lr
	cmp	r2, ip
	bcs	.L36
	mov	r0, #0
	pop	{r4, pc}
	.size	bc_lookup, .-bc_lookup
	.align	2
	.global	bc_reserve
	.syntax unified
	.arm
	.type	bc_reserve, %function
bc_reserve:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r2, [r0, #24]
	mov	r3, #1
	cmp	r1, r3, lsl r2
	lsl	ip, r3, r2
	bhi	.L56
	ldr	r3, [r0]
	sub	r1, r1, #1
	push	{r4, lr}
	add	r1, r1, r3
	ldr	lr, [r0, #4]
	mov	r4, r0
	cmp	r1, lr
	bls	.L50
	add	lr, lr, #1
	ldr	r1, [r0, #12]
	cmn	lr, #536870913
	bls	.L51
	ldr	lr, [r0, #20]
	ldr	r3, [r0, #16]
	add	r2, lr, #1
	lsls	r2, r2, #2
	addne	r0, r3, #32
	addne	r0, r0, lr, lsl #5
	movne	r2, #0
	beq	.L55
.L54:
	str	r2, [r3]
	add	r3, r3, #8
	str	r2, [r3, #-4]
	cmp	r0, r3
	bne	.L54
.L55:
	add	r1, ip, r1, lsl #1
	mov	r3, #0
	add	r2, r1, #1
	rsb	ip, ip, #1
	mov	r0, r3
	add	ip, ip, r2
	str	r2, [r4, #4]
	str	ip, [r4]
.L53:
	ldr	r2, [r4, #48]
	ldr	r1, [r4, #28]
	lsl	r2, r3, r2
	add	r3, r3, #1
	str	r0, [r2, r1]
	ldr	r2, [r4, #12]
	ldr	r1, [r4, #24]
	cmp	r3, r2, lsr r1
	bls	.L53
	ldr	r3, [r4]
	mov	r0, r4
	and	r2, r2, r3
	lsr	r1, r2, r1
	bl	turnover
	ldr	r3, [r4]
.L50:
	ldr	r1, [r4, #12]
	ldr	r2, [r4, #8]
	and	r0, r3, r1
	add	r0, r0, r2
	pop	{r4, pc}
.L56:
	mov	r0, #0
	bx	lr
.L51:
	and	r1, r1, lr
	add	r3, lr, ip
	sub	r3, r3, #1
	str	lr, [r0]
	str	r3, [r0, #4]
	lsr	r1, r1, r2
	bl	turnover
	ldr	r3, [r4]
	b	.L50
	.size	bc_reserve, .-bc_reserve
	.align	2
	.global	bc_commit
	.syntax unified
	.arm
	.type	bc_commit, %function
bc_commit:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	ip, [r0, #20]
	add	r2, r2, #15
	ldr	r3, [r0, #16]
	bic	r2, r2, #15
	and	ip, ip, r1, lsr #1
	push	{r4, r5, r6, lr}
	ldr	lr, [r0]
	add	r2, r2, lr
	str	r2, [r0]
	ldr	r2, [r3, ip, lsl #5]
	add	r3, r3, ip, lsl #5
	cmp	r1, r2
	beq	.L91
	ldr	ip, [r0, #4]
	ldmib	r3, {r2, r4}
	subs	r2, ip, r2
	bne	.L67
	cmp	r1, r4
	add	r5, r3, #8
	beq	.L92
.L68:
	ldr	r4, [r5, #4]
	sub	r4, ip, r4
	cmp	r2, r4
	movcs	r4, r2
	movcs	r5, r3
.L65:
	ldr	r2, [r3, #16]
	cmp	r1, r2
	add	r2, r3, #16
	beq	.L86
	ldr	ip, [r0, #4]
.L73:
	ldr	r6, [r2, #4]
	sub	ip, ip, r6
	cmp	ip, r4
	movhi	r5, r2
	movls	ip, r4
.L69:
	ldr	r2, [r3, #24]
	cmp	r2, r1
	add	r2, r3, #24
	ldrne	r4, [r3, #28]
	mvneq	r3, #0
	ldrne	r3, [r0, #4]
	subne	r3, r3, r4
	cmp	r3, ip
	movls	r2, r5
.L76:
	ldr	r3, [r0, #12]
	ldr	ip, [r0, #8]
	and	r0, lr, r3
	stm	r2, {r1, lr}
	add	r0, r0, ip
	pop	{r4, r5, r6, pc}
.L91:
	ldr	r2, [r3, #8]
	cmp	r1, r2
	movne	r5, r3
	mvnne	r4, #0
	bne	.L65
	ldr	r2, [r3, #16]
	cmp	r1, r2
	movne	r5, r3
	bne	.L89
.L90:
	mov	r2, r3
	b	.L76
.L86:
	cmn	r4, #1
	moveq	r2, r5
	b	.L76
.L92:
	ldr	r2, [r3, #16]
	cmp	r1, r2
	beq	.L79
.L89:
	mvn	ip, #0
	b	.L69
.L67:
	cmp	r1, r4
	add	r5, r3, #8
	bne	.L68
	cmn	r2, #1
	beq	.L93
	ldr	r2, [r3, #16]
	cmp	r1, r2
	addne	r2, r3, #16
	mvnne	r4, #0
	bne	.L73
.L79:
	mov	r2, r5
	b	.L76
.L93:
	ldr	r4, [r3, #16]
	cmp	r1, r4
	movne	r4, r2
	movne	r5, r3
	addne	r2, r3, #16
	bne	.L73
	b	.L90
	.size	bc_commit, .-bc_commit
	.align	2
	.global	bc_link
	.syntax unified
	.arm
	.type	bc_link, %function
bc_link:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	ip, [r0, #8]
	push	{r4, r5, r6, r7, r8, r9, lr}
	sub	r7, r3, ip
	ldr	lr, [r0, #24]
	ldr	r4, [r0, #48]
	lsr	r7, r7, lr
	ldr	r8, [r0, #28]
	ldr	r5, [r0, #52]
	lsl	r9, r7, r4
	add	r7, r8, r7, lsl r4
	ldr	r6, [r9, r8]
	cmp	r5, r6
	bls	.L103
	sub	ip, r1, ip
	ldr	r0, [r0, #32]
	lsl	r5, r2, #24
	cmp	r6, #0
	lsr	lr, ip, lr
	and	r5, r5, #117440512
	orr	r5, r5, ip, lsr #2
	ldrb	r0, [r0, lr]	@ zero_extendqisi2
	orr	r5, r5, r0, lsl #27
	beq	.L96
	add	ip, r7, #4
	mov	r0, #1
	b	.L97
.L99:
	cmp	r6, r0
	mov	r0, r4
	beq	.L98
.L97:
	ldr	lr, [ip]
	add	r4, r0, #1
	add	ip, ip, #4
	cmp	lr, r5
	bne	.L99
.L98:
	cmp	r6, r0
	bcc	.L96
.L100:
	sub	r0, r3, r1
	sub	r0, r0, #8
	ubfx	r0, r0, #2, #24
	orr	r0, r0, #-369098752
	str	r0, [r1]
	.syntax divided
@ 11 "platform/armv7.h" 1
	mcr p15, 0, r1, c7, c11, 1
@ 0 "" 2
@ 14 "platform/armv7.h" 1
	mcr p15, 0, r1, c7, c5, 1
@ 0 "" 2
	.arm
	.syntax unified
	tst	r2, #4
	beq	.L101
	and	r2, r2, #3
	cmp	r2, #1
	movne	r2, #12
	moveq	r2, #4
	ldr	r2, [r1, r2]
	cmp	r2, #0
	beq	.L101
	ldr	r1, [r2]
	sub	r3, r3, #8
	sub	r3, r3, r2
	and	r1, r1, #-16777216
	ubfx	r3, r3, #2, #24
	orr	r3, r3, r1
	str	r3, [r2]
	.syntax divided
@ 11 "platform/armv7.h" 1
	mcr p15, 0, r2, c7, c11, 1
@ 0 "" 2
@ 14 "platform/armv7.h" 1
	mcr p15, 0, r2, c7, c5, 1
@ 0 "" 2
	.arm
	.syntax unified
.L101:
	.syntax divided
@ 20 "platform/armv7.h" 1
	dsb
@ 0 "" 2
	.arm
	.syntax unified
	mov	r3, #0
	.syntax divided
@ 17 "platform/armv7.h" 1
	mcr p15, 0, r3, c7, c5, 6
@ 0 "" 2
@ 20 "platform/armv7.h" 1
	dsb
@ 0 "" 2
@ 23 "platform/armv7.h" 1
	isb
@ 0 "" 2
	.arm
	.syntax unified
	mov	r0, #1
	pop	{r4, r5, r6, r7, r8, r9, pc}
.L96:
	add	r6, r6, #1
	str	r6, [r9, r8]
	str	r5, [r7, r6, lsl #2]
	b	.L100
.L103:
	mov	r0, #0
	pop	{r4, r5, r6, r7, r8, r9, pc}
	.size	bc_link, .-bc_link
	.align	2
	.global	bc_flush
	.syntax unified
	.arm
	.type	bc_flush, %function
bc_flush:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r2, [r0, #4]
	mov	r1, #1
	push	{r4, lr}
	ldr	lr, [r0, #12]
	ldr	r3, [r0, #24]
	add	r2, lr, r2
	add	r2, r2, r1
	lsl	r1, r1, r3
	cmn	r2, #536870913
	bls	.L117
	ldr	r4, [r0, #20]
	ldr	r3, [r0, #16]
	add	r2, r4, #1
	lsls	r2, r2, #2
	addne	ip, r3, #32
	addne	ip, ip, r4, lsl #5
	movne	r2, #0
	beq	.L120
.L119:
	str	r2, [r3]
	add	r3, r3, #8
	str	r2, [r3, #-4]
	cmp	ip, r3
	bne	.L119
.L120:
	add	r2, r1, lr, lsl #1
	add	r2, r2, #1
.L117:
	mov	r3, #0
	rsb	r1, r1, #1
	mov	ip, r3
	add	r1, r1, r2
	stm	r0, {r1, r2}
.L121:
	ldr	r2, [r0, #48]
	ldr	r1, [r0, #28]
	lsl	r2, r3, r2
	add	r3, r3, #1
	str	ip, [r2, r1]
	ldr	r2, [r0, #12]
	ldr	r1, [r0, #24]
	cmp	r3, r2, lsr r1
	bls	.L121
	ldr	r3, [r0]
	pop	{r4, lr}
	and	r2, r2, r3
	lsr	r1, r2, r1
	b	turnover
	.size	bc_flush, .-bc_flush
	.ident	"GCC: (15:14.2.rel1-1) 14.2.1 20241119"
