.data
str1: .string "Array \n"
str2: .string "\nSorted \n"
space: .string " "
array: .word 5,3,6,7,31
size: .word 20
round: .word 5

.text
main:
    
    lw s3 round

    li s5 4
    #print original array

    la a0 str1
    li a7 4
    ecall

    jal ra print
    
    #sort and print

    jal ra bubblesort

    la a0 str2
    li a7 4
    ecall
    
    
    jal ra print
    j exit
    
bubblesort:
    
    la t0 array
    li t1 0  
    
iloop:
    beq t1 s3 iexit
    addi t2 t1 -1  
        
    jloop:
        blt t2 zero jexit
        slli a0 t2 2
        add a0 a0 t0
    
        lw s0 0(a0)
        lw s1 4(a0)
        blt s0 s1 jexit 
        j swap
        addi t2 t2 -1 
        j jloop
    jexit:
        addi t1 t1 1 
        j iloop
    
iexit:
    ret
    
swap:
    
    mul s10 t2 s5 
    add s10 s10 t0
    lw a1 0(s10)
    lw a2 4(s10)
    sw a1 4(s10)
    sw a2 0(s10)
    ret    
    
print:
    
    la s0 array
    lw s4 size
    add s1 s4 s0 
    
loop:
    lw a0 0(s0)
    li a7 1
    ecall
    
    la a0 space
    li a7 4
    ecall
    
    addi s0 s0 4
    bne s0 s1 loop
    ret
exit:
    
    li a7 10
    ecall 