.data
n1: .word 4
n2: .word 8
str1: .string "GCD value of "
str2: .string " and "
str3: .string " is "

.text

main: #s3=ans,s4=remainder
    lw s0,n1 #s0=4(m)
    lw s1,n2 #s1=8(n)
    lw s5,n2
    lw s6,n1
    jal ra gcd #jump to gcd func
    jal ra print_result
     
    li a7 10
    ecall
    
gcd:
    addi sp sp -24
    sw ra 16(sp)
    sw s1 8(sp)
   
    bne s1 zero n_gcd
    #if s1!=0 ,goto n_gcd
    mv s3 s0     #ans=m
    addi sp sp 24
    ret
n_gcd:
    sw s4 0(sp)
    rem s4 s0 s1
    mv s0 s1 #m=n
    mv s1 s4 #n=r
    jal ra gcd
    lw s4 0(sp)
    lw s1 8(sp)
    lw ra 16(sp)
    addi sp sp 24
    ret
    
print_result:
    
    la a0 str1 #gcd value of
    li a7 4
    ecall
    
    mv a0 s6   #4
    li a7 1
    ecall
    
    la a0 str2 #and
    li a7 4
    ecall
    
    mv a0 s5 #8
    li a7 1
    ecall
    
    la a0 str3 #is
    li a7 4
    ecall
    
    mv a0 s3
    li a7 1
    ecall
    
    ret
    
    