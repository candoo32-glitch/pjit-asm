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
        .file "pjit/pjit.s"
	.text
	.align	2
	.global	pjit_ext_word_count
	.syntax unified
	.arm
	.type	pjit_ext_word_count, %function
pjit_ext_word_count:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movw	r3, #:lower16:pjit_arena
	movt	r3, #:upper16:pjit_arena
	add	r3, r3, r0
	movw	r2, #2344
	movt	r2, 16
	ldrb	r3, [r3, r2]	@ zero_extendqisi2
	lsr	r2, r3, #4
	cmp	r2, #2
	beq	.L6
	bls	.L15
	sub	r2, r2, #3
	cmp	r2, #4
	movcc	r1, #3
	movcs	r1, #2
	movcc	r0, #4
	movcs	r0, #3
	movcc	r2, #2
	movcs	r2, #1
.L2:
	and	r3, r3, #15
	cmp	r3, #2
	bxeq	lr
	bhi	.L5
	cmp	r3, #1
	movne	r0, r2
	moveq	r0, r1
	bx	lr
.L15:
	cmp	r2, #1
	movne	r1, #2
	moveq	r1, #3
	movne	r0, #3
	moveq	r0, #4
	movne	r2, #1
	moveq	r2, #2
	b	.L2
.L6:
	mov	r1, #4
	mov	r0, #5
	mov	r2, #3
	b	.L2
.L5:
	sub	r3, r3, #3
	cmp	r3, #2
	movls	r0, r1
	movhi	r0, r2
	bx	lr
	.size	pjit_ext_word_count, .-pjit_ext_word_count
	.align	2
	.global	pjit_arm_reads_reg
	.syntax unified
	.arm
	.type	pjit_arm_reads_reg, %function
pjit_arm_reads_reg:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	tst	r0, #201326592
	sub	sp, sp, #8
	ubfx	r3, r0, #12, #4
	ubfx	lr, r0, #16, #4
	and	r2, r0, #15
	str	r3, [sp, #4]
	ubfx	r3, r0, #26, #2
	beq	.L17
	cmp	r3, #1
	beq	.L18
.L34:
	mov	r0, #0
.L16:
	add	sp, sp, #8
	@ sp needed
	pop	{r4, pc}
.L18:
	cmp	lr, r1
	beq	.L29
	sub	r2, r2, r1
	clz	r2, r2
	lsr	r2, r2, #5
	ands	r2, r2, r0, lsr #25
	bne	.L29
	ldr	r2, [sp, #4]
	ubfx	r0, r0, #20, #1
	eor	r3, r0, #1
	cmp	r2, r1
	movne	r0, #0
	andeq	r0, r3, #1
	add	sp, sp, #8
	@ sp needed
	pop	{r4, pc}
.L17:
	and	r4, r0, #267386880
	cmp	r4, #50331648
	beq	.L34
	cmp	r4, #54525952
	beq	.L35
	mov	r3, #144
	movt	r3, 3584
	and	r3, r3, r0
	cmp	r3, #144
	beq	.L36
.L21:
	and	r3, r0, #27262976
	subs	r3, r3, #27262976
	movne	r3, #1
	cmp	lr, r1
	movne	r3, #0
	cmp	r3, #0
	bne	.L26
	ubfx	lr, r0, #25, #1
	eor	r3, lr, #1
	cmp	r2, r1
	movne	r3, #0
	andeq	r3, r3, #1
	cmp	r3, #0
	bne	.L26
	cmp	lr, #0
	bne	.L29
	ubfx	r2, r0, #8, #4
	ubfx	r3, r0, #4, #1
	cmp	r2, r1
	movne	r0, #0
	andeq	r0, r3, #1
	b	.L16
.L36:
	tst	r0, #96
	beq	.L21
	cmp	lr, r1
	beq	.L26
	ubfx	r3, r0, #22, #1
	eor	r3, r3, #1
	cmp	r2, r1
	movne	r3, #0
	andeq	r3, r3, #1
	cmp	r3, #0
	bne	.L26
	ubfx	r3, r0, #20, #1
	ldr	r2, [sp, #4]
	eor	r3, r3, #1
	cmp	r2, r1
	movne	r0, #0
	andeq	r0, r3, #1
	b	.L16
.L26:
	mov	r0, #1
	add	sp, sp, #8
	@ sp needed
	pop	{r4, pc}
.L29:
	mov	r0, r3
	add	sp, sp, #8
	@ sp needed
	pop	{r4, pc}
.L35:
	ldr	r3, [sp, #4]
	sub	r0, r3, r1
	clz	r0, r0
	lsr	r0, r0, #5
	b	.L16
	.size	pjit_arm_reads_reg, .-pjit_arm_reads_reg
	.ident	"GCC: (15:14.2.rel1-1) 14.2.1 20241119"
