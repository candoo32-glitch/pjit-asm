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
	.eabi_attribute 30, 1
	.eabi_attribute 34, 1
	.eabi_attribute 18, 4
	.file	"cache.c"
	.text
	.align	2
	.global	emit_opcode_table
	.syntax unified
	.arm
	.type	emit_opcode_table, %function
emit_opcode_table:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	bl	blk_boot
	pop	{r4, pc}
	.size	emit_opcode_table, .-emit_opcode_table
	.align	2
	.weak	pjit_platform_code
	.syntax unified
	.arm
	.type	pjit_platform_code, %function
pjit_platform_code:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	bx	lr
	.size	pjit_platform_code, .-pjit_platform_code
	.align	2
	.weak	pjit_platform_line
	.syntax unified
	.arm
	.type	pjit_platform_line, %function
pjit_platform_line:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	mov	r0, #1
	bx	lr
	.size	pjit_platform_line, .-pjit_platform_line
	.align	2
	.weak	pjit_platform_flush
	.syntax unified
	.arm
	.type	pjit_platform_flush, %function
pjit_platform_flush:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	bx	lr
	.size	pjit_platform_flush, .-pjit_platform_flush
	.align	2
	.weak	pjit_platform_codeexact
	.syntax unified
	.arm
	.type	pjit_platform_codeexact, %function
pjit_platform_codeexact:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	mov	r0, #0
	bx	lr
	.size	pjit_platform_codeexact, .-pjit_platform_codeexact
	.align	2
	.weak	pjit_platform_codebits
	.syntax unified
	.arm
	.type	pjit_platform_codebits, %function
pjit_platform_codebits:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	mov	r0, #0
	bx	lr
	.size	pjit_platform_codebits, .-pjit_platform_codebits
	.align	2
	.weak	pjit_platform_xlat
	.syntax unified
	.arm
	.type	pjit_platform_xlat, %function
pjit_platform_xlat:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	mov	r0, #0
	bx	lr
	.size	pjit_platform_xlat, .-pjit_platform_xlat
	.align	2
	.global	pjit_post_flush
	.syntax unified
	.arm
	.type	pjit_post_flush, %function
