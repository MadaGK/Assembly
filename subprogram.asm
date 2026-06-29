.data
    prompt: .asciiz "The result of the addition is: "
.text
.global main

main:
    #preparing the arguments
    li $a0, 15   #putting 15 in register a0 (x = 15)
    li $a1, 25   #putting 25 in register a1 (y = 25)

    jal AddNumbers #go to AddNumbers (calling a function like AddNumbers()) saves return address in $ra

    move $s0, $v0   #transfer the returned value to $s0, a safe register

    #printing the result
    li $v0, 4   #syscall to print a string
    li $a0, prompt
    syscall

    li $v0, 1    #syscall to print an integer
    move $a0, $s0
    syscall

    li $v0, 10   #syscall to exit
    syscall



#--------------------------
# Subprogram: AddNumbers
# Purpose: Add two integers
# input: $a0 (first integer), $a1 (second integer)
# Output: $v0 (the sum)
#---------------------------
AddNumbers:
    add $v0, $a0, $a1   # add $a0 and $a1 and store the result in $v0
    jr $ra              # return to the calling program