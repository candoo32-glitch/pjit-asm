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
        .file "pjit/cache.s"
	.text
	.align	2
	.global	emit_opcode_table
	.syntax unified
	.arm
	.type	emit_opcode_table, %function
emit_opcode_table:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	b	blk_boot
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
	movw	r3, #:lower16:pjit_arena
	movt	r3, #:upper16:pjit_arena
	push	{r4, lr}
	mov	r2, #1
	str	r2, [r3, #92]
	str	r2, [r3, #96]
	ldr	r2, [r3, #2184]
	str	r2, [r3, #2180]
	bl	pjit_bk_unlink
	pop	{r4, lr}
	b	pjit_blk_fast_clear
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
	push	{r4, lr}
	beq	.L20
	movw	r3, #:lower16:.LANCHOR0
	movt	r3, #:upper16:.LANCHOR0
	ldr	r2, [r3]
	cmp	r2, #0
	movne	r3, r2
	beq	.L29
.L14:
	movw	r2, #:lower16:pjit_arena
	movt	r2, #:upper16:pjit_arena
	str	r3, [r2, #104]
	pop	{r4, pc}
.L29:
	sub	r3, r0, #-67108863
	sub	r3, r3, #66060288
	lsrs	r3, r3, #20
	bne	.L27
	movw	lr, #:lower16:pjit_xlat_own
	movt	lr, #:upper16:pjit_xlat_own
.L15:
	sub	r2, r3, #-2147483647
	add	r3, r3, #1
	movw	r1, #4097
	add	r2, lr, r2, lsl #1
.L18:
	strh	r3, [r2, #2]!	@ movhi
	add	r3, r3, #1
	cmp	r3, r1
	bne	.L18
.L19:
	movw	r3, #:lower16:pjit_xlat_own
	movt	r3, #:upper16:pjit_xlat_own
	b	.L14
.L20:
	mov	r3, #4096
	mov	r4, r3
.L12:
	lsr	r1, r3, #1
	movw	lr, #:lower16:pjit_xlat_own
	movt	lr, #:upper16:pjit_xlat_own
	mov	r0, #0
	add	r1, lr, r1, lsl #2
	mov	r2, lr
.L16:
	str	r0, [r2], #4
	cmp	r2, r1
	bne	.L16
	tst	r3, #1
	bic	r2, r3, #1
	moveq	r3, r2
	lslne	r2, r2, #1
	strhne	r0, [lr, r2]	@ movhi
.L17:
	cmp	r4, #4096
	bne	.L15
	b	.L19
.L27:
	cmp	r3, #1
	movweq	lr, #:lower16:pjit_xlat_own
	movteq	lr, #:upper16:pjit_xlat_own
	strheq	r2, [lr]	@ movhi
	beq	.L15
	mov	r4, r3
	b	.L12
	.size	pjit_translate_from, .-pjit_translate_from
	.align	2
	.global	pjit_cache_flush
	.syntax unified
	.arm
	.type	pjit_cache_flush, %function
pjit_cache_flush:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	movw	r1, #:lower16:pjit_arena
	sub	sp, sp, #8
	movt	r1, #:upper16:pjit_arena
	mov	r4, #0
	str	r1, [sp, #4]
	str	r4, [r1, #96]
	bl	pjit_platform_flush
	bl	blk_flush
	movw	r3, #:lower16:pjit_tier_cnt
	movt	r3, #:upper16:pjit_tier_cnt
	add	r2, r3, #8192
	ldr	r1, [sp, #4]
.L31:
	str	r4, [r3]
	add	r3, r3, #8
	str	r4, [r3, #-4]
	cmp	r2, r3
	bne	.L31
	ldr	r3, [r1, #2188]
	mvn	r1, #0
	add	r2, r3, #2048
.L32:
	str	r1, [r3], #4	@ unaligned
	cmp	r3, r2
	bne	.L32
	movw	r3, #:lower16:pjit_cle_tags
	movt	r3, #:upper16:pjit_cle_tags
	add	r1, r3, #65536
	mvn	r2, #0
.L33:
	str	r2, [r3], #4
	cmp	r3, r1
	bne	.L33
	ldr	r3, .L42
	mov	r0, #16777216
	add	r1, r3, #2048
.L34:
	str	r0, [r3]
	mov	r2, #0
	add	r3, r3, #8
	str	r2, [r3, #-4]
	cmp	r1, r3
	bne	.L34
	ldr	r3, .L42+4
	str	r2, [r3, #2344]
	ldr	r3, .L42+8
	add	r1, r3, #1024
.L35:
	str	r2, [r3], #4
	cmp	r3, r1
	bne	.L35
	add	sp, sp, #8
	@ sp needed
	pop	{r4, pc}
.L43:
	.align	2
.L42:
	.word	pjit_arena+128
	.word	pjit_arena+1835008
	.word	pjit_arena+1837608
	.size	pjit_cache_flush, .-pjit_cache_flush
	.align	2
	.global	pjit_irq_enable
	.syntax unified
	.arm
	.type	pjit_irq_enable, %function
pjit_irq_enable:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	str	lr, [sp, #-4]!
	movw	lr, #:lower16:pjit_miss_tags
	movt	lr, #:upper16:pjit_miss_tags
	mvn	r1, #0
	add	r2, lr, #65536
	mov	r3, lr
.L45:
	str	r1, [r3], #4
	cmp	r3, r2
	bne	.L45
	cmp	r0, #0
	movw	r3, #:lower16:pjit_arena
	movw	r1, #:lower16:pjit_prefetch
	movt	r3, #:upper16:pjit_arena
	movt	r1, #:upper16:pjit_prefetch
	movw	r2, #:lower16:pjit_cle_tags
	movt	r2, #:upper16:pjit_cle_tags
	rev	lr, lr
	rev	r2, r2
	str	lr, [r3, #2184]
	str	r2, [r3, #2180]
	movw	r2, #:lower16:pjit_prefetch_poll
	ldr	lr, [sp], #4
	movt	r2, #:upper16:pjit_prefetch_poll
	moveq	r2, r1
	str	r2, [r3, #116]
	movne	r2, #128
	moveq	r2, #0
	str	r2, [r3, #112]
	b	pjit_cache_flush
	.size	pjit_irq_enable, .-pjit_irq_enable
	.align	2
	.global	pjit_cache_init
	.syntax unified
	.arm
	.type	pjit_cache_init, %function
pjit_cache_init:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r2, .L59
	sub	r3, r0, #2097152
	push	{r4, lr}
	movw	r4, #:lower16:pjit_arena
	movt	r4, #:upper16:pjit_arena
	sub	sp, sp, #8
	str	r3, [r4, #64]
	str	r2, [r4, #68]
	bl	pjit_platform_codebits
	str	r0, [r4, #108]
	bl	pjit_platform_codeexact
	str	r0, [r4, #100]
	bl	pjit_platform_xlat
	movw	r3, #:lower16:.LANCHOR0
	movt	r3, #:upper16:.LANCHOR0
	cmp	r0, #0
	str	r0, [r3]
	beq	.L58
.L52:
	ldr	r3, .L59+4
	movw	r1, #:lower16:pjit_cle_tags
	str	r0, [r4, #104]
	movt	r1, #:upper16:pjit_cle_tags
	ldr	r0, .L59+8
	rev	r1, r1
	str	r3, [r4, #2188]
	ldr	r3, [r4, #64]
	str	r0, [r4, #72]
	rev	r3, r3
	str	r1, [r4, #124]
	str	r3, [r4, #120]
	movw	r3, #:lower16:pjit_drsr
	str	r1, [r4, #2180]
	movt	r3, #:upper16:pjit_drsr
	str	r1, [sp, #4]
	str	r3, [r4, #76]
	bl	pjit_cache_flush
	ldr	r0, .L59+8
	movw	lr, #:lower16:pjit_miss_tags
	movt	lr, #:upper16:pjit_miss_tags
	mov	r5, #32768
	add	r3, lr, #65536
	str	r5, [r4, #84]
	mvn	r2, #0
	sub	r5, r0, #1114112
	mov	r0, lr
	ldr	r1, [sp, #4]
.L54:
	str	r2, [r0], #4
	cmp	r0, r3
	bne	.L54
	rev	lr, lr
	mov	r3, #0
	str	r1, [r4, #2180]
	str	r3, [r4, #112]
	movw	r3, #:lower16:pjit_prefetch
	str	lr, [r4, #2184]
	movt	r3, #:upper16:pjit_prefetch
	str	r3, [r4, #116]
	add	sp, sp, #8
	@ sp needed
	pop	{r4, lr}
	b	pjit_cache_flush
.L58:
	movw	r2, #:lower16:pjit_xlat_own
	movt	r2, #:upper16:pjit_xlat_own
	add	r2, r2, #30
	mov	r3, #17
	movw	r1, #4097
	str	r0, [r2, #-30]
	str	r0, [r2, #-26]
	str	r0, [r2, #-22]
	str	r0, [r2, #-18]
	str	r0, [r2, #-14]
	str	r0, [r2, #-10]
	str	r0, [r2, #-6]
	str	r0, [r2, #-2]
.L53:
	strh	r3, [r2, #2]!	@ movhi
	add	r3, r3, #1
	cmp	r3, r1
	bne	.L53
	movw	r0, #:lower16:pjit_xlat_own
	movt	r0, #:upper16:pjit_xlat_own
	b	.L52
.L60:
	.align	2
.L59:
	.word	pjit_arena+2344
	.word	.LANCHOR0+4
	.word	pjit_arena+1116456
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
	.space	4
	.type	pjit_xlat_own, %object
	.size	pjit_xlat_own, 8192
pjit_xlat_own:
	.space	8192
	.type	pjit_place, %object
	.size	pjit_place, 12
pjit_place:
	.space	12
	.space	44
	.type	pjit_cle_tags, %object
	.size	pjit_cle_tags, 65536
pjit_cle_tags:
	.space	65536
	.ident	"GCC: (15:14.2.rel1-1) 14.2.1 20241119"
