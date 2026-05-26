.data
array:
    .word 1, 1, 1, 1
    .word 1, 1, 1, 1
    .word 1, 1, 1, 1
    .word 1, 1, 1, 1

result:
    .word 0

msg:
    .asciiz "Sum = "

.text
.globl main

main:
    la a0, array
    li a1, 4
    li a2, 4

    jal ra, sum_array

    la t0, result
    lw t1, 0(t0)

    li a0, 4
    la a1, msg
    ecall

    li a0, 1
    mv a1, t1
    ecall

    li a0, 11
    li a1, 10
    ecall

    li a0, 10
    ecall

sum_array:
    li t0, 0
    li t1, 0

outer_loop:
    bge t1, a1, finish
    li t2, 0

inner_loop:
    bge t2, a2, next_row

    mul t3, t1, a2
    add t3, t3, t2
    slli t3, t3, 2

    add t4, a0, t3
    lw t5, 0(t4)

    add t0, t0, t5

    addi t2, t2, 1
    j inner_loop

next_row:
    addi t1, t1, 1
    j outer_loop

finish:
    la t6, result
    sw t0, 0(t6)
    mv a0, t0
    jr ra
