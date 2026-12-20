// SPDX-License-Identifier: MIT
// quiz-sine: write the routines of Problem D of the quiz here, in RV32I
// assembly. The contracts are in quiz-sine.h; the checks in main.c say what each
// routine must compute, and `make -C <task> quiz` prints what it costs.
//
// Rules: base RV32I only (no M, no CSR, no ecall: scripts/quiz-check.py reads this
// object file); a0 and a1 carry the arguments and the results; s0 to s11 and sp
// must come back as they were; a routine may call another one of this file.
// The harness gives no table: the coefficients A, B and C of quiz_sinq are yours
// to derive and to place (quiz-sine.h says how), and so is Q = 1024.

// No linker relaxation, so that the slots below keep their size in the object file too.
    .option norelax

// The multiplier of this file takes its operand a1 four bits at a time, the top
// digit first (Horner): a0 = 16 * a0 + digit * a2. Each digit has a piece of
// code of its own, a slot of 64 bytes in a table of 16, and the step jumps to
// slot `digit`, so it costs the shifts and adds of that digit and no test of a
// bit. t2 = the address MUL_BASE, and each table is 1 KiB from the next, so the
// offset of a jalr reaches all of them.

// a0 = 16 * a0 + d * a2: an addition for each one bit, and one subtraction in
// place of a run of three or four.
    .macro  HORNER d
    .if \d == 15                // 16 * (r + a) - a
    add     a0, a0, a2
    slli    a0, a0, 4
    sub     a0, a0, a2
    .elseif \d == 14            // 2 * (8 * (r + a) - a)
    add     a0, a0, a2
    slli    a0, a0, 3
    sub     a0, a0, a2
    slli    a0, a0, 1
    .elseif \d == 7             // 8 * (2 * r + a) - a
    slli    a0, a0, 1
    add     a0, a0, a2
    slli    a0, a0, 3
    sub     a0, a0, a2
    .else
    .set    shift, 0
    .irp    bit, 8, 4, 2, 1
    .set    shift, shift + 1
    .if     \d & \bit
    slli    a0, a0, shift
    add     a0, a0, a2
    .set    shift, 0
    .endif
    .endr
    .if     shift
    slli    a0, a0, shift
    .endif
    .endif
    .endm

// Go to the slot of digit n (bits 4n+3..4n of a1) in the table `table`.
    .macro  DISPATCH n, table
    .if \n == 0
    slli    t1, a1, 6
    .elseif \n == 1
    slli    t1, a1, 2
    .else
    srli    t1, a1, 4 * \n - 6
    .endif
    andi    t1, t1, 15 << 6
    add     t1, t1, t2
    jr      \table(t1)
    .endm

    .macro  SLOTS from, to, last, n, table
    .set    digit, \from
    .rept   \to - \from + 1
    .balign 64
    HORNER  digit
    .if     \last
    FINISH
    .else
    DISPATCH \n, \table
    .endif
    .set    digit, digit + 1
    .endr
    .balign 64
    .endm

// Where the tables stand, relative to MUL_BASE (16 slots of 64 bytes each).
    .set    DIGIT3, -2048
    .set    DIGIT2, -1024
    .set    DIGIT1, 0
    .set    DIGIT0, 1024

// The end of a product: a4 is the shift that the caller wants.
    .macro  FINISH
    srl     a0, a0, a4
    ret
    .endm

    .text

    .globl quiz_f32_to_bf16
    .type quiz_f32_to_bf16, @function
quiz_f32_to_bf16:               # a0 = the BF16 pattern of the binary32 pattern a0 (no NaN)
    srli    t0, a0, 16
    lui     t1, 8
    addi    a0, a0, -1
    andi    t0, t0, 1           # the lowest bit that is kept
    add     a0, a0, t1          # + 0x7FFF
    add     a0, a0, t0
    srli    a0, a0, 16
    ret
    .size quiz_f32_to_bf16, .-quiz_f32_to_bf16

    .globl quiz_fold
    .type quiz_fold, @function
