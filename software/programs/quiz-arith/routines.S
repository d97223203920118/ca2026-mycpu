// SPDX-License-Identifier: MIT
// quiz-arith: write the routines of Problem C of the quiz here, in RV32I
// assembly. The contracts are in quiz-arith.h; the checks in main.c say what each
// routine must compute, and `make -C <task> quiz` prints what it costs.
//
// Rules: base RV32I only (no M, no CSR, no ecall: scripts/quiz-check.py reads this
// object file); a0 and a1 carry the arguments and the results; s0 to s11 and sp
// must come back as they were; a routine may call another one of this file.

// The multiples 0 to 7 of a0 in a table on the stack: 32 bytes at sp. The two
// multiplications below take their multiplier three bits at a time, and each
// step is a load and an add: no branch, and no loop.
// Clobbers t1 to t6; a0 is free afterwards.
    .macro  MULTIPLES
    addi    sp, sp, -32
    slli    t1, a0, 1           # 2a
    slli    t3, a0, 2           # 4a
    add     t2, t1, a0          # 3a
    add     t4, t3, a0          # 5a
    slli    t5, t2, 1           # 6a
    add     t6, t3, t2          # 7a
    sw      zero, 0(sp)
    sw      a0, 4(sp)
    sw      t1, 8(sp)
    sw      t2, 12(sp)
    sw      t3, 16(sp)
    sw      t4, 20(sp)
    sw      t5, 24(sp)
    sw      t6, 28(sp)
    .endm

// One step: a0 = 8 * a0 + (bits k+2..k of a1) * a. The slli stands between the
// load and its use, so that T4 has no load-use stall here.
    .macro  DIGIT k
    .if \k >= 3
    srli    t0, a1, \k - 2
    .else
    slli    t0, a1, 2
    .endif
    andi    t0, t0, 28
    add     t0, t0, sp
    lw      t0, 0(t0)
    slli    a0, a0, 3
    add     a0, a0, t0
    .endm

// Quotient bit k of quiz_udivmod: if d * 2^k <= r, subtract it and count it.
// Comparing r >> k with d instead of r with d << k cannot overflow.
// r = a1, d = a2, the quotient bits in a0 with bit `base` at bit 0.
    .macro  QBIT k, base
    srli    t0, a1, \k
    bltu    t0, a2, 9f
    slli    t0, a2, \k
    sub     a1, a1, t0
    addi    a0, a0, 1 << (\k - \base)
9:
    .endm

// Root bit k of quiz_isqrt. With the root q so far, (q + 2^k)^2 - q^2 is
// (2q + 2^k) * 2^k: if the remainder a1 holds it, subtract it and set the bit.
// a0 = 2q >> scale, so that every constant fits the immediate of an addi.
    .macro  RBIT k, scale
    addi    t0, a0, 1 << (\k - \scale)
    slli    t0, t0, \k + \scale
    bltu    a1, t0, 9f
    sub     a1, a1, t0
    addi    a0, a0, 2 << (\k - \scale)
9:
    .endm

// The leading zeros of every byte, for quiz_clz5.
    .section .rodata
clz8:
    .byte   8, 7, 6, 6, 5, 5, 5, 5
    .fill   8, 1, 4
    .fill   16, 1, 3
    .fill   32, 1, 2
    .fill   64, 1, 1
    .fill   128, 1, 0

    .text

    .globl quiz_mulu
    .type quiz_mulu, @function
quiz_mulu:                      # a0 = a * b modulo 2^32, a = a0, b = a1
    MULTIPLES
    li      a0, 0
    // start at the highest digit that can be nonzero: 3 comparisons
    srli    t0, a1, 15
    bnez    t0, 2f
    srli    t0, a1, 6
    bnez    t0, 1f
    srli    t0, a1, 3
    beqz    t0, mulu_0
    j       mulu_3
1:  srli    t0, a1, 12
    beqz    t0, mulu_9
    j       mulu_12
2:  srli    t0, a1, 24
    bnez    t0, 3f
    srli    t0, a1, 18
    beqz    t0, mulu_15
    j       mulu_21
3:  srli    t0, a1, 27
    beqz    t0, mulu_24
mulu_30:
    DIGIT   30
mulu_27:
    DIGIT   27
mulu_24:
    DIGIT   24
mulu_21:
    DIGIT   21
mulu_18:
    DIGIT   18
mulu_15:
    DIGIT   15
mulu_12:
    DIGIT   12
mulu_9:
    DIGIT   9
mulu_6:
    DIGIT   6
mulu_3:
    DIGIT   3
mulu_0:
    DIGIT   0
    addi    sp, sp, 32
    ret
    .size quiz_mulu, .-quiz_mulu

    .globl quiz_qmul15
    .type quiz_qmul15, @function
quiz_qmul15:                    # a0 = a * b in Q15, rounded, a tie away from zero
    bgez    a1, 1f              # make b positive: (-a) * (-b) is the same product
    neg     a0, a0
    neg     a1, a1
1:  MULTIPLES
    srli    t0, a1, 13          # the first digit, bits 17..15 of |b| (at most 2^15)
    andi    t0, t0, 28
    add     t0, t0, sp
    lw      a0, 0(t0)
    DIGIT   12
    DIGIT   9
    DIGIT   6
    DIGIT   3
    DIGIT   0
    addi    sp, sp, 32
    // p + 0x4000 rounds a tie up; for a negative p one less rounds it down, away
    // from zero, and changes no other result
    srai    t0, a0, 31
    lui     t1, 4
    add     a0, a0, t0
    add     a0, a0, t1
    srai    a0, a0, 15
    ret
    .size quiz_qmul15, .-quiz_qmul15

    .globl quiz_udivmod
    .type quiz_udivmod, @function