pjit_post_flush:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	movw	r3, #:lower16:pjit_arena
	movt	r3, #:upper16:pjit_arena
	mov	r2, #1
	str	r2, [r3, #96]
	str	r2, [r3, #92]
	ldr	r2, [r3, #2184]
	str	r2, [r3, #2180]
	bl	pjit_bk_unlink
	bl	pjit_blk_fast_clear
	pop	{r4, pc}
	.size	pjit_post_flush, .-pjit_post_flush
	.align	2
	.global	pjit_translate_from
	.syntax unified
	.arm
	.type	pjit_translate_from, %function
pjit_translate_from:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	cmn	r0, #1
	beq	.L17
	movw	r3, #:lower16:.LANCHOR0
	movt	r3, #:upper16:.LANCHOR0
	ldr	r3, [r3]
	cmp	r3, #0
	beq	.L23
	movw	r2, #:lower16:pjit_arena
	movt	r2, #:upper16:pjit_arena
	str	r3, [r2, #104]
	bx	lr
.L23:
	sub	r0, r0, #-67108863
	sub	r0, r0, #66060288
	lsr	r0, r0, #20
	b	.L12
.L17:
	mov	r0, #4096
.L12:
	str	lr, [sp, #-4]!
	ldr	r1, .L24
	mov	r3, #0
	mov	lr, r3
.L16:
	cmp	r0, r3
	addls	r2, r3, #1
	uxthls	r2, r2
	movhi	r2, lr
	strh	r2, [r1, #2]!	@ movhi
	add	r3, r3, #1
	cmp	r3, #4096
	bne	.L16
	movw	r3, #:lower16:pjit_xlat_own
	movt	r3, #:upper16:pjit_xlat_own
	movw	r2, #:lower16:pjit_arena
	movt	r2, #:upper16:pjit_arena
	str	r3, [r2, #104]
	ldr	pc, [sp], #4
.L25:
	.align	2
.L24:
	.word	pjit_xlat_own-2
	.size	pjit_translate_from, .-pjit_translate_from
	.align	2
	.global	pjit_cache_flush
	.syntax unified
	.arm
	.type	pjit_cache_flush, %function
pjit_cache_flush:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	movw	r3, #:lower16:pjit_arena
	movt	r3, #:upper16:pjit_arena
	mov	r2, #0
	str	r2, [r3, #96]
	bl	pjit_platform_flush
	bl	blk_flush
	ldr	r3, .L39
	add	r1, r3, #8192
	mov	r2, #0
.L27:
	str	r2, [r3, #4]!
	cmp	r3, r1
	bne	.L27
	mov	r3, #0
	movw	r0, #:lower16:pjit_arena
	movt	r0, #:upper16:pjit_arena
.L28:
	ldr	r2, [r0, #2188]
	mvn	r1, #0
	strh	r1, [r2, r3]	@ movhi
	add	r3, r3, #2
	cmp	r3, #2048
	bne	.L28
	ldr	r3, .L39+4
	add	r1, r3, #65536
	mvn	r2, #0
.L29:
	strh	r2, [r3, #2]!	@ movhi
	cmp	r3, r1
	bne	.L29
	movw	r0, #:lower16:pjit_arena
	movt	r0, #:upper16:pjit_arena
	add	lr, r0, #2048
	mov	r3, r0
	mov	r1, #16777216
.L30:
	str	r1, [r3, #128]
	mov	r2, #0
	str	r2, [r3, #132]
	add	r3, r3, #8
	cmp	r3, lr
	bne	.L30
	ldr	r3, .L39+8
	str	r2, [r3, #2440]
	ldr	r3, .L39+12
	movw	r2, #3719
	movt	r2, 28
	add	r2, r0, r2
	mov	r1, #0
.L31:
	strb	r1, [r3, #1]!
	cmp	r3, r2
	bne	.L31
	pop	{r4, pc}
.L40:
	.align	2
.L39:
	.word	pjit_tier_cnt-4
	.word	pjit_cle_tags-2
	.word	pjit_arena+1835008
	.word	pjit_arena+1837703
	.size	pjit_cache_flush, .-pjit_cache_flush
	.align	2
	.global	pjit_irq_enable
	.syntax unified
	.arm
	.type	pjit_irq_enable, %function
pjit_irq_enable:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	ldr	r3, .L47
	add	lr, r3, #2
	add	r1, r3, #65536
	mvn	r2, #0
.L42:
	strh	r2, [r3, #2]!	@ movhi
	cmp	r3, r1
	bne	.L42
	rev	r2, lr
	movw	r3, #:lower16:pjit_arena
	movt	r3, #:upper16:pjit_arena
	str	r2, [r3, #2184]
	subs	r2, r0, #0
	movne	r2, #1
	lsl	r2, r2, #7
	str	r2, [r3, #112]
	movw	r2, #:lower16:pjit_cle_tags
	movt	r2, #:upper16:pjit_cle_tags
	rev	r2, r2
	str	r2, [r3, #2180]
	movw	r3, #:lower16:pjit_prefetch
	movt	r3, #:upper16:pjit_prefetch
	movw	r2, #:lower16:pjit_prefetch_poll
	movt	r2, #:upper16:pjit_prefetch_poll
	cmp	r0, #0
	movne	r3, r2
	movw	r2, #:lower16:pjit_arena
	movt	r2, #:upper16:pjit_arena
	str	r3, [r2, #116]
	bl	pjit_cache_flush
	pop	{r4, pc}
.L48:
	.align	2
.L47:
	.word	pjit_miss_tags-2
	.size	pjit_irq_enable, .-pjit_irq_enable
	.align	2
	.global	pjit_cache_init
	.syntax unified
	.arm
	.type	pjit_cache_init, %function
pjit_cache_init:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	sub	sp, sp, #8
	movw	r4, #:lower16:pjit_arena
	movt	r4, #:upper16:pjit_arena
	sub	r0, r0, #2097152
	str	r0, [r4, #64]
	ldr	r3, .L51
	str	r3, [r4, #68]
	bl	pjit_platform_codebits
	str	r0, [r4, #108]
	bl	pjit_platform_codeexact
	str	r0, [r4, #100]
	bl	pjit_platform_xlat
	movw	r3, #:lower16:.LANCHOR0
	movt	r3, #:upper16:.LANCHOR0
	str	r0, [r3], #4
	str	r3, [sp, #4]
	mov	r0, #16777216
	bl	pjit_translate_from
	movw	r3, #:lower16:pjit_drsr
	movt	r3, #:upper16:pjit_drsr
	str	r3, [r4, #76]
	ldr	r3, .L51+4
	str	r3, [r4, #72]
	ldr	r3, [sp, #4]
	str	r3, [r4, #2188]
	ldr	r3, [r4, #64]
	rev	r3, r3
	str	r3, [r4, #120]
	movw	r3, #:lower16:pjit_cle_tags
	movt	r3, #:upper16:pjit_cle_tags
	rev	r3, r3
	str	r3, [r4, #124]
	str	r3, [r4, #2180]
	bl	pjit_cache_flush
	ldr	r5, .L51
	mov	r3, #32768
	str	r3, [r4, #84]
	mov	r0, #0
	bl	pjit_irq_enable
	add	sp, sp, #8
	@ sp needed
	pop	{r4, pc}
.L52:
	.align	2
.L51:
	.word	pjit_arena+2440
	.word	pjit_arena+1116552
	.size	pjit_cache_init, .-pjit_cache_init
	.global	pjit_xlat_platform
	.global	pjit_place
	.global	pjit_cle_tags
	.bss
	.align	6
	.set	.LANCHOR0,. + 0
	.type	pjit_xlat_platform, %object
	.size	pjit_xlat_platform, 4
pjit_xlat_platform:
	.space	4
	.type	line_tags.0, %object
	.size	line_tags.0, 2048
line_tags.0:
	.space	2048
	.type	pjit_miss_tags, %object
	.size	pjit_miss_tags, 65536
pjit_miss_tags:
	.space	65536
	.type	pjit_xlat_own, %object
	.size	pjit_xlat_own, 8192
pjit_xlat_own:
	.space	8192
	.type	pjit_place, %object
	.size	pjit_place, 12
pjit_place:
	.space	12
	.space	48
	.type	pjit_cle_tags, %object
	.size	pjit_cle_tags, 65536
pjit_cle_tags:
	.space	65536
	.ident	"GCC: (15:14.2.rel1-1) 14.2.1 20241119"
