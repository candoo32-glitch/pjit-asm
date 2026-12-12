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
        .file "pjit/blkstate.s"
	.text
	.align	2
	.global	blk_boot
	.syntax unified
	.arm
	.type	blk_boot, %function
blk_boot:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	movw	r3, #:lower16:pjit_blk
	movw	lr, #:lower16:blk_tags
	movt	r3, #:upper16:pjit_blk
	movt	lr, #:upper16:blk_tags
	movw	r0, #1023
	add	r4, lr, #32768
	mov	r1, #15
	strd	r0, [r3, #20]
	mov	r0, #0
	mov	r1, #0
	movw	r2, #:lower16:blk_ring
	str	lr, [r3, #16]
	movt	r2, #:upper16:blk_ring
	str	r2, [r3, #8]
	movw	r2, #65535
	movt	r2, 3
	str	r2, [r3, #12]
	movw	r2, #:lower16:blk_links
	movt	r2, #:upper16:blk_links
	str	r2, [r3, #28]
	movw	r2, #:lower16:.LANCHOR0
	movt	r2, #:upper16:.LANCHOR0
	str	r2, [r3, #32]
.L2:
	strd	r0, [lr], #8
	cmp	lr, r4
	bne	.L2
	movw	lr, #:lower16:blk_links
	movt	lr, #:upper16:blk_links
	add	r4, lr, #16384
	mov	r0, #11
	movw	r1, #511
	strd	r0, [r3, #48]
.L3:
	mov	r0, #0
	mov	r1, #0
	strd	r0, [lr], #8
	cmp	lr, r4
	bne	.L3
	ldr	lr, .L8
	str	lr, [r3, #68]
	ldr	lr, .L8+4
	strd	r0, [lr, #-8]
	mov	r1, #0
	mov	r0, #8192
	str	r1, [r2, #4]
	str	r1, [r3, #1636]
	str	r1, [r3, #1640]
	str	r1, [r3, #1612]
	str	r1, [r3, #1604]
	str	r1, [r3, #1608]
	str	r1, [r3, #1664]
	str	r1, [r3, #1644]
	mov	r1, #1
	str	r1, [r2]
	mov	r1, #256
	movw	r2, #:lower16:pjit_blk_exit
	strd	r0, [r3, #60]
	movt	r2, #:upper16:pjit_blk_exit
	mov	r0, #524288
	movw	r1, #32767
	str	r2, [r3, #36]
	movt	r1, 8
	movw	r2, #:lower16:pjit_blk_call_exit
	pop	{r4, lr}
	movt	r2, #:upper16:pjit_blk_call_exit
	str	r2, [r3, #40]
	movw	r2, #:lower16:pjit_blk_gcall_exit
	movt	r2, #:upper16:pjit_blk_gcall_exit
	str	r2, [r3, #56]
	movw	r2, #:lower16:blk_hook
	movt	r2, #:upper16:blk_hook
	strd	r0, [r3]
	str	r2, [r3, #44]
	b	pjit_blk_fast_clear
.L9:
	.align	2
.L8:
	.word	blk_stack+4096
	.word	pjit_blk+1664
	.size	blk_boot, .-blk_boot
	.align	2
	.global	blk_stub_epoch
	.syntax unified
	.arm
	.type	blk_stub_epoch, %function
blk_stub_epoch:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movw	r3, #:lower16:pjit_blk
	movt	r3, #:upper16:pjit_blk
	bic	r0, r0, #3
	ldr	r2, [r3, #8]
	cmp	r2, #0
	sub	r0, r0, r2
	beq	.L13
	ldr	r2, [r3, #12]
	cmp	r2, r0
	bcc	.L13
	ldr	r2, [r3, #24]
	ldr	r3, [r3, #32]
	lsr	r0, r0, r2
	ldrb	r0, [r0, r3]	@ zero_extendqisi2
	and	r0, r0, #31
	bx	lr
.L13:
	mov	r0, #255
	bx	lr
	.size	blk_stub_epoch, .-blk_stub_epoch
	.align	2
	.global	blk_flush
	.syntax unified
	.arm
	.type	blk_flush, %function
blk_flush:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	movw	r4, #:lower16:pjit_blk
	movt	r4, #:upper16:pjit_blk
	ldr	r3, [r4, #8]
	cmp	r3, #0
	bne	.L20
.L15:
	mov	r3, #0
	str	r3, [r4, #1736]
	pop	{r4, pc}
.L20:
	mov	r0, r4
	bl	bc_flush
	b	.L15
	.size	blk_flush, .-blk_flush
	.global	pjit_tier_cnt
	.global	blk_fast
	.global	pjit_blk
	.bss
	.align	12
	.set	.LANCHOR0,. + 0
	.type	blk_epochs, %object
	.size	blk_epochs, 8
blk_epochs:
	.space	8
	.space	8
	.type	blk_stack, %object
	.size	blk_stack, 4096
blk_stack:
	.space	4096
	.space	48
	.type	blk_links, %object
	.size	blk_links, 16384
blk_links:
	.space	16384
	.type	blk_tags, %object
	.size	blk_tags, 32768
blk_tags:
	.space	32768
	.space	4032
	.type	blk_ring, %object
	.size	blk_ring, 262144
blk_ring:
	.space	262144
	.type	pjit_tier_cnt, %object
	.size	pjit_tier_cnt, 8192
pjit_tier_cnt:
	.space	8192
	.type	blk_fast, %object
	.size	blk_fast, 8192
blk_fast:
	.space	8192
	.type	pjit_blk, %object
	.size	pjit_blk, 10388
pjit_blk:
	.space	10388
	.ident	"GCC: (15:14.2.rel1-1) 14.2.1 20241119"