quiz_fold:                      # a0 = r (0 to Q), a1 = 1 when the sine of the angle a0 is negative
    // p = the low 11 bits. Read as a signed 11-bit number it is p, or p - 2Q from Q
    // on: its absolute value is p, or 2Q - p, which is r (Q is its own mirror).
    slli    t0, a0, 21
    srli    a1, a0, 11
    srai    t0, t0, 21
    andi    a1, a1, 1           # the half turn bit
    srai    t1, t0, 31
    xor     a0, t0, t1
    sub     a0, a0, t1
    ret
    .size quiz_fold, .-quiz_fold

    .globl quiz_mulq15
    .type quiz_mulq15, @function
quiz_mulq15:                    # a0 = (a0 * a1) >> 15, unsigned, the product below 2^32
    li      a4, 15              # the shift of the product
    lui     t2, %hi(MUL_BASE)
    addi    t2, t2, %lo(MUL_BASE)
    mv      a2, a0
    bgeu    a0, a1, mul_shift   # the smaller operand has fewer digits (at most 4)
    mv      a2, a1
    mv      a1, a0

// a0 = (a1 * a2) >> a4 for a1 below 2^16, with t2 = MUL_BASE. Uses t0 and t1 only.
mul_shift:
    sltiu   t0, a1, 16
    li      a0, 0
    bnez    t0, 1f
    sltiu   t0, a1, 256
    bnez    t0, 2f
    srli    t0, a1, 12
    beqz    t0, 3f
    DISPATCH 3, DIGIT3
1:  slli    t1, a1, 6
    add     t1, t1, t2
    jr      DIGIT0(t1)
2:  DISPATCH 1, DIGIT1
3:  DISPATCH 2, DIGIT2

    .balign 64
mul_digit3:
    SLOTS   0, 15, 0, 2, DIGIT2
mul_digit2:
    SLOTS   0, 15, 0, 1, DIGIT1
MUL_BASE:
mul_digit1:
    SLOTS   0, 15, 0, 0, DIGIT0
mul_digit0:
    SLOTS   0, 15, 1, 0, 0
    .size quiz_mulq15, .-quiz_mulq15

    .globl quiz_sinq
    .type quiz_sinq, @function
quiz_sinq:                      # a0 = P(x / Q) in Q15, x = a0 from 0 to Q
    // The Horner steps of the contract. u is 32 * x, so the factors 32 go into the
    // shifts: u2 = (x * x) >> 5 and p = (x * t) >> 10, with x of 11 bits only.
    mv      t6, ra
    mv      a5, a0              # x
    lui     t2, %hi(MUL_BASE)
    addi    t2, t2, %lo(MUL_BASE)
    mv      a1, a0
    mv      a2, a0
    li      a4, 5
    jal     mul_shift           # u2
    // C = A - 2^14 * 3 = 2269 = 1 + 4 * 63 * 9, from the two equations
    slli    t0, a0, 3
    mv      a1, a0
    add     t0, t0, a0          # 9 * u2
    slli    t1, t0, 6
    lui     a2, 5
    sub     t0, t1, t0          # 63 * 9 * u2
    addi    a2, a2, 442         # B = A + C - 2^15 = 20922
    slli    t0, t0, 2
    add     t0, t0, a0          # C * u2
    li      a4, 15
    srli    t0, t0, 15
    sub     a2, a2, t0          # t = B - ((C * u2) >> 15)
    jal     mul_shift           # (u2 * t) >> 15
    lui     a2, 13
    addi    a2, a2, -1827       # A = 51421
    mv      a1, a5
    sub     a2, a2, a0          # t = A - ((u2 * t) >> 15)
    li      a4, 10
    mv      ra, t6
    j       mul_shift           # (x * t) >> 10, and back to the caller
    .size quiz_sinq, .-quiz_sinq
