    .bss
    .align 12
    .skip (1 << 12)
stack_top:

.section .text.init,"ax",@progbits
.global _start

_start:
    la t0, trap_handler
    csrw mtvec, t0

    la sp, stack_top
    li gp, 0
    li a0, 2
    call main
    j shutdown

.balign 4
trap_handler:
    la a0, trapped
    call print
    li a0, 42
    call shutdown
1:
    j 1b

.data
trapped:
    .string "TRAPPED!\n"
