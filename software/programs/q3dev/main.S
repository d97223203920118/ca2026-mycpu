// SPDX-License-Identifier: MIT
// T5 Q3: 64 stores to the RAM, then 64 stores to PUTC of SimCtrl.

    .text
    .globl main
    .type main, @function
main:
    li      t3, 'x'
    la      t1, buf
    li      t2, 64
ram_loop:
    sw      t3, 0(t1)
    addi    t2, t2, -1
    bnez    t2, ram_loop

    li      t1, 0x10001004      // SimCtrl PUTC
    li      t2, 64
dev_loop:
    sw      t3, 0(t1)
    addi    t2, t2, -1
    bnez    t2, dev_loop

    li      t3, '\n'
    sw      t3, 0(t1)
    li      a0, 0
    ret
    .size main, . - main

    .bss
    .balign 4
buf:
    .zero 4