quiz_udivmod:                   # a0 = n / d, a1 = n % d (unsigned, d != 0)
    mv      a2, a1              # d
    mv      a1, a0              # the remainder, n at first
    li      a0, 0
    // start within 4 bits of the top quotient bit: 3 comparisons of n >> k with d
    srli    t0, a1, 16
    bgeu    t0, a2, 2f
    srli    t0, a1, 8
    bgeu    t0, a2, 1f
    srli    t0, a1, 4
    bltu    t0, a2, div_3
    j       div_7
1:  srli    t0, a1, 12
    bltu    t0, a2, div_11
    j       div_15
2:  srli    t0, a1, 24
    bgeu    t0, a2, 3f
    srli    t0, a1, 20
    bltu    t0, a2, div_19
    j       div_23
3:  srli    t0, a1, 28
    bltu    t0, a2, div_27
div_31:
    QBIT    31, 22
    QBIT    30, 22
    QBIT    29, 22
    QBIT    28, 22
div_27:
    QBIT    27, 22
    QBIT    26, 22
    QBIT    25, 22
    QBIT    24, 22
div_23:
    QBIT    23, 22
    QBIT    22, 22
    slli    a0, a0, 11
    QBIT    21, 11
    QBIT    20, 11
div_19:
    QBIT    19, 11
    QBIT    18, 11
    QBIT    17, 11
    QBIT    16, 11
div_15:
    QBIT    15, 11
    QBIT    14, 11
    QBIT    13, 11
    QBIT    12, 11
div_11:
    QBIT    11, 11
    slli    a0, a0, 11
    QBIT    10, 0
    QBIT    9, 0
    QBIT    8, 0
div_7:
    QBIT    7, 0
    QBIT    6, 0
    QBIT    5, 0
    QBIT    4, 0
div_3:
    QBIT    3, 0
    QBIT    2, 0
    QBIT    1, 0
    bltu    a1, a2, 9f
    sub     a1, a1, a2
    addi    a0, a0, 1
9:
    ret
    .size quiz_udivmod, .-quiz_udivmod

    .globl quiz_isqrt
    .type quiz_isqrt, @function
quiz_isqrt:                     # a0 = floor(sqrt(x)), a1 = x - a0 * a0
    mv      a1, a0              # the remainder
    li      a0, 0               # 2q, scaled
    // start within 2 bits of the top root bit: 3 comparisons
    srli    t0, a1, 16
    bnez    t0, 2f
    srli    t0, a1, 8
    bnez    t0, 1f
    srli    t0, a1, 4
    beqz    t0, sqrt_1
    j       sqrt_3
1:  srli    t0, a1, 12
    beqz    t0, sqrt_5
    j       sqrt_7
2:  srli    t0, a1, 24
    bnez    t0, 3f
    srli    t0, a1, 20
    beqz    t0, sqrt_9
    j       sqrt_11
3:  srli    t0, a1, 28
    beqz    t0, sqrt_13
sqrt_15:
    RBIT    15, 8
    RBIT    14, 8
sqrt_13:
    RBIT    13, 8
    RBIT    12, 8
sqrt_11:
    RBIT    11, 8
    RBIT    10, 8
sqrt_9:
    RBIT    9, 8
    RBIT    8, 8
    slli    a0, a0, 8           # back to 2q
sqrt_7:
    RBIT    7, 0
    RBIT    6, 0
sqrt_5:
    RBIT    5, 0
    RBIT    4, 0
sqrt_3:
    RBIT    3, 0
    RBIT    2, 0
sqrt_1:
    RBIT    1, 0
    RBIT    0, 0
    srli    a0, a0, 1
    ret
    .size quiz_isqrt, .-quiz_isqrt

    .globl quiz_smin
    .type quiz_smin, @function
quiz_smin:                      # a0 = the smaller of a0 and a1 (signed)
    blt     a0, a1, 1f
    mv      a0, a1
1:  ret
    .size quiz_smin, .-quiz_smin

    .globl quiz_clz5
    .type quiz_clz5, @function
quiz_clz5:                      # a0 = the leading zeros of a0 (a0 != 0)
    srli    t0, a0, 16
    bnez    t0, 2f
    srli    t1, a0, 8
    bnez    t1, 1f
    lui     t2, %hi(clz8)       # v < 2^8
    add     t2, t2, a0
    lbu     a0, %lo(clz8)(t2)
    addi    a0, a0, 24
    ret
1:  lui     t2, %hi(clz8)       # v < 2^16
    add     t2, t2, t1
    lbu     a0, %lo(clz8)(t2)
    addi    a0, a0, 16
    ret
2:  srli    t1, a0, 24
    bnez    t1, 3f
    lui     t2, %hi(clz8)       # v < 2^24
    add     t2, t2, t0
    lbu     a0, %lo(clz8)(t2)
    addi    a0, a0, 8
    ret
3:  lui     t2, %hi(clz8)
    add     t2, t2, t1
    lbu     a0, %lo(clz8)(t2)
    ret
    .size quiz_clz5, .-quiz_clz5
