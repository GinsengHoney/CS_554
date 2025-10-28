.globl quadratic
.text
quadratic:
    # Function prologue
    # Variable array pointer in a0


    # var b
    ld t0, 8(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # var b
    ld t0, 8(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # Multiplication
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    mul t0, t0, t1
    sd t0, 0(sp)

    # n = 4
    li t0, 4
    addi sp, sp, -8
    sd t0, 0(sp)

    # var a
    ld t0, 0(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # Multiplication
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    mul t0, t0, t1
    sd t0, 0(sp)

    # var c
    ld t0, 16(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # Multiplication
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    mul t0, t0, t1
    sd t0, 0(sp)

    # Subtraction
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    sub t0, t0, t1
    sd t0, 0(sp)

    # discriminant := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 32(a0)

    # If Statement

    # var discriminant
    ld t0, 32(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # n = 0
    li t0, 0
    addi sp, sp, -8
    sd t0, 0(sp)

    # Less Than
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    slt t0, t0, t1
    sd t0, 0(sp)
    ld t0, 0(sp)
    addi sp, sp, 8

    beqz t0, label_1

    # n = 0
    li t0, 0
    addi sp, sp, -8
    sd t0, 0(sp)

    # roots := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 120(a0)
    j end_label_1

label_1:

    # If Statement

    # var discriminant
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

    beqz t0, label_2

    # n = 1
    li t0, 1
    addi sp, sp, -8
    sd t0, 0(sp)

    # roots := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 120(a0)

    # n = 0
    li t0, 0
    addi sp, sp, -8
    sd t0, 0(sp)

    # sqrt_discriminant := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 128(a0)
    j end_label_2

label_2:

    # n = 2
    li t0, 2
    addi sp, sp, -8
    sd t0, 0(sp)

    # roots := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 120(a0)

    # n = 50
    li t0, 50
    addi sp, sp, -8
    sd t0, 0(sp)

    # n := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 56(a0)

    # n = 0
    li t0, 0
    addi sp, sp, -8
    sd t0, 0(sp)

    # last_guess := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 48(a0)

    # n = 1
    li t0, 1
    addi sp, sp, -8
    sd t0, 0(sp)

    # guess := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 40(a0)

    # While Statement
label_3:

    # var n
    ld t0, 56(a0)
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

    # var last_guess
    ld t0, 48(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # var guess
    ld t0, 40(a0)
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

    beqz t0, end_label_3

    # var guess
    ld t0, 40(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # last_guess := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 48(a0)

    # n = 0
    li t0, 0
    addi sp, sp, -8
    sd t0, 0(sp)

    # quotient := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 88(a0)

    # var discriminant
    ld t0, 32(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # remainder := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 112(a0)

    # While Statement
label_4:

    # var remainder
    ld t0, 112(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # var guess
    ld t0, 40(a0)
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

    beqz t0, end_label_4

    # var quotient
    ld t0, 88(a0)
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

    # quotient := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 88(a0)

    # var remainder
    ld t0, 112(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # var guess
    ld t0, 40(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # Subtraction
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    sub t0, t0, t1
    sd t0, 0(sp)

    # remainder := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 112(a0)
    j label_4

end_label_4:

    # var guess
    ld t0, 40(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # var quotient
    ld t0, 88(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # Addition
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    add t0, t0, t1
    sd t0, 0(sp)

    # remainder := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 112(a0)

    # n = 0
    li t0, 0
    addi sp, sp, -8
    sd t0, 0(sp)

    # quotient := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 88(a0)

    # While Statement
label_5:

    # var remainder
    ld t0, 112(a0)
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

    beqz t0, end_label_5

    # var quotient
    ld t0, 88(a0)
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

    # quotient := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 88(a0)

    # var remainder
    ld t0, 112(a0)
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

    # remainder := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 112(a0)
    j label_5

end_label_5:

    # var quotient
    ld t0, 88(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # guess := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 40(a0)
    j label_3

end_label_3:

    # var guess
    ld t0, 40(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # sqrt_discriminant := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 128(a0)

end_label_2:

    # n = 2
    li t0, 2
    addi sp, sp, -8
    sd t0, 0(sp)

    # var a
    ld t0, 0(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # Multiplication
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    mul t0, t0, t1
    sd t0, 0(sp)

    # denominator := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 24(a0)

    # n = 0
    li t0, 0
    addi sp, sp, -8
    sd t0, 0(sp)

    # var b
    ld t0, 8(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # Subtraction
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    sub t0, t0, t1
    sd t0, 0(sp)

    # var sqrt_discriminant
    ld t0, 128(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # Subtraction
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    sub t0, t0, t1
    sd t0, 0(sp)

    # numerator1 := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 64(a0)

    # n = 0
    li t0, 0
    addi sp, sp, -8
    sd t0, 0(sp)

    # r1 := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 96(a0)

    # While Statement
label_6:

    # var numerator1
    ld t0, 64(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # var denominator
    ld t0, 24(a0)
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

    beqz t0, end_label_6

    # var r1
    ld t0, 96(a0)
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

    # r1 := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 96(a0)

    # var numerator1
    ld t0, 64(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # var denominator
    ld t0, 24(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # Subtraction
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    sub t0, t0, t1
    sd t0, 0(sp)

    # numerator1 := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 64(a0)
    j label_6

end_label_6:

    # While Statement
label_7:

    # var numerator1
    ld t0, 64(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # n = 0
    li t0, 0
    addi sp, sp, -8
    sd t0, 0(sp)

    # var denominator
    ld t0, 24(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # Subtraction
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    sub t0, t0, t1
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

    beqz t0, end_label_7

    # var r1
    ld t0, 96(a0)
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

    # r1 := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 96(a0)

    # var numerator1
    ld t0, 64(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # var denominator
    ld t0, 24(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # Addition
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    add t0, t0, t1
    sd t0, 0(sp)

    # numerator1 := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 64(a0)
    j label_7

end_label_7:

    # If Statement

    # var roots
    ld t0, 120(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # n = 1
    li t0, 1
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

    # n = 0
    li t0, 0
    addi sp, sp, -8
    sd t0, 0(sp)

    # var b
    ld t0, 8(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # Subtraction
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    sub t0, t0, t1
    sd t0, 0(sp)

    # var sqrt_discriminant
    ld t0, 128(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # Addition
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    add t0, t0, t1
    sd t0, 0(sp)

    # numerator2 := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 72(a0)

    # n = 0
    li t0, 0
    addi sp, sp, -8
    sd t0, 0(sp)

    # r2 := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 104(a0)

    # While Statement
label_9:

    # var numerator2
    ld t0, 72(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # var denominator
    ld t0, 24(a0)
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

    beqz t0, end_label_9

    # var r2
    ld t0, 104(a0)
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

    # r2 := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 104(a0)

    # var numerator2
    ld t0, 72(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # var denominator
    ld t0, 24(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # Subtraction
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    sub t0, t0, t1
    sd t0, 0(sp)

    # numerator2 := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 72(a0)
    j label_9

end_label_9:

    # While Statement
label_10:

    # var numerator2
    ld t0, 72(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # n = 0
    li t0, 0
    addi sp, sp, -8
    sd t0, 0(sp)

    # var denominator
    ld t0, 24(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # Subtraction
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    sub t0, t0, t1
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

    beqz t0, end_label_10

    # var r2
    ld t0, 104(a0)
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

    # r2 := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 104(a0)

    # var numerator2
    ld t0, 72(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # var denominator
    ld t0, 24(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # Addition
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    add t0, t0, t1
    sd t0, 0(sp)

    # numerator2 := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 72(a0)
    j label_10

end_label_10:
    j end_label_8

label_8:

end_label_8:

end_label_1:

    # var roots
    ld t0, 120(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # output := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 80(a0)

    # Function epilogue
    ret
