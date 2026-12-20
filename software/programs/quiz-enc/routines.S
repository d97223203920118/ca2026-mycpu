// SPDX-License-Identifier: MIT
// quiz-enc: write the instruction builders of Problem A of the quiz here, in RV32I
// assembly. The contracts are in quiz-enc.h; the checks in main.c say what each
// routine must return, and `make -C <task> quiz` prints what it costs.
//
// Rules: base RV32I only (no M, no CSR, no ecall: scripts/quiz-check.py reads this
// object file); the arguments are in a0, a1, ... and the word comes back in a0; s0 to
// s11 and sp must come back as they were; a routine may call another one of this file.



    .text

    .globl quiz_mk_i
    .type quiz_mk_i, @function
quiz_mk_i:                      # a0 = opcode, a1 = funct3, a2 = rd, a3 = rs1, a4 = imm (12 bits)
    slli    a4, a4, 20          # drops the bits above the 12 of the field
    slli    a3, a3, 15
    slli    a1, a1, 12
    slli    a2, a2, 7
    or      a0, a0, a4
    or      a1, a1, a3
    or      a0, a0, a2
    or      a0, a0, a1
    ret
    .size quiz_mk_i, .-quiz_mk_i

    .globl quiz_mk_s
    .type quiz_mk_s, @function
quiz_mk_s:                      # a0 = funct3, a1 = rs1, a2 = rs2, a3 = imm (-2048 to 2047)
    andi    t0, a3, 31          # imm[4:0]
    slli    a1, a1, 15
    xor     a3, a3, t0          # imm[11:5], with zeros where rs2 goes
    slli    a0, a0, 12
    or      a3, a3, a2
    slli    t0, t0, 7
    slli    a3, a3, 20          # both fields at once, without the sign extension
    or      a0, a0, a1
    or      a3, a3, t0
    or      a0, a0, a3
    ori     a0, a0, 0x23
    ret
    .size quiz_mk_s, .-quiz_mk_s

    .globl quiz_mk_b
    .type quiz_mk_b, @function
quiz_mk_b:                      # a0 = funct3, a1 = rs1, a2 = rs2, a3 = off (even, -4096 to 4094)
    andi    t0, a3, 0x7E0       # off[10:5], with zeros where rs2 goes
    srli    t1, a3, 11
    srli    t2, a3, 12
    or      t0, t0, a2
    andi    t1, t1, 1           # off[11]
    andi    a3, a3, 0x1E        # off[4:1]
    slli    t2, t2, 31          # off[12]
    slli    t0, t0, 20
    or      a3, a3, t1
    slli    a1, a1, 15
    slli    a0, a0, 12
    slli    a3, a3, 7
    or      t0, t0, t2
    or      a0, a0, a1
    or      t0, t0, a3
    or      a0, a0, t0
    ori     a0, a0, 0x63
    ret
    .size quiz_mk_b, .-quiz_mk_b

    .globl quiz_mk_j
    .type quiz_mk_j, @function
quiz_mk_j:                      # a0 = rd, a1 = off (even, -1048576 to 1048574)
    // off is sign-extended, so its bit 31 is off[20]: one mask takes w[31] and w[19:12]
    lui     t0, 0x800FF
    slli    t1, a1, 21
    srli    t2, a1, 11
    and     t0, t0, a1
    srli    t1, t1, 1           # off[10:1] at w[30:21]
    andi    t2, t2, 1           # off[11]
    slli    a0, a0, 7
    or      t0, t0, t1
    slli    t2, t2, 20
    or      a0, a0, t0
    or      a0, a0, t2
    ori     a0, a0, 0x6F
    ret
    .size quiz_mk_j, .-quiz_mk_j

    .globl quiz_mk_u
    .type quiz_mk_u, @function
quiz_mk_u:                      # a0 = opcode (lui 0x37, auipc 0x17), a1 = rd, a2 = imm20
    slli    a2, a2, 12
    slli    a1, a1, 7
    or      a0, a0, a2
    or      a0, a0, a1
    ret
    .size quiz_mk_u, .-quiz_mk_u
