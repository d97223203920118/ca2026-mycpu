// SPDX-License-Identifier: MIT
// quiz-nn: write the routines of Problem E of the quiz here, in RV32I assembly.
// The contracts are in quiz-nn.h; the checks in main.c say what each routine
// must compute, and `make -C <task> quiz` prints what it costs.
//
// Rules: base RV32I only (no M, no CSR, no ecall: scripts/quiz-check.py reads this
// object file); a0 and a1 carry the arguments and the results; s0 to s11 and sp
// must come back as they were; a routine may call another one of this file.
// quiz_states (the array of states) is defined by main.c: use
// lui/addi with %hi(quiz_states) and %lo(quiz_states). The tables of the network
// come in through the pointer in a1 of quiz_net.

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
    .set    DIGIT0, -1024
    .set    DIGIT1, 0
    .set    DIGIT2, 1024

    .macro  FINISH
    ret
    .endm

// Copy the 32 bytes at offset `at`, 8 words at a time: no load is next to its use.
    .macro  COPY32 at
    lw      t0, \at + 0(a1)
    lw      t1, \at + 4(a1)
    lw      t2, \at + 8(a1)
    lw      t3, \at + 12(a1)
    lw      t4, \at + 16(a1)
    lw      t5, \at + 20(a1)
    lw      t6, \at + 24(a1)
    lw      a2, \at + 28(a1)
    sw      t0, \at + 0(a0)
    sw      t1, \at + 4(a0)
    sw      t2, \at + 8(a0)
    sw      t3, \at + 12(a0)
    sw      t4, \at + 16(a0)
    sw      t5, \at + 20(a0)
    sw      t6, \at + 24(a0)
    sw      a2, \at + 28(a0)
    .endm

    .text

    .globl quiz_rank
    .type quiz_rank, @function
quiz_rank:                      # a0 = p * 1197 + o, p = a0, o = a1
    slli    t0, a0, 3
    add     t0, t0, a0          # 9p
    slli    t0, t0, 1
    add     t0, t0, a0          # 19p
    slli    t1, t0, 6
    sub     t0, t1, t0          # 63 * 19p = 1197p
    add     a0, t0, a1
    ret
    .size quiz_rank, .-quiz_rank

    .globl quiz_slot
    .type quiz_slot, @function
quiz_slot:                      # a0 = quiz_states + 130 * i, i = a0
    slli    t0, a0, 7
    slli    t1, a0, 1
    lui     a0, %hi(quiz_states)
    add     t0, t0, t1          # 130 * i
    addi    a0, a0, %lo(quiz_states)
    add     a0, a0, t0
    ret
    .size quiz_slot, .-quiz_slot

    .globl quiz_state_copy
    .type quiz_state_copy, @function
quiz_state_copy:                # element dst = element src, dst = a0, src = a1 (even)
    slli    t0, a0, 7
    slli    a0, a0, 1
    slli    t1, a1, 7
    slli    a1, a1, 1
    lui     t2, %hi(quiz_states)
    add     a0, a0, t0          # 130 * dst
    addi    t2, t2, %lo(quiz_states)
    add     a1, a1, t1          # 130 * src
    add     a0, a0, t2
    add     a1, a1, t2
    COPY32  0
    COPY32  32
    COPY32  64
    COPY32  96
    lhu     t0, 128(a1)
    sh      t0, 128(a0)
    ret
    .size quiz_state_copy, .-quiz_state_copy

    .globl quiz_mul16
    .type quiz_mul16, @function
quiz_mul16:                     # a0 = a * b, a = a0, b = a1 from -4096 to 4096
    lui     t2, %hi(MUL_BASE)
    addi    t2, t2, %lo(MUL_BASE)
    mv      a2, a0

// a0 = a1 * a2 for a1 from -4096 to 4096, with t2 = MUL_BASE. Uses t0 and t1, and
// may negate a1 and a2. mul_positive is the entry for a1 >= 0.
mul_signed:
    bgez    a1, mul_positive
    neg     a1, a1              # (-b) * (-a)
    neg     a2, a2
mul_positive:
    sltiu   t0, a1, 16
    li      a0, 0
    bnez    t0, 1f
    sltiu   t0, a1, 256
    bnez    t0, 2f
    srli    t1, a1, 8           # 0 to 16: |b| may be 4096
    slli    t1, t1, 6
    add     t1, t1, t2
    jr      DIGIT2(t1)
1:  slli    t1, a1, 6
    add     t1, t1, t2
    jr      DIGIT0(t1)
2:  DISPATCH 1, DIGIT1

    .balign 64
mul_digit0:
    SLOTS   0, 15, 1, 0, 0
MUL_BASE:
mul_digit1:
    SLOTS   0, 15, 0, 0, DIGIT0
mul_digit2:
    SLOTS   0, 15, 0, 1, DIGIT1
    slli    a0, a2, 4           # digit 16: only |b| = 4096, the first step
    DISPATCH 1, DIGIT1
    .size quiz_mul16, .-quiz_mul16

    .globl quiz_net
    .type quiz_net, @function
quiz_net:                       # a0 = the sine of u in Q4.12, u = a0, tables at a1
    // mul_signed leaves a3 to a7 and t3 to t6 alone, so nothing goes to the stack:
    // a3 = u, a4 = &W[j], a5 = &W[8], a6 = the sum, a7 = TAB, t6 = the return address
    mv      t6, ra
    lh      a6, 48(a1)
    lui     t2, %hi(MUL_BASE)
    mv      a3, a0
    mv      a4, a1
    addi    a5, a1, 16
    addi    a7, a1, 50
    addi    t2, t2, %lo(MUL_BASE)
    slli    a6, a6, 12          # B2 * 4096
1:  lh      a2, 0(a4)
    mv      a1, a3
    jal     mul_positive        # W[j] * u
    lh      t0, 16(a4)
    srai    a0, a0, 12
    lui     t1, 4
    add     a0, a0, t0          # z
    lui     t0, 8
    add     a0, a0, t1          # z + 16384
    bgeu    a0, t0, 3f          # outside 0..32767: saturate
2:  srli    t0, a0, 10
    slli    t0, t0, 1
    add     t0, t0, a7
    lh      t4, 0(t0)           # TAB[i]
    lh      a2, 2(t0)           # TAB[i + 1]
    andi    a1, a0, 1023        # f
    sub     a2, a2, t4
    jal     mul_positive
    lh      a2, 32(a4)
    srai    a0, a0, 10
    add     a1, a0, t4          # the activation, within the range of the table
    jal     mul_signed          # V[j] * act
    addi    a4, a4, 2
    add     a6, a6, a0
    bne     a4, a5, 1b
    srai    a0, a6, 12
    jr      t6
3:  srai    a0, a0, 31          # below: -1, above: 0
    not     a0, a0
    srli    a0, a0, 17          # below: 0, above: 32767
    j       2b
    .size quiz_net, .-quiz_net

    .globl quiz_dfs
    .type quiz_dfs, @function
quiz_dfs:                       # a0 = sum over m = n..0 of (x ^ m), n = a0, x = a1
    beqz    a0, 1f
    addi    sp, sp, -16
    xor     t0, a0, a1
    sw      ra, 12(sp)
    sw      t0, 8(sp)           # this level's term, kept across the call
    addi    a0, a0, -1
    jal     quiz_dfs            # x stays in a1: no level changes it
    lw      ra, 12(sp)
    lw      t0, 8(sp)
    addi    sp, sp, 16
    add     a0, a0, t0
    ret
1:  mv      a0, a1
    ret
    .size quiz_dfs, .-quiz_dfs
