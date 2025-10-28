.globl chain_prime
.text
chain_prime:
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

    # var output
    ld t0, 40(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # input := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 16(a0)

    # var input
    ld t0, 16(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # mod := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 32(a0)

    # While Statement
label_9:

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

    beqz t0, end_label_9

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
    j label_9

end_label_9:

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

    beqz t0, label_10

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
    j end_label_10

label_10:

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

end_label_10:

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
label_11:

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

    beqz t0, end_label_11

    # n = 1
    li t0, 1
    addi sp, sp, -8
    sd t0, 0(sp)

    # sqrt := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 48(a0)

    # While Statement
label_12:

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

    beqz t0, end_label_12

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
    j label_12

end_label_12:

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
label_13:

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

    beqz t0, end_label_13

    # var i
    ld t0, 8(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # mod := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 32(a0)

    # While Statement
label_14:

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

    beqz t0, end_label_14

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
    j label_14

end_label_14:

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

    beqz t0, label_15

    # n = 1
    li t0, 1
    addi sp, sp, -8
    sd t0, 0(sp)

    # stop := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 56(a0)
    j end_label_15

label_15:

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

end_label_15:
    j label_13

end_label_13:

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

    beqz t0, label_16

    # n = 1
    li t0, 1
    addi sp, sp, -8
    sd t0, 0(sp)

    # stop1 := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 64(a0)
    j end_label_16

label_16:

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

end_label_16:
    j label_11

end_label_11:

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

    # var output
    ld t0, 40(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # input := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 16(a0)

    # var input
    ld t0, 16(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # mod := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 32(a0)

    # While Statement
label_17:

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

    beqz t0, end_label_17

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
    j label_17

end_label_17:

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

    beqz t0, label_18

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
    j end_label_18

label_18:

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

end_label_18:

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
label_19:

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

    beqz t0, end_label_19

    # n = 1
    li t0, 1
    addi sp, sp, -8
    sd t0, 0(sp)

    # sqrt := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 48(a0)

    # While Statement
label_20:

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

    beqz t0, end_label_20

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
    j label_20

end_label_20:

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
label_21:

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

    beqz t0, end_label_21

    # var i
    ld t0, 8(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # mod := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 32(a0)

    # While Statement
label_22:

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

    beqz t0, end_label_22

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
    j label_22

end_label_22:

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

    beqz t0, label_23

    # n = 1
    li t0, 1
    addi sp, sp, -8
    sd t0, 0(sp)

    # stop := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 56(a0)
    j end_label_23

label_23:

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

end_label_23:
    j label_21

end_label_21:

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

    beqz t0, label_24

    # n = 1
    li t0, 1
    addi sp, sp, -8
    sd t0, 0(sp)

    # stop1 := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 64(a0)
    j end_label_24

label_24:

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

end_label_24:
    j label_19

end_label_19:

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

    # var output
    ld t0, 40(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # input := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 16(a0)

    # var input
    ld t0, 16(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # mod := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 32(a0)

    # While Statement
label_25:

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

    beqz t0, end_label_25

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
    j label_25

end_label_25:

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

    beqz t0, label_26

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
    j end_label_26

label_26:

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

end_label_26:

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
label_27:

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

    beqz t0, end_label_27

    # n = 1
    li t0, 1
    addi sp, sp, -8
    sd t0, 0(sp)

    # sqrt := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 48(a0)

    # While Statement
label_28:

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

    beqz t0, end_label_28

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
    j label_28

end_label_28:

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
label_29:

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

    beqz t0, end_label_29

    # var i
    ld t0, 8(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # mod := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 32(a0)

    # While Statement
label_30:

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

    beqz t0, end_label_30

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
    j label_30

end_label_30:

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

    beqz t0, label_31

    # n = 1
    li t0, 1
    addi sp, sp, -8
    sd t0, 0(sp)

    # stop := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 56(a0)
    j end_label_31

label_31:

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

end_label_31:
    j label_29

end_label_29:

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

    beqz t0, label_32

    # n = 1
    li t0, 1
    addi sp, sp, -8
    sd t0, 0(sp)

    # stop1 := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 64(a0)
    j end_label_32

label_32:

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

end_label_32:
    j label_27

end_label_27:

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

    # var output
    ld t0, 40(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # input := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 16(a0)

    # var input
    ld t0, 16(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # mod := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 32(a0)

    # While Statement
label_33:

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

    beqz t0, end_label_33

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
    j label_33

end_label_33:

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

    beqz t0, label_34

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
    j end_label_34

label_34:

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

end_label_34:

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
label_35:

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

    beqz t0, end_label_35

    # n = 1
    li t0, 1
    addi sp, sp, -8
    sd t0, 0(sp)

    # sqrt := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 48(a0)

    # While Statement
label_36:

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

    beqz t0, end_label_36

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
    j label_36

end_label_36:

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
label_37:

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

    beqz t0, end_label_37

    # var i
    ld t0, 8(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # mod := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 32(a0)

    # While Statement
label_38:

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

    beqz t0, end_label_38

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
    j label_38

end_label_38:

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

    beqz t0, label_39

    # n = 1
    li t0, 1
    addi sp, sp, -8
    sd t0, 0(sp)

    # stop := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 56(a0)
    j end_label_39

label_39:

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

end_label_39:
    j label_37

end_label_37:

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

    beqz t0, label_40

    # n = 1
    li t0, 1
    addi sp, sp, -8
    sd t0, 0(sp)

    # stop1 := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 64(a0)
    j end_label_40

label_40:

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

end_label_40:
    j label_35

end_label_35:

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

    # var output
    ld t0, 40(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # input := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 16(a0)

    # var input
    ld t0, 16(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # mod := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 32(a0)

    # While Statement
label_41:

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

    beqz t0, end_label_41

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
    j label_41

end_label_41:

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

    beqz t0, label_42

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
    j end_label_42

label_42:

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

end_label_42:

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
label_43:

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

    beqz t0, end_label_43

    # n = 1
    li t0, 1
    addi sp, sp, -8
    sd t0, 0(sp)

    # sqrt := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 48(a0)

    # While Statement
label_44:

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

    beqz t0, end_label_44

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
    j label_44

end_label_44:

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
label_45:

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

    beqz t0, end_label_45

    # var i
    ld t0, 8(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # mod := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 32(a0)

    # While Statement
label_46:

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

    beqz t0, end_label_46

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
    j label_46

end_label_46:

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

    beqz t0, label_47

    # n = 1
    li t0, 1
    addi sp, sp, -8
    sd t0, 0(sp)

    # stop := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 56(a0)
    j end_label_47

label_47:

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

end_label_47:
    j label_45

end_label_45:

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

    beqz t0, label_48

    # n = 1
    li t0, 1
    addi sp, sp, -8
    sd t0, 0(sp)

    # stop1 := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 64(a0)
    j end_label_48

label_48:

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

end_label_48:
    j label_43

end_label_43:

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

    # var output
    ld t0, 40(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # input := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 16(a0)

    # var input
    ld t0, 16(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # mod := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 32(a0)

    # While Statement
label_49:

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

    beqz t0, end_label_49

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
    j label_49

end_label_49:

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

    beqz t0, label_50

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
    j end_label_50

label_50:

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

end_label_50:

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
label_51:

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

    beqz t0, end_label_51

    # n = 1
    li t0, 1
    addi sp, sp, -8
    sd t0, 0(sp)

    # sqrt := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 48(a0)

    # While Statement
label_52:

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

    beqz t0, end_label_52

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
    j label_52

end_label_52:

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
label_53:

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

    beqz t0, end_label_53

    # var i
    ld t0, 8(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # mod := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 32(a0)

    # While Statement
label_54:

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

    beqz t0, end_label_54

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
    j label_54

end_label_54:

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

    beqz t0, label_55

    # n = 1
    li t0, 1
    addi sp, sp, -8
    sd t0, 0(sp)

    # stop := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 56(a0)
    j end_label_55

label_55:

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

end_label_55:
    j label_53

end_label_53:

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

    beqz t0, label_56

    # n = 1
    li t0, 1
    addi sp, sp, -8
    sd t0, 0(sp)

    # stop1 := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 64(a0)
    j end_label_56

label_56:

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

end_label_56:
    j label_51

end_label_51:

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

    # var output
    ld t0, 40(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # input := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 16(a0)

    # var input
    ld t0, 16(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # mod := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 32(a0)

    # While Statement
label_57:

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

    beqz t0, end_label_57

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
    j label_57

end_label_57:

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

    beqz t0, label_58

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
    j end_label_58

label_58:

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

end_label_58:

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
label_59:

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

    beqz t0, end_label_59

    # n = 1
    li t0, 1
    addi sp, sp, -8
    sd t0, 0(sp)

    # sqrt := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 48(a0)

    # While Statement
label_60:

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

    beqz t0, end_label_60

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
    j label_60

end_label_60:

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
label_61:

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

    beqz t0, end_label_61

    # var i
    ld t0, 8(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # mod := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 32(a0)

    # While Statement
label_62:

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

    beqz t0, end_label_62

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
    j label_62

end_label_62:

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

    beqz t0, label_63

    # n = 1
    li t0, 1
    addi sp, sp, -8
    sd t0, 0(sp)

    # stop := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 56(a0)
    j end_label_63

label_63:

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

end_label_63:
    j label_61

end_label_61:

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

    beqz t0, label_64

    # n = 1
    li t0, 1
    addi sp, sp, -8
    sd t0, 0(sp)

    # stop1 := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 64(a0)
    j end_label_64

label_64:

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

end_label_64:
    j label_59

end_label_59:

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

    # var output
    ld t0, 40(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # input := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 16(a0)

    # var input
    ld t0, 16(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # mod := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 32(a0)

    # While Statement
label_65:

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

    beqz t0, end_label_65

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
    j label_65

end_label_65:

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

    beqz t0, label_66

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
    j end_label_66

label_66:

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

end_label_66:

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
label_67:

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

    beqz t0, end_label_67

    # n = 1
    li t0, 1
    addi sp, sp, -8
    sd t0, 0(sp)

    # sqrt := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 48(a0)

    # While Statement
label_68:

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

    beqz t0, end_label_68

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
    j label_68

end_label_68:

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
label_69:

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

    beqz t0, end_label_69

    # var i
    ld t0, 8(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # mod := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 32(a0)

    # While Statement
label_70:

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

    beqz t0, end_label_70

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
    j label_70

end_label_70:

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

    beqz t0, label_71

    # n = 1
    li t0, 1
    addi sp, sp, -8
    sd t0, 0(sp)

    # stop := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 56(a0)
    j end_label_71

label_71:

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

end_label_71:
    j label_69

end_label_69:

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

    beqz t0, label_72

    # n = 1
    li t0, 1
    addi sp, sp, -8
    sd t0, 0(sp)

    # stop1 := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 64(a0)
    j end_label_72

label_72:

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

end_label_72:
    j label_67

end_label_67:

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

    # var output
    ld t0, 40(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # input := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 16(a0)

    # var input
    ld t0, 16(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # mod := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 32(a0)

    # While Statement
label_73:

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

    beqz t0, end_label_73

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
    j label_73

end_label_73:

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

    beqz t0, label_74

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
    j end_label_74

label_74:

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

end_label_74:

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
label_75:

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

    beqz t0, end_label_75

    # n = 1
    li t0, 1
    addi sp, sp, -8
    sd t0, 0(sp)

    # sqrt := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 48(a0)

    # While Statement
label_76:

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

    beqz t0, end_label_76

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
    j label_76

end_label_76:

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
label_77:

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

    beqz t0, end_label_77

    # var i
    ld t0, 8(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # mod := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 32(a0)

    # While Statement
label_78:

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

    beqz t0, end_label_78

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
    j label_78

end_label_78:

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

    beqz t0, label_79

    # n = 1
    li t0, 1
    addi sp, sp, -8
    sd t0, 0(sp)

    # stop := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 56(a0)
    j end_label_79

label_79:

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

end_label_79:
    j label_77

end_label_77:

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

    beqz t0, label_80

    # n = 1
    li t0, 1
    addi sp, sp, -8
    sd t0, 0(sp)

    # stop1 := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 64(a0)
    j end_label_80

label_80:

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

end_label_80:
    j label_75

end_label_75:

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
