// SPDX-License-Identifier: MIT
// T4 Q3: a loop that reads mcycle with csrr in every iteration, and an add
// that uses the value it read. The loop counter t2 is decremented three
// instructions before the bnez that reads it, and three nops keep the li that
// sets it away from the loop, so the only lost cycles of an iteration are the
// serialization of the csrr and the flush of the taken bnez.

    .text
    .globl main
    .type main, @function
main:
    addi    sp, sp, -16
    sw      ra, 12(sp)
    li      t3, 0
    li      t2, 100
    nop
    nop
    nop
loop:
    addi    t2, t2, -1
    csrr    a0, mcycle
    add     t3, t3, a0
    bnez    t2, loop
    la      a0, msg
    li      a1, 100
    call    printf
    li      a0, 0
    lw      ra, 12(sp)
    addi    sp, sp, 16
    ret
    .size main, .-main

    .section .rodata
msg:
    .string "q3csr: %d loops\n"
