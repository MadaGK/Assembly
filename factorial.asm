main:
 li $a0,5
 jal factorial
 #result is in $v0

 li $v0, 10
 syscall
 
factorial:
 li $t0, 1
 beq $a0, $t0, base_case
 addi $a0, $a0, -1
 jal factorial
 mul $v0, $a0, $v0
 jr $ra
 
base_case:
 li $v0, 1
 jr $ra