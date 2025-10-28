.globl madprimes
.text
madprimes:
    # Function prologue
    # Variable array pointer in a0


    # var W
    ld t0, 0(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # input := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 40(a0)

    # var input
    ld t0, 40(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # mod := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 336(a0)

    # While Statement
label_1:

    # var mod
    ld t0, 336(a0)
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
    ld t0, 336(a0)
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
    ld t0, 336(a0)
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
    sd t0, 336(a0)
    j label_1

end_label_1:

    # If Statement

    # var mod
    ld t0, 336(a0)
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
    ld t0, 40(a0)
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
    sd t0, 40(a0)
    j end_label_2

label_2:

    # var input
    ld t0, 40(a0)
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
    sd t0, 40(a0)

end_label_2:

    # var input
    ld t0, 40(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # i := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 32(a0)

    # n = 0
    li t0, 0
    addi sp, sp, -8
    sd t0, 0(sp)

    # stop1 := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 392(a0)

    # While Statement
label_3:

    # var i
    ld t0, 32(a0)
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
    ld t0, 392(a0)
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
    sd t0, 376(a0)

    # While Statement
label_4:

    # var sqrt
    ld t0, 376(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # var sqrt
    ld t0, 376(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # Multiplication
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    mul t0, t0, t1
    sd t0, 0(sp)

    # var i
    ld t0, 32(a0)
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
    ld t0, 376(a0)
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
    sd t0, 376(a0)
    j label_4

end_label_4:

    # n = 3
    li t0, 3
    addi sp, sp, -8
    sd t0, 0(sp)

    # j := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 48(a0)

    # n = 0
    li t0, 0
    addi sp, sp, -8
    sd t0, 0(sp)

    # stop := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 384(a0)

    # While Statement
label_5:

    # var j
    ld t0, 48(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # var sqrt
    ld t0, 376(a0)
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
    ld t0, 384(a0)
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
    ld t0, 32(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # mod := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 336(a0)

    # While Statement
label_6:

    # var mod
    ld t0, 336(a0)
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
    ld t0, 336(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # var j
    ld t0, 48(a0)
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
    sd t0, 336(a0)
    j label_6

end_label_6:

    # If Statement

    # var mod
    ld t0, 336(a0)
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
    sd t0, 384(a0)
    j end_label_7

label_7:

    # var j
    ld t0, 48(a0)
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
    sd t0, 48(a0)

end_label_7:
    j label_5

end_label_5:

    # If Statement

    # var j
    ld t0, 48(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # var sqrt
    ld t0, 376(a0)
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
    sd t0, 392(a0)
    j end_label_8

label_8:

    # var i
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

    # i := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 32(a0)

end_label_8:
    j label_3

end_label_3:

    # var i
    ld t0, 32(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # closestprime := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 8(a0)

    # n = 0
    li t0, 0
    addi sp, sp, -8
    sd t0, 0(sp)

    # output := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 352(a0)

    # var closestprime
    ld t0, 8(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # W := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 0(a0)

    # n = 2
    li t0, 2
    addi sp, sp, -8
    sd t0, 0(sp)

    # n := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 344(a0)

    # n = 0
    li t0, 0
    addi sp, sp, -8
    sd t0, 0(sp)

    # i := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 32(a0)

    # n = 15
    li t0, 15
    addi sp, sp, -8
    sd t0, 0(sp)

    # weights0 := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 424(a0)

    # n = 9
    li t0, 9
    addi sp, sp, -8
    sd t0, 0(sp)

    # val0 := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 400(a0)

    # n = 13
    li t0, 13
    addi sp, sp, -8
    sd t0, 0(sp)

    # weights1 := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 432(a0)

    # n = 10
    li t0, 10
    addi sp, sp, -8
    sd t0, 0(sp)

    # val1 := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 408(a0)

    # n = 0
    li t0, 0
    addi sp, sp, -8
    sd t0, 0(sp)

    # knapsack0 := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 64(a0)

    # n = 0
    li t0, 0
    addi sp, sp, -8
    sd t0, 0(sp)

    # knapsack1 := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 72(a0)

    # n = 0
    li t0, 0
    addi sp, sp, -8
    sd t0, 0(sp)

    # knapsack2 := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 160(a0)

    # n = 0
    li t0, 0
    addi sp, sp, -8
    sd t0, 0(sp)

    # knapsack3 := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 248(a0)

    # n = 0
    li t0, 0
    addi sp, sp, -8
    sd t0, 0(sp)

    # knapsack4 := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 288(a0)

    # n = 0
    li t0, 0
    addi sp, sp, -8
    sd t0, 0(sp)

    # knapsack5 := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 296(a0)

    # n = 0
    li t0, 0
    addi sp, sp, -8
    sd t0, 0(sp)

    # knapsack6 := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 304(a0)

    # n = 0
    li t0, 0
    addi sp, sp, -8
    sd t0, 0(sp)

    # knapsack7 := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 312(a0)

    # n = 0
    li t0, 0
    addi sp, sp, -8
    sd t0, 0(sp)

    # knapsack8 := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 320(a0)

    # n = 0
    li t0, 0
    addi sp, sp, -8
    sd t0, 0(sp)

    # knapsack9 := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 328(a0)

    # n = 0
    li t0, 0
    addi sp, sp, -8
    sd t0, 0(sp)

    # knapsack10 := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 80(a0)

    # n = 0
    li t0, 0
    addi sp, sp, -8
    sd t0, 0(sp)

    # knapsack11 := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 88(a0)

    # n = 0
    li t0, 0
    addi sp, sp, -8
    sd t0, 0(sp)

    # knapsack12 := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 96(a0)

    # n = 0
    li t0, 0
    addi sp, sp, -8
    sd t0, 0(sp)

    # knapsack13 := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 104(a0)

    # n = 0
    li t0, 0
    addi sp, sp, -8
    sd t0, 0(sp)

    # knapsack14 := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 112(a0)

    # n = 0
    li t0, 0
    addi sp, sp, -8
    sd t0, 0(sp)

    # knapsack15 := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 120(a0)

    # n = 0
    li t0, 0
    addi sp, sp, -8
    sd t0, 0(sp)

    # knapsack16 := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 128(a0)

    # n = 0
    li t0, 0
    addi sp, sp, -8
    sd t0, 0(sp)

    # knapsack17 := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 136(a0)

    # n = 0
    li t0, 0
    addi sp, sp, -8
    sd t0, 0(sp)

    # knapsack18 := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 144(a0)

    # n = 0
    li t0, 0
    addi sp, sp, -8
    sd t0, 0(sp)

    # knapsack19 := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 152(a0)

    # n = 0
    li t0, 0
    addi sp, sp, -8
    sd t0, 0(sp)

    # knapsack20 := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 168(a0)

    # n = 0
    li t0, 0
    addi sp, sp, -8
    sd t0, 0(sp)

    # knapsack21 := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 176(a0)

    # n = 0
    li t0, 0
    addi sp, sp, -8
    sd t0, 0(sp)

    # knapsack22 := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 184(a0)

    # n = 0
    li t0, 0
    addi sp, sp, -8
    sd t0, 0(sp)

    # knapsack23 := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 192(a0)

    # n = 0
    li t0, 0
    addi sp, sp, -8
    sd t0, 0(sp)

    # knapsack24 := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 200(a0)

    # n = 0
    li t0, 0
    addi sp, sp, -8
    sd t0, 0(sp)

    # knapsack25 := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 208(a0)

    # n = 0
    li t0, 0
    addi sp, sp, -8
    sd t0, 0(sp)

    # knapsack26 := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 216(a0)

    # n = 0
    li t0, 0
    addi sp, sp, -8
    sd t0, 0(sp)

    # knapsack27 := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 224(a0)

    # n = 0
    li t0, 0
    addi sp, sp, -8
    sd t0, 0(sp)

    # knapsack28 := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 232(a0)

    # n = 0
    li t0, 0
    addi sp, sp, -8
    sd t0, 0(sp)

    # knapsack29 := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 240(a0)

    # n = 0
    li t0, 0
    addi sp, sp, -8
    sd t0, 0(sp)

    # knapsack30 := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 256(a0)

    # n = 0
    li t0, 0
    addi sp, sp, -8
    sd t0, 0(sp)

    # knapsack31 := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 264(a0)

    # n = 0
    li t0, 0
    addi sp, sp, -8
    sd t0, 0(sp)

    # knapsack32 := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 272(a0)

    # n = 0
    li t0, 0
    addi sp, sp, -8
    sd t0, 0(sp)

    # knapsack33 := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 280(a0)

    # While Statement
label_9:

    # var i
    ld t0, 32(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # n = 17
    li t0, 17
    addi sp, sp, -8
    sd t0, 0(sp)

    # Multiplication
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    mul t0, t0, t1
    sd t0, 0(sp)

    # var W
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

    beqz t0, end_label_9

    # n = 1
    li t0, 1
    addi sp, sp, -8
    sd t0, 0(sp)

    # w := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 416(a0)

    # If Statement

    # var knapsack0
    ld t0, 64(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # var val0
    ld t0, 400(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # var w
    ld t0, 416(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # Multiplication
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    mul t0, t0, t1
    sd t0, 0(sp)

    # Addition
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    add t0, t0, t1
    sd t0, 0(sp)

    # var knapsack15
    ld t0, 120(a0)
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

    beqz t0, label_10

    # var knapsack0
    ld t0, 64(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # var val0
    ld t0, 400(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # var w
    ld t0, 416(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # Multiplication
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    mul t0, t0, t1
    sd t0, 0(sp)

    # Addition
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    add t0, t0, t1
    sd t0, 0(sp)

    # knapsack15 := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 120(a0)
    j end_label_10

label_10:

end_label_10:

    # var w
    ld t0, 416(a0)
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

    # w := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 416(a0)

    # If Statement

    # var knapsack0
    ld t0, 64(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # var val0
    ld t0, 400(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # var w
    ld t0, 416(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # Multiplication
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    mul t0, t0, t1
    sd t0, 0(sp)

    # Addition
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    add t0, t0, t1
    sd t0, 0(sp)

    # var knapsack30
    ld t0, 256(a0)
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

    beqz t0, label_11

    # var knapsack0
    ld t0, 64(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # var val0
    ld t0, 400(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # var w
    ld t0, 416(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # Multiplication
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    mul t0, t0, t1
    sd t0, 0(sp)

    # Addition
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    add t0, t0, t1
    sd t0, 0(sp)

    # knapsack30 := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 256(a0)
    j end_label_11

label_11:

end_label_11:

    # var w
    ld t0, 416(a0)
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

    # w := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 416(a0)

    # n = 1
    li t0, 1
    addi sp, sp, -8
    sd t0, 0(sp)

    # w := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 416(a0)

    # If Statement

    # var knapsack1
    ld t0, 72(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # var val0
    ld t0, 400(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # var w
    ld t0, 416(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # Multiplication
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    mul t0, t0, t1
    sd t0, 0(sp)

    # Addition
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    add t0, t0, t1
    sd t0, 0(sp)

    # var knapsack16
    ld t0, 128(a0)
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

    beqz t0, label_12

    # var knapsack1
    ld t0, 72(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # var val0
    ld t0, 400(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # var w
    ld t0, 416(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # Multiplication
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    mul t0, t0, t1
    sd t0, 0(sp)

    # Addition
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    add t0, t0, t1
    sd t0, 0(sp)

    # knapsack16 := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 128(a0)
    j end_label_12

label_12:

end_label_12:

    # var w
    ld t0, 416(a0)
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

    # w := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 416(a0)

    # If Statement

    # var knapsack1
    ld t0, 72(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # var val0
    ld t0, 400(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # var w
    ld t0, 416(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # Multiplication
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    mul t0, t0, t1
    sd t0, 0(sp)

    # Addition
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    add t0, t0, t1
    sd t0, 0(sp)

    # var knapsack31
    ld t0, 264(a0)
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

    beqz t0, label_13

    # var knapsack1
    ld t0, 72(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # var val0
    ld t0, 400(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # var w
    ld t0, 416(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # Multiplication
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    mul t0, t0, t1
    sd t0, 0(sp)

    # Addition
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    add t0, t0, t1
    sd t0, 0(sp)

    # knapsack31 := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 264(a0)
    j end_label_13

label_13:

end_label_13:

    # var w
    ld t0, 416(a0)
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

    # w := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 416(a0)

    # n = 1
    li t0, 1
    addi sp, sp, -8
    sd t0, 0(sp)

    # w := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 416(a0)

    # If Statement

    # var knapsack2
    ld t0, 160(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # var val0
    ld t0, 400(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # var w
    ld t0, 416(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # Multiplication
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    mul t0, t0, t1
    sd t0, 0(sp)

    # Addition
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    add t0, t0, t1
    sd t0, 0(sp)

    # var knapsack17
    ld t0, 136(a0)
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

    beqz t0, label_14

    # var knapsack2
    ld t0, 160(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # var val0
    ld t0, 400(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # var w
    ld t0, 416(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # Multiplication
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    mul t0, t0, t1
    sd t0, 0(sp)

    # Addition
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    add t0, t0, t1
    sd t0, 0(sp)

    # knapsack17 := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 136(a0)
    j end_label_14

label_14:

end_label_14:

    # var w
    ld t0, 416(a0)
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

    # w := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 416(a0)

    # If Statement

    # var knapsack2
    ld t0, 160(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # var val0
    ld t0, 400(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # var w
    ld t0, 416(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # Multiplication
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    mul t0, t0, t1
    sd t0, 0(sp)

    # Addition
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    add t0, t0, t1
    sd t0, 0(sp)

    # var knapsack32
    ld t0, 272(a0)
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

    beqz t0, label_15

    # var knapsack2
    ld t0, 160(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # var val0
    ld t0, 400(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # var w
    ld t0, 416(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # Multiplication
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    mul t0, t0, t1
    sd t0, 0(sp)

    # Addition
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    add t0, t0, t1
    sd t0, 0(sp)

    # knapsack32 := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 272(a0)
    j end_label_15

label_15:

end_label_15:

    # var w
    ld t0, 416(a0)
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

    # w := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 416(a0)

    # n = 1
    li t0, 1
    addi sp, sp, -8
    sd t0, 0(sp)

    # w := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 416(a0)

    # If Statement

    # var knapsack3
    ld t0, 248(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # var val0
    ld t0, 400(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # var w
    ld t0, 416(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # Multiplication
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    mul t0, t0, t1
    sd t0, 0(sp)

    # Addition
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    add t0, t0, t1
    sd t0, 0(sp)

    # var knapsack18
    ld t0, 144(a0)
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

    # var knapsack3
    ld t0, 248(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # var val0
    ld t0, 400(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # var w
    ld t0, 416(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # Multiplication
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    mul t0, t0, t1
    sd t0, 0(sp)

    # Addition
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    add t0, t0, t1
    sd t0, 0(sp)

    # knapsack18 := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 144(a0)
    j end_label_16

label_16:

end_label_16:

    # var w
    ld t0, 416(a0)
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

    # w := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 416(a0)

    # If Statement

    # var knapsack3
    ld t0, 248(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # var val0
    ld t0, 400(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # var w
    ld t0, 416(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # Multiplication
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    mul t0, t0, t1
    sd t0, 0(sp)

    # Addition
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    add t0, t0, t1
    sd t0, 0(sp)

    # var knapsack33
    ld t0, 280(a0)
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

    beqz t0, label_17

    # var knapsack3
    ld t0, 248(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # var val0
    ld t0, 400(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # var w
    ld t0, 416(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # Multiplication
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    mul t0, t0, t1
    sd t0, 0(sp)

    # Addition
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    add t0, t0, t1
    sd t0, 0(sp)

    # knapsack33 := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 280(a0)
    j end_label_17

label_17:

end_label_17:

    # var w
    ld t0, 416(a0)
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

    # w := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 416(a0)

    # n = 1
    li t0, 1
    addi sp, sp, -8
    sd t0, 0(sp)

    # w := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 416(a0)

    # If Statement

    # var knapsack4
    ld t0, 288(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # var val0
    ld t0, 400(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # var w
    ld t0, 416(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # Multiplication
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    mul t0, t0, t1
    sd t0, 0(sp)

    # Addition
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    add t0, t0, t1
    sd t0, 0(sp)

    # var knapsack19
    ld t0, 152(a0)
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

    beqz t0, label_18

    # var knapsack4
    ld t0, 288(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # var val0
    ld t0, 400(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # var w
    ld t0, 416(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # Multiplication
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    mul t0, t0, t1
    sd t0, 0(sp)

    # Addition
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    add t0, t0, t1
    sd t0, 0(sp)

    # knapsack19 := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 152(a0)
    j end_label_18

label_18:

end_label_18:

    # var w
    ld t0, 416(a0)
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

    # w := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 416(a0)

    # n = 1
    li t0, 1
    addi sp, sp, -8
    sd t0, 0(sp)

    # w := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 416(a0)

    # If Statement

    # var knapsack5
    ld t0, 296(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # var val0
    ld t0, 400(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # var w
    ld t0, 416(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # Multiplication
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    mul t0, t0, t1
    sd t0, 0(sp)

    # Addition
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    add t0, t0, t1
    sd t0, 0(sp)

    # var knapsack20
    ld t0, 168(a0)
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

    beqz t0, label_19

    # var knapsack5
    ld t0, 296(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # var val0
    ld t0, 400(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # var w
    ld t0, 416(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # Multiplication
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    mul t0, t0, t1
    sd t0, 0(sp)

    # Addition
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    add t0, t0, t1
    sd t0, 0(sp)

    # knapsack20 := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 168(a0)
    j end_label_19

label_19:

end_label_19:

    # var w
    ld t0, 416(a0)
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

    # w := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 416(a0)

    # n = 1
    li t0, 1
    addi sp, sp, -8
    sd t0, 0(sp)

    # w := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 416(a0)

    # If Statement

    # var knapsack6
    ld t0, 304(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # var val0
    ld t0, 400(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # var w
    ld t0, 416(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # Multiplication
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    mul t0, t0, t1
    sd t0, 0(sp)

    # Addition
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    add t0, t0, t1
    sd t0, 0(sp)

    # var knapsack21
    ld t0, 176(a0)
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

    beqz t0, label_20

    # var knapsack6
    ld t0, 304(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # var val0
    ld t0, 400(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # var w
    ld t0, 416(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # Multiplication
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    mul t0, t0, t1
    sd t0, 0(sp)

    # Addition
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    add t0, t0, t1
    sd t0, 0(sp)

    # knapsack21 := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 176(a0)
    j end_label_20

label_20:

end_label_20:

    # var w
    ld t0, 416(a0)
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

    # w := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 416(a0)

    # n = 1
    li t0, 1
    addi sp, sp, -8
    sd t0, 0(sp)

    # w := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 416(a0)

    # If Statement

    # var knapsack7
    ld t0, 312(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # var val0
    ld t0, 400(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # var w
    ld t0, 416(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # Multiplication
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    mul t0, t0, t1
    sd t0, 0(sp)

    # Addition
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    add t0, t0, t1
    sd t0, 0(sp)

    # var knapsack22
    ld t0, 184(a0)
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

    beqz t0, label_21

    # var knapsack7
    ld t0, 312(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # var val0
    ld t0, 400(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # var w
    ld t0, 416(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # Multiplication
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    mul t0, t0, t1
    sd t0, 0(sp)

    # Addition
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    add t0, t0, t1
    sd t0, 0(sp)

    # knapsack22 := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 184(a0)
    j end_label_21

label_21:

end_label_21:

    # var w
    ld t0, 416(a0)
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

    # w := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 416(a0)

    # n = 1
    li t0, 1
    addi sp, sp, -8
    sd t0, 0(sp)

    # w := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 416(a0)

    # If Statement

    # var knapsack8
    ld t0, 320(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # var val0
    ld t0, 400(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # var w
    ld t0, 416(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # Multiplication
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    mul t0, t0, t1
    sd t0, 0(sp)

    # Addition
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    add t0, t0, t1
    sd t0, 0(sp)

    # var knapsack23
    ld t0, 192(a0)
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

    beqz t0, label_22

    # var knapsack8
    ld t0, 320(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # var val0
    ld t0, 400(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # var w
    ld t0, 416(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # Multiplication
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    mul t0, t0, t1
    sd t0, 0(sp)

    # Addition
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    add t0, t0, t1
    sd t0, 0(sp)

    # knapsack23 := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 192(a0)
    j end_label_22

label_22:

end_label_22:

    # var w
    ld t0, 416(a0)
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

    # w := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 416(a0)

    # n = 1
    li t0, 1
    addi sp, sp, -8
    sd t0, 0(sp)

    # w := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 416(a0)

    # If Statement

    # var knapsack9
    ld t0, 328(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # var val0
    ld t0, 400(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # var w
    ld t0, 416(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # Multiplication
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    mul t0, t0, t1
    sd t0, 0(sp)

    # Addition
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    add t0, t0, t1
    sd t0, 0(sp)

    # var knapsack24
    ld t0, 200(a0)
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

    beqz t0, label_23

    # var knapsack9
    ld t0, 328(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # var val0
    ld t0, 400(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # var w
    ld t0, 416(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # Multiplication
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    mul t0, t0, t1
    sd t0, 0(sp)

    # Addition
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    add t0, t0, t1
    sd t0, 0(sp)

    # knapsack24 := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 200(a0)
    j end_label_23

label_23:

end_label_23:

    # var w
    ld t0, 416(a0)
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

    # w := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 416(a0)

    # n = 1
    li t0, 1
    addi sp, sp, -8
    sd t0, 0(sp)

    # w := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 416(a0)

    # If Statement

    # var knapsack10
    ld t0, 80(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # var val0
    ld t0, 400(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # var w
    ld t0, 416(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # Multiplication
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    mul t0, t0, t1
    sd t0, 0(sp)

    # Addition
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    add t0, t0, t1
    sd t0, 0(sp)

    # var knapsack25
    ld t0, 208(a0)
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

    # var knapsack10
    ld t0, 80(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # var val0
    ld t0, 400(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # var w
    ld t0, 416(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # Multiplication
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    mul t0, t0, t1
    sd t0, 0(sp)

    # Addition
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    add t0, t0, t1
    sd t0, 0(sp)

    # knapsack25 := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 208(a0)
    j end_label_24

label_24:

end_label_24:

    # var w
    ld t0, 416(a0)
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

    # w := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 416(a0)

    # n = 1
    li t0, 1
    addi sp, sp, -8
    sd t0, 0(sp)

    # w := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 416(a0)

    # If Statement

    # var knapsack11
    ld t0, 88(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # var val0
    ld t0, 400(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # var w
    ld t0, 416(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # Multiplication
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    mul t0, t0, t1
    sd t0, 0(sp)

    # Addition
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    add t0, t0, t1
    sd t0, 0(sp)

    # var knapsack26
    ld t0, 216(a0)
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

    beqz t0, label_25

    # var knapsack11
    ld t0, 88(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # var val0
    ld t0, 400(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # var w
    ld t0, 416(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # Multiplication
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    mul t0, t0, t1
    sd t0, 0(sp)

    # Addition
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    add t0, t0, t1
    sd t0, 0(sp)

    # knapsack26 := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 216(a0)
    j end_label_25

label_25:

end_label_25:

    # var w
    ld t0, 416(a0)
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

    # w := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 416(a0)

    # n = 1
    li t0, 1
    addi sp, sp, -8
    sd t0, 0(sp)

    # w := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 416(a0)

    # If Statement

    # var knapsack12
    ld t0, 96(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # var val0
    ld t0, 400(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # var w
    ld t0, 416(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # Multiplication
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    mul t0, t0, t1
    sd t0, 0(sp)

    # Addition
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    add t0, t0, t1
    sd t0, 0(sp)

    # var knapsack27
    ld t0, 224(a0)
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

    beqz t0, label_26

    # var knapsack12
    ld t0, 96(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # var val0
    ld t0, 400(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # var w
    ld t0, 416(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # Multiplication
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    mul t0, t0, t1
    sd t0, 0(sp)

    # Addition
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    add t0, t0, t1
    sd t0, 0(sp)

    # knapsack27 := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 224(a0)
    j end_label_26

label_26:

end_label_26:

    # var w
    ld t0, 416(a0)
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

    # w := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 416(a0)

    # n = 1
    li t0, 1
    addi sp, sp, -8
    sd t0, 0(sp)

    # w := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 416(a0)

    # If Statement

    # var knapsack13
    ld t0, 104(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # var val0
    ld t0, 400(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # var w
    ld t0, 416(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # Multiplication
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    mul t0, t0, t1
    sd t0, 0(sp)

    # Addition
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    add t0, t0, t1
    sd t0, 0(sp)

    # var knapsack28
    ld t0, 232(a0)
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

    beqz t0, label_27

    # var knapsack13
    ld t0, 104(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # var val0
    ld t0, 400(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # var w
    ld t0, 416(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # Multiplication
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    mul t0, t0, t1
    sd t0, 0(sp)

    # Addition
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    add t0, t0, t1
    sd t0, 0(sp)

    # knapsack28 := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 232(a0)
    j end_label_27

label_27:

end_label_27:

    # var w
    ld t0, 416(a0)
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

    # w := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 416(a0)

    # n = 1
    li t0, 1
    addi sp, sp, -8
    sd t0, 0(sp)

    # w := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 416(a0)

    # If Statement

    # var knapsack14
    ld t0, 112(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # var val0
    ld t0, 400(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # var w
    ld t0, 416(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # Multiplication
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    mul t0, t0, t1
    sd t0, 0(sp)

    # Addition
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    add t0, t0, t1
    sd t0, 0(sp)

    # var knapsack29
    ld t0, 240(a0)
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

    beqz t0, label_28

    # var knapsack14
    ld t0, 112(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # var val0
    ld t0, 400(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # var w
    ld t0, 416(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # Multiplication
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    mul t0, t0, t1
    sd t0, 0(sp)

    # Addition
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    add t0, t0, t1
    sd t0, 0(sp)

    # knapsack29 := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 240(a0)
    j end_label_28

label_28:

end_label_28:

    # var w
    ld t0, 416(a0)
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

    # w := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 416(a0)

    # n = 1
    li t0, 1
    addi sp, sp, -8
    sd t0, 0(sp)

    # w := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 416(a0)

    # If Statement

    # var knapsack15
    ld t0, 120(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # var val0
    ld t0, 400(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # var w
    ld t0, 416(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # Multiplication
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    mul t0, t0, t1
    sd t0, 0(sp)

    # Addition
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    add t0, t0, t1
    sd t0, 0(sp)

    # var knapsack30
    ld t0, 256(a0)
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

    beqz t0, label_29

    # var knapsack15
    ld t0, 120(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # var val0
    ld t0, 400(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # var w
    ld t0, 416(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # Multiplication
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    mul t0, t0, t1
    sd t0, 0(sp)

    # Addition
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    add t0, t0, t1
    sd t0, 0(sp)

    # knapsack30 := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 256(a0)
    j end_label_29

label_29:

end_label_29:

    # var w
    ld t0, 416(a0)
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

    # w := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 416(a0)

    # n = 1
    li t0, 1
    addi sp, sp, -8
    sd t0, 0(sp)

    # w := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 416(a0)

    # If Statement

    # var knapsack16
    ld t0, 128(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # var val0
    ld t0, 400(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # var w
    ld t0, 416(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # Multiplication
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    mul t0, t0, t1
    sd t0, 0(sp)

    # Addition
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    add t0, t0, t1
    sd t0, 0(sp)

    # var knapsack31
    ld t0, 264(a0)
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

    beqz t0, label_30

    # var knapsack16
    ld t0, 128(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # var val0
    ld t0, 400(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # var w
    ld t0, 416(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # Multiplication
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    mul t0, t0, t1
    sd t0, 0(sp)

    # Addition
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    add t0, t0, t1
    sd t0, 0(sp)

    # knapsack31 := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 264(a0)
    j end_label_30

label_30:

end_label_30:

    # var w
    ld t0, 416(a0)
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

    # w := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 416(a0)

    # n = 1
    li t0, 1
    addi sp, sp, -8
    sd t0, 0(sp)

    # w := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 416(a0)

    # If Statement

    # var knapsack0
    ld t0, 64(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # var val1
    ld t0, 408(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # var w
    ld t0, 416(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # Multiplication
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    mul t0, t0, t1
    sd t0, 0(sp)

    # Addition
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    add t0, t0, t1
    sd t0, 0(sp)

    # var knapsack13
    ld t0, 104(a0)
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

    beqz t0, label_31

    # var knapsack0
    ld t0, 64(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # var val1
    ld t0, 408(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # var w
    ld t0, 416(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # Multiplication
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    mul t0, t0, t1
    sd t0, 0(sp)

    # Addition
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    add t0, t0, t1
    sd t0, 0(sp)

    # knapsack13 := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 104(a0)
    j end_label_31

label_31:

end_label_31:

    # var w
    ld t0, 416(a0)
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

    # w := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 416(a0)

    # If Statement

    # var knapsack0
    ld t0, 64(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # var val1
    ld t0, 408(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # var w
    ld t0, 416(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # Multiplication
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    mul t0, t0, t1
    sd t0, 0(sp)

    # Addition
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    add t0, t0, t1
    sd t0, 0(sp)

    # var knapsack26
    ld t0, 216(a0)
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

    # var knapsack0
    ld t0, 64(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # var val1
    ld t0, 408(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # var w
    ld t0, 416(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # Multiplication
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    mul t0, t0, t1
    sd t0, 0(sp)

    # Addition
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    add t0, t0, t1
    sd t0, 0(sp)

    # knapsack26 := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 216(a0)
    j end_label_32

label_32:

end_label_32:

    # var w
    ld t0, 416(a0)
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

    # w := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 416(a0)

    # n = 1
    li t0, 1
    addi sp, sp, -8
    sd t0, 0(sp)

    # w := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 416(a0)

    # If Statement

    # var knapsack1
    ld t0, 72(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # var val1
    ld t0, 408(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # var w
    ld t0, 416(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # Multiplication
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    mul t0, t0, t1
    sd t0, 0(sp)

    # Addition
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    add t0, t0, t1
    sd t0, 0(sp)

    # var knapsack14
    ld t0, 112(a0)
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

    beqz t0, label_33

    # var knapsack1
    ld t0, 72(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # var val1
    ld t0, 408(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # var w
    ld t0, 416(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # Multiplication
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    mul t0, t0, t1
    sd t0, 0(sp)

    # Addition
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    add t0, t0, t1
    sd t0, 0(sp)

    # knapsack14 := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 112(a0)
    j end_label_33

label_33:

end_label_33:

    # var w
    ld t0, 416(a0)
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

    # w := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 416(a0)

    # If Statement

    # var knapsack1
    ld t0, 72(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # var val1
    ld t0, 408(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # var w
    ld t0, 416(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # Multiplication
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    mul t0, t0, t1
    sd t0, 0(sp)

    # Addition
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    add t0, t0, t1
    sd t0, 0(sp)

    # var knapsack27
    ld t0, 224(a0)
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

    beqz t0, label_34

    # var knapsack1
    ld t0, 72(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # var val1
    ld t0, 408(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # var w
    ld t0, 416(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # Multiplication
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    mul t0, t0, t1
    sd t0, 0(sp)

    # Addition
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    add t0, t0, t1
    sd t0, 0(sp)

    # knapsack27 := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 224(a0)
    j end_label_34

label_34:

end_label_34:

    # var w
    ld t0, 416(a0)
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

    # w := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 416(a0)

    # n = 1
    li t0, 1
    addi sp, sp, -8
    sd t0, 0(sp)

    # w := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 416(a0)

    # If Statement

    # var knapsack2
    ld t0, 160(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # var val1
    ld t0, 408(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # var w
    ld t0, 416(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # Multiplication
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    mul t0, t0, t1
    sd t0, 0(sp)

    # Addition
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    add t0, t0, t1
    sd t0, 0(sp)

    # var knapsack15
    ld t0, 120(a0)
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

    beqz t0, label_35

    # var knapsack2
    ld t0, 160(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # var val1
    ld t0, 408(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # var w
    ld t0, 416(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # Multiplication
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    mul t0, t0, t1
    sd t0, 0(sp)

    # Addition
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    add t0, t0, t1
    sd t0, 0(sp)

    # knapsack15 := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 120(a0)
    j end_label_35

label_35:

end_label_35:

    # var w
    ld t0, 416(a0)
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

    # w := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 416(a0)

    # If Statement

    # var knapsack2
    ld t0, 160(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # var val1
    ld t0, 408(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # var w
    ld t0, 416(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # Multiplication
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    mul t0, t0, t1
    sd t0, 0(sp)

    # Addition
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    add t0, t0, t1
    sd t0, 0(sp)

    # var knapsack28
    ld t0, 232(a0)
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

    beqz t0, label_36

    # var knapsack2
    ld t0, 160(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # var val1
    ld t0, 408(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # var w
    ld t0, 416(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # Multiplication
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    mul t0, t0, t1
    sd t0, 0(sp)

    # Addition
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    add t0, t0, t1
    sd t0, 0(sp)

    # knapsack28 := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 232(a0)
    j end_label_36

label_36:

end_label_36:

    # var w
    ld t0, 416(a0)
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

    # w := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 416(a0)

    # n = 1
    li t0, 1
    addi sp, sp, -8
    sd t0, 0(sp)

    # w := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 416(a0)

    # If Statement

    # var knapsack3
    ld t0, 248(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # var val1
    ld t0, 408(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # var w
    ld t0, 416(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # Multiplication
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    mul t0, t0, t1
    sd t0, 0(sp)

    # Addition
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    add t0, t0, t1
    sd t0, 0(sp)

    # var knapsack16
    ld t0, 128(a0)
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

    beqz t0, label_37

    # var knapsack3
    ld t0, 248(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # var val1
    ld t0, 408(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # var w
    ld t0, 416(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # Multiplication
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    mul t0, t0, t1
    sd t0, 0(sp)

    # Addition
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    add t0, t0, t1
    sd t0, 0(sp)

    # knapsack16 := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 128(a0)
    j end_label_37

label_37:

end_label_37:

    # var w
    ld t0, 416(a0)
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

    # w := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 416(a0)

    # If Statement

    # var knapsack3
    ld t0, 248(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # var val1
    ld t0, 408(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # var w
    ld t0, 416(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # Multiplication
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    mul t0, t0, t1
    sd t0, 0(sp)

    # Addition
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    add t0, t0, t1
    sd t0, 0(sp)

    # var knapsack29
    ld t0, 240(a0)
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

    beqz t0, label_38

    # var knapsack3
    ld t0, 248(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # var val1
    ld t0, 408(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # var w
    ld t0, 416(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # Multiplication
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    mul t0, t0, t1
    sd t0, 0(sp)

    # Addition
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    add t0, t0, t1
    sd t0, 0(sp)

    # knapsack29 := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 240(a0)
    j end_label_38

label_38:

end_label_38:

    # var w
    ld t0, 416(a0)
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

    # w := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 416(a0)

    # n = 1
    li t0, 1
    addi sp, sp, -8
    sd t0, 0(sp)

    # w := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 416(a0)

    # If Statement

    # var knapsack4
    ld t0, 288(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # var val1
    ld t0, 408(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # var w
    ld t0, 416(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # Multiplication
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    mul t0, t0, t1
    sd t0, 0(sp)

    # Addition
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    add t0, t0, t1
    sd t0, 0(sp)

    # var knapsack17
    ld t0, 136(a0)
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

    beqz t0, label_39

    # var knapsack4
    ld t0, 288(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # var val1
    ld t0, 408(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # var w
    ld t0, 416(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # Multiplication
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    mul t0, t0, t1
    sd t0, 0(sp)

    # Addition
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    add t0, t0, t1
    sd t0, 0(sp)

    # knapsack17 := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 136(a0)
    j end_label_39

label_39:

end_label_39:

    # var w
    ld t0, 416(a0)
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

    # w := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 416(a0)

    # If Statement

    # var knapsack4
    ld t0, 288(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # var val1
    ld t0, 408(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # var w
    ld t0, 416(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # Multiplication
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    mul t0, t0, t1
    sd t0, 0(sp)

    # Addition
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    add t0, t0, t1
    sd t0, 0(sp)

    # var knapsack30
    ld t0, 256(a0)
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

    # var knapsack4
    ld t0, 288(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # var val1
    ld t0, 408(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # var w
    ld t0, 416(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # Multiplication
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    mul t0, t0, t1
    sd t0, 0(sp)

    # Addition
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    add t0, t0, t1
    sd t0, 0(sp)

    # knapsack30 := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 256(a0)
    j end_label_40

label_40:

end_label_40:

    # var w
    ld t0, 416(a0)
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

    # w := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 416(a0)

    # n = 1
    li t0, 1
    addi sp, sp, -8
    sd t0, 0(sp)

    # w := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 416(a0)

    # If Statement

    # var knapsack5
    ld t0, 296(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # var val1
    ld t0, 408(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # var w
    ld t0, 416(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # Multiplication
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    mul t0, t0, t1
    sd t0, 0(sp)

    # Addition
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    add t0, t0, t1
    sd t0, 0(sp)

    # var knapsack18
    ld t0, 144(a0)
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

    beqz t0, label_41

    # var knapsack5
    ld t0, 296(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # var val1
    ld t0, 408(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # var w
    ld t0, 416(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # Multiplication
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    mul t0, t0, t1
    sd t0, 0(sp)

    # Addition
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    add t0, t0, t1
    sd t0, 0(sp)

    # knapsack18 := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 144(a0)
    j end_label_41

label_41:

end_label_41:

    # var w
    ld t0, 416(a0)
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

    # w := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 416(a0)

    # If Statement

    # var knapsack5
    ld t0, 296(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # var val1
    ld t0, 408(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # var w
    ld t0, 416(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # Multiplication
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    mul t0, t0, t1
    sd t0, 0(sp)

    # Addition
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    add t0, t0, t1
    sd t0, 0(sp)

    # var knapsack31
    ld t0, 264(a0)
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

    beqz t0, label_42

    # var knapsack5
    ld t0, 296(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # var val1
    ld t0, 408(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # var w
    ld t0, 416(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # Multiplication
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    mul t0, t0, t1
    sd t0, 0(sp)

    # Addition
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    add t0, t0, t1
    sd t0, 0(sp)

    # knapsack31 := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 264(a0)
    j end_label_42

label_42:

end_label_42:

    # var w
    ld t0, 416(a0)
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

    # w := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 416(a0)

    # n = 1
    li t0, 1
    addi sp, sp, -8
    sd t0, 0(sp)

    # w := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 416(a0)

    # If Statement

    # var knapsack6
    ld t0, 304(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # var val1
    ld t0, 408(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # var w
    ld t0, 416(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # Multiplication
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    mul t0, t0, t1
    sd t0, 0(sp)

    # Addition
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    add t0, t0, t1
    sd t0, 0(sp)

    # var knapsack19
    ld t0, 152(a0)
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

    beqz t0, label_43

    # var knapsack6
    ld t0, 304(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # var val1
    ld t0, 408(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # var w
    ld t0, 416(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # Multiplication
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    mul t0, t0, t1
    sd t0, 0(sp)

    # Addition
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    add t0, t0, t1
    sd t0, 0(sp)

    # knapsack19 := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 152(a0)
    j end_label_43

label_43:

end_label_43:

    # var w
    ld t0, 416(a0)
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

    # w := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 416(a0)

    # If Statement

    # var knapsack6
    ld t0, 304(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # var val1
    ld t0, 408(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # var w
    ld t0, 416(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # Multiplication
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    mul t0, t0, t1
    sd t0, 0(sp)

    # Addition
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    add t0, t0, t1
    sd t0, 0(sp)

    # var knapsack32
    ld t0, 272(a0)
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

    beqz t0, label_44

    # var knapsack6
    ld t0, 304(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # var val1
    ld t0, 408(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # var w
    ld t0, 416(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # Multiplication
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    mul t0, t0, t1
    sd t0, 0(sp)

    # Addition
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    add t0, t0, t1
    sd t0, 0(sp)

    # knapsack32 := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 272(a0)
    j end_label_44

label_44:

end_label_44:

    # var w
    ld t0, 416(a0)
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

    # w := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 416(a0)

    # n = 1
    li t0, 1
    addi sp, sp, -8
    sd t0, 0(sp)

    # w := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 416(a0)

    # If Statement

    # var knapsack7
    ld t0, 312(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # var val1
    ld t0, 408(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # var w
    ld t0, 416(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # Multiplication
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    mul t0, t0, t1
    sd t0, 0(sp)

    # Addition
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    add t0, t0, t1
    sd t0, 0(sp)

    # var knapsack20
    ld t0, 168(a0)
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

    beqz t0, label_45

    # var knapsack7
    ld t0, 312(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # var val1
    ld t0, 408(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # var w
    ld t0, 416(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # Multiplication
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    mul t0, t0, t1
    sd t0, 0(sp)

    # Addition
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    add t0, t0, t1
    sd t0, 0(sp)

    # knapsack20 := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 168(a0)
    j end_label_45

label_45:

end_label_45:

    # var w
    ld t0, 416(a0)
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

    # w := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 416(a0)

    # If Statement

    # var knapsack7
    ld t0, 312(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # var val1
    ld t0, 408(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # var w
    ld t0, 416(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # Multiplication
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    mul t0, t0, t1
    sd t0, 0(sp)

    # Addition
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    add t0, t0, t1
    sd t0, 0(sp)

    # var knapsack33
    ld t0, 280(a0)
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

    beqz t0, label_46

    # var knapsack7
    ld t0, 312(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # var val1
    ld t0, 408(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # var w
    ld t0, 416(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # Multiplication
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    mul t0, t0, t1
    sd t0, 0(sp)

    # Addition
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    add t0, t0, t1
    sd t0, 0(sp)

    # knapsack33 := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 280(a0)
    j end_label_46

label_46:

end_label_46:

    # var w
    ld t0, 416(a0)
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

    # w := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 416(a0)

    # n = 1
    li t0, 1
    addi sp, sp, -8
    sd t0, 0(sp)

    # w := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 416(a0)

    # If Statement

    # var knapsack8
    ld t0, 320(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # var val1
    ld t0, 408(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # var w
    ld t0, 416(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # Multiplication
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    mul t0, t0, t1
    sd t0, 0(sp)

    # Addition
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    add t0, t0, t1
    sd t0, 0(sp)

    # var knapsack21
    ld t0, 176(a0)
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

    beqz t0, label_47

    # var knapsack8
    ld t0, 320(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # var val1
    ld t0, 408(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # var w
    ld t0, 416(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # Multiplication
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    mul t0, t0, t1
    sd t0, 0(sp)

    # Addition
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    add t0, t0, t1
    sd t0, 0(sp)

    # knapsack21 := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 176(a0)
    j end_label_47

label_47:

end_label_47:

    # var w
    ld t0, 416(a0)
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

    # w := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 416(a0)

    # n = 1
    li t0, 1
    addi sp, sp, -8
    sd t0, 0(sp)

    # w := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 416(a0)

    # If Statement

    # var knapsack9
    ld t0, 328(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # var val1
    ld t0, 408(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # var w
    ld t0, 416(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # Multiplication
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    mul t0, t0, t1
    sd t0, 0(sp)

    # Addition
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    add t0, t0, t1
    sd t0, 0(sp)

    # var knapsack22
    ld t0, 184(a0)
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

    # var knapsack9
    ld t0, 328(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # var val1
    ld t0, 408(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # var w
    ld t0, 416(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # Multiplication
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    mul t0, t0, t1
    sd t0, 0(sp)

    # Addition
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    add t0, t0, t1
    sd t0, 0(sp)

    # knapsack22 := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 184(a0)
    j end_label_48

label_48:

end_label_48:

    # var w
    ld t0, 416(a0)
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

    # w := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 416(a0)

    # n = 1
    li t0, 1
    addi sp, sp, -8
    sd t0, 0(sp)

    # w := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 416(a0)

    # If Statement

    # var knapsack10
    ld t0, 80(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # var val1
    ld t0, 408(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # var w
    ld t0, 416(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # Multiplication
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    mul t0, t0, t1
    sd t0, 0(sp)

    # Addition
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    add t0, t0, t1
    sd t0, 0(sp)

    # var knapsack23
    ld t0, 192(a0)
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

    beqz t0, label_49

    # var knapsack10
    ld t0, 80(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # var val1
    ld t0, 408(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # var w
    ld t0, 416(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # Multiplication
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    mul t0, t0, t1
    sd t0, 0(sp)

    # Addition
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    add t0, t0, t1
    sd t0, 0(sp)

    # knapsack23 := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 192(a0)
    j end_label_49

label_49:

end_label_49:

    # var w
    ld t0, 416(a0)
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

    # w := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 416(a0)

    # n = 1
    li t0, 1
    addi sp, sp, -8
    sd t0, 0(sp)

    # w := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 416(a0)

    # If Statement

    # var knapsack11
    ld t0, 88(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # var val1
    ld t0, 408(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # var w
    ld t0, 416(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # Multiplication
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    mul t0, t0, t1
    sd t0, 0(sp)

    # Addition
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    add t0, t0, t1
    sd t0, 0(sp)

    # var knapsack24
    ld t0, 200(a0)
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

    beqz t0, label_50

    # var knapsack11
    ld t0, 88(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # var val1
    ld t0, 408(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # var w
    ld t0, 416(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # Multiplication
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    mul t0, t0, t1
    sd t0, 0(sp)

    # Addition
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    add t0, t0, t1
    sd t0, 0(sp)

    # knapsack24 := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 200(a0)
    j end_label_50

label_50:

end_label_50:

    # var w
    ld t0, 416(a0)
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

    # w := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 416(a0)

    # n = 1
    li t0, 1
    addi sp, sp, -8
    sd t0, 0(sp)

    # w := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 416(a0)

    # If Statement

    # var knapsack12
    ld t0, 96(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # var val1
    ld t0, 408(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # var w
    ld t0, 416(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # Multiplication
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    mul t0, t0, t1
    sd t0, 0(sp)

    # Addition
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    add t0, t0, t1
    sd t0, 0(sp)

    # var knapsack25
    ld t0, 208(a0)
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

    beqz t0, label_51

    # var knapsack12
    ld t0, 96(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # var val1
    ld t0, 408(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # var w
    ld t0, 416(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # Multiplication
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    mul t0, t0, t1
    sd t0, 0(sp)

    # Addition
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    add t0, t0, t1
    sd t0, 0(sp)

    # knapsack25 := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 208(a0)
    j end_label_51

label_51:

end_label_51:

    # var w
    ld t0, 416(a0)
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

    # w := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 416(a0)

    # n = 1
    li t0, 1
    addi sp, sp, -8
    sd t0, 0(sp)

    # w := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 416(a0)

    # If Statement

    # var knapsack13
    ld t0, 104(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # var val1
    ld t0, 408(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # var w
    ld t0, 416(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # Multiplication
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    mul t0, t0, t1
    sd t0, 0(sp)

    # Addition
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    add t0, t0, t1
    sd t0, 0(sp)

    # var knapsack26
    ld t0, 216(a0)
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

    beqz t0, label_52

    # var knapsack13
    ld t0, 104(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # var val1
    ld t0, 408(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # var w
    ld t0, 416(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # Multiplication
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    mul t0, t0, t1
    sd t0, 0(sp)

    # Addition
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    add t0, t0, t1
    sd t0, 0(sp)

    # knapsack26 := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 216(a0)
    j end_label_52

label_52:

end_label_52:

    # var w
    ld t0, 416(a0)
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

    # w := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 416(a0)

    # n = 1
    li t0, 1
    addi sp, sp, -8
    sd t0, 0(sp)

    # w := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 416(a0)

    # If Statement

    # var knapsack14
    ld t0, 112(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # var val1
    ld t0, 408(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # var w
    ld t0, 416(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # Multiplication
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    mul t0, t0, t1
    sd t0, 0(sp)

    # Addition
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    add t0, t0, t1
    sd t0, 0(sp)

    # var knapsack27
    ld t0, 224(a0)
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

    beqz t0, label_53

    # var knapsack14
    ld t0, 112(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # var val1
    ld t0, 408(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # var w
    ld t0, 416(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # Multiplication
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    mul t0, t0, t1
    sd t0, 0(sp)

    # Addition
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    add t0, t0, t1
    sd t0, 0(sp)

    # knapsack27 := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 224(a0)
    j end_label_53

label_53:

end_label_53:

    # var w
    ld t0, 416(a0)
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

    # w := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 416(a0)

    # n = 1
    li t0, 1
    addi sp, sp, -8
    sd t0, 0(sp)

    # w := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 416(a0)

    # If Statement

    # var knapsack15
    ld t0, 120(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # var val1
    ld t0, 408(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # var w
    ld t0, 416(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # Multiplication
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    mul t0, t0, t1
    sd t0, 0(sp)

    # Addition
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    add t0, t0, t1
    sd t0, 0(sp)

    # var knapsack28
    ld t0, 232(a0)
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

    beqz t0, label_54

    # var knapsack15
    ld t0, 120(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # var val1
    ld t0, 408(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # var w
    ld t0, 416(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # Multiplication
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    mul t0, t0, t1
    sd t0, 0(sp)

    # Addition
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    add t0, t0, t1
    sd t0, 0(sp)

    # knapsack28 := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 232(a0)
    j end_label_54

label_54:

end_label_54:

    # var w
    ld t0, 416(a0)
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

    # w := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 416(a0)

    # n = 1
    li t0, 1
    addi sp, sp, -8
    sd t0, 0(sp)

    # w := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 416(a0)

    # If Statement

    # var knapsack16
    ld t0, 128(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # var val1
    ld t0, 408(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # var w
    ld t0, 416(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # Multiplication
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    mul t0, t0, t1
    sd t0, 0(sp)

    # Addition
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    add t0, t0, t1
    sd t0, 0(sp)

    # var knapsack29
    ld t0, 240(a0)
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

    beqz t0, label_55

    # var knapsack16
    ld t0, 128(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # var val1
    ld t0, 408(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # var w
    ld t0, 416(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # Multiplication
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    mul t0, t0, t1
    sd t0, 0(sp)

    # Addition
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    add t0, t0, t1
    sd t0, 0(sp)

    # knapsack29 := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 240(a0)
    j end_label_55

label_55:

end_label_55:

    # var w
    ld t0, 416(a0)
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

    # w := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 416(a0)

    # If Statement

    # var output
    ld t0, 352(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # var knapsack0
    ld t0, 64(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # Less Than
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    slt t0, t0, t1
    sd t0, 0(sp)

    # var i
    ld t0, 32(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # n = 17
    li t0, 17
    addi sp, sp, -8
    sd t0, 0(sp)

    # Multiplication
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    mul t0, t0, t1
    sd t0, 0(sp)

    # n = 0
    li t0, 0
    addi sp, sp, -8
    sd t0, 0(sp)

    # Addition
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    add t0, t0, t1
    sd t0, 0(sp)

    # var W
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

    # AND
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    and t0, t0, t1
    sd t0, 0(sp)
    ld t0, 0(sp)
    addi sp, sp, 8

    beqz t0, label_56

    # var knapsack0
    ld t0, 64(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # output := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 352(a0)
    j end_label_56

label_56:

end_label_56:

    # If Statement

    # var output
    ld t0, 352(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # var knapsack1
    ld t0, 72(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # Less Than
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    slt t0, t0, t1
    sd t0, 0(sp)

    # var i
    ld t0, 32(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # n = 17
    li t0, 17
    addi sp, sp, -8
    sd t0, 0(sp)

    # Multiplication
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    mul t0, t0, t1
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

    # var W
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

    # AND
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    and t0, t0, t1
    sd t0, 0(sp)
    ld t0, 0(sp)
    addi sp, sp, 8

    beqz t0, label_57

    # var knapsack1
    ld t0, 72(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # output := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 352(a0)
    j end_label_57

label_57:

end_label_57:

    # If Statement

    # var output
    ld t0, 352(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # var knapsack2
    ld t0, 160(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # Less Than
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    slt t0, t0, t1
    sd t0, 0(sp)

    # var i
    ld t0, 32(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # n = 17
    li t0, 17
    addi sp, sp, -8
    sd t0, 0(sp)

    # Multiplication
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    mul t0, t0, t1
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

    # var W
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

    # AND
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    and t0, t0, t1
    sd t0, 0(sp)
    ld t0, 0(sp)
    addi sp, sp, 8

    beqz t0, label_58

    # var knapsack2
    ld t0, 160(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # output := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 352(a0)
    j end_label_58

label_58:

end_label_58:

    # If Statement

    # var output
    ld t0, 352(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # var knapsack3
    ld t0, 248(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # Less Than
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    slt t0, t0, t1
    sd t0, 0(sp)

    # var i
    ld t0, 32(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # n = 17
    li t0, 17
    addi sp, sp, -8
    sd t0, 0(sp)

    # Multiplication
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    mul t0, t0, t1
    sd t0, 0(sp)

    # n = 3
    li t0, 3
    addi sp, sp, -8
    sd t0, 0(sp)

    # Addition
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    add t0, t0, t1
    sd t0, 0(sp)

    # var W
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

    # AND
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    and t0, t0, t1
    sd t0, 0(sp)
    ld t0, 0(sp)
    addi sp, sp, 8

    beqz t0, label_59

    # var knapsack3
    ld t0, 248(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # output := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 352(a0)
    j end_label_59

label_59:

end_label_59:

    # If Statement

    # var output
    ld t0, 352(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # var knapsack4
    ld t0, 288(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # Less Than
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    slt t0, t0, t1
    sd t0, 0(sp)

    # var i
    ld t0, 32(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # n = 17
    li t0, 17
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

    # Addition
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    add t0, t0, t1
    sd t0, 0(sp)

    # var W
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

    # AND
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    and t0, t0, t1
    sd t0, 0(sp)
    ld t0, 0(sp)
    addi sp, sp, 8

    beqz t0, label_60

    # var knapsack4
    ld t0, 288(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # output := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 352(a0)
    j end_label_60

label_60:

end_label_60:

    # If Statement

    # var output
    ld t0, 352(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # var knapsack5
    ld t0, 296(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # Less Than
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    slt t0, t0, t1
    sd t0, 0(sp)

    # var i
    ld t0, 32(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # n = 17
    li t0, 17
    addi sp, sp, -8
    sd t0, 0(sp)

    # Multiplication
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    mul t0, t0, t1
    sd t0, 0(sp)

    # n = 5
    li t0, 5
    addi sp, sp, -8
    sd t0, 0(sp)

    # Addition
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    add t0, t0, t1
    sd t0, 0(sp)

    # var W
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

    # AND
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    and t0, t0, t1
    sd t0, 0(sp)
    ld t0, 0(sp)
    addi sp, sp, 8

    beqz t0, label_61

    # var knapsack5
    ld t0, 296(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # output := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 352(a0)
    j end_label_61

label_61:

end_label_61:

    # If Statement

    # var output
    ld t0, 352(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # var knapsack6
    ld t0, 304(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # Less Than
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    slt t0, t0, t1
    sd t0, 0(sp)

    # var i
    ld t0, 32(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # n = 17
    li t0, 17
    addi sp, sp, -8
    sd t0, 0(sp)

    # Multiplication
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    mul t0, t0, t1
    sd t0, 0(sp)

    # n = 6
    li t0, 6
    addi sp, sp, -8
    sd t0, 0(sp)

    # Addition
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    add t0, t0, t1
    sd t0, 0(sp)

    # var W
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

    # AND
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    and t0, t0, t1
    sd t0, 0(sp)
    ld t0, 0(sp)
    addi sp, sp, 8

    beqz t0, label_62

    # var knapsack6
    ld t0, 304(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # output := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 352(a0)
    j end_label_62

label_62:

end_label_62:

    # If Statement

    # var output
    ld t0, 352(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # var knapsack7
    ld t0, 312(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # Less Than
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    slt t0, t0, t1
    sd t0, 0(sp)

    # var i
    ld t0, 32(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # n = 17
    li t0, 17
    addi sp, sp, -8
    sd t0, 0(sp)

    # Multiplication
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    mul t0, t0, t1
    sd t0, 0(sp)

    # n = 7
    li t0, 7
    addi sp, sp, -8
    sd t0, 0(sp)

    # Addition
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    add t0, t0, t1
    sd t0, 0(sp)

    # var W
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

    # AND
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    and t0, t0, t1
    sd t0, 0(sp)
    ld t0, 0(sp)
    addi sp, sp, 8

    beqz t0, label_63

    # var knapsack7
    ld t0, 312(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # output := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 352(a0)
    j end_label_63

label_63:

end_label_63:

    # If Statement

    # var output
    ld t0, 352(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # var knapsack8
    ld t0, 320(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # Less Than
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    slt t0, t0, t1
    sd t0, 0(sp)

    # var i
    ld t0, 32(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # n = 17
    li t0, 17
    addi sp, sp, -8
    sd t0, 0(sp)

    # Multiplication
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    mul t0, t0, t1
    sd t0, 0(sp)

    # n = 8
    li t0, 8
    addi sp, sp, -8
    sd t0, 0(sp)

    # Addition
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    add t0, t0, t1
    sd t0, 0(sp)

    # var W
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

    # AND
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    and t0, t0, t1
    sd t0, 0(sp)
    ld t0, 0(sp)
    addi sp, sp, 8

    beqz t0, label_64

    # var knapsack8
    ld t0, 320(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # output := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 352(a0)
    j end_label_64

label_64:

end_label_64:

    # If Statement

    # var output
    ld t0, 352(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # var knapsack9
    ld t0, 328(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # Less Than
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    slt t0, t0, t1
    sd t0, 0(sp)

    # var i
    ld t0, 32(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # n = 17
    li t0, 17
    addi sp, sp, -8
    sd t0, 0(sp)

    # Multiplication
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    mul t0, t0, t1
    sd t0, 0(sp)

    # n = 9
    li t0, 9
    addi sp, sp, -8
    sd t0, 0(sp)

    # Addition
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    add t0, t0, t1
    sd t0, 0(sp)

    # var W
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

    # AND
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    and t0, t0, t1
    sd t0, 0(sp)
    ld t0, 0(sp)
    addi sp, sp, 8

    beqz t0, label_65

    # var knapsack9
    ld t0, 328(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # output := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 352(a0)
    j end_label_65

label_65:

end_label_65:

    # If Statement

    # var output
    ld t0, 352(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # var knapsack10
    ld t0, 80(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # Less Than
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    slt t0, t0, t1
    sd t0, 0(sp)

    # var i
    ld t0, 32(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # n = 17
    li t0, 17
    addi sp, sp, -8
    sd t0, 0(sp)

    # Multiplication
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    mul t0, t0, t1
    sd t0, 0(sp)

    # n = 10
    li t0, 10
    addi sp, sp, -8
    sd t0, 0(sp)

    # Addition
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    add t0, t0, t1
    sd t0, 0(sp)

    # var W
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

    # AND
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    and t0, t0, t1
    sd t0, 0(sp)
    ld t0, 0(sp)
    addi sp, sp, 8

    beqz t0, label_66

    # var knapsack10
    ld t0, 80(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # output := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 352(a0)
    j end_label_66

label_66:

end_label_66:

    # If Statement

    # var output
    ld t0, 352(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # var knapsack11
    ld t0, 88(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # Less Than
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    slt t0, t0, t1
    sd t0, 0(sp)

    # var i
    ld t0, 32(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # n = 17
    li t0, 17
    addi sp, sp, -8
    sd t0, 0(sp)

    # Multiplication
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    mul t0, t0, t1
    sd t0, 0(sp)

    # n = 11
    li t0, 11
    addi sp, sp, -8
    sd t0, 0(sp)

    # Addition
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    add t0, t0, t1
    sd t0, 0(sp)

    # var W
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

    # AND
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    and t0, t0, t1
    sd t0, 0(sp)
    ld t0, 0(sp)
    addi sp, sp, 8

    beqz t0, label_67

    # var knapsack11
    ld t0, 88(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # output := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 352(a0)
    j end_label_67

label_67:

end_label_67:

    # If Statement

    # var output
    ld t0, 352(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # var knapsack12
    ld t0, 96(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # Less Than
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    slt t0, t0, t1
    sd t0, 0(sp)

    # var i
    ld t0, 32(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # n = 17
    li t0, 17
    addi sp, sp, -8
    sd t0, 0(sp)

    # Multiplication
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    mul t0, t0, t1
    sd t0, 0(sp)

    # n = 12
    li t0, 12
    addi sp, sp, -8
    sd t0, 0(sp)

    # Addition
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    add t0, t0, t1
    sd t0, 0(sp)

    # var W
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

    # AND
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    and t0, t0, t1
    sd t0, 0(sp)
    ld t0, 0(sp)
    addi sp, sp, 8

    beqz t0, label_68

    # var knapsack12
    ld t0, 96(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # output := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 352(a0)
    j end_label_68

label_68:

end_label_68:

    # If Statement

    # var output
    ld t0, 352(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # var knapsack13
    ld t0, 104(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # Less Than
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    slt t0, t0, t1
    sd t0, 0(sp)

    # var i
    ld t0, 32(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # n = 17
    li t0, 17
    addi sp, sp, -8
    sd t0, 0(sp)

    # Multiplication
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    mul t0, t0, t1
    sd t0, 0(sp)

    # n = 13
    li t0, 13
    addi sp, sp, -8
    sd t0, 0(sp)

    # Addition
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    add t0, t0, t1
    sd t0, 0(sp)

    # var W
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

    # AND
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    and t0, t0, t1
    sd t0, 0(sp)
    ld t0, 0(sp)
    addi sp, sp, 8

    beqz t0, label_69

    # var knapsack13
    ld t0, 104(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # output := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 352(a0)
    j end_label_69

label_69:

end_label_69:

    # If Statement

    # var output
    ld t0, 352(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # var knapsack14
    ld t0, 112(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # Less Than
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    slt t0, t0, t1
    sd t0, 0(sp)

    # var i
    ld t0, 32(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # n = 17
    li t0, 17
    addi sp, sp, -8
    sd t0, 0(sp)

    # Multiplication
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    mul t0, t0, t1
    sd t0, 0(sp)

    # n = 14
    li t0, 14
    addi sp, sp, -8
    sd t0, 0(sp)

    # Addition
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    add t0, t0, t1
    sd t0, 0(sp)

    # var W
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

    # AND
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    and t0, t0, t1
    sd t0, 0(sp)
    ld t0, 0(sp)
    addi sp, sp, 8

    beqz t0, label_70

    # var knapsack14
    ld t0, 112(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # output := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 352(a0)
    j end_label_70

label_70:

end_label_70:

    # If Statement

    # var output
    ld t0, 352(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # var knapsack15
    ld t0, 120(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # Less Than
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    slt t0, t0, t1
    sd t0, 0(sp)

    # var i
    ld t0, 32(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # n = 17
    li t0, 17
    addi sp, sp, -8
    sd t0, 0(sp)

    # Multiplication
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    mul t0, t0, t1
    sd t0, 0(sp)

    # n = 15
    li t0, 15
    addi sp, sp, -8
    sd t0, 0(sp)

    # Addition
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    add t0, t0, t1
    sd t0, 0(sp)

    # var W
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

    # AND
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    and t0, t0, t1
    sd t0, 0(sp)
    ld t0, 0(sp)
    addi sp, sp, 8

    beqz t0, label_71

    # var knapsack15
    ld t0, 120(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # output := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 352(a0)
    j end_label_71

label_71:

end_label_71:

    # If Statement

    # var output
    ld t0, 352(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # var knapsack16
    ld t0, 128(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # Less Than
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    slt t0, t0, t1
    sd t0, 0(sp)

    # var i
    ld t0, 32(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # n = 17
    li t0, 17
    addi sp, sp, -8
    sd t0, 0(sp)

    # Multiplication
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    mul t0, t0, t1
    sd t0, 0(sp)

    # n = 16
    li t0, 16
    addi sp, sp, -8
    sd t0, 0(sp)

    # Addition
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    add t0, t0, t1
    sd t0, 0(sp)

    # var W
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

    # AND
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    and t0, t0, t1
    sd t0, 0(sp)
    ld t0, 0(sp)
    addi sp, sp, 8

    beqz t0, label_72

    # var knapsack16
    ld t0, 128(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # output := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 352(a0)
    j end_label_72

label_72:

end_label_72:

    # If Statement

    # var output
    ld t0, 352(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # var knapsack17
    ld t0, 136(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # Less Than
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    slt t0, t0, t1
    sd t0, 0(sp)

    # var i
    ld t0, 32(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # n = 17
    li t0, 17
    addi sp, sp, -8
    sd t0, 0(sp)

    # Multiplication
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    mul t0, t0, t1
    sd t0, 0(sp)

    # n = 17
    li t0, 17
    addi sp, sp, -8
    sd t0, 0(sp)

    # Addition
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    add t0, t0, t1
    sd t0, 0(sp)

    # var W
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

    # AND
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    and t0, t0, t1
    sd t0, 0(sp)
    ld t0, 0(sp)
    addi sp, sp, 8

    beqz t0, label_73

    # var knapsack17
    ld t0, 136(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # output := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 352(a0)
    j end_label_73

label_73:

end_label_73:

    # If Statement

    # var output
    ld t0, 352(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # var knapsack18
    ld t0, 144(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # Less Than
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    slt t0, t0, t1
    sd t0, 0(sp)

    # var i
    ld t0, 32(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # n = 17
    li t0, 17
    addi sp, sp, -8
    sd t0, 0(sp)

    # Multiplication
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    mul t0, t0, t1
    sd t0, 0(sp)

    # n = 18
    li t0, 18
    addi sp, sp, -8
    sd t0, 0(sp)

    # Addition
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    add t0, t0, t1
    sd t0, 0(sp)

    # var W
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

    # AND
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    and t0, t0, t1
    sd t0, 0(sp)
    ld t0, 0(sp)
    addi sp, sp, 8

    beqz t0, label_74

    # var knapsack18
    ld t0, 144(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # output := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 352(a0)
    j end_label_74

label_74:

end_label_74:

    # If Statement

    # var output
    ld t0, 352(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # var knapsack19
    ld t0, 152(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # Less Than
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    slt t0, t0, t1
    sd t0, 0(sp)

    # var i
    ld t0, 32(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # n = 17
    li t0, 17
    addi sp, sp, -8
    sd t0, 0(sp)

    # Multiplication
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    mul t0, t0, t1
    sd t0, 0(sp)

    # n = 19
    li t0, 19
    addi sp, sp, -8
    sd t0, 0(sp)

    # Addition
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    add t0, t0, t1
    sd t0, 0(sp)

    # var W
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

    # AND
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    and t0, t0, t1
    sd t0, 0(sp)
    ld t0, 0(sp)
    addi sp, sp, 8

    beqz t0, label_75

    # var knapsack19
    ld t0, 152(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # output := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 352(a0)
    j end_label_75

label_75:

end_label_75:

    # If Statement

    # var output
    ld t0, 352(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # var knapsack20
    ld t0, 168(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # Less Than
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    slt t0, t0, t1
    sd t0, 0(sp)

    # var i
    ld t0, 32(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # n = 17
    li t0, 17
    addi sp, sp, -8
    sd t0, 0(sp)

    # Multiplication
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    mul t0, t0, t1
    sd t0, 0(sp)

    # n = 20
    li t0, 20
    addi sp, sp, -8
    sd t0, 0(sp)

    # Addition
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    add t0, t0, t1
    sd t0, 0(sp)

    # var W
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

    # AND
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    and t0, t0, t1
    sd t0, 0(sp)
    ld t0, 0(sp)
    addi sp, sp, 8

    beqz t0, label_76

    # var knapsack20
    ld t0, 168(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # output := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 352(a0)
    j end_label_76

label_76:

end_label_76:

    # If Statement

    # var output
    ld t0, 352(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # var knapsack21
    ld t0, 176(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # Less Than
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    slt t0, t0, t1
    sd t0, 0(sp)

    # var i
    ld t0, 32(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # n = 17
    li t0, 17
    addi sp, sp, -8
    sd t0, 0(sp)

    # Multiplication
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    mul t0, t0, t1
    sd t0, 0(sp)

    # n = 21
    li t0, 21
    addi sp, sp, -8
    sd t0, 0(sp)

    # Addition
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    add t0, t0, t1
    sd t0, 0(sp)

    # var W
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

    # AND
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    and t0, t0, t1
    sd t0, 0(sp)
    ld t0, 0(sp)
    addi sp, sp, 8

    beqz t0, label_77

    # var knapsack21
    ld t0, 176(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # output := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 352(a0)
    j end_label_77

label_77:

end_label_77:

    # If Statement

    # var output
    ld t0, 352(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # var knapsack22
    ld t0, 184(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # Less Than
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    slt t0, t0, t1
    sd t0, 0(sp)

    # var i
    ld t0, 32(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # n = 17
    li t0, 17
    addi sp, sp, -8
    sd t0, 0(sp)

    # Multiplication
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    mul t0, t0, t1
    sd t0, 0(sp)

    # n = 22
    li t0, 22
    addi sp, sp, -8
    sd t0, 0(sp)

    # Addition
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    add t0, t0, t1
    sd t0, 0(sp)

    # var W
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

    # AND
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    and t0, t0, t1
    sd t0, 0(sp)
    ld t0, 0(sp)
    addi sp, sp, 8

    beqz t0, label_78

    # var knapsack22
    ld t0, 184(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # output := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 352(a0)
    j end_label_78

label_78:

end_label_78:

    # If Statement

    # var output
    ld t0, 352(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # var knapsack23
    ld t0, 192(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # Less Than
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    slt t0, t0, t1
    sd t0, 0(sp)

    # var i
    ld t0, 32(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # n = 17
    li t0, 17
    addi sp, sp, -8
    sd t0, 0(sp)

    # Multiplication
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    mul t0, t0, t1
    sd t0, 0(sp)

    # n = 23
    li t0, 23
    addi sp, sp, -8
    sd t0, 0(sp)

    # Addition
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    add t0, t0, t1
    sd t0, 0(sp)

    # var W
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

    # AND
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    and t0, t0, t1
    sd t0, 0(sp)
    ld t0, 0(sp)
    addi sp, sp, 8

    beqz t0, label_79

    # var knapsack23
    ld t0, 192(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # output := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 352(a0)
    j end_label_79

label_79:

end_label_79:

    # If Statement

    # var output
    ld t0, 352(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # var knapsack24
    ld t0, 200(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # Less Than
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    slt t0, t0, t1
    sd t0, 0(sp)

    # var i
    ld t0, 32(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # n = 17
    li t0, 17
    addi sp, sp, -8
    sd t0, 0(sp)

    # Multiplication
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    mul t0, t0, t1
    sd t0, 0(sp)

    # n = 24
    li t0, 24
    addi sp, sp, -8
    sd t0, 0(sp)

    # Addition
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    add t0, t0, t1
    sd t0, 0(sp)

    # var W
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

    # AND
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    and t0, t0, t1
    sd t0, 0(sp)
    ld t0, 0(sp)
    addi sp, sp, 8

    beqz t0, label_80

    # var knapsack24
    ld t0, 200(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # output := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 352(a0)
    j end_label_80

label_80:

end_label_80:

    # If Statement

    # var output
    ld t0, 352(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # var knapsack25
    ld t0, 208(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # Less Than
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    slt t0, t0, t1
    sd t0, 0(sp)

    # var i
    ld t0, 32(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # n = 17
    li t0, 17
    addi sp, sp, -8
    sd t0, 0(sp)

    # Multiplication
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    mul t0, t0, t1
    sd t0, 0(sp)

    # n = 25
    li t0, 25
    addi sp, sp, -8
    sd t0, 0(sp)

    # Addition
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    add t0, t0, t1
    sd t0, 0(sp)

    # var W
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

    # AND
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    and t0, t0, t1
    sd t0, 0(sp)
    ld t0, 0(sp)
    addi sp, sp, 8

    beqz t0, label_81

    # var knapsack25
    ld t0, 208(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # output := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 352(a0)
    j end_label_81

label_81:

end_label_81:

    # If Statement

    # var output
    ld t0, 352(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # var knapsack26
    ld t0, 216(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # Less Than
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    slt t0, t0, t1
    sd t0, 0(sp)

    # var i
    ld t0, 32(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # n = 17
    li t0, 17
    addi sp, sp, -8
    sd t0, 0(sp)

    # Multiplication
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    mul t0, t0, t1
    sd t0, 0(sp)

    # n = 26
    li t0, 26
    addi sp, sp, -8
    sd t0, 0(sp)

    # Addition
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    add t0, t0, t1
    sd t0, 0(sp)

    # var W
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

    # AND
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    and t0, t0, t1
    sd t0, 0(sp)
    ld t0, 0(sp)
    addi sp, sp, 8

    beqz t0, label_82

    # var knapsack26
    ld t0, 216(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # output := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 352(a0)
    j end_label_82

label_82:

end_label_82:

    # If Statement

    # var output
    ld t0, 352(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # var knapsack27
    ld t0, 224(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # Less Than
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    slt t0, t0, t1
    sd t0, 0(sp)

    # var i
    ld t0, 32(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # n = 17
    li t0, 17
    addi sp, sp, -8
    sd t0, 0(sp)

    # Multiplication
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    mul t0, t0, t1
    sd t0, 0(sp)

    # n = 27
    li t0, 27
    addi sp, sp, -8
    sd t0, 0(sp)

    # Addition
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    add t0, t0, t1
    sd t0, 0(sp)

    # var W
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

    # AND
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    and t0, t0, t1
    sd t0, 0(sp)
    ld t0, 0(sp)
    addi sp, sp, 8

    beqz t0, label_83

    # var knapsack27
    ld t0, 224(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # output := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 352(a0)
    j end_label_83

label_83:

end_label_83:

    # If Statement

    # var output
    ld t0, 352(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # var knapsack28
    ld t0, 232(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # Less Than
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    slt t0, t0, t1
    sd t0, 0(sp)

    # var i
    ld t0, 32(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # n = 17
    li t0, 17
    addi sp, sp, -8
    sd t0, 0(sp)

    # Multiplication
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    mul t0, t0, t1
    sd t0, 0(sp)

    # n = 28
    li t0, 28
    addi sp, sp, -8
    sd t0, 0(sp)

    # Addition
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    add t0, t0, t1
    sd t0, 0(sp)

    # var W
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

    # AND
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    and t0, t0, t1
    sd t0, 0(sp)
    ld t0, 0(sp)
    addi sp, sp, 8

    beqz t0, label_84

    # var knapsack28
    ld t0, 232(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # output := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 352(a0)
    j end_label_84

label_84:

end_label_84:

    # If Statement

    # var output
    ld t0, 352(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # var knapsack29
    ld t0, 240(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # Less Than
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    slt t0, t0, t1
    sd t0, 0(sp)

    # var i
    ld t0, 32(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # n = 17
    li t0, 17
    addi sp, sp, -8
    sd t0, 0(sp)

    # Multiplication
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    mul t0, t0, t1
    sd t0, 0(sp)

    # n = 29
    li t0, 29
    addi sp, sp, -8
    sd t0, 0(sp)

    # Addition
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    add t0, t0, t1
    sd t0, 0(sp)

    # var W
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

    # AND
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    and t0, t0, t1
    sd t0, 0(sp)
    ld t0, 0(sp)
    addi sp, sp, 8

    beqz t0, label_85

    # var knapsack29
    ld t0, 240(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # output := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 352(a0)
    j end_label_85

label_85:

end_label_85:

    # If Statement

    # var output
    ld t0, 352(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # var knapsack30
    ld t0, 256(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # Less Than
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    slt t0, t0, t1
    sd t0, 0(sp)

    # var i
    ld t0, 32(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # n = 17
    li t0, 17
    addi sp, sp, -8
    sd t0, 0(sp)

    # Multiplication
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    mul t0, t0, t1
    sd t0, 0(sp)

    # n = 30
    li t0, 30
    addi sp, sp, -8
    sd t0, 0(sp)

    # Addition
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    add t0, t0, t1
    sd t0, 0(sp)

    # var W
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

    # AND
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    and t0, t0, t1
    sd t0, 0(sp)
    ld t0, 0(sp)
    addi sp, sp, 8

    beqz t0, label_86

    # var knapsack30
    ld t0, 256(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # output := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 352(a0)
    j end_label_86

label_86:

end_label_86:

    # If Statement

    # var output
    ld t0, 352(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # var knapsack31
    ld t0, 264(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # Less Than
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    slt t0, t0, t1
    sd t0, 0(sp)

    # var i
    ld t0, 32(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # n = 17
    li t0, 17
    addi sp, sp, -8
    sd t0, 0(sp)

    # Multiplication
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    mul t0, t0, t1
    sd t0, 0(sp)

    # n = 31
    li t0, 31
    addi sp, sp, -8
    sd t0, 0(sp)

    # Addition
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    add t0, t0, t1
    sd t0, 0(sp)

    # var W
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

    # AND
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    and t0, t0, t1
    sd t0, 0(sp)
    ld t0, 0(sp)
    addi sp, sp, 8

    beqz t0, label_87

    # var knapsack31
    ld t0, 264(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # output := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 352(a0)
    j end_label_87

label_87:

end_label_87:

    # If Statement

    # var output
    ld t0, 352(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # var knapsack32
    ld t0, 272(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # Less Than
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    slt t0, t0, t1
    sd t0, 0(sp)

    # var i
    ld t0, 32(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # n = 17
    li t0, 17
    addi sp, sp, -8
    sd t0, 0(sp)

    # Multiplication
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    mul t0, t0, t1
    sd t0, 0(sp)

    # n = 32
    li t0, 32
    addi sp, sp, -8
    sd t0, 0(sp)

    # Addition
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    add t0, t0, t1
    sd t0, 0(sp)

    # var W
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

    # AND
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    and t0, t0, t1
    sd t0, 0(sp)
    ld t0, 0(sp)
    addi sp, sp, 8

    beqz t0, label_88

    # var knapsack32
    ld t0, 272(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # output := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 352(a0)
    j end_label_88

label_88:

end_label_88:

    # If Statement

    # var output
    ld t0, 352(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # var knapsack33
    ld t0, 280(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # Less Than
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    slt t0, t0, t1
    sd t0, 0(sp)

    # var i
    ld t0, 32(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # n = 17
    li t0, 17
    addi sp, sp, -8
    sd t0, 0(sp)

    # Multiplication
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    mul t0, t0, t1
    sd t0, 0(sp)

    # n = 33
    li t0, 33
    addi sp, sp, -8
    sd t0, 0(sp)

    # Addition
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    add t0, t0, t1
    sd t0, 0(sp)

    # var W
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

    # AND
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    and t0, t0, t1
    sd t0, 0(sp)
    ld t0, 0(sp)
    addi sp, sp, 8

    beqz t0, label_89

    # var knapsack33
    ld t0, 280(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # output := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 352(a0)
    j end_label_89

label_89:

end_label_89:

    # var knapsack17
    ld t0, 136(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # knapsack0 := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 64(a0)

    # n = 0
    li t0, 0
    addi sp, sp, -8
    sd t0, 0(sp)

    # knapsack17 := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 136(a0)

    # var knapsack18
    ld t0, 144(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # knapsack1 := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 72(a0)

    # n = 0
    li t0, 0
    addi sp, sp, -8
    sd t0, 0(sp)

    # knapsack18 := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 144(a0)

    # var knapsack19
    ld t0, 152(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # knapsack2 := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 160(a0)

    # n = 0
    li t0, 0
    addi sp, sp, -8
    sd t0, 0(sp)

    # knapsack19 := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 152(a0)

    # var knapsack20
    ld t0, 168(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # knapsack3 := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 248(a0)

    # n = 0
    li t0, 0
    addi sp, sp, -8
    sd t0, 0(sp)

    # knapsack20 := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 168(a0)

    # var knapsack21
    ld t0, 176(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # knapsack4 := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 288(a0)

    # n = 0
    li t0, 0
    addi sp, sp, -8
    sd t0, 0(sp)

    # knapsack21 := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 176(a0)

    # var knapsack22
    ld t0, 184(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # knapsack5 := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 296(a0)

    # n = 0
    li t0, 0
    addi sp, sp, -8
    sd t0, 0(sp)

    # knapsack22 := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 184(a0)

    # var knapsack23
    ld t0, 192(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # knapsack6 := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 304(a0)

    # n = 0
    li t0, 0
    addi sp, sp, -8
    sd t0, 0(sp)

    # knapsack23 := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 192(a0)

    # var knapsack24
    ld t0, 200(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # knapsack7 := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 312(a0)

    # n = 0
    li t0, 0
    addi sp, sp, -8
    sd t0, 0(sp)

    # knapsack24 := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 200(a0)

    # var knapsack25
    ld t0, 208(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # knapsack8 := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 320(a0)

    # n = 0
    li t0, 0
    addi sp, sp, -8
    sd t0, 0(sp)

    # knapsack25 := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 208(a0)

    # var knapsack26
    ld t0, 216(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # knapsack9 := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 328(a0)

    # n = 0
    li t0, 0
    addi sp, sp, -8
    sd t0, 0(sp)

    # knapsack26 := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 216(a0)

    # var knapsack27
    ld t0, 224(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # knapsack10 := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 80(a0)

    # n = 0
    li t0, 0
    addi sp, sp, -8
    sd t0, 0(sp)

    # knapsack27 := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 224(a0)

    # var knapsack28
    ld t0, 232(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # knapsack11 := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 88(a0)

    # n = 0
    li t0, 0
    addi sp, sp, -8
    sd t0, 0(sp)

    # knapsack28 := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 232(a0)

    # var knapsack29
    ld t0, 240(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # knapsack12 := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 96(a0)

    # n = 0
    li t0, 0
    addi sp, sp, -8
    sd t0, 0(sp)

    # knapsack29 := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 240(a0)

    # var knapsack30
    ld t0, 256(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # knapsack13 := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 104(a0)

    # n = 0
    li t0, 0
    addi sp, sp, -8
    sd t0, 0(sp)

    # knapsack30 := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 256(a0)

    # var knapsack31
    ld t0, 264(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # knapsack14 := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 112(a0)

    # n = 0
    li t0, 0
    addi sp, sp, -8
    sd t0, 0(sp)

    # knapsack31 := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 264(a0)

    # var knapsack32
    ld t0, 272(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # knapsack15 := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 120(a0)

    # n = 0
    li t0, 0
    addi sp, sp, -8
    sd t0, 0(sp)

    # knapsack32 := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 272(a0)

    # var knapsack33
    ld t0, 280(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # knapsack16 := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 128(a0)

    # n = 0
    li t0, 0
    addi sp, sp, -8
    sd t0, 0(sp)

    # knapsack33 := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 280(a0)

    # var i
    ld t0, 32(a0)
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

    # i := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 32(a0)
    j label_9

end_label_9:

    # var output
    ld t0, 352(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # range := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 360(a0)

    # var output
    ld t0, 352(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # endput := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 24(a0)

    # n = 0
    li t0, 0
    addi sp, sp, -8
    sd t0, 0(sp)

    # result := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 368(a0)

    # While Statement
label_90:

    # var range
    ld t0, 360(a0)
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

    beqz t0, end_label_90

    # n = 0
    li t0, 0
    addi sp, sp, -8
    sd t0, 0(sp)

    # count := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 16(a0)

    # n = 2
    li t0, 2
    addi sp, sp, -8
    sd t0, 0(sp)

    # i := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 32(a0)

    # While Statement
label_91:

    # var i
    ld t0, 32(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # var i
    ld t0, 32(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # Multiplication
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    mul t0, t0, t1
    sd t0, 0(sp)

    # var range
    ld t0, 360(a0)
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

    beqz t0, end_label_91

    # var range
    ld t0, 360(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # k := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 56(a0)

    # If Statement

    # var count
    ld t0, 16(a0)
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

    beqz t0, label_92
    j end_label_92

label_92:

    # While Statement
label_93:

    # var k
    ld t0, 56(a0)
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

    beqz t0, end_label_93

    # If Statement

    # var k
    ld t0, 56(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # var i
    ld t0, 32(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # Multiplication
    ld t1, 0(sp)
    addi sp, sp, 8
    ld t0, 0(sp)
    mul t0, t0, t1
    sd t0, 0(sp)

    # var range
    ld t0, 360(a0)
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

    beqz t0, label_94

    # var count
    ld t0, 16(a0)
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

    # count := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 16(a0)
    j end_label_94

label_94:

end_label_94:

    # var k
    ld t0, 56(a0)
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

    # k := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 56(a0)
    j label_93

end_label_93:

end_label_92:

    # var i
    ld t0, 32(a0)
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

    # i := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 32(a0)
    j label_91

end_label_91:

    # If Statement

    # var count
    ld t0, 16(a0)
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

    beqz t0, label_95
    j end_label_95

label_95:

    # n = 1
    li t0, 1
    addi sp, sp, -8
    sd t0, 0(sp)

    # var result
    ld t0, 368(a0)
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
    sd t0, 368(a0)

end_label_95:

    # var range
    ld t0, 360(a0)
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

    # range := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 360(a0)
    j label_90

end_label_90:

    # var result
    ld t0, 368(a0)
    addi sp, sp, -8
    sd t0, 0(sp)

    # output := 
    ld t0, 0(sp)
    addi sp, sp, 8
    sd t0, 352(a0)

    # Function epilogue
    ret
