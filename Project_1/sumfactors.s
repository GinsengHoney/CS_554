.globl sumfactors
.text
sumfactors:
    # Function prologue
    # Variable array pointer in a0


    # n = 0
    li t0, 0
    addi sp, sp, -8
    sd t0, 0(sp)

    # result := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 40(a0)

    # While Statement
label_1:

    # var N
    ld t0, 0(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # n = 2
    li t0, 2
    addi sp, sp, -8
    sd t0, 0(sp)

    # Greater Than or Equal
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    slt t0, t0, t1
    xori t0, t0, 1
    sd t0, 0(sp)
    ld t0, 0(sp)
    addi sp, sp, 8

    beqz t0, end_label_1

    # n = 0
    li t0, 0
    addi sp, sp, -8
    sd t0, 0(sp)

    # factors := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 24(a0)

    # n = 2
    li t0, 2
    addi sp, sp, -8
    sd t0, 0(sp)

    # a := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 8(a0)

    # While Statement
label_2:

    # n = 2
    li t0, 2
    addi sp, sp, -8
    sd t0, 0(sp)

    # var a
    ld t0, 8(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # Multiplication
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    mul t0, t0, t1
    sd t0, 0(sp)

    # var N
    ld t0, 0(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # Less Than or Equal
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    slt t0, t0, t1
    xori t0, t0, 1
    sd t0, 0(sp)
    ld t0, 0(sp)
    addi sp, sp, 8

    beqz t0, end_label_2

    # var N
    ld t0, 0(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # b := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 16(a0)

    # While Statement
label_3:

    # var b
    ld t0, 16(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # n = 1
    li t0, 1
    addi sp, sp, -8
    sd t0, 0(sp)

    # Greater Than or Equal
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    slt t0, t0, t1
    xori t0, t0, 1
    sd t0, 0(sp)
    ld t0, 0(sp)
    addi sp, sp, 8

    beqz t0, end_label_3

    # If Statement

    # var b
    ld t0, 16(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # var a
    ld t0, 8(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # Multiplication
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    mul t0, t0, t1
    sd t0, 0(sp)

    # var N
    ld t0, 0(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # Equality
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    sub t0, t0, t1
    seqz t0, t0
    sd t0, 0(sp)
    ld t0, 0(sp)
    addi sp, sp, 8

    beqz t0, label_4

    # var factors
    ld t0, 24(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # n = 1
    li t0, 1
    addi sp, sp, -8
    sd t0, 0(sp)

    # Addition
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    add t0, t0, t1
    sd t0, 0(sp)

    # factors := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 24(a0)
    j end_label_4

label_4:

end_label_4:

    # var b
    ld t0, 16(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # n = 1
    li t0, 1
    addi sp, sp, -8
    sd t0, 0(sp)

    # Subtraction
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    sub t0, t0, t1
    sd t0, 0(sp)

    # b := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 16(a0)
    j label_3

end_label_3:

    # var a
    ld t0, 8(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # n = 1
    li t0, 1
    addi sp, sp, -8
    sd t0, 0(sp)

    # Addition
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    add t0, t0, t1
    sd t0, 0(sp)

    # a := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 8(a0)
    j label_2

end_label_2:

    # var result
    ld t0, 40(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # var factors
    ld t0, 24(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # Addition
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    add t0, t0, t1
    sd t0, 0(sp)

    # result := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 40(a0)

    # var N
    ld t0, 0(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # n = 1
    li t0, 1
    addi sp, sp, -8
    sd t0, 0(sp)

    # Subtraction
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    sub t0, t0, t1
    sd t0, 0(sp)

    # N := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 0(a0)
    j label_1

end_label_1:

    # var result
    ld t0, 40(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # output := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 32(a0)

    # Function epilogue
    ret
