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
        .file "pjit/slotfill.s"
	.text
	.align	2
	.syntax unified
	.arm
	.type	claim_line, %function
claim_line:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r6, r7, r8, r9, r10, fp, lr}
	lsl	r10, r0, #1
	ldr	r4, [r5, #-156]
	movw	r2, #65535
	sub	sp, sp, #8
	mov	r6, r1
	ldrh	r3, [r4, r10]
	cmp	r3, r2
	cmpne	r3, r1
	beq	.L13
	add	r9, r5, #1835008
	mov	r7, r5
	ldr	fp, [r9]
	ldr	r3, [r9, #4]
	cmp	fp, #0
	add	r3, r3, #1
	str	r3, [r9, #4]
	beq	.L13
	movw	lr, #4350
	movt	lr, 28
	add	lr, r5, lr
	movw	ip, #:lower16:pjit_cle_tags
	add	r8, lr, fp, lsl #1
	movt	ip, #:upper16:pjit_cle_tags
	mov	r1, lr
	mvn	r3, #0
	stm	sp, {r7, fp}
.L5:
	ldrh	r7, [r1, #2]!
	cmp	r8, r1
	add	r2, ip, r7, lsl #6
	lsl	fp, r7, #1
	strh	r3, [r4, fp]	@ movhi
	str	r3, [ip, r7, lsl #6]
	str	r3, [r2, #4]
	str	r3, [r2, #8]
	str	r3, [r2, #12]
	str	r3, [r2, #16]
	str	r3, [r2, #20]
	str	r3, [r2, #24]
	str	r3, [r2, #28]
	str	r3, [r2, #32]
	str	r3, [r2, #36]
	str	r3, [r2, #40]
	str	r3, [r2, #44]
	str	r3, [r2, #48]
	str	r3, [r2, #52]
	str	r3, [r2, #56]
	str	r3, [r2, #60]
	bne	.L5
	ldm	sp, {r7, fp}
	mov	r2, #0
.L6:
	ldrh	r3, [lr, #2]!
	add	r3, r7, r3
	cmp	r8, lr
	add	r3, r3, #1835008
	strb	r2, [r3, #256]
	bne	.L6
	ldr	r3, [r9, #8]
	str	r2, [r9]
	add	r3, r3, fp
	str	r3, [r9, #8]
	b	.L3
.L13:
	movw	ip, #:lower16:pjit_cle_tags
	movt	ip, #:upper16:pjit_cle_tags
.L3:
	add	r2, ip, r0, lsl #6
	mvn	r3, #0
	strh	r6, [r4, r10]	@ movhi
	str	r3, [ip, r0, lsl #6]
	str	r3, [r2, #4]
	str	r3, [r2, #8]
	str	r3, [r2, #12]
	str	r3, [r2, #16]
	str	r3, [r2, #20]
	str	r3, [r2, #24]
	str	r3, [r2, #28]
	str	r3, [r2, #32]
	str	r3, [r2, #36]
	str	r3, [r2, #40]
	str	r3, [r2, #44]
	str	r3, [r2, #48]
	str	r3, [r2, #52]
	str	r3, [r2, #56]
	str	r3, [r2, #60]
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r6, r7, r8, r9, r10, fp, pc}
	.size	claim_line, .-claim_line
	.align	2
	.syntax unified
	.arm
	.type	cle_validate, %function
cle_validate:
	@ args = 0, pretend = 0, frame = 48
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r6, r7, r8, r9, r10, fp, lr}
	movw	lr, #:lower16:pjit_cle_tags
	ldr	r9, [r5, #-2280]
	movt	lr, #:upper16:pjit_cle_tags
	ldr	r2, [r5, #-156]
	sub	sp, sp, #48
	sub	r0, r0, r9
	str	r1, [sp, #4]
	lsr	ip, r0, #6
	lsr	r3, r0, #11
	lsl	ip, ip, #1
	lsl	r3, r3, #1
	ldrh	r10, [r2, r3]
	ldrh	r3, [lr, ip]
	cmp	r3, r10
	beq	.L15
	bic	fp, r0, #63
	movw	r2, #:lower16:pjit_fill
	movt	r2, #:upper16:pjit_fill
	add	r3, fp, r9
	sub	r2, r2, #8
	sub	r1, r2, r3
	ubfx	r0, r1, #2, #8
	ubfx	r1, r1, #2, #24
	cmp	r0, #14
	orr	r1, r1, #-352321536
	bhi	.L18
	add	r0, r3, #4
	add	r8, r3, #40
	sub	r0, r2, r0
	add	r7, r3, #44
	ubfx	r0, r0, #2, #24
	add	r6, r3, #48
	orr	r0, r0, #-352321536
	str	r0, [sp, #12]
	add	r0, r3, #8
	add	r4, r3, #52
	sub	r0, r2, r0
	sub	r8, r2, r8
	ubfx	r0, r0, #2, #24
	sub	r7, r2, r7
	orr	r0, r0, #-352321536
	str	r0, [sp, #16]
	add	r0, r3, #12
	sub	r6, r2, r6
	sub	r0, r2, r0
	sub	r4, r2, r4
	ubfx	r0, r0, #2, #24
	ubfx	r8, r8, #2, #24
	orr	r0, r0, #-352321536
	str	r0, [sp, #8]
	add	r0, r3, #16
	ubfx	r7, r7, #2, #24
	sub	r0, r2, r0
	ubfx	r6, r6, #2, #24
	ubfx	r0, r0, #2, #24
	ubfx	r4, r4, #2, #24
	orr	r0, r0, #-352321536
	str	r0, [sp, #20]
	add	r0, r3, #20
	orr	r8, r8, #-352321536
	sub	r0, r2, r0
	orr	r7, r7, #-352321536
	ubfx	r0, r0, #2, #24
	orr	r6, r6, #-352321536
	orr	r0, r0, #-352321536
	str	r0, [sp, #24]
	add	r0, r3, #24
	orr	r4, r4, #-352321536
	sub	r0, r2, r0
	ubfx	r0, r0, #2, #24
	orr	r0, r0, #-352321536
	str	r0, [sp, #28]
	add	r0, r3, #28
	sub	r0, r2, r0
	ubfx	r0, r0, #2, #24
	orr	r0, r0, #-352321536
	str	r0, [sp, #32]
	add	r0, r3, #32
	sub	r0, r2, r0
	ubfx	r0, r0, #2, #24
	orr	r0, r0, #-352321536
	str	r0, [sp, #36]
	add	r0, r3, #36
	sub	r0, r2, r0
	ubfx	r0, r0, #2, #24
	orr	r0, r0, #-352321536
	str	r0, [sp, #40]
	add	r0, r3, #56
	sub	r0, r2, r0
	ubfx	r0, r0, #2, #24
	orr	r0, r0, #-352321536
	str	r0, [sp, #44]
	add	r0, r3, #60
	sub	r2, r2, r0
	ubfx	r2, r2, #2, #24
	orr	r2, r2, #-352321536
.L19:
	strh	r10, [lr, ip]	@ movhi
	ldr	ip, [sp, #4]
	ldr	r0, [sp, #44]
	cmp	ip, #0
	ldr	ip, [sp, #12]
	str	r8, [r3, #40]
	str	r7, [r3, #44]
	str	ip, [r3, #4]
	ldr	ip, [sp, #16]
	str	r6, [r3, #48]
	str	r4, [r3, #52]
	str	ip, [r3, #8]
	ldr	ip, [sp, #8]
	str	r0, [r3, #56]
	str	r2, [r3, #60]
	str	ip, [r3, #12]
	ldr	ip, [sp, #20]
	str	ip, [r3, #16]
	ldr	ip, [sp, #24]
	str	ip, [r3, #20]
	ldr	ip, [sp, #28]
	str	ip, [r3, #24]
	ldr	ip, [sp, #32]
	str	ip, [r3, #28]
	ldr	ip, [sp, #36]
	str	ip, [r3, #32]
	ldr	ip, [sp, #40]
	str	ip, [r3, #36]
	str	r1, [fp, r9]
	beq	.L15
	add	r1, r3, #64
	bic	r3, r3, #63
	cmp	r1, r3
	movhi	r2, r3
	bls	.L33
.L21:
	.syntax divided
@ 11 "platform/armv7.h" 1
	mcr p15, 0, r2, c7, c11, 1
@ 0 "" 2
	.arm
	.syntax unified
	add	r2, r2, #64
	cmp	r1, r2
	bhi	.L21
	.syntax divided
@ 20 "platform/armv7.h" 1
	dsb
@ 0 "" 2
	.arm
	.syntax unified
.L23:
	.syntax divided
@ 14 "platform/armv7.h" 1
	mcr p15, 0, r3, c7, c5, 1
@ 0 "" 2
	.arm
	.syntax unified
	add	r3, r3, #64
	cmp	r1, r3
	bhi	.L23
.L22:
	.syntax divided
@ 20 "platform/armv7.h" 1
	dsb
@ 0 "" 2
@ 23 "platform/armv7.h" 1
	isb
@ 0 "" 2
	.arm
	.syntax unified
.L15:
	add	sp, sp, #48
	@ sp needed
	pop	{r4, r6, r7, r8, r9, r10, fp, pc}
.L18:
	sub	r2, r1, #1
	sub	r8, r1, #10
	str	r2, [sp, #12]
	sub	r7, r1, #11
	sub	r2, r1, #2
	sub	r6, r1, #12
	str	r2, [sp, #16]
	sub	r4, r1, #13
	sub	r2, r1, #3
	str	r2, [sp, #8]
	sub	r2, r1, #4
	str	r2, [sp, #20]
	sub	r2, r1, #5
	str	r2, [sp, #24]
	sub	r2, r1, #6
	str	r2, [sp, #28]
	sub	r2, r1, #7
	str	r2, [sp, #32]
	sub	r2, r1, #8
	str	r2, [sp, #36]
	sub	r2, r1, #9
	str	r2, [sp, #40]
	sub	r2, r1, #14
	str	r2, [sp, #44]
	sub	r2, r1, #15
	b	.L19
.L33:
	.syntax divided
@ 20 "platform/armv7.h" 1
	dsb
@ 0 "" 2
	.arm
	.syntax unified
	b	.L22
	.size	cle_validate, .-cle_validate
	.align	2
	.syntax unified
	.arm
	.type	overflow, %function
overflow:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	cmp	r0, r1
	push	{r4, lr}
	movwcc	r4, #:lower16:pjit_fill
	movtcc	r4, #:upper16:pjit_fill
	movcc	lr, r0
	subcc	r4, r4, #8
	bcs	.L39
.L38:
	sub	ip, r4, lr
	ubfx	ip, ip, #2, #24
	orr	ip, ip, #-352321536
	str	ip, [lr], #4
	cmp	r1, lr
	bhi	.L38
.L39:
	bic	r0, r0, #63
	cmp	r1, r0
	movhi	ip, r0
	bls	.L51
.L36:
	.syntax divided
@ 11 "platform/armv7.h" 1
	mcr p15, 0, ip, c7, c11, 1
@ 0 "" 2
	.arm
	.syntax unified
	add	ip, ip, #64
	cmp	r1, ip
	bhi	.L36
	.syntax divided
@ 20 "platform/armv7.h" 1
	dsb
@ 0 "" 2
	.arm
	.syntax unified
.L41:
	.syntax divided
@ 14 "platform/armv7.h" 1
	mcr p15, 0, r0, c7, c5, 1
@ 0 "" 2
	.arm
	.syntax unified
	add	r0, r0, #64
	cmp	r1, r0
	bhi	.L41
.L40:
	.syntax divided
@ 20 "platform/armv7.h" 1
	dsb
@ 0 "" 2
@ 23 "platform/armv7.h" 1
	isb
@ 0 "" 2
	.arm
	.syntax unified
	movw	r1, #:lower16:pjit_place
	movt	r1, #:upper16:pjit_place
	mov	r0, #1
	str	r0, [r5, #-2248]
	mov	r0, #288
	movt	r0, 61184
	str	r0, [r2]
	ldr	r2, [r1, #4]
	str	r3, [r1, #8]
	add	r3, r2, #1
	str	r3, [r1, #4]
	pop	{r4, pc}
.L51:
	.syntax divided
@ 20 "platform/armv7.h" 1
	dsb
@ 0 "" 2
	.arm
	.syntax unified
	b	.L40
	.size	overflow, .-overflow
	.align	2
	.syntax unified
	.arm
	.type	fill_link, %function
fill_link:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	lsr	r3, r0, #20
	ldr	ip, [r5, #-2240]
	lsl	r3, r3, #1
	ldrh	ip, [ip, r3]
	cmp	ip, #0
	beq	.L77
	push	{r4, r6, r7, r8, r9, r10, fp, lr}
	ands	r7, r0, #1
	mov	r4, r0
	bne	.L55
	ldrh	r0, [r0]
	movw	ip, #20217
	rev16	r0, r0
	cmp	r0, ip
	beq	.L55
	ubfx	r6, r1, #9, #10
	mov	r8, r5
	add	r9, r5, r6
	add	r1, r9, #1835008
	ldrb	r1, [r1, #256]	@ zero_extendqisi2
	cmp	r1, #0
	beq	.L78
	ubfx	r0, r4, #9, #10
	ldr	lr, [r5, #-156]
	lsr	r1, r4, #19
	lsl	ip, r0, #1
	ldrh	lr, [lr, ip]
	cmp	r1, lr
	addeq	ip, r5, #1835008
	beq	.L59
.L60:
	movw	ip, #65535
	cmp	lr, ip
	bne	.L55
	cmp	r2, #0
	bne	.L62
	ldr	r2, [r8, #-2236]
	cmp	r2, #0
	beq	.L58
	ldr	ip, [r8, #-2240]
	ldrh	r3, [ip, r3]
	cmp	r3, #0
	beq	.L58
	sub	r3, r3, #1
	ubfx	ip, r4, #0, #20
	orr	r3, ip, r3, lsl #20
	ubfx	ip, r3, #7, #5
	lsr	r3, r3, #12
	ldr	r3, [r2, r3, lsl #2]
	lsr	r3, r3, ip
	tst	r3, #1
	beq	.L55
.L58:
	bl	claim_line
	add	r3, r9, #1835008
	add	ip, r8, #1835008
	mov	r7, #2
	ldrb	r3, [r3, #256]	@ zero_extendqisi2
	cmp	r3, #0
	bne	.L59
	ldr	r10, [ip]
.L61:
	movw	r3, #3348
	movt	r3, 14
	add	r3, r10, r3
	sub	r2, r8, #2336
	add	r9, r9, #1835008
	sub	r2, r2, #8
	lsl	r3, r3, #1
	add	r10, r10, #1
	mov	r1, #1
	strb	r1, [r9, #256]
	str	r10, [ip]
	strh	r6, [r2, r3]	@ movhi
.L59:
	ldr	r0, [r8, #-2280]
	movw	r3, #65532
	movt	r3, 31
	mov	r1, #1
	and	r3, r3, r4, lsl #2
	add	r4, r0, r3
	ldr	r3, [ip, #12]
	mov	r0, r4
	add	r3, r3, r1
	str	r3, [ip, #12]
	bl	cle_validate
	orr	r0, r4, r7
	pop	{r4, r6, r7, r8, r9, r10, fp, pc}
.L55:
	mov	r0, #0
	pop	{r4, r6, r7, r8, r9, r10, fp, pc}
.L77:
	mov	r0, #0
	bx	lr
.L78:
	add	ip, r5, #1835008
	ldr	r10, [ip]
	cmp	r10, #63
	bhi	.L55
	ubfx	r0, r4, #9, #10
	ldr	fp, [r5, #-156]
	lsr	r1, r4, #19
	lsl	lr, r0, #1
	ldrh	lr, [fp, lr]
	cmp	r1, lr
	bne	.L60
	b	.L61
.L62:
	mov	r0, r2
	pop	{r4, r6, r7, r8, r9, r10, fp, pc}
	.size	fill_link, .-fill_link
	.align	2
	.global	pjit_fill_c
	.syntax unified
	.arm
	.type	pjit_fill_c, %function
pjit_fill_c:
	@ Volatile: function does not return.
	@ args = 0, pretend = 0, frame = 88
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r7, fp, lr}
	cmp	r1, #2
	sub	sp, sp, #92
	str	r0, [sp, #4]
	beq	.L685
	cmp	r1, #0
	bne	.L81
.L82:
	ldr	r3, [sp, #4]
	add	r0, r3, #64
	bic	r0, r0, #63
	eor	r1, r0, r3
	lsrs	r1, r1, #11
	beq	.L686
.L83:
	ldr	r1, [sp, #4]
	ldr	r3, [r5, #-2280]
	ldr	r0, [r5, #-156]
	sub	r3, r1, r3
	lsr	r1, r3, #11
	lsl	r1, r1, #1
	ldrh	ip, [r0, r1]
	lsr	r0, r3, #2
	ldr	r1, [r5, #-2244]
	cmp	r1, #0
	orr	r8, r0, ip, lsl #19
	bic	ip, r8, #1
	str	ip, [sp, #24]
	beq	.L85
	lsr	r2, ip, #20
	ldr	r0, [r5, #-2240]
	lsl	r2, r2, #1
	ldrh	r2, [r2, r0]
	cmp	r2, #0
	bne	.L687
.L85:
	ubfx	r7, r3, #3, #8
	ldr	r10, [sp, #4]
	orr	r3, r7, #7
	mov	r2, #0
	add	r3, r3, #1
	str	r3, [sp, #32]
	movw	r3, #:lower16:.LANCHOR0
	movt	r3, #:upper16:.LANCHOR0
	str	r3, [sp, #28]
	movw	r3, #:lower16:pjit_place
	movt	r3, #:upper16:pjit_place
	str	r3, [sp, #36]
	ldr	r3, [sp, #24]
	mov	fp, #61440
	movt	fp, 58144
	mov	r9, r2
	str	r2, [sp, #12]
	str	r3, [sp, #8]
	str	r2, [sp, #16]
	str	r8, [sp, #40]
.L327:
	sub	r3, r9, #19968
	sub	r3, r3, #115
	cmp	r3, #4
	bhi	.L87
	tst	r9, #1
	bne	.L674
.L89:
	ldr	r1, [sp, #32]
	cmp	r7, #255
	cmpne	r1, r7
	bls	.L674
	ldr	r4, [sp, #8]
	mov	r2, r5
	ldrh	r9, [r4], #2
	rev16	r9, r9
	add	r3, r5, r9
	add	r3, r3, #1048576
	ldrb	r6, [r3]	@ zero_extendqisi2
	ldr	r3, [sp, #28]
	ldrb	r8, [r3, r6]	@ zero_extendqisi2
	add	r7, r7, r8
	cmp	r7, #255
	bhi	.L674
	cmp	r1, r7
	bcs	.L90
	ldr	r3, [sp, #4]
	cmp	r3, r10
	bne	.L674
	mov	r3, #1
	str	r3, [sp, #16]
	bic	r3, r9, #64
	movw	r1, #20152
	cmp	r3, r1
	bne	.L92
.L699:
	ldrh	r0, [r4]
	mov	r3, #2
	str	r3, [sp, #20]
	revsh	r0, r0
.L93:
	ldr	r2, [sp, #12]
	ldr	r1, [sp, #24]
	bl	fill_link
	cmp	r0, #1
	beq	.L674
	bic	r2, r0, #2
	ldr	r3, [sp, #12]
	cmp	r2, #1
	ubfx	r0, r0, #1, #1
	orr	r3, r3, r0
	str	r3, [sp, #12]
	beq	.L674
	cmp	r2, #0
	bne	.L648
.L679:
	lsl	r3, r8, #3
	str	r3, [sp, #20]
.L101:
	lsrs	lr, r6, #4
	lsl	r1, r9, #2
	and	r6, r6, #15
	str	r1, [sp, #48]
	moveq	r3, r10
	streq	r4, [sp, #8]
	beq	.L218
	cmp	lr, #1
	beq	.L688
	cmp	lr, #2
	beq	.L689
	cmp	lr, #3
	beq	.L690
	cmp	lr, #4
	beq	.L691
	cmp	lr, #5
	beq	.L692
	cmp	lr, #6
	strne	r4, [sp, #8]
	movne	r3, r10
	movne	lr, #0
	bne	.L218
	ldrh	r2, [r4]
	ldr	r3, [sp, #8]
	revsh	r2, r2
	sub	r2, r2, #2
	add	r3, r3, #4
	str	r3, [sp, #8]
.L681:
	lsr	r0, r2, #16
	ubfx	ip, r2, #0, #12
	lsl	r2, r2, #4
	mov	r3, r10
	and	r2, r2, #983040
	mov	r1, #4096
	orr	r2, r2, ip
	movt	r1, 58176
	orr	r2, r2, #-486539264
	mov	lr, #0
	orr	r2, r2, #4096
	str	r2, [r3], #8
	lsl	r2, r0, #4
	ubfx	r0, r0, #0, #12
	and	r2, r2, #983040
	orr	r2, r2, r0
	orr	r1, r2, r1
	str	r1, [r10, #4]
.L218:
	cmp	r6, #0
	bne	.L693
.L237:
	add	r0, r5, r9
	ldr	r1, [sp, #20]
	add	r2, r0, #1900544
	str	r5, [sp, #44]
	add	r2, r2, #12544
	add	r6, r10, r1
	ldrb	r4, [r2]	@ zero_extendqisi2
	lsl	r2, r9, #4
	add	ip, r5, r2
	tst	r4, #128
	bne	.L694
	cmp	r4, #0
	bne	.L695
	ldr	r1, [sp, #48]
	ldr	r2, [sp, #44]
	ldr	r2, [r2, r1, lsl #2]
	str	r2, [sp, #48]
	and	r2, r2, #251658240
	cmp	r2, #251658240
	beq	.L696
.L294:
	ldr	r2, [sp, #48]
	cmp	lr, #0
	add	ip, r3, #4
	movw	r4, #20112
	moveq	lr, r2
	bic	r2, r9, #7
	str	lr, [r3]
	movw	lr, #20136
	cmp	r2, lr
	cmpne	r2, r4
	mov	r2, ip
	bne	.L299
	sub	lr, r6, ip
	cmp	lr, #11
	subhi	r1, r6, #12
	movhi	r0, #61440
	movthi	r0, 58144
	bls	.L299
	b	.L300
.L301:
	str	r0, [r2], #4
.L300:
	cmp	r1, r2
	bhi	.L301
	ldr	lr, [sp, #8]
	sub	r2, r6, #13
	sub	r2, r2, r3
	add	r3, r3, #1
	bic	r4, r2, #3
	cmp	r1, r3
	lsr	r2, lr, #16
	movw	r3, #:lower16:pjit_jsr_ind
	movcc	r4, #0
	movt	r3, #:upper16:pjit_jsr_ind
	lsl	r0, r2, #4
	add	r1, ip, r4
	and	r0, r0, #983040
	ubfx	r2, r2, #0, #12
	sub	r3, r3, r1
	orr	r2, r0, r2
	lsl	r0, lr, #4
	sub	r3, r3, #16
	and	r0, r0, #983040
	ubfx	lr, lr, #0, #12
	ubfx	r3, r3, #2, #24
	orr	r2, r2, #-486539264
	orr	r0, r0, lr
	orr	r3, r3, #-352321536
	orr	r2, r2, #4194304
	orr	r0, r0, #-486539264
	str	r0, [ip, r4]
	strd	r2, [r1, #4]
	add	r1, r1, #12
	b	.L97
.L87:
	bic	r3, r9, #63
	movw	r2, #20160
	cmp	r3, r2
	beq	.L674
	lsr	r9, r9, #8
	cmp	r9, #96
	bne	.L89
.L674:
	ldr	r3, [sp, #4]
	ldr	r8, [sp, #40]
	bic	r0, r3, #63
	add	r2, r0, #64
	eor	r3, r0, r2
	lsrs	r3, r3, #11
	mov	r3, r2
	addeq	r3, r0, #128
	cmp	r10, r3
	movcs	r3, r10
	cmp	r0, r3
	movcc	r1, r0
	bcs	.L697
.L329:
	.syntax divided
@ 11 "platform/armv7.h" 1
	mcr p15, 0, r1, c7, c11, 1
@ 0 "" 2
	.arm
	.syntax unified
	add	r1, r1, #64
	cmp	r3, r1
	bhi	.L329
	.syntax divided
@ 20 "platform/armv7.h" 1
	dsb
@ 0 "" 2
	.arm
	.syntax unified
	b	.L331
.L698:
	add	r2, r2, #64
.L331:
	.syntax divided
@ 14 "platform/armv7.h" 1
	mcr p15, 0, r0, c7, c5, 1
@ 0 "" 2
	.arm
	.syntax unified
	cmp	r3, r2
	mov	r0, r2
	bhi	.L698
.L330:
	.syntax divided
@ 20 "platform/armv7.h" 1
	dsb
@ 0 "" 2
@ 23 "platform/armv7.h" 1
	isb
@ 0 "" 2
	.arm
	.syntax unified
	ldr	r3, [sp, #16]
	cmp	r3, #0
	orreq	r3, r8, #1
	streq	r3, [sp, #4]
	ldr	r0, [sp, #4]
	bl	pjit_fill_done
.L90:
	ldr	r3, [sp, #16]
	ldr	r1, [sp, #4]
	cmp	r10, r1
	orreq	r3, r3, #1
	str	r3, [sp, #16]
	bic	r3, r9, #64
	movw	r1, #20152
	cmp	r3, r1
	beq	.L699
.L92:
	movw	r1, #20153
	cmp	r3, r1
	bne	.L94
	ldr	r3, [sp, #8]
	ldrh	r0, [r4]
	ldrh	r3, [r3, #4]
	rev	r0, r0
	rev16	r3, r3
	orr	r0, r0, r3
	mov	r3, #4
	str	r3, [sp, #20]
	b	.L93
.L94:
	cmp	r9, #24832
	beq	.L700
	movw	r3, #20085
	cmp	r9, r3
	beq	.L701
.L96:
	and	r3, r9, #61440
	cmp	r3, #24576
	bne	.L107
	and	r3, r9, #3840
	cmp	r3, #256
	beq	.L111
	ands	r3, r9, #255
	str	r3, [sp, #20]
	sxtbne	r3, r9
	ldrheq	r3, [r4]
	revsheq	r3, r3
	add	r0, r4, r3
	tst	r0, #1
	bne	.L111
	ldr	r2, [sp, #8]
	eor	r2, r2, r0
	lsrs	r2, r2, #9
	beq	.L112
	ldr	r2, [sp, #12]
	ldr	r1, [sp, #24]
	bl	fill_link
	cmp	r0, #1
	mov	r3, r0
	beq	.L674
	bic	r0, r0, #2
	ldr	r2, [sp, #12]
	cmp	r0, #1
	ubfx	r3, r3, #1, #1
	orr	r3, r2, r3
	str	r3, [sp, #12]
	beq	.L674
	cmp	r0, #0
	ubfxne	r1, r9, #8, #4
	beq	.L111
.L115:
	sub	r3, r0, r10
	cmp	r1, #2
	sub	r3, r3, #8
	ubfx	r3, r3, #2, #24
	sub	r2, r3, #1
	bic	r2, r2, #-16777216
	beq	.L702
	cmp	r1, #3
	beq	.L703
	ldr	r2, [sp, #28]
	add	r1, r2, r1
	ldrb	r2, [r1, #128]	@ zero_extendqisi2
	mov	r1, r10
	orr	r3, r3, r2, lsl #28
	orr	r3, r3, #167772160
	str	r3, [r1], #8
	mov	r3, #61440
	movt	r3, 58144
	str	r3, [r10, #4]
.L118:
	ldr	r3, [sp, #20]
	cmp	r3, #0
	bne	.L372
	ldr	r3, [sp, #8]
	add	r3, r3, #4
	str	r3, [sp, #8]
	lsl	r3, r8, #3
	str	r3, [sp, #20]
	b	.L97
.L648:
	lsr	r3, r9, #8
	cmp	r3, #97
	ldr	r3, [sp, #20]
	add	r4, r4, r3
	beq	.L102
	tst	r9, #64
	bne	.L103
.L102:
	lsr	r1, r4, #16
	lsl	lr, r8, #3
	sub	ip, lr, #4
	lsl	r0, r4, #4
	lsl	r3, r1, #4
	ubfx	r1, r1, #0, #12
	and	r3, r3, #983040
	add	ip, r10, ip
	orr	r3, r3, r1
	add	r1, r10, #12
	orr	r3, r3, #-486539264
	and	r0, r0, #983040
	orr	r3, r3, #4194304
	cmp	r1, ip
	str	r3, [r10, #4]
	ubfx	r3, r4, #0, #12
	orr	r0, r0, r3
	str	lr, [sp, #20]
	orr	r0, r0, #-486539264
	mov	r3, #4
	str	r0, [r10]
	movt	r3, 58669
	str	r3, [r10, #8]
	bcs	.L104
	sub	lr, lr, #17
	mov	r0, #61440
	movt	r0, 58144
	mov	r3, r1
	lsr	ip, lr, #2
	add	ip, ip, #1
	lsr	ip, ip, #1
	add	ip, r1, ip, lsl #3
.L105:
	str	r0, [r3]
	add	r3, r3, #8
	str	r0, [r3, #-4]
	cmp	r3, ip
	bne	.L105
	add	r1, r1, #4
	bic	lr, lr, #3
	add	r1, r1, lr
.L104:
	sub	r3, r2, #8
	sub	r3, r3, r1
	add	r1, r1, #4
	ubfx	r3, r3, #2, #24
	orr	r3, r3, #-352321536
	str	r3, [r1, #-4]
.L683:
	str	r4, [sp, #8]
.L97:
	ldr	r3, [sp, #20]
	add	r4, r10, r3
	cmp	r4, r1
	bcc	.L704
	ldr	r2, [sp, #36]
	ldr	r3, [r2]
	add	r3, r3, #1
	str	r3, [r2]
.L320:
	cmp	r4, r1
	movls	r10, r1
	bls	.L327
	sub	r4, r4, #1
	mov	r10, r1
	sub	r4, r4, r1
	cmp	r4, #3
	lsr	r0, r4, #2
	add	r0, r0, #1
	bls	.L321
	lsr	r2, r0, #1
	mov	r3, r1
	add	r2, r1, r2, lsl #3
.L322:
	str	fp, [r3]
	add	r3, r3, #8
	str	fp, [r3, #-4]
	cmp	r3, r2
	bne	.L322
	tst	r0, #1
	beq	.L325
	bic	r0, r0, #1
	add	r1, r1, r0, lsl #2
.L321:
	str	fp, [r1]
.L325:
	add	r10, r10, #4
	bic	r4, r4, #3
	add	r10, r10, r4
	b	.L327
.L693:
	cmp	r6, #1
	beq	.L705
	cmp	r6, #2
	beq	.L706
	cmp	r6, #3
	beq	.L707
	cmp	r6, #4
	beq	.L708
	cmp	r6, #5
	beq	.L709
	cmp	r6, #6
	bne	.L237
	ldr	r1, [sp, #8]
	mov	r4, r3
	ldrh	r2, [r1], #2
	revsh	r2, r2
	sub	r2, r2, #2
	str	r1, [sp, #8]
	ubfx	ip, r2, #0, #12
	mov	r1, #8192
	lsr	r0, r2, #16
	lsl	r2, r2, #4
	and	r2, r2, #983040
	movt	r1, 58176
	orr	r2, r2, ip
	orr	r2, r2, #-486539264
	orr	r2, r2, #8192
	str	r2, [r4], #8
	lsl	r2, r0, #4
	ubfx	r0, r0, #0, #12
	and	r2, r2, #983040
	orr	r2, r2, r0
	orr	r1, r2, r1
	str	r1, [r3, #4]
	mov	r3, r4
	b	.L237
.L687:
	sub	r0, r2, #1
	bic	r2, r8, #-67108863
	bic	r2, r2, #66060288
	mov	lr, #3
	orr	r2, r2, r0, lsl #20
	ubfx	ip, r2, #4, #5
	lsr	r2, r2, #9
	cmp	ip, #31
	ldr	r0, [r1, r2, lsl #2]
	orr	r0, r0, lr, lsl ip
	str	r0, [r1, r2, lsl #2]
	add	r1, r1, r2, lsl #2
	ldreq	r2, [r1, #4]
	orreq	r2, r2, #1
	streq	r2, [r1, #4]
	b	.L85
.L700:
	ldrh	r0, [r4]
	mov	r3, #2
	str	r3, [sp, #20]
	revsh	r0, r0
	add	r0, r0, r4
	b	.L93
.L299:
	add	r0, r0, #1769472
	ldr	r1, [sp, #44]
	ldrb	lr, [r0]	@ zero_extendqisi2
	movw	r0, #33940
	movt	r0, 8
	sub	r4, r1, #2336
	add	r0, r9, r0
	sub	r4, r4, #8
	ldr	r8, [r1, #-2268]
	cmp	lr, #0
	lsl	r0, r0, #1
	ldrh	r4, [r4, r0]
	lsr	r4, r4, #2
	add	r0, r8, r4, lsl #3
	beq	.L302
	sub	r1, lr, #1
	sub	lr, r6, ip
	cmp	r1, lr, asr #2
	mov	lr, r1
	suble	r0, r0, r3
	ble	.L303
.L302:
	ldr	lr, [r0, #4]
	mov	r1, #240
	movt	r1, 59376
	cmp	lr, r1
	beq	.L305
	ldr	r1, [sp, #20]
	sub	r1, r1, #8
	add	r1, r10, r1
	cmp	ip, r1
	bcs	.L306
	sub	r1, r1, #5
	sub	r1, r1, r3
	cmp	r1, #3
	lsr	r4, r1, #2
	add	r4, r4, #1
	bls	.L401
	lsr	lr, r4, #1
	mov	r2, #61440
	movt	r2, 58144
	mov	r3, ip
	add	lr, ip, lr, lsl #3
.L308:
	str	r2, [r3]
	add	r3, r3, #8
	str	r2, [r3, #-4]
	cmp	r3, lr
	bne	.L308
	tst	r4, #1
	beq	.L309
	bic	r3, r4, #1
	add	r3, ip, r3, lsl #2
.L307:
	mov	r2, #61440
	movt	r2, 58144
	str	r2, [r3]
.L309:
	add	ip, ip, #4
	bic	r1, r1, #3
	add	r2, ip, r1
.L306:
	sub	r3, r0, #8
	add	r1, r2, #4
	sub	r3, r3, r2
	cmp	r1, r6
	ubfx	r3, r3, #2, #24
	orr	r3, r3, #-352321536
	str	r3, [r2]
	bcs	.L97
	sub	r3, r6, #5
	sub	r2, r3, r2
	cmp	r2, #3
	lsr	lr, r2, #2
	add	lr, lr, #1
	bls	.L402
	lsr	ip, lr, #1
	mov	r0, #61440
	movt	r0, 58144
	mov	r3, r1
	add	ip, r1, ip, lsl #3
.L311:
	str	r0, [r3]
	add	r3, r3, #8
	str	r0, [r3, #-4]
	cmp	ip, r3
	bne	.L311
	tst	lr, #1
	beq	.L313
	bic	r3, lr, #1
	add	r3, r1, r3, lsl #2
.L310:
	mov	r0, #61440
	movt	r0, 58144
	str	r0, [r3]
.L313:
	add	r1, r1, #4
	bic	r2, r2, #3
	add	r1, r1, r2
	b	.L97
.L704:
	mov	r3, r9
	mov	r2, r10
	mov	r0, r4
	bl	overflow
	add	r1, r10, #4
	b	.L320
.L686:
	bl	cle_validate
	b	.L83
.L685:
	lsr	r1, r0, #19
	mov	r4, r0
	ubfx	r0, r0, #9, #10
	bl	claim_line
	movw	r3, #65532
	movt	r3, 31
	and	r3, r3, r4, lsl #2
	ldr	r2, [r5, #-2280]
	add	r3, r2, r3
	str	r3, [sp, #4]
.L81:
	ldr	r0, [sp, #4]
	mov	r1, #0
	bl	cle_validate
	b	.L82
.L695:
	cmp	lr, #0
	mov	r8, r3
	ldreq	lr, [sp, #48]
	ldreq	r1, [sp, #44]
	ldreq	lr, [r1, lr, lsl #2]
	cmp	r4, #1
	str	lr, [r8], #4
	beq	.L277
	sub	r1, r4, #2
	cmp	r1, #6
	bls	.L399
	ldr	lr, [sp, #44]
	add	r1, r2, #8
	add	r1, lr, r1
	cmp	r8, r1
	beq	.L399
	sub	r4, r4, #1
	add	r3, r2, #4
	add	r3, lr, r3
	mov	r2, r8
	lsr	r1, r4, #1
	str	r0, [sp, #48]
	add	lr, r3, r1, lsl #3
.L279:
	ldrd	r0, [r3]
	add	r3, r3, #8
	cmp	r3, lr
	strd	r0, [r2]
	add	r2, r2, #8
	bne	.L279
	tst	r4, #1
	ldr	r0, [sp, #48]
	bicne	r3, r4, #1
	addne	ip, ip, r3, lsl #2
	ldrne	r2, [ip, #4]
	strne	r2, [r8, r3, lsl #2]
.L282:
	add	r8, r8, r4, lsl #2
.L277:
	ldr	r1, [sp, #44]
	add	r0, r0, #1769472
	movw	r2, #33940
	movt	r2, 8
	add	r2, r9, r2
	ldrb	r3, [r0]	@ zero_extendqisi2
	sub	r0, r1, #2336
	ldr	ip, [r1, #-2268]
	lsl	r2, r2, #1
	sub	r0, r0, #8
	cmp	r3, #0
	ldrh	r0, [r0, r2]
	lsr	r0, r0, #2
	add	r2, ip, r0, lsl #3
	beq	.L283
	sub	r1, r6, r8
	sub	r3, r3, #1
	cmp	r3, r1, asr #2
	mov	r1, r3
	ble	.L710
.L283:
	ldr	r1, [r2, #4]
	mov	r3, #240
	movt	r3, 59376
	cmp	r1, r3
	beq	.L286
	ldr	r3, [sp, #20]
	sub	r1, r3, #8
	add	r1, r10, r1
	cmp	r1, r8
	bls	.L287
	mov	r0, #61440
	movt	r0, 58144
	mov	r3, r8
.L288:
	str	r0, [r3], #4
	cmp	r1, r3
	bhi	.L288
	sub	r3, r1, #1
	add	lr, r8, #4
	sub	r3, r3, r8
	bic	r3, r3, #3
	add	r8, r3, lr
.L287:
	sub	r3, r2, #8
	add	r1, r8, #4
	sub	r3, r3, r8
	cmp	r1, r6
	ubfx	r3, r3, #2, #24
	orr	r3, r3, #-352321536
	str	r3, [r8]
	bcs	.L97
	mov	r2, #61440
	movt	r2, 58144
	mov	r3, r1
.L289:
	str	r2, [r3], #4
	cmp	r3, r6
	bcc	.L289
	sub	r3, r6, #5
	add	r1, r1, #4
	sub	r3, r3, r8
	bic	r3, r3, #3
	add	r1, r3, r1
	b	.L97
.L688:
	add	r3, r5, r9
	add	r3, r3, #1835008
	add	r3, r3, #12544
	ldrb	r3, [r3]	@ zero_extendqisi2
	tst	r3, #1
	beq	.L220
	ldr	r3, [r5, r1, lsl #2]
	and	r2, r3, #15
	cmp	r2, #1
	bne	.L220
	ldrh	r2, [r4]
	and	r1, r3, #234881024
	cmp	r1, #100663296
	revsh	ip, r2
	eor	r2, ip, ip, asr #31
	sub	r2, r2, ip, asr #31
	uxth	r2, r2
	beq	.L711
	mov	r1, #3984
	movt	r1, 3648
	and	r1, r1, r3
	cmp	r1, #144
	bne	.L220
	tst	r3, #96
	beq	.L220
	and	r1, r3, #18874368
	cmp	r2, #255
	cmpls	r1, #16777216
	bne	.L220
	lsl	r1, r2, #4
	movw	r0, #61680
	movt	r0, 65343
	and	r1, r1, #3840
	and	r0, r0, r3
	and	r2, r2, #15
	orr	r1, r1, r0
	orr	r1, r1, r2
	orr	lr, r1, #4194304
.L222:
	ldr	r3, [sp, #8]
	cmp	ip, #0
	orrge	lr, lr, #8388608
	add	r3, r3, #4
	str	r3, [sp, #8]
	mov	r3, r10
	b	.L218
.L705:
	add	r2, r5, r9
	add	r2, r2, #1835008
	add	r2, r2, #12544
	ldrb	r2, [r2]	@ zero_extendqisi2
	tst	r2, #2
	beq	.L239
	ldr	r2, [sp, #48]
	ldr	r2, [r5, r2, lsl #2]
	and	r1, r2, #15
	cmp	r1, #2
	bne	.L239
	ldr	r1, [sp, #8]
	and	r0, r2, #234881024
	cmp	r0, #100663296
	ldrh	r1, [r1]
	revsh	r4, r1
	eor	r1, r4, r4, asr #31
	sub	r1, r1, r4, asr #31
	uxth	r1, r1
	beq	.L712
	mov	r0, #3984
	movt	r0, 3648
	and	r0, r0, r2
	cmp	r0, #144
	bne	.L239
	tst	r2, #96
	beq	.L239
	and	r0, r2, #18874368
	cmp	r1, #255
	cmpls	r0, #16777216
	bne	.L239
	lsl	r0, r1, #4
	movw	ip, #61680
	movt	ip, 65343
	and	r0, r0, #3840
	and	ip, ip, r2
	and	r1, r1, #15
	orr	r0, r0, ip
	orr	r0, r0, r1
	orr	lr, r0, #4194304
.L241:
	cmp	r4, #0
	orrge	lr, lr, #8388608
.L249:
	ldr	r2, [sp, #8]
	add	r2, r2, #2
	str	r2, [sp, #8]
	b	.L237
.L103:
	sub	r3, r2, r10
	add	r1, r10, #4
	sub	r3, r3, #8
	lsl	r2, r8, #3
	ubfx	r3, r3, #2, #24
	str	r2, [sp, #20]
	orr	r3, r3, #-369098752
	str	r3, [r10]
	b	.L683
.L107:
	and	r3, r9, #64256
	cmp	r3, #18432
	bne	.L677
	and	r3, r9, #248
	sub	r2, r3, #232
	clz	r2, r2
	lsr	r2, r2, #5
	cmp	r3, #208
	movne	r1, r2
	orreq	r1, r2, #1
	cmp	r1, #0
	bne	.L364
.L677:
	lsl	r3, r8, #3
	str	r3, [sp, #20]
.L123:
	movw	r3, #19679
	sub	lr, r9, r3
	clz	lr, lr
	movw	r2, #18663
	cmp	r9, r3
	cmpne	r9, r2
	lsr	lr, lr, #5
	bne	.L101
	ldrh	r0, [r4]
	cmp	r9, r3
	rev16	r0, r0
	rbitne	r0, r0
	lsrne	r0, r0, #16
	ands	r1, r0, #32768
	str	r1, [sp, #48]
	bne	.L101
	ands	r3, r0, #255
	lsr	r2, r0, #8
	str	r2, [sp, #44]
	beq	.L165
.L166:
	sub	r2, r3, #1
	add	r1, r1, #1
	ands	r3, r3, r2
	bne	.L166
	ldr	r3, [sp, #44]
	cmp	r3, #0
	lsl	r3, r1, #1
	beq	.L376
.L361:
	ldr	r2, [sp, #44]
	mov	ip, #0
.L168:
	sub	r1, r2, #1
	add	ip, ip, #1
	ands	r2, r2, r1
	bne	.L168
.L167:
	add	ip, ip, r3
	cmp	ip, #4
	bhi	.L169
	movw	r3, #19679
	cmp	r9, r3
	and	lr, r0, #2
	and	r3, r0, #4
	and	r6, r0, #16384
	and	r4, r0, #1
	bne	.L170
	cmp	r4, #0
	beq	.L713
	cmp	lr, #0
	beq	.L714
	add	r1, r10, #16
	mov	r2, #4
	movt	r2, 58525
	str	r2, [r10]
	movw	r2, #4100
	movt	r2, 58525
	str	r2, [r10, #4]
	mov	r2, #64
	movt	r2, 58629
	str	r2, [r10, #8]
	movw	r2, #4156
	movt	r2, 58629
	str	r2, [r10, #12]
.L172:
	cmp	r3, #0
	moveq	r3, #255
	bne	.L715
.L369:
	tst	r0, #8
	beq	.L174
	cmp	r3, #255
	beq	.L175
.L356:
	ldr	r3, [sp, #48]
	tst	r0, #16
	add	r1, r1, #16
	rsb	r2, r3, #16
	mov	r3, #0
	movt	r3, 58629
	orr	r3, r3, r2, lsl #2
	str	r3, [r1, #-8]
	mov	r3, #4
	movt	r3, 58525
	str	r3, [r1, #-16]
	movw	r3, #4100
	movt	r3, 58525
	str	r3, [r1, #-12]
	movw	r3, #4148
	movt	r3, 58629
	str	r3, [r1, #-4]
	moveq	r3, #255
	bne	.L177
.L176:
	tst	r0, #32
	beq	.L178
	cmp	r3, #255
	beq	.L179
.L352:
	rsb	r3, r3, #16
	tst	r0, #64
	mov	r2, #0
	movt	r2, 58629
	orr	r2, r2, r3, lsl #2
	add	r1, r1, #16
	mov	r3, #4
	str	r2, [r1, #-8]
	movt	r3, 58525
	str	r3, [r1, #-16]
	movw	r3, #4100
	movt	r3, 58525
	str	r3, [r1, #-12]
	movw	r3, #4140
	movt	r3, 58629
	str	r3, [r1, #-4]
	moveq	r3, #255
	bne	.L181
.L180:
	tst	r0, #128
	bne	.L716
	cmp	r3, #255
	bne	.L183
	b	.L182
.L304:
	ldr	r2, [r0, r3]
	str	r2, [r3, #4]!
.L303:
	subs	lr, lr, #1
	bcs	.L304
	add	r1, ip, r1, lsl #2
	b	.L97
.L305:
	ldr	r1, [r8, r4, lsl #3]
	movw	r2, #65310
	movt	r2, 303
	bic	lr, r1, #-268435456
	cmp	lr, r2
	beq	.L717
	and	r2, r1, #251658240
	cmp	r2, #167772160
	bne	.L315
	lsr	r2, r1, #28
	cmp	r2, #15
	beq	.L315
	ldr	r2, [sp, #20]
	mov	r4, #61440
	movt	r4, 58144
	sub	lr, r2, #4
	mov	r2, ip
	add	lr, r10, lr
	b	.L317
.L318:
	str	r4, [r2], #4
.L317:
	cmp	lr, r2
	bhi	.L318
	sub	r2, lr, #1
	sub	r2, r2, r3
	add	r3, r3, #1
	cmp	r3, lr
	lsl	r3, r1, #8
	bic	r2, r2, #3
	add	r3, r0, r3, asr #6
	movhi	r2, #0
	and	r0, r1, #-268435456
	add	r1, ip, r2
	sub	r3, r3, r1
	add	r1, r1, #4
	ubfx	r3, r3, #2, #24
	orr	r3, r3, r0
	orr	r3, r3, #184549376
	str	r3, [ip, r2]
	b	.L97
.L315:
	str	r1, [r3, #4]
	add	r1, r3, #8
	b	.L97
.L111:
	and	r3, r9, #64256
	cmp	r3, #18432
	bne	.L679
	and	r3, r9, #248
	sub	r2, r3, #232
	clz	r2, r2
	lsr	r2, r2, #5
	cmp	r3, #208
	movne	r1, r2
	orreq	r1, r2, #1
	cmp	r1, #0
	beq	.L679
.L364:
	cmp	r2, #0
	bne	.L718
.L124:
	and	r3, r9, #7
	ldrh	r0, [r4]
	cmp	r3, #7
	ubfx	r1, r9, #10, #1
	rev16	r0, r0
	str	r1, [sp, #44]
	beq	.L126
	tst	r0, #32768
	bne	.L677
	ubfx	r1, r9, #10, #1
	add	ip, r3, #6
	cmp	r1, #0
	str	ip, [sp, #56]
	uxtb	r1, r1
	str	r1, [sp, #60]
	lsr	r1, r0, #8
	bne	.L653
.L127:
	ands	r3, r0, #255
	beq	.L128
	mov	lr, #0
.L129:
	sub	ip, r3, #1
	add	lr, lr, #1
	ands	r3, r3, ip
	bne	.L129
	mov	r3, lr
.L128:
	cmp	r1, #0
	lsl	r3, r3, #1
	beq	.L130
	mov	lr, #0
.L131:
	sub	ip, r1, #1
	add	lr, lr, #1
	ands	r1, r1, ip
	bne	.L131
	mov	r1, lr
.L130:
	add	r3, r3, r1
	cmp	r3, r8, lsl #1
	lsl	r3, r8, #3
	str	r3, [sp, #20]
	bhi	.L123
	mov	r1, #0
	movt	r1, 58629
	str	r1, [sp, #8]
	mov	r1, #0
	movt	r1, 58645
	str	r1, [sp, #48]
	mov	r1, #4096
	movt	r1, 58640
	str	r1, [sp, #68]
	mov	r1, #4096
	movt	r1, 58629
	str	r1, [sp, #72]
	mov	r1, #4096
	movt	r1, 58645
	str	r1, [sp, #76]
	mov	r3, #0
	ldr	r1, [sp, #56]
	movt	r3, 58640
	str	r4, [sp, #84]
	mov	ip, r10
	str	r3, [sp, #52]
	lsl	lr, r1, #16
	orr	r3, r3, r1, lsl #16
	ldr	r4, [sp, #44]
	mov	r1, #255
	str	r3, [sp, #64]
	str	r7, [sp, #80]
	b	.L132
.L720:
	cmp	r1, #255
	beq	.L134
	rsb	r3, r3, #16
	rsb	r1, r1, #16
	cmp	r4, #0
	add	r6, r2, #4
	lsl	r3, r3, #2
	lsl	r1, r1, #2
	bne	.L135
	ldr	r8, [sp, #48]
	cmp	r2, #0
	orr	r1, r1, r8
	str	r1, [ip]
	ldr	r1, [sp, #76]
	orr	r3, r3, r1
	orr	r1, lr, #-452984832
	str	r3, [ip, #4]
	blt	.L136
	orr	r3, r2, #8388608
	orr	r3, r3, r1
	str	r3, [ip, #8]
.L137:
	orr	r3, r6, #8388608
.L139:
	orr	r3, r3, lr
	add	r2, r2, #8
	orr	r3, r3, #-452984832
	add	ip, ip, #16
	orr	r3, r3, #4096
	mov	r6, #255
	str	r3, [ip, #-4]
.L134:
	mov	r1, r6
.L132:
	cmp	r0, #0
	beq	.L719
	rbit	r3, r0
	sub	r6, r0, #1
	clz	r3, r3
	and	r0, r0, r6
	cmp	r3, #7
	mov	r6, r3
	ble	.L720
	cmp	r1, #255
	sub	r3, r3, #2
	beq	.L144
	rsb	r1, r1, #16
	cmp	r4, #0
	lsl	r1, r1, #2
	bne	.L145
	ldr	r6, [sp, #48]
	cmp	r2, #0
	add	ip, ip, #8
	orr	r1, r1, r6
	str	r1, [ip, #-8]
	orrge	r1, r2, #8388608
	rsblt	r1, r2, #0
	orr	r1, r1, lr
	add	r2, r2, #4
	orr	r1, r1, #-452984832
	str	r1, [ip, #-4]
	mov	r1, #-452984832
.L148:
	cmp	r2, #0
	orr	r3, lr, r3, lsl #12
	orr	r3, r3, r1
	orrge	r1, r2, #8388608
	rsblt	r1, r2, #0
	mov	r6, #255
	orr	r3, r1, r3
	add	r2, r2, #4
	str	r3, [ip], #4
	b	.L134
.L694:
	tst	r4, #32
	beq	.L257
	add	r0, r0, #1769472
	sub	ip, r5, #2336
	sub	ip, ip, #8
	ldr	lr, [r5, #-2268]
	ldrb	r2, [r0]	@ zero_extendqisi2
	movw	r0, #33940
	movt	r0, 8
	add	r0, r9, r0
	cmp	r2, #0
	lsl	r0, r0, #1
	ldrh	ip, [ip, r0]
	lsr	ip, ip, #2
	add	r0, lr, ip, lsl #3
	beq	.L258
	sub	r1, r6, r3
	sub	r2, r2, #1
	cmp	r2, r1, asr #2
	mov	r1, r2
	bgt	.L258
	sub	r0, r0, r3
	mov	ip, r3
	b	.L259
.L260:
	ldr	lr, [ip, r0]
	sub	r2, r2, #1
	str	lr, [ip], #4
.L259:
	cmp	r2, #0
	bne	.L260
	add	r1, r3, r1, lsl #2
	b	.L97
.L258:
	ldr	r1, [r0, #4]
	mov	r2, #240
	movt	r2, 59376
	cmp	r1, r2
	bne	.L721
	ldr	ip, [lr, ip, lsl #3]
	movw	r2, #65310
	movt	r2, 303
	bic	r1, ip, #-268435456
	cmp	r1, r2
	beq	.L722
	and	r2, ip, #251658240
	cmp	r2, #167772160
	bne	.L267
	lsr	r2, ip, #28
	cmp	r2, #15
	beq	.L267
	ldr	r2, [sp, #20]
	mov	lr, #61440
	movt	lr, 58144
	sub	r1, r2, #4
	mov	r2, r3
	add	r1, r10, r1
	b	.L268
.L269:
	str	lr, [r2], #4
.L268:
	cmp	r1, r2
	bhi	.L269
	add	lr, r1, #3
	sub	r2, r3, #3
	cmp	r2, r1
	sub	lr, lr, r3
	lsl	r2, ip, #8
	bic	lr, lr, #3
	movhi	lr, #0
	add	r1, r3, lr
	add	r2, r0, r2, asr #6
	and	ip, ip, #-268435456
	sub	r2, r2, r1
	add	r1, r1, #4
	ubfx	r2, r2, #2, #24
	orr	r2, r2, ip
	orr	r2, r2, #184549376
	str	r2, [r3, lr]
	b	.L97
.L220:
	ldrh	r2, [r4]
	mov	lr, #0
	ldr	r3, [sp, #8]
	rev16	r2, r2
	ubfx	r1, r2, #0, #12
	add	r3, r3, #4
	lsl	r2, r2, #4
	str	r3, [sp, #8]
	and	r2, r2, #983040
	mov	r3, r10
	orr	r2, r2, r1
	orr	r2, r2, #-486539264
	orr	r2, r2, #4096
	str	r2, [r3], #8
	movw	r2, #4209
	movt	r2, 59071
	str	r2, [r10, #4]
	b	.L218
.L239:
	ldr	r1, [sp, #8]
	ldrh	r2, [r1], #2
	rev16	r2, r2
	ubfx	r0, r2, #0, #12
	str	r1, [sp, #8]
	lsl	r2, r2, #4
	mov	r1, r3
	and	r2, r2, #983040
	orr	r2, r2, r0
	orr	r2, r2, #-486539264
	orr	r2, r2, #8192
	str	r2, [r1], #8
	movw	r2, #8306
	movt	r2, 59071
	str	r2, [r3, #4]
	mov	r3, r1
	b	.L237
.L112:
	add	r3, r3, #2
	mov	r1, #1
	str	r2, [sp, #56]
	add	r0, r10, r3, lsl #2
	lsl	r2, r3, #2
	str	r3, [sp, #48]
	str	r0, [sp, #44]
	str	r2, [sp, #52]
	bl	cle_validate
	ldr	r3, [sp, #48]
	ubfx	r1, r9, #8, #4
	ldr	r0, [sp, #44]
	cmp	r3, #0
	bgt	.L115
	sub	r3, r1, #2
	ldr	r2, [sp, #56]
	cmp	r3, #1
	bls	.L111
	ldr	r3, [sp, #28]
	add	r1, r3, r1
	ldr	r3, [sp, #52]
	ldrb	r0, [r1, #128]	@ zero_extendqisi2
	sub	r3, r3, #8
	movw	r1, #:lower16:pjit_d_bcount
	movt	r1, #:upper16:pjit_d_bcount
	sub	r1, r1, #8
	lsr	r3, r3, #2
	sub	r1, r1, r10
	sub	r3, r3, #1
	ubfx	r1, r1, #2, #24
	bic	r3, r3, #-16777216
	orr	r1, r1, r0, lsl #28
	orr	r3, r3, r0, lsl #28
	orr	r1, r1, #184549376
	str	r1, [r10]
	mov	r1, r10
	orr	r3, r3, #167772160
	str	r3, [r1, #4]!
	movw	r3, #:lower16:pjit_bcount
	ubfx	r1, r1, #3, #12
	movt	r3, #:upper16:pjit_bcount
	strb	r2, [r3, r1]
	add	r1, r10, #8
	b	.L118
.L701:
	add	r2, r2, #319488
	lsl	r3, r8, #3
	str	r3, [sp, #20]
	movw	r3, #:lower16:pjit_rts_fast
	movt	r3, #:upper16:pjit_rts_fast
	ldr	r2, [r2, #1872]
	sub	r3, r3, r10
	mov	r1, r10
	sub	r3, r3, #12
	str	r4, [sp, #8]
	ubfx	r3, r3, #2, #24
	str	r2, [r1], #8
	orr	r3, r3, #-369098752
	str	r3, [r10, #4]
	b	.L97
.L696:
	sub	r2, r8, #1
	add	r2, r10, r2, lsl #3
	cmp	r3, r2
	bcs	.L294
	sub	r2, r2, #1
	str	r3, [sp, #52]
	sub	r1, r2, r3
	cmp	r1, #3
	lsr	r8, r1, #2
	add	r8, r8, #1
	bls	.L295
	lsr	r4, r8, #1
	mov	ip, #61440
	movt	ip, 58144
	mov	r2, r3
	add	r4, r3, r4, lsl #3
.L296:
	str	ip, [r2]
	add	r2, r2, #8
	str	ip, [r2, #-4]
	cmp	r2, r4
	bne	.L296
	tst	r8, #1
	beq	.L297
	bic	r8, r8, #1
	add	r3, r3, r8, lsl #2
.L295:
	mov	r2, #61440
	movt	r2, 58144
	str	r2, [r3]
.L297:
	ldr	r3, [sp, #52]
	bic	r2, r1, #3
	add	r3, r3, #4
	add	r3, r3, r2
	b	.L294
.L697:
	.syntax divided
@ 20 "platform/armv7.h" 1
	dsb
@ 0 "" 2
	.arm
	.syntax unified
	b	.L330
.L372:
	lsl	r3, r8, #3
	str	r3, [sp, #20]
	b	.L683
.L169:
	bic	r3, r0, #31744
	bic	r3, r3, #252
	cmp	r3, #0
	bne	.L101
	lsr	r3, r0, #10
	ubfx	r2, r0, #2, #6
	mov	r0, #61440
	movt	r0, 58144
	orr	r2, r2, r3, lsl #6
	ldr	r3, [sp, #20]
	sub	r1, r3, #4
	mov	r3, r10
	add	r1, r10, r1
	b	.L216
.L217:
	str	r0, [r3], #4
.L216:
	cmp	r1, r3
	bhi	.L217
	add	r3, r2, lr, lsl #11
	ldr	r2, [sp, #8]
	ldr	r0, [sp, #20]
	add	r2, r2, #4
	str	r2, [sp, #8]
	sub	r2, r10, #3
	add	r3, r5, r3, lsl #7
	cmp	r1, r2
	add	r3, r3, #1245184
	subcs	r2, r0, #4
	movcc	r2, #0
	add	r1, r10, r2
	sub	r3, r3, r1
	add	r1, r1, #4
	sub	r3, r3, #8
	ubfx	r3, r3, #2, #24
	orr	r3, r3, #-352321536
	str	r3, [r10, r2]
	b	.L97
.L170:
	cmp	r6, #0
	mov	r1, r10
	movwne	r2, #49156
	movtne	r2, 58669
	strne	r2, [r1], #4
	tst	r0, #8192
	movwne	r2, #45060
	movtne	r2, 58669
	strne	r2, [r1], #4
.L186:
	tst	r0, #4096
	and	ip, r0, #64
	movwne	r2, #40964
	movtne	r2, 58669
	strne	r2, [r1], #4
	tst	r0, #2048
	movwne	r2, #36868
	movtne	r2, 58669
	strne	r2, [r1], #4
	tst	r0, #1024
	movwne	r2, #32772
	movtne	r2, 58669
	strne	r2, [r1], #4
	tst	r0, #512
	movwne	r2, #28676
	movtne	r2, 58669
	strne	r2, [r1], #4
	ldr	r2, [sp, #44]
	tst	r2, #1
	movwne	r2, #24580
	movtne	r2, 58669
	strne	r2, [r1], #4
	tst	r0, #128
	and	r2, r0, #32
	beq	.L723
	cmp	ip, #0
	beq	.L724
	mov	ip, #36
	add	r1, r1, #16
	movt	ip, 58645
	str	ip, [r1, #-16]
	movw	ip, #4136
	movt	ip, 58645
	str	ip, [r1, #-12]
	mov	ip, #4
	movt	ip, 58669
	str	ip, [r1, #-8]
	movw	ip, #4100
	movt	ip, 58669
	str	ip, [r1, #-4]
.L193:
	cmp	r2, #0
	moveq	r2, #255
	bne	.L725
.L367:
	tst	r0, #16
	beq	.L195
	cmp	r2, #255
	beq	.L196
	mov	r2, #7
.L343:
	tst	r0, #8
	rsb	r0, r2, #16
	mov	r2, #0
	movt	r2, 58645
	orr	r2, r2, r0, lsl #2
	add	r1, r1, #16
	str	r2, [r1, #-16]
	movw	r2, #4144
	movt	r2, 58645
	str	r2, [r1, #-12]
	mov	r2, #4
	movt	r2, 58669
	str	r2, [r1, #-8]
	movw	r2, #4100
	movt	r2, 58669
	str	r2, [r1, #-4]
	moveq	r2, #255
	bne	.L198
.L197:
	cmp	r3, #0
	beq	.L199
	cmp	r2, #255
	beq	.L200
.L339:
	rsb	r2, r2, #16
	cmp	lr, #0
	mov	r3, #0
	movt	r3, 58645
	orr	r3, r3, r2, lsl #2
	add	r1, r1, #16
	str	r3, [r1, #-16]
	moveq	r2, #255
	movw	r3, #4152
	movt	r3, 58645
	str	r3, [r1, #-12]
	mov	r3, #4
	movt	r3, 58669
	str	r3, [r1, #-8]
	movw	r3, #4100
	movt	r3, 58669
	str	r3, [r1, #-4]
	bne	.L202
.L201:
	cmp	r4, #0
	bne	.L726
	cmp	r2, #255
	beq	.L203
	str	r2, [sp, #48]
	b	.L204
.L257:
	tst	r4, #64
	bne	.L727
	ldr	r2, [sp, #20]
	mov	r0, #61440
	movt	r0, 58144
	sub	r1, r2, #8
	mov	r2, r3
	add	r1, r10, r1
	b	.L271
.L272:
	str	r0, [r2], #4
.L271:
	cmp	r1, r2
	bhi	.L272
	sub	r2, r3, #3
	add	r0, r1, #3
	cmp	r2, r1
	sub	r0, r0, r3
	bic	r0, r0, #3
	sub	ip, ip, #8
	movhi	r0, #0
	add	r1, r3, r0
	sub	ip, ip, r1
	mov	r2, #61440
	ubfx	ip, ip, #2, #24
	movt	r2, 58144
	orr	ip, ip, #-352321536
	str	ip, [r3, r0]
	add	r0, r1, #4
	mov	r3, r0
	b	.L273
.L274:
	str	r2, [r3], #4
.L273:
	cmp	r3, r6
	bcc	.L274
.L682:
	add	r2, r1, #1
	add	r3, r6, #3
	sub	r3, r3, r0
	cmp	r6, r2
	bic	r3, r3, #3
	movcc	r3, #0
	add	r1, r3, r0
	b	.L97
.L135:
	cmp	r2, #0
	blt	.L140
	ldr	r7, [sp, #64]
	orr	r8, r2, #8388608
	orr	r8, r8, r7
	str	r8, [ip]
.L141:
	orr	r6, r6, #8388608
.L143:
	ldr	r8, [sp, #8]
	orr	r6, r6, lr
	add	r2, r2, #8
	add	ip, ip, #16
	orr	r1, r1, r8
	str	r1, [ip, #-8]
	ldr	r1, [sp, #68]
	orr	r6, r6, r1
	ldr	r1, [sp, #72]
	str	r6, [ip, #-12]
	mov	r6, #255
	orr	r3, r3, r1
	str	r3, [ip, #-4]
	b	.L134
.L713:
	cmp	lr, #0
	beq	.L377
	cmp	r3, #0
	movne	lr, #1
	beq	.L728
.L358:
	rsb	r2, lr, #16
	tst	r0, #8
	mov	r3, #0
	movt	r3, 58629
	orr	r3, r3, r2, lsl #2
	add	r1, r10, #16
	str	r3, [r10, #8]
	mov	r3, #4
	movt	r3, 58525
	str	r3, [r10]
	movw	r3, #4100
	movt	r3, 58525
	str	r3, [r10, #4]
	movw	r3, #4152
	movt	r3, 58629
	str	r3, [r10, #12]
	moveq	r3, #255
	bne	.L175
.L174:
	tst	r0, #16
	beq	.L176
	cmp	r3, #255
	beq	.L177
.L354:
	rsb	r3, r3, #16
	tst	r0, #32
	mov	r2, #0
	movt	r2, 58629
	orr	r2, r2, r3, lsl #2
	add	r1, r1, #16
	mov	r3, #4
	str	r2, [r1, #-8]
	movt	r3, 58525
	str	r3, [r1, #-16]
	movw	r3, #4100
	movt	r3, 58525
	str	r3, [r1, #-12]
	movw	r3, #4144
	movt	r3, 58629
	str	r3, [r1, #-4]
	moveq	r3, #255
	bne	.L179
.L178:
	tst	r0, #64
	beq	.L180
	cmp	r3, #255
	beq	.L181
.L350:
	rsb	r3, r3, #16
	tst	r0, #128
	mov	r2, #0
	movt	r2, 58629
	orr	r2, r2, r3, lsl #2
	add	r1, r1, #16
	mov	r3, #4
	str	r2, [r1, #-8]
	movt	r3, 58525
	str	r3, [r1, #-16]
	movw	r3, #4100
	movt	r3, 58525
	str	r3, [r1, #-12]
	movw	r3, #4136
	movt	r3, 58629
	str	r3, [r1, #-4]
	beq	.L182
.L383:
	mov	r3, #7
.L183:
	rsb	r3, r3, #16
	mov	ip, r1
	mov	r2, #0
	movt	r2, 58629
	orr	r2, r2, r3, lsl #2
	mov	r3, #4
	movt	r3, 58525
	str	r3, [ip], #8
	str	r2, [r1, #4]
	mov	r1, ip
.L182:
	ldr	r3, [sp, #44]
	tst	r3, #1
	movwne	r3, #24580
	movtne	r3, 58525
	strne	r3, [r1], #4
	tst	r0, #512
	movwne	r3, #28676
	movtne	r3, 58525
	strne	r3, [r1], #4
	tst	r0, #1024
	movwne	r3, #32772
	movtne	r3, 58525
	strne	r3, [r1], #4
	tst	r0, #2048
	movwne	r3, #36868
	movtne	r3, 58525
	strne	r3, [r1], #4
	tst	r0, #4096
	movwne	r3, #40964
	movtne	r3, 58525
	strne	r3, [r1], #4
	tst	r0, #8192
	movwne	r3, #45060
	movtne	r3, 58525
	strne	r3, [r1], #4
	cmp	r6, #0
	movwne	r3, #49156
	movtne	r3, 58525
	strne	r3, [r1], #4
	b	.L203
.L723:
	cmp	ip, #0
	beq	.L193
	cmp	r2, #0
	movne	ip, #6
	beq	.L729
.L345:
	rsb	ip, ip, #16
	tst	r0, #16
	mov	r2, #0
	movt	r2, 58645
	orr	r2, r2, ip, lsl #2
	add	r1, r1, #16
	str	r2, [r1, #-16]
	movw	r2, #4140
	movt	r2, 58645
	str	r2, [r1, #-12]
	mov	r2, #4
	movt	r2, 58669
	str	r2, [r1, #-8]
	movw	r2, #4100
	movt	r2, 58669
	str	r2, [r1, #-4]
	moveq	r2, #255
	bne	.L196
.L195:
	tst	r0, #8
	beq	.L197
	cmp	r2, #255
	beq	.L198
.L341:
	cmp	r3, #0
	rsb	r2, r2, #16
	mov	r3, #0
	movt	r3, 58645
	orr	r3, r3, r2, lsl #2
	add	r1, r1, #16
	str	r3, [r1, #-16]
	moveq	r2, #255
	movw	r3, #4148
	movt	r3, 58645
	str	r3, [r1, #-12]
	mov	r3, #4
	movt	r3, 58669
	str	r3, [r1, #-8]
	movw	r3, #4100
	movt	r3, 58669
	str	r3, [r1, #-4]
	bne	.L200
.L199:
	cmp	lr, #0
	beq	.L201
	cmp	r2, #255
	beq	.L202
.L337:
	rsb	r2, r2, #16
	cmp	r4, #0
	mov	r3, #0
	movt	r3, 58645
	orr	r3, r3, r2, lsl #2
	add	r1, r1, #16
	str	r3, [r1, #-16]
	movw	r3, #4156
	movt	r3, 58645
	str	r3, [r1, #-12]
	mov	r3, #4
	movt	r3, 58669
	str	r3, [r1, #-8]
	movw	r3, #4100
	movt	r3, 58669
	str	r3, [r1, #-4]
	beq	.L203
.L204:
	ldr	r3, [sp, #48]
	mov	r2, r1
	rsb	r0, r3, #16
	mov	r3, #0
	movt	r3, 58645
	orr	r3, r3, r0, lsl #2
	str	r3, [r2], #8
	mov	r3, #4
	movt	r3, 58669
	str	r3, [r1, #4]
	mov	r1, r2
.L203:
	ldr	r3, [sp, #20]
	add	r3, r10, r3
	cmp	r3, r1
	bls	.L212
	sub	r3, r3, #1
	mov	r4, r1
	sub	ip, r3, r1
	cmp	ip, #3
	lsr	lr, ip, #2
	add	lr, lr, #1
	bls	.L213
	lsr	r0, lr, #1
	mov	r2, #61440
	movt	r2, 58144
	mov	r3, r1
	add	r0, r1, r0, lsl #3
.L214:
	str	r2, [r3]
	add	r3, r3, #8
	str	r2, [r3, #-4]
	cmp	r0, r3
	bne	.L214
	tst	lr, #1
	beq	.L215
	bic	lr, lr, #1
	add	r1, r1, lr, lsl #2
.L213:
	mov	r3, #61440
	movt	r3, 58144
	str	r3, [r1]
.L215:
	add	r4, r4, #4
	bic	ip, ip, #3
	add	r1, r4, ip
.L212:
	ldr	r3, [sp, #8]
	add	r3, r3, #4
	str	r3, [sp, #8]
	b	.L97
.L144:
	ldr	r1, [sp, #60]
	cmp	r1, #0
	ldr	r1, [sp, #52]
	moveq	r1, #-452984832
	b	.L148
.L145:
	ldr	r8, [sp, #8]
	cmp	r2, #0
	orrge	r6, r2, #8388608
	rsblt	r6, r2, #0
	orr	r1, r1, r8
	ldr	r8, [sp, #52]
	orr	r6, r6, lr
	add	r2, r2, #4
	orr	r6, r6, r8
	mov	r8, ip
	str	r6, [r8], #8
	str	r1, [ip, #4]
	mov	r1, #0
	mov	ip, r8
	movt	r1, 58640
	b	.L148
.L286:
	ldr	r0, [ip, r0, lsl #3]
	movw	r3, #65310
	movt	r3, 303
	bic	r1, r0, #-268435456
	cmp	r1, r3
	beq	.L730
	and	r3, r0, #251658240
	cmp	r3, #167772160
	bne	.L291
	lsr	r3, r0, #28
	cmp	r3, #15
	beq	.L291
	ldr	r3, [sp, #20]
	mov	ip, #61440
	movt	ip, 58144
	sub	r1, r3, #4
	mov	r3, r8
	add	r1, r10, r1
	b	.L292
.L293:
	str	ip, [r3], #4
.L292:
	cmp	r1, r3
	bhi	.L293
	add	r3, r1, #3
	sub	ip, r8, #3
	cmp	ip, r1
	sub	r3, r3, r8
	lsl	r1, r0, #8
	bic	r3, r3, #3
	movhi	r3, #0
	and	r0, r0, #-268435456
	add	r2, r2, r1, asr #6
	add	r1, r8, r3
	sub	r2, r2, r1
	add	r1, r1, #4
	ubfx	r2, r2, #2, #24
	orr	r2, r2, r0
	orr	r2, r2, #184549376
	str	r2, [r8, r3]
	b	.L97
.L706:
	ldr	r1, [sp, #8]
	ldrh	r2, [r1, #2]
	mov	r0, r1
	ldrh	r1, [r0], #4
	rev16	r2, r2
	rev16	r1, r1
	str	r0, [sp, #8]
	lsl	r0, r2, #4
	and	r0, r0, #983040
	ubfx	r2, r2, #0, #12
	orr	r2, r0, r2
	lsl	r0, r1, #4
	and	r0, r0, #983040
	ubfx	r1, r1, #0, #12
	orr	r1, r0, r1
	orr	r2, r2, #-486539264
	mov	r0, r3
	orr	r2, r2, #8192
	str	r2, [r0], #8
	mov	r2, #8192
	movt	r2, 58176
	orr	r2, r1, r2
	str	r2, [r3, #4]
	mov	r3, r0
	b	.L237
.L689:
	ldr	r1, [sp, #8]
	mov	lr, #0
	ldrh	r3, [r4]
	add	r1, r1, #6
	ldrh	r2, [r1, #-2]
	rev16	r3, r3
	str	r1, [sp, #8]
	rev16	r2, r2
	lsl	r1, r3, #4
	and	r1, r1, #983040
	ubfx	r3, r3, #0, #12
	orr	r1, r1, r3
	lsl	r3, r2, #4
	and	r3, r3, #983040
	ubfx	r2, r2, #0, #12
	orr	r3, r3, r2
	orr	r2, r3, #-486539264
	mov	r3, r10
	orr	r2, r2, #4096
	str	r2, [r3], #8
	mov	r2, #4096
	movt	r2, 58176
	orr	r2, r1, r2
	str	r2, [r10, #4]
	b	.L218
.L718:
	ldr	r3, [sp, #8]
	ldrh	r2, [r3, #4]
	revsh	r2, r2
	add	r3, r2, #4000
	cmp	r3, #8000
	bls	.L124
	b	.L677
.L719:
	cmp	r1, #255
	ldr	r7, [sp, #80]
	ldr	r4, [sp, #84]
	beq	.L154
	ldr	r3, [sp, #44]
	rsb	r1, r1, #16
	cmp	r3, #0
	ldr	r3, [sp, #56]
	lsl	r1, r1, #2
	lsl	r3, r3, #16
	bne	.L155
	cmp	r2, #0
	orr	r1, r1, #-452984832
	orrge	r2, r2, #8388608
	rsblt	r2, r2, #0
	orr	r2, r2, r3
	orr	r1, r1, #1376256
	orr	r3, r2, #-452984832
	str	r1, [ip]
	str	r3, [ip, #4]
	add	ip, ip, #8
.L154:
	ldr	r3, [sp, #20]
	mov	r2, #61440
	movt	r2, 58144
	add	r0, r10, r3
	mov	r3, ip
	b	.L160
.L161:
	str	r2, [r3], #4
.L160:
	cmp	r0, r3
	bhi	.L161
	sub	r3, ip, #3
	add	r1, r0, #3
	cmp	r3, r0
	sub	r1, r1, ip
	and	r3, r9, #56
	bic	r1, r1, #3
	movhi	r1, #0
	cmp	r3, #40
	add	r1, r1, ip
	movne	r3, #2
	moveq	r3, #4
	add	r3, r4, r3
	str	r3, [sp, #8]
	b	.L97
.L702:
	mov	r1, r10
	orr	r2, r2, #436207616
	mov	r3, #704643072
	str	r3, [r1], #8
	str	r2, [r10, #4]
	b	.L118
.L727:
	ldr	r1, [sp, #48]
	ldr	r2, [sp, #44]
	ldr	r2, [r2, r1, lsl #2]
	mov	r1, r3
	str	r2, [r1], #4
	b	.L97
.L721:
	ldr	r2, [sp, #20]
	mov	ip, #61440
	movt	ip, 58144
	sub	r1, r2, #8
	mov	r2, r3
	add	r1, r10, r1
	b	.L262
.L263:
	str	ip, [r2], #4
.L262:
	cmp	r1, r2
	bhi	.L263
	sub	r2, r3, #3
	add	ip, r1, #3
	cmp	r2, r1
	sub	ip, ip, r3
	bic	ip, ip, #3
	sub	r0, r0, #8
	movhi	ip, #0
	add	r1, r3, ip
	sub	r0, r0, r1
	mov	r2, #61440
	ubfx	r0, r0, #2, #24
	movt	r2, 58144
	orr	r0, r0, #-352321536
	str	r0, [r3, ip]
	add	r0, r1, #4
	mov	r3, r0
	b	.L264
.L265:
	str	r2, [r3], #4
.L264:
	cmp	r3, r6
	bcc	.L265
	b	.L682
.L730:
	mov	r0, #61440
	movt	r0, 58144
.L291:
	mov	r1, r8
	str	r0, [r1], #4
	b	.L97
.L653:
	lsr	r3, r1, r3
	tst	r3, #1
	beq	.L127
	b	.L677
.L712:
	cmp	r1, #4096
	mov	r0, #4080
	movt	r0, 288
	and	r0, r0, r2
	movcc	ip, #0
	movcs	ip, #1
	cmp	r0, #16777216
	orrne	ip, ip, #1
	cmp	ip, #0
	bne	.L239
	mov	r0, #61440
	movt	r0, 64895
	and	r0, r0, r2
	orr	lr, r1, r0
	b	.L241
.L711:
	cmp	r2, #4096
	mov	r1, #4080
	movt	r1, 288
	and	r1, r1, r3
	movcc	r0, #0
	movcs	r0, #1
	cmp	r1, #16777216
	orrne	r0, r0, #1
	cmp	r0, #0
	bne	.L220
	mov	r1, #61440
	movt	r1, 64895
	and	r1, r1, r3
	orr	lr, r2, r1
	b	.L222
.L692:
	ldrh	r1, [r4]
	mov	ip, #4096
	movt	ip, 58176
	rev16	r1, r1
	tst	r1, #32768
	sxtab	r4, r4, r1
	ubfx	r2, r4, #0, #12
	lsr	r3, r4, #16
	lsl	r4, r4, #4
	and	r0, r4, #983040
	orr	r0, r0, r2
	lsl	r2, r3, #4
	and	r2, r2, #983040
	ubfx	r3, r3, #0, #12
	orr	r2, r2, r3
	orr	lr, r0, #-486539264
	orr	ip, r2, ip
	orr	lr, lr, #4096
	ubfx	r2, r1, #12, #4
	add	r3, r10, #12
	beq	.L234
	tst	r1, #2048
	mov	r0, #0
	movt	r0, 57472
	sub	r2, r2, #2
	mov	r1, #112
	movt	r1, 59056
	movne	r1, r0
	orr	r2, r2, r1
	orr	r2, r2, #69632
.L236:
	str	lr, [r10]
	str	ip, [r10, #4]
	str	r2, [r10, #8]
.L680:
	ldr	r2, [sp, #8]
	mov	lr, #0
	add	r2, r2, #4
	str	r2, [sp, #8]
	b	.L218
.L709:
	ldr	r1, [sp, #8]
	mov	r6, #8192
	movt	r6, 58176
	ldrh	r2, [r1]
	rev16	r2, r2
	tst	r2, #32768
	ubfx	r4, r2, #12, #4
	sxtab	r1, r1, r2
	ubfx	ip, r1, #0, #12
	lsr	r0, r1, #16
	lsl	r1, r1, #4
	and	r1, r1, #983040
	orr	r1, r1, ip
	orr	ip, r1, #-486539264
	lsl	r1, r0, #4
	and	r1, r1, #983040
	ubfx	r0, r0, #0, #12
	orr	r1, r1, r0
	orr	ip, ip, #8192
	orr	r6, r1, r6
	add	r1, r3, #12
	str	r1, [sp, #44]
	beq	.L253
	tst	r2, #2048
	mov	r0, #0
	movt	r0, 57472
	sub	r2, r4, #2
	mov	r1, #112
	movt	r1, 59056
	movne	r1, r0
	orr	r2, r2, r1
	orr	r2, r2, #139264
.L255:
	str	ip, [r3]
	str	r6, [r3, #4]
	str	r2, [r3, #8]
	ldr	r3, [sp, #8]
	add	r3, r3, #2
	str	r3, [sp, #8]
	ldr	r3, [sp, #44]
	b	.L237
.L196:
	tst	r0, #8
	mov	r2, #4
	bne	.L341
	cmp	r3, #0
	bne	.L339
	b	.L199
.L175:
	tst	r0, #16
	mov	r3, #3
	bne	.L354
	tst	r0, #32
	bne	.L352
	b	.L178
.L729:
	tst	r0, #16
	mov	r2, #6
	bne	.L343
	b	.L195
.L714:
	cmp	r3, #0
	bne	.L358
	mov	r1, r10
	b	.L369
.L724:
	cmp	r2, #0
	beq	.L412
	mov	ip, #7
	b	.L345
.L728:
	tst	r0, #8
	mov	r1, r10
	mov	r3, #1
	beq	.L174
.L684:
	str	r3, [sp, #48]
	b	.L356
.L126:
	tst	r0, #32768
	bne	.L677
	ldrb	r3, [sp, #44]	@ zero_extendqisi2
	lsr	r1, r0, #8
	str	r3, [sp, #60]
	mov	r3, #13
	str	r3, [sp, #56]
	b	.L127
.L707:
	ldr	r2, [sp, #8]
	ldrh	r1, [r2]
	rev16	r1, r1
	tst	r1, #32768
	ubfx	r2, r1, #12, #4
	and	r0, r1, #2048
	beq	.L245
	cmp	r0, #0
	sub	r2, r2, #2
	bne	.L246
	movw	r0, #8304
	movt	r0, 59071
	orr	r0, r2, r0
	mov	r2, #2
	str	r0, [r3], #4
.L246:
	sxtb	r1, r1
	cmp	r1, #0
	cmpeq	r2, #2
	beq	.L249
	eor	r0, r1, r1, asr #31
	cmp	r1, #0
	sub	r0, r0, r1, asr #31
	mov	r4, #0
	movt	r4, 57984
	mov	ip, #0
	uxtb	r0, r0
	movt	ip, 57920
	movge	ip, r4
	orr	r0, r0, ip
	orr	r0, r0, r2, lsl #16
	orr	r2, r0, #8192
	str	r2, [r3], #4
	b	.L249
.L690:
	ldrh	r1, [r4]
	rev16	r1, r1
	tst	r1, #32768
	ubfx	r2, r1, #12, #4
	and	r3, r1, #2048
	beq	.L226
	cmp	r3, #0
	sub	r2, r2, #2
	mov	r3, r10
	bne	.L227
	movw	r0, #4208
	movt	r0, 59071
	orr	r0, r2, r0
	mov	r2, #1
	str	r0, [r3], #4
.L227:
	sxtb	r1, r1
	cmp	r1, #0
	cmpeq	r2, #1
	beq	.L680
	eor	r0, r1, r1, asr #31
	cmp	r1, #0
	sub	r0, r0, r1, asr #31
	mov	lr, #0
	movt	lr, 57984
	mov	ip, #0
	uxtb	r0, r0
	movt	ip, 57920
	movge	ip, lr
	orr	r0, r0, ip
	orr	r0, r0, r2, lsl #16
	orr	r2, r0, #4096
	str	r2, [r3], #4
	b	.L680
.L136:
	cmp	r6, #0
	rsb	r3, r2, #0
	orr	r3, r3, r1
	str	r3, [ip, #8]
	mvnlt	r3, #3
	sublt	r3, r3, r2
	blt	.L139
	b	.L137
.L140:
	cmn	r2, #4
	ldr	r7, [sp, #64]
	rsb	r8, r2, #0
	orr	r8, r8, r7
	mvnlt	r6, #3
	str	r8, [ip]
	sublt	r6, r6, r2
	blt	.L143
	b	.L141
.L703:
	mov	r1, r10
	orr	r3, r3, #704643072
	orr	r2, r2, #167772160
	str	r3, [r1], #8
	str	r2, [r10, #4]
	b	.L118
.L165:
	lsr	r2, r0, #8
	cmp	r2, #0
	bne	.L361
	movw	r3, #19679
	cmp	r9, r3
	lsr	r3, r0, #8
	moveq	r6, r3
	beq	.L377
	mov	lr, r3
	mov	r4, r3
	mov	r1, r10
	b	.L186
.L399:
	mov	r2, #1
.L281:
	ldr	r1, [ip, r2, lsl #2]
	str	r1, [r3, r2, lsl #2]
	add	r2, r2, #1
	cmp	r4, r2
	bhi	.L281
	sub	r4, r4, #1
	b	.L282
.L376:
	ldr	ip, [sp, #44]
	b	.L167
.L710:
	sub	r2, r2, r8
	mov	r0, r8
	b	.L284
.L285:
	ldr	ip, [r0, r2]
	sub	r3, r3, #1
	str	ip, [r0], #4
.L284:
	cmp	r3, #0
	bne	.L285
	add	r1, r8, r1, lsl #2
	b	.L97
.L377:
	mov	r1, r10
	b	.L172
.L717:
	mov	r2, #61440
	add	r1, r3, #8
	movt	r2, 58144
	str	r2, [r3, #4]
	b	.L97
.L691:
	ldrh	r2, [r4]
	ldr	r3, [sp, #8]
	revsh	r2, r2
	add	r3, r3, #4
	add	r2, r2, r4
	str	r3, [sp, #8]
	b	.L681
.L708:
	ldr	r1, [sp, #8]
	mov	ip, r3
	ldrh	r2, [r1]
	revsh	r2, r2
	add	r2, r2, r1
	add	r1, r1, #2
	ubfx	r0, r2, #0, #12
	str	r1, [sp, #8]
	lsr	r1, r2, #16
	lsl	r2, r2, #4
	and	r2, r2, #983040
	orr	r2, r2, r0
	orr	r2, r2, #-486539264
	orr	r2, r2, #8192
	str	r2, [ip], #8
	lsl	r2, r1, #4
	ubfx	r1, r1, #0, #12
	and	r2, r2, #983040
	orr	r2, r2, r1
	mov	r1, #8192
	movt	r1, 58176
	orr	r1, r2, r1
	str	r1, [r3, #4]
	mov	r3, ip
	b	.L237
.L226:
	cmp	r3, #0
	rsb	r3, r2, #16
	lsl	r3, r3, #2
	beq	.L228
	mov	r2, #4096
	movt	r2, 58645
	orr	r2, r3, r2
.L229:
	mov	r3, r10
	str	r2, [r3], #4
	mov	r2, #1
	b	.L227
.L245:
	rsb	r2, r2, #16
	cmp	r0, #0
	lsl	r2, r2, #2
	beq	.L247
	mov	r0, #8192
	movt	r0, 58645
	orr	r0, r2, r0
.L248:
	mov	r2, #2
	str	r0, [r3], #4
	b	.L246
.L722:
	mov	ip, #61440
	movt	ip, 58144
.L267:
	mov	r1, r3
	str	ip, [r1], #4
	b	.L97
.L155:
	cmp	r2, #0
	orr	r1, r1, #-452984832
	orrge	r2, r2, #8388608
	rsblt	r2, r2, #0
	orr	r2, r2, r3
	orr	r1, r1, #327680
	orr	r3, r2, #-452984832
	mov	r2, ip
	orr	r3, r3, #1048576
	str	r3, [r2], #8
	str	r1, [ip, #4]
	mov	ip, r2
	b	.L154
.L725:
	tst	r0, #16
	mov	r2, #5
	bne	.L343
	tst	r0, #8
	bne	.L341
	b	.L197
.L200:
	cmp	lr, #0
	movne	r2, #2
	bne	.L337
	cmp	r4, #0
	movne	r2, #2
	bne	.L335
	mov	r3, #2
	str	r3, [sp, #48]
	b	.L204
.L202:
	cmp	r4, #0
	beq	.L404
	mov	r2, r4
.L335:
	rsb	r2, r2, #16
	mov	r3, #0
	movt	r3, 58645
	add	r1, r1, #16
	orr	r3, r3, r2, lsl #2
	str	r3, [r1, #-16]
	mov	r3, #4160
	movt	r3, 58645
	str	r3, [r1, #-12]
	mov	r3, #4
	movt	r3, 58669
	str	r3, [r1, #-8]
	movw	r3, #4100
	movt	r3, 58669
	str	r3, [r1, #-4]
	b	.L203
.L198:
	cmp	r3, #0
	mov	r2, #3
	bne	.L339
	cmp	lr, #0
	bne	.L337
	b	.L201
.L179:
	tst	r0, #64
	mov	r3, #5
	bne	.L350
	tst	r0, #128
	beq	.L183
.L348:
	rsb	r3, r3, #16
	mov	r2, #0
	movt	r2, 58629
	add	r1, r1, #16
	orr	r2, r2, r3, lsl #2
	mov	r3, #4
	str	r2, [r1, #-8]
	movt	r3, 58525
	str	r3, [r1, #-16]
	movw	r3, #4100
	movt	r3, 58525
	str	r3, [r1, #-12]
	movw	r3, #4132
	movt	r3, 58629
	str	r3, [r1, #-4]
	b	.L182
.L177:
	tst	r0, #32
	mov	r3, #4
	bne	.L352
	tst	r0, #64
	bne	.L350
	b	.L180
.L181:
	tst	r0, #128
	mov	r3, #6
	beq	.L183
	b	.L348
.L715:
	tst	r0, #8
	mov	r3, #2
	bne	.L684
	tst	r0, #16
	bne	.L354
	b	.L176
.L716:
	cmp	r3, #255
	bne	.L348
	b	.L383
.L402:
	mov	r3, r1
	b	.L310
.L401:
	mov	r3, ip
	b	.L307
.L228:
	sub	r3, r3, #2
	movw	r2, #4336
	and	r0, r3, #15
	movt	r2, 57685
	lsl	r3, r3, #4
	and	r3, r3, #3840
	orr	r3, r3, r0
	orr	r2, r3, r2
	b	.L229
.L247:
	sub	r2, r2, #2
	movw	r0, #8432
	and	ip, r2, #15
	movt	r0, 57685
	lsl	r2, r2, #4
	and	r2, r2, #3840
	orr	r2, r2, ip
	orr	r0, r2, r0
	b	.L248
.L234:
	lsr	r1, r1, #8
	and	r1, r1, #8
	add	r1, r1, r2
	movw	r2, #:lower16:pjit_pcx
	movt	r2, #:upper16:pjit_pcx
	sub	r2, r2, r10
	sub	r2, r2, #16
	add	r2, r2, r1, lsl #4
	ubfx	r2, r2, #2, #24
	orr	r2, r2, #-352321536
	b	.L236
.L253:
	lsr	r1, r2, #8
	movw	r2, #:lower16:pjit_pcx
	and	r1, r1, #8
	movt	r2, #:upper16:pjit_pcx
	add	r1, r1, r4
	sub	r2, r2, r3
	add	r2, r2, r1, lsl #4
	add	r2, r2, #240
	ubfx	r2, r2, #2, #24
	orr	r2, r2, #-352321536
	b	.L255
.L726:
	cmp	r2, #255
	bne	.L335
	b	.L204
.L404:
	mov	r3, #1
	str	r3, [sp, #48]
	b	.L204
.L412:
	mov	r2, #7
	b	.L367
	.size	pjit_fill_c, .-pjit_fill_c
	.section	.rodata
	.align	2
	.set	.LANCHOR0,. + 0
	.type	lentab, %object
	.size	lentab, 128
lentab:
	.ascii	"\001\002\003\002\002\002\002\001\001\002\003\002\002"
	.ascii	"\002\002\001\002\003\004\003\003\003\003\002\002\003"
	.ascii	"\004\003\003\003\003\002\003\004\005\004\004\004\004"
	.ascii	"\003\003\004\005\004\004\004\004\003\002\003\004\003"
	.ascii	"\003\003\003\002\002\003\004\003\003\003\003\002\002"
	.ascii	"\003\004\003\003\003\003\002\002\003\004\003\003\003"
	.ascii	"\003\002\002\003\004\003\003\003\003\002\002\003\004"
	.ascii	"\003\003\003\003\002\002\003\004\003\003\003\003\002"
	.ascii	"\002\003\004\003\003\003\003\002\001\002\003\002\002"
	.ascii	"\002\002\001\001\002\003\002\002\002\002\001"
	.type	cctab, %object
	.size	cctab, 16
cctab:
	.ascii	"\016\017\000\000\003\002\001\000\007\006\005\004\012"
	.ascii	"\013\014\015"
	.ident	"GCC: (15:14.2.rel1-1) 14.2.1 20241119"
