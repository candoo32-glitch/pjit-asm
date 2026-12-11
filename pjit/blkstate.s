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
	.file	"blkstate.c"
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
	movt	r3, #:upper16:pjit_blk
	movw	r2, #:lower16:blk_ring
	movt	r2, #:upper16:blk_ring
	str	r2, [r3, #8]
	movw	r2, #65535
	movt	r2, 3
	str	r2, [r3, #12]
	movw	r1, #:lower16:blk_tags
	movt	r1, #:upper16:blk_tags
	str	r1, [r3, #16]
	movw	r2, #1023
	str	r2, [r3, #20]
	mov	r2, #15
	str	r2, [r3, #24]
	movw	r2, #:lower16:blk_links
	movt	r2, #:upper16:blk_links
	str	r2, [r3, #28]
	movw	r0, #:lower16:.LANCHOR0
	movt	r0, #:upper16:.LANCHOR0
	str	r0, [r3, #32]
	sub	r3, r1, #4
	add	r1, r1, #32512
	add	r1, r1, #252
	mov	lr, #0
.L2:
	str	lr, [r3, #4]!
	cmp	r1, r3
	bne	.L2
	movw	r3, #:lower16:pjit_blk
	movt	r3, #:upper16:pjit_blk
	mov	r1, #11
	str	r1, [r3, #48]
	movw	r1, #511
	str	r1, [r3, #52]
	mov	r3, #0
	mov	r1, r3
.L3:
	str	r1, [r2], #4
	add	r3, r3, #1
	cmp	r3, #4096
	bcc	.L3
	ldr	r3, .L9
	add	r0, r0, #7
	mov	r2, #0
.L4:
	strb	r2, [r3, #1]!
	cmp	r3, r0
	bne	.L4
	movw	r3, #:lower16:pjit_blk
	movt	r3, #:upper16:pjit_blk
	mov	r2, #524288
	str	r2, [r3]
	movw	r2, #32767
	movt	r2, 8
	str	r2, [r3, #4]
	movw	r2, #:lower16:.LANCHOR0
	movt	r2, #:upper16:.LANCHOR0
	mov	r1, #1
	strb	r1, [r2]
	movw	r2, #:lower16:pjit_blk_exit
	movt	r2, #:upper16:pjit_blk_exit
	str	r2, [r3, #36]
	movw	r2, #:lower16:pjit_blk_call_exit
	movt	r2, #:upper16:pjit_blk_call_exit
	str	r2, [r3, #40]
	movw	r2, #:lower16:pjit_blk_gcall_exit
	movt	r2, #:upper16:pjit_blk_gcall_exit
	str	r2, [r3, #96]
	movw	r2, #:lower16:blk_hook
	movt	r2, #:upper16:blk_hook
	str	r2, [r3, #44]
	mov	r2, #8192
	str	r2, [r3, #100]
	mov	r2, #256
	str	r2, [r3, #104]
	ldr	r2, .L9+4
	str	r2, [r3, #108]
	mov	r2, #0
	str	r2, [r3, #1680]
	str	r2, [r3, #1676]
	str	r2, [r3, #1652]
	str	r2, [r3, #1648]
	str	r2, [r3, #1644]
	str	r2, [r3, #1704]
	str	r2, [r3, #1700]
	str	r2, [r3, #1696]
	str	r2, [r3, #1684]
	bl	pjit_blk_fast_clear
	pop	{r4, pc}
.L10:
	.align	2
.L9:
	.word	.LANCHOR0-1
	.word	blk_stack+4096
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
	ldr	r3, [r3, #8]
	bic	r0, r0, #3
	sub	r0, r0, r3
	cmp	r3, #0
	beq	.L13
	movw	r3, #:lower16:pjit_blk
	movt	r3, #:upper16:pjit_blk
	ldr	r3, [r3, #12]
	cmp	r3, r0
	bcc	.L14
	movw	r3, #:lower16:pjit_blk
	movt	r3, #:upper16:pjit_blk
	ldr	r2, [r3, #24]
	lsr	r0, r0, r2
	ldr	r3, [r3, #32]
	ldrb	r0, [r0, r3]	@ zero_extendqisi2
	and	r0, r0, #31
	bx	lr
.L13:
	mov	r0, #255
	bx	lr
.L14:
	mov	r0, #255
	bx	lr
	.size	blk_stub_epoch, .-blk_stub_epoch
	.section	.rodata.str1.4,"aMS",%progbits,1
	.align	2
.LC0:
	.ascii	"BKCHECK bad registered stub %08X (ring %08X +%X, in"
	.ascii	" ring %d): words %08X %08X %08X %08X; bk_n %u; regi"
	.ascii	"stry:\000"
	.align	2
.LC1:
	.ascii	" %08X\000"
	.align	2
.LC2:
	.ascii	"\012\000"
	.text
	.align	2
	.global	blk_bk_check
	.syntax unified
	.arm
	.type	blk_bk_check, %function
blk_bk_check:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	sub	sp, sp, #40
	mov	r1, r0
	movw	r3, #:lower16:pjit_blk
	movt	r3, #:upper16:pjit_blk
	ldr	r2, [r3, #8]
	ldr	r3, [r3, #12]
	str	r2, [sp, #24]
	sub	r0, r0, r2
	str	r0, [sp, #28]
	cmp	r0, r3
	bhi	.L16
	ldr	lr, [r1]
	ldr	r4, [r1, #12]
	lsr	r2, lr, #24
	sub	r2, r2, #234
	movw	r0, #57359
	movt	r0, 57760
	cmp	lr, r0
	cmpne	r2, #1
	bhi	.L17
	cmp	r4, #0
	beq	.L15
	ldr	r2, [sp, #24]
	sub	r4, r4, r2
	cmp	r4, r3
	bls	.L15
.L17:
	add	r0, r3, #1
	ldr	r2, [r1]
	str	r2, [sp, #32]
	ldr	r2, [r1, #4]
	str	r2, [sp, #36]
	ldr	lr, [r1, #8]
	ldr	r2, [r1, #12]
	b	.L22
.L16:
	add	r0, r3, #1
	mov	lr, #0
	str	lr, [sp, #36]
	str	lr, [sp, #32]
	mov	r2, lr
.L22:
	movw	r4, #:lower16:pjit_blk
	movt	r4, #:upper16:pjit_blk
	ldr	ip, [r4, #1776]
	str	ip, [sp, #20]
	str	r2, [sp, #16]
	str	lr, [sp, #12]
	ldr	r2, [sp, #36]
	str	r2, [sp, #8]
	ldr	r2, [sp, #32]
	str	r2, [sp, #4]
	ldr	r2, [sp, #28]
	cmp	r2, r3
	movhi	r3, #0
	movls	r3, #1
	str	r3, [sp]
	mov	r3, r0
	ldr	r2, [sp, #24]
	movw	r0, #:lower16:.LC0
	movt	r0, #:upper16:.LC0
	bl	printf
	ldr	r3, [r4, #1776]
	cmp	r3, #0
	beq	.L19
	mov	r4, #0
.L20:
	ldr	r3, .L25
	ldr	r1, [r3, r4, lsl #2]
	movw	r0, #:lower16:.LC1
	movt	r0, #:upper16:.LC1
	bl	printf
	add	r4, r4, #1
	movw	r3, #:lower16:pjit_blk
	movt	r3, #:upper16:pjit_blk
	ldr	r3, [r3, #1776]
	cmp	r3, r4
	movls	r3, #0
	movhi	r3, #1
	cmp	r4, #15
	movhi	r3, #0
	cmp	r3, #0
	bne	.L20
.L19:
	movw	r0, #:lower16:.LC2
	movt	r0, #:upper16:.LC2
	bl	printf
.L21:
	b	.L21
.L15:
	add	sp, sp, #40
	@ sp needed
	pop	{r4, pc}
.L26:
	.align	2
.L25:
	.word	pjit_blk+1780
	.size	blk_bk_check, .-blk_bk_check
	.align	2
	.global	blk_flush
	.syntax unified
	.arm
	.type	blk_flush, %function
blk_flush:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	movw	r3, #:lower16:pjit_blk
	movt	r3, #:upper16:pjit_blk
	ldr	r3, [r3, #8]
	cmp	r3, #0
	bne	.L33
	movw	r3, #:lower16:pjit_blk
	movt	r3, #:upper16:pjit_blk
	mov	r2, #0
	str	r2, [r3, #1776]
	bx	lr
.L33:
	push	{r4, lr}
	movw	r0, #:lower16:pjit_blk
	movt	r0, #:upper16:pjit_blk
	bl	bc_flush
	movw	r3, #:lower16:pjit_blk
	movt	r3, #:upper16:pjit_blk
	mov	r2, #0
	str	r2, [r3, #1776]
	pop	{r4, pc}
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
	.size	pjit_blk, 10484
pjit_blk:
	.space	10484
	.ident	"GCC: (15:14.2.rel1-1) 14.2.1 20241119"
