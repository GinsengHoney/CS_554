.globl closest_prime
.text
closest_prime:
    # Function prologue
    # Variable array pointer in a0


    # var input
    ld t0, 16(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # mod := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 32(a0)

    # While Statement
label_1:

    # var mod
    ld t0, 32(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # n = 1
    li t0, 1
    addi sp, sp, -8
    sd t0, 0(sp)

    # Equality
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    sub t0, t0, t1
    seqz t0, t0
    sd t0, 0(sp)

    # NOT
    ld t0, 0(sp)
    seqz t0, t0
    sd t0, 0(sp)

    # var mod
    ld t0, 32(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # n = 0
    li t0, 0
    addi sp, sp, -8
    sd t0, 0(sp)

    # Equality
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    sub t0, t0, t1
    seqz t0, t0
    sd t0, 0(sp)

    # NOT
    ld t0, 0(sp)
    seqz t0, t0
    sd t0, 0(sp)

    # AND
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    and t0, t0, t1
    sd t0, 0(sp)
    ld t0, 0(sp)
    addi sp, sp, 8

    beqz t0, end_label_1

    # var mod
    ld t0, 32(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # n = 2
    li t0, 2
    addi sp, sp, -8
    sd t0, 0(sp)

    # Subtraction
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    sub t0, t0, t1
    sd t0, 0(sp)

    # mod := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 32(a0)
    j label_1

end_label_1:

    # If Statement

    # var mod
    ld t0, 32(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # n = 1
    li t0, 1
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

    beqz t0, label_2

    # var input
    ld t0, 16(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # n = 2
    li t0, 2
    addi sp, sp, -8
    sd t0, 0(sp)

    # Subtraction
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    sub t0, t0, t1
    sd t0, 0(sp)

    # input := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 16(a0)
    j end_label_2

label_2:

    # var input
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

    # input := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 16(a0)

end_label_2:

    # var input
    ld t0, 16(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # i := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 8(a0)

    # n = 0
    li t0, 0
    addi sp, sp, -8
    sd t0, 0(sp)

    # stop1 := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 64(a0)

    # While Statement
label_3:

    # var i
    ld t0, 8(a0)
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

    # var stop1
    ld t0, 64(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # n = 0
    li t0, 0
    addi sp, sp, -8
    sd t0, 0(sp)

    # Equality
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    sub t0, t0, t1
    seqz t0, t0
    sd t0, 0(sp)

    # AND
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    and t0, t0, t1
    sd t0, 0(sp)
    ld t0, 0(sp)
    addi sp, sp, 8

    beqz t0, end_label_3

    # n = 1
    li t0, 1
    addi sp, sp, -8
    sd t0, 0(sp)

    # sqrt := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 48(a0)

    # While Statement
label_4:

    # var sqrt
    ld t0, 48(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # var sqrt
    ld t0, 48(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # Multiplication
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    mul t0, t0, t1
    sd t0, 0(sp)

    # var i
    ld t0, 8(a0)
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

    beqz t0, end_label_4

    # var sqrt
    ld t0, 48(a0)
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

    # sqrt := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 48(a0)
    j label_4

end_label_4:

    # n = 3
    li t0, 3
    addi sp, sp, -8
    sd t0, 0(sp)

    # j := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 24(a0)

    # n = 0
    li t0, 0
    addi sp, sp, -8
    sd t0, 0(sp)

    # stop := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 56(a0)

    # While Statement
label_5:

    # var j
    ld t0, 24(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # var sqrt
    ld t0, 48(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # Less Than or Equal
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    slt t0, t0, t1
    xori t0, t0, 1
    sd t0, 0(sp)

    # var stop
    ld t0, 56(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # n = 0
    li t0, 0
    addi sp, sp, -8
    sd t0, 0(sp)

    # Equality
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    sub t0, t0, t1
    seqz t0, t0
    sd t0, 0(sp)

    # AND
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    and t0, t0, t1
    sd t0, 0(sp)
    ld t0, 0(sp)
    addi sp, sp, 8

    beqz t0, end_label_5

    # var i
    ld t0, 8(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # mod := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 32(a0)

    # While Statement
label_6:

    # var mod
    ld t0, 32(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # n = 0
    li t0, 0
    addi sp, sp, -8
    sd t0, 0(sp)

    # Greater Than
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    slt t0, t1, t0
    sd t0, 0(sp)
    ld t0, 0(sp)
    addi sp, sp, 8

    beqz t0, end_label_6

    # var mod
    ld t0, 32(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # var j
    ld t0, 24(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # Subtraction
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    sub t0, t0, t1
    sd t0, 0(sp)

    # mod := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 32(a0)
    j label_6

end_label_6:

    # If Statement

    # var mod
    ld t0, 32(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # n = 0
    li t0, 0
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

    beqz t0, label_7

    # n = 1
    li t0, 1
    addi sp, sp, -8
    sd t0, 0(sp)

    # stop := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 56(a0)
    j end_label_7

label_7:

    # var j
    ld t0, 24(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # n = 2
    li t0, 2
    addi sp, sp, -8
    sd t0, 0(sp)

    # Addition
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    add t0, t0, t1
    sd t0, 0(sp)

    # j := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 24(a0)

end_label_7:
    j label_5

end_label_5:

    # If Statement

    # var j
    ld t0, 24(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # var sqrt
    ld t0, 48(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # Greater Than
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    slt t0, t1, t0
    sd t0, 0(sp)
    ld t0, 0(sp)
    addi sp, sp, 8

    beqz t0, label_8

    # n = 1
    li t0, 1
    addi sp, sp, -8
    sd t0, 0(sp)

    # stop1 := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 64(a0)
    j end_label_8

label_8:

    # var i
    ld t0, 8(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # n = 2
    li t0, 2
    addi sp, sp, -8
    sd t0, 0(sp)

    # Subtraction
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    sub t0, t0, t1
    sd t0, 0(sp)

    # i := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 8(a0)

end_label_8:
    j label_3

end_label_3:

    # var i
    ld t0, 8(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # closestprime := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 0(a0)

    # var closestprime
    ld t0, 0(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # output := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 40(a0)

    # Function epilogue
    ret
