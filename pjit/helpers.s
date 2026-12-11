/*
 * helpers.s -- ARM-side helpers used by the translator's table audit.
 * Replaces the C implementation formerly in pjit/pjit.c.
 */
    .syntax unified
    .arm
    .include "asm_offsets.inc"

    .text
    .align  2

/* uint32_t pjit_ext_word_count(uint16_t opcode)
 * r0 = opcode. pjit_arena.ext is immediately after the DT and is reached from
 * the arena base by CPU_SIZE + ARENA_EXT (ARENA_EXT itself is relative to r5).
 */
    .global pjit_ext_word_count
    .type   pjit_ext_word_count, %function
pjit_ext_word_count:
    uxth    r0, r0                  /* uint16_t opcode: ignore unspecified high argument bits */
    ldr     r1, =pjit_arena
    ldr     r12, =CPU_SIZE + ARENA_EXT
    add     r1, r1, r12
    ldrb    r2, [r1, r0]

    mov     r3, #1                  /* opcode word */
    mov     r1, r2, lsr #4
    and     r1, r1, #15             /* source extension class */
    cmp     r1, #2                  /* EXT_I32 */
    addeq   r3, r3, #2
    beq     1f
    cmp     r1, #1                  /* EXT_I16 */
    cmpne   r1, #3                  /* EXT_D8_XAREG */
    cmpne   r1, #4                  /* EXT_D16_PC */
    cmpne   r1, #5                  /* EXT_D8_XPC */
    cmpne   r1, #6                  /* EXT_BDISP (source only) */
    addne   r3, r3, #0              /* preserve flags without changing value */
    addeq   r3, r3, #1
1:
    and     r1, r2, #15             /* destination extension class */
    cmp     r1, #2                  /* EXT_I32 */
    addeq   r3, r3, #2
    beq     2f
    cmp     r1, #1                  /* EXT_I16 */
    cmpne   r1, #3                  /* EXT_D8_XAREG */
    cmpne   r1, #4                  /* EXT_D16_PC */
    cmpne   r1, #5                  /* EXT_D8_XPC */
    addeq   r3, r3, #1
2:
    mov     r0, r3
    bx      lr
    .size   pjit_ext_word_count, .-pjit_ext_word_count

/* int pjit_arm_reads_reg(uint32_t word, unsigned reg)
 * Conservative register-use decoder for ARM words emitted as translator
 * leaders. r0 = instruction, r1 = register number, r0 = boolean result.
 */
    .global pjit_arm_reads_reg
    .type   pjit_arm_reads_reg, %function
pjit_arm_reads_reg:
    and     r2, r0, #0xC000000
    mov     r2, r2, lsr #26
    cmp     r2, #0
    beq     .Lclass0
    cmp     r2, #1
    beq     .Lclass1
    mov     r0, #0
    bx      lr

.Lclass0:
    /* MOVW reads no GPR. */
    ldr     r2, =0x0FF00000
    and     r3, r0, r2
    ldr     r2, =0x03000000
    cmp     r3, r2
    moveq   r0, #0
    bxeq    lr

    /* MOVT reads Rd as its old low half. */
    ldr     r2, =0x03400000
    cmp     r3, r2
    bne     .Lhalfword
    mov     r2, r0, lsr #12
    and     r2, r2, #15
    cmp     r2, r1
    moveq   r0, #1
    movne   r0, #0
    bx      lr

.Lhalfword:
    /* Halfword/signed-byte transfer class recognized by the original C. */
    ldr     r2, =0x0E000090
    and     r3, r0, r2
    cmp     r3, #0x90
    bne     .Ldata_proc
    tst     r0, #0x60
    beq     .Ldata_proc
    mov     r2, r0, lsr #16       /* Rn */
    and     r2, r2, #15
    cmp     r2, r1
    moveq   r0, #1
    bxeq    lr
    tst     r0, #(1 << 22)        /* register-offset form reads Rm */
    bne     .Lhalfword_rd
    and     r2, r0, #15
    cmp     r2, r1
    moveq   r0, #1
    bxeq    lr
.Lhalfword_rd:
    tst     r0, #(1 << 20)        /* loads do not read Rd; stores do */
    bne     .Lfalse
    mov     r2, r0, lsr #12
    and     r2, r2, #15
    cmp     r2, r1
    moveq   r0, #1
    movne   r0, #0
    bx      lr

.Ldata_proc:
    mov     r2, r0, lsr #21
    and     r2, r2, #15          /* opcode */
    cmp     r2, #13               /* MOV does not read Rn */
    beq     .Ldp_no_rn
    cmp     r2, #15               /* MVN does not read Rn */
    beq     .Ldp_no_rn
    mov     r3, r0, lsr #16
    and     r3, r3, #15
    cmp     r3, r1
    moveq   r0, #1
    bxeq    lr
.Ldp_no_rn:
    tst     r0, #(1 << 25)        /* immediate operand has no Rm/Rs */
    bne     .Lfalse
    and     r2, r0, #15           /* Rm */
    cmp     r2, r1
    moveq   r0, #1
    bxeq    lr
    tst     r0, #(1 << 4)         /* register-shift form reads Rs too */
    beq     .Lfalse
    mov     r2, r0, lsr #8
    and     r2, r2, #15
    cmp     r2, r1
    moveq   r0, #1
    movne   r0, #0
    bx      lr

.Lclass1:
    /* Single data transfer: Rn, register offset Rm, and stored Rd. */
    mov     r2, r0, lsr #16
    and     r2, r2, #15
    cmp     r2, r1
    moveq   r0, #1
    bxeq    lr
    tst     r0, #(1 << 25)
    beq     .Lsingle_rd
    and     r2, r0, #15
    cmp     r2, r1
    moveq   r0, #1
    bxeq    lr
.Lsingle_rd:
    tst     r0, #(1 << 20)        /* loads don't read Rd; stores do */
    bne     .Lfalse
    mov     r2, r0, lsr #12
    and     r2, r2, #15
    cmp     r2, r1
    moveq   r0, #1
    movne   r0, #0
    bx      lr

.Lfalse:
    mov     r0, #0
    bx      lr
    .size   pjit_arm_reads_reg, .-pjit_arm_reads_reg
