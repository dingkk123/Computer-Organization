.data
num1: .word 7
str2: .string "th number in the Fibonacci sequence is "

.text
main:
    lw t0 num1
    lw t4 num1
    li t3 2
    
# Call fibonacci
    mv a0, t0
    jal fibonacci
    mv t1, t0 
    j print
    

fibonacci:
    addi sp, sp, -12
    sw ra, 8(sp)
    sw s0, 4(sp)
    sw s1, 0(sp)
    mv s0, a0

    li t0 1 
    ble s0, t3, Exit 
    addi a0, s0, -1 
    jal fibonacci

    mv s1, t0 
    addi a0,s0, -2 
    jal fibonacci

    add t0 s1 t0 
Exit:
    lw ra, 8(sp)
    lw s0, 4(sp)
    lw s1, 0(sp)
    addi sp, sp, 12
    jr ra
print:
#print num1
    mv a0 t4
    li a7 1
    ecall

# Print str2
    la a0, str2
    li a7, 4
    ecall

# Print result
    mv a0, t1
    li a7, 1
    ecall

    li a7, 10
    ecall
