// SPDX-License-Identifier: MIT
// T4 Q2: the assigned sequence ALU-nop-nop-branch
//     add a1, t1, t1; nop; nop; beq a1, zero, n
// in a loop of 100 iterations. t1 = 0, so a1 = 0 and the beq is always taken
// to n, over a nop that never runs. The loop counter t2 is decremented five
// instructions before the bnez that reads it, so the loop adds no hazard of
// its own: every idle cycle of an iteration comes from the two taken branches.

    .text
    .globl main
    .type main, @function
main:
    addi    sp, sp, -16
    sw      ra, 12(sp)
    li      t1, 0
    li      t2, 100
loop:
    addi    t2, t2, -1
    add     a1, t1, t1
    nop
    nop
    beq     a1, zero, n
    nop
n:  bnez    t2, loop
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
    .string "q2seq: %d loops\n"
