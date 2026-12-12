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
        .file "pjit/natfeat.s"
	.text
	.align	2
	.syntax unified
	.arm
	.type	nf_version, %function
nf_version:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	clz	r0, r0
	lsr	r0, r0, #5
	lsl	r0, r0, #16
	bx	lr
	.size	nf_version, .-nf_version
	.align	2
	.syntax unified
	.arm
	.type	nf_stderr, %function
nf_stderr:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	sub	sp, sp, #8
	mov	r0, r1
	bl	read_BE_long
	cmp	r4, #0
	str	r0, [sp, #4]
	beq	.L5
	b	.L12
.L6:
	add	r4, r4, #1
	bl	pjit_console_putc
	cmp	r4, #4096
	beq	.L4
.L5:
	ldr	r3, [sp, #4]
	add	r0, r3, r4
	bl	read_BE_byte
	cmp	r0, #0
	bne	.L6
.L4:
	mov	r0, r4
	add	sp, sp, #8
	@ sp needed
	pop	{r4, pc}
.L12:
	mov	r4, #0
	mov	r0, r4
	add	sp, sp, #8
	@ sp needed
	pop	{r4, pc}
	.size	nf_stderr, .-nf_stderr
	.align	2
	.syntax unified
	.arm
	.type	pjit_clock, %function
pjit_clock:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	cmp	r0, #0
	beq	.L16
	cmp	r0, #1
	beq	.L18
	cmp	r0, #2
	beq	.L19
	mov	r0, #0
	bx	lr
.L16:
	mov	r0, #2
	bx	lr
.L19:
	b	pjit_clock_count
.L18:
	b	pjit_clock_hz
	.size	pjit_clock, .-pjit_clock
	.align	2
	.weak	pjit_platform_natfeats
	.syntax unified
	.arm
	.type	pjit_platform_natfeats, %function
pjit_platform_natfeats:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	mov	r3, r0
	mov	r0, #0
	str	r0, [r3]
	bx	lr
	.size	pjit_platform_natfeats, .-pjit_platform_natfeats
	.section	.rodata.str1.4,"aMS",%progbits,1
	.align	2
.LC0:
	.ascii	"PJIT\000"
	.text
	.align	2
	.weak	pjit_platform_name
	.syntax unified
	.arm
	.type	pjit_platform_name, %function
pjit_platform_name:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movw	r0, #:lower16:.LC0
	movt	r0, #:upper16:.LC0
	bx	lr
	.size	pjit_platform_name, .-pjit_platform_name
	.align	2
	.syntax unified
	.arm
	.type	nf_name, %function
nf_name:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	cmp	r0, #1
	push	{r4, lr}
	sub	sp, sp, #16
	bhi	.L33
	cmp	r0, #0
	mov	r4, r1
	bne	.L39
	mov	r0, r1
	bl	read_BE_long
	str	r0, [sp, #12]
	add	r0, r4, #4
	bl	read_BE_long
	movw	r2, #:lower16:.LC0
	movt	r2, #:upper16:.LC0
	mov	r1, #80
	mov	r3, r0
.L35:
	mov	r0, #0
	b	.L31
.L27:
	ldrb	r1, [r2, r4]	@ zero_extendqisi2
	cmp	r1, #0
	beq	.L30
.L28:
	mov	r0, r4
.L31:
	add	r4, r0, #1
	cmp	r4, r3
	bcs	.L27
	strd	r2, [sp, #4]
	ldr	r3, [sp, #12]
	add	r0, r0, r3
	bl	write_BE_byte
	ldr	r2, [sp, #4]
	ldr	r3, [sp, #8]
	ldrb	r1, [r2, r4]	@ zero_extendqisi2
	cmp	r1, #0
	bne	.L28
	ldr	r3, [sp, #12]
	add	r3, r3, r4
	str	r3, [sp, #12]
	mov	r0, r3
.L32:
	mov	r1, #0
	bl	write_BE_byte
	mov	r0, r4
	add	sp, sp, #16
	@ sp needed
	pop	{r4, pc}
.L39:
	bl	pjit_platform_name
	str	r0, [sp, #4]
	mov	r0, r4
	bl	read_BE_long
	str	r0, [sp, #12]
	add	r0, r4, #4
	bl	read_BE_long
	ldr	r2, [sp, #4]
	mov	r3, r0
	ldrb	r1, [r2]	@ zero_extendqisi2
	cmp	r1, #0
	bne	.L35
	cmp	r0, #0
	bne	.L36
.L33:
	mov	r4, #0
.L22:
	mov	r0, r4
	add	sp, sp, #16
	@ sp needed
	pop	{r4, pc}
.L30:
	cmp	r3, #0
	beq	.L22
	ldr	r2, [sp, #12]
	add	r3, r2, r3
	sub	r3, r3, #1
	str	r3, [sp, #12]
	mov	r0, r3
	b	.L32
.L36:
	ldr	r0, [sp, #12]
	mov	r4, r1
	b	.L32
	.size	nf_name, .-nf_name
	.align	2
	.global	pjit_natfeat_find
	.syntax unified
	.arm
	.type	pjit_natfeat_find, %function
pjit_natfeat_find:
	@ args = 0, pretend = 0, frame = 24
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	sub	sp, sp, #24
	mov	r4, #0
	str	r0, [sp, #12]
	str	r4, [sp, #8]
.L54:
	add	r0, sp, #20
	bl	pjit_platform_natfeats
	ldr	r3, [sp, #8]
	cmp	r3, #3
	mov	r1, r3
	bls	.L60
	ldr	r3, [sp, #20]
	sub	r2, r1, #4
	cmp	r2, r3
	bcs	.L44
	mov	r3, #12
	mla	r0, r3, r1, r0
	subs	r3, r0, #48
	beq	.L44
.L42:
	ldr	r0, [r3]
	ldr	r3, [sp, #12]
	sub	r0, r0, #1
	str	r0, [sp, #4]
	sub	r4, r3, #1
.L53:
	ldrb	r3, [r4, #1]!	@ zero_extendqisi2
	ldr	r1, [sp, #4]
	sub	r2, r3, #65
	cmp	r2, #25
	mov	lr, r3
	ldrb	r2, [r1, #1]!	@ zero_extendqisi2
	str	r1, [sp, #4]
	bhi	.L46
	sub	r1, r2, #65
	add	lr, r3, #32
	cmp	r1, #25
	bls	.L47
	cmp	lr, r2
	beq	.L53
.L49:
	orr	r2, r3, r2
.L52:
	ldr	r3, [sp, #8]
	cmp	r2, #0
	add	r3, r3, #1
	str	r3, [sp, #8]
	bne	.L54
	lsl	r0, r3, #20
	add	sp, sp, #24
	@ sp needed
	pop	{r4, pc}
.L46:
	sub	r0, r2, #65
	mov	r1, r2
	cmp	r0, #25
	bhi	.L50
.L47:
	add	r1, r2, #32
.L50:
	cmp	r1, lr
	bne	.L49
	cmp	r3, #0
	bne	.L53
	b	.L52
.L60:
	movw	r3, #:lower16:.LANCHOR0
	movt	r3, #:upper16:.LANCHOR0
	mov	r2, #12
	mla	r3, r2, r1, r3
	b	.L42
.L44:
	mov	r0, #0
	add	sp, sp, #24
	@ sp needed
	pop	{r4, pc}
	.size	pjit_natfeat_find, .-pjit_natfeat_find
	.align	2
	.global	pjit_natfeat
	.syntax unified
	.arm
	.type	pjit_natfeat, %function
pjit_natfeat:
	@ args = 0, pretend = 0, frame = 24
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	sub	sp, sp, #24
	mov	r4, r1
	str	r0, [sp]
	add	r0, r1, #4
	str	r2, [sp, #8]
	bl	read_BE_long
	ldr	r3, [sp]
	str	r0, [sp, #4]
	cmp	r3, #0
	beq	.L91
	lsrs	r1, r0, #20
	bne	.L75
.L79:
	mov	r0, #0
	mov	r1, r0
.L61:
	add	sp, sp, #24
	@ sp needed
	pop	{r4, pc}
.L75:
	add	r0, sp, #20
	sub	r3, r1, #1
	str	r1, [sp, #12]
	str	r3, [sp]
	bl	pjit_platform_natfeats
	ldr	r3, [sp]
	ldr	r1, [sp, #12]
	cmp	r3, #3
	bls	.L92
	ldr	r2, [sp, #20]
	sub	r1, r1, #5
	cmp	r1, r2
	bcs	.L79
	mov	r2, #12
	mla	r2, r2, r3, r0
	subs	r2, r2, #48
	beq	.L79
.L77:
	ldr	r3, [r2, #4]
	ldr	r1, [sp, #8]
	subs	r3, r3, #0
	movne	r3, #1
	cmp	r1, #0
	movne	r3, #0
	cmp	r3, #0
	str	r3, [sp]
	bne	.L82
	ldr	r3, [sp, #4]
	add	r1, r4, #8
	ldr	r2, [r2, #8]
	ubfx	r0, r3, #0, #20
	blx	r2
	ldr	r3, [sp]
	mov	r1, r3
	add	sp, sp, #24
	@ sp needed
	pop	{r4, pc}
.L91:
	mov	r2, r3
.L73:
	add	r0, sp, #20
	str	r2, [sp]
	bl	pjit_platform_natfeats
	ldr	r2, [sp]
	cmp	r2, #3
	bls	.L93
	ldr	r1, [sp, #20]
	sub	r3, r2, #4
	cmp	r1, r3
	bls	.L79
	mov	r3, #12
	mla	r0, r3, r2, r0
	subs	r3, r0, #48
	beq	.L79
.L64:
	mov	r4, #0
	str	r2, [sp, #8]
	b	.L72
.L95:
	cmp	r0, #0
	beq	.L94
	cmp	r4, #64
	beq	.L69
.L72:
	str	r3, [sp]
	ldr	r3, [sp, #4]
	add	r0, r3, r4
	bl	read_BE_byte
	ldr	r3, [sp]
	sub	r2, r0, #65
	cmp	r2, #25
	mov	r1, r0
	addls	r1, r0, #32
	ldr	r2, [r3]
	ldrb	r2, [r2, r4]	@ zero_extendqisi2
	add	r4, r4, #1
	sub	lr, r2, #65
	cmp	lr, #25
	addls	r2, r2, #32
	cmp	r2, r1
	beq	.L95
.L69:
	ldr	r2, [sp, #8]
	add	r2, r2, #1
	b	.L73
.L94:
	ldr	r3, [sp, #8]
	mov	r1, r0
	add	r3, r3, #1
	lsl	r0, r3, #20
	add	sp, sp, #24
	@ sp needed
	pop	{r4, pc}
.L93:
	movw	r1, #:lower16:.LANCHOR0
	movt	r1, #:upper16:.LANCHOR0
	mov	r3, #12
	mla	r3, r3, r2, r1
	b	.L64
.L92:
	movw	r2, #:lower16:.LANCHOR0
	movt	r2, #:upper16:.LANCHOR0
	mov	r1, #12
	mla	r2, r1, r3, r2
	b	.L77
.L82:
	mov	r0, #0
	mov	r1, #8
	b	.L61
	.size	pjit_natfeat, .-pjit_natfeat
	.align	2
	.global	pjit_natfeat_put_string
	.syntax unified
	.arm
	.type	pjit_natfeat_put_string, %function
pjit_natfeat_put_string:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	mov	r3, r0
	mov	r0, r1
	push	{r4, lr}
	sub	sp, sp, #16
	ldrb	r1, [r3]	@ zero_extendqisi2
	cmp	r1, #0
	beq	.L97
	mov	lr, #0
	str	r0, [sp, #12]
	mov	r0, lr
	b	.L102
.L98:
	ldrb	r1, [r3, r4]	@ zero_extendqisi2
	cmp	r1, #0
	beq	.L101
.L99:
	mov	r0, r4
.L102:
	add	r4, r0, #1
	cmp	r4, r2
	bcs	.L98
	str	r3, [sp, #4]
	ldr	r3, [sp, #12]
	str	r2, [sp, #8]
	add	r0, r3, r0
	bl	write_BE_byte
	ldr	r3, [sp, #4]
	ldr	r2, [sp, #8]
	ldrb	r1, [r3, r4]	@ zero_extendqisi2
	cmp	r1, #0
	bne	.L99
	ldr	r0, [sp, #12]
	add	r0, r0, r4
.L103:
	mov	r1, #0
	bl	write_BE_byte
.L96:
	mov	r0, r4
	add	sp, sp, #16
	@ sp needed
	pop	{r4, pc}
.L101:
	cmp	r2, #0
	ldr	r0, [sp, #12]
	beq	.L96
	sub	r0, r0, #1
	add	r0, r0, r2
	b	.L103
.L97:
	cmp	r2, #0
	moveq	r4, r2
	beq	.L96
	mov	r4, r1
	b	.L103
	.size	pjit_natfeat_put_string, .-pjit_natfeat_put_string
	.section	.rodata.str1.4
	.align	2
.LC1:
	.ascii	"NF_NAME\000"
	.align	2
.LC2:
	.ascii	"NF_VERSION\000"
	.align	2
.LC3:
	.ascii	"NF_STDERR\000"
	.align	2
.LC4:
	.ascii	"PJIT_CLOCK\000"
	.section	.rodata
	.align	2
	.set	.LANCHOR0,. + 0
	.type	basic, %object
	.size	basic, 48
basic:
	.word	.LC1
	.word	0
	.word	nf_name
	.word	.LC2
	.word	0
	.word	nf_version
	.word	.LC3
	.word	0
	.word	nf_stderr
	.word	.LC4
	.word	0
	.word	pjit_clock
	.ident	"GCC: (15:14.2.rel1-1) 14.2.1 20241119"
