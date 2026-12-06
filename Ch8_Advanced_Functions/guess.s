#######################
# guess.s
# -------
# This program asks the user to enter a guess. It
# reprompts if the user's entry is either an invalid
# hexadecimal number or a valid hexadecimal number
# that is outside the range specified in the program
# by min and max.
#
	    .data
min:        .word   1
max:        .word   10
msgguess:   .asciiz "Make a guess.\n"
msgnewline: .asciiz "\n"
	    .text
	    .globl main
main:
	    subi  $sp, $sp, 20
	    sw    $ra,16($sp)

	    la    $a0, msgguess
    	    lw    $a1, min
  	    lw    $a2, max
    	    jal   GetGuess
    
    move  $a0, $v0
    jal   PrintInteger
    
    la    $a0, msgnewline
    jal   PrintString
    
    lw    $ra, 16($sp)
    addi  $sp, $sp, 20
    jr    $ra

    .data
invalid:    .asciiz "Not a valid hexadecimal number.\n"
badrange:   .asciiz "Guess not in range.\n"
    .text
    .globl  GetGuess

GetGuess:

	addi $sp, $sp, -40
	sw $ra, 36($sp)
	
	sw $a0, 40($sp)
	sw $a1, 44($sp)
	sw $a2, 48($sp)
	
loop: 
	lw $a0, 40($sp)
	addi $a1, $sp, 16
	li $a2, 16
	
	jal InputConsoleString
	
	beq $v0, $zero, empty_input
	
	addi $a0, $sp, 32
	addi $a1, $sp, 16
	
	jal axtoi
	
	bne $v0, 1, invalid_input
	
	lw $t0, 32($sp)
	lw $t1, 44($sp)
	lw $t2, 48($sp)
	
	blt $t0, $t1, out_of_range
	bgt $t0, $t2, out_of_range
	
    	move $v0, $t0
    	b cleanup

invalid_input:
	la $a0, invalid
	jal PrintString
	b loop
	
out_of_range:
	la $a0, badrange
	jal PrintString
	b loop

empty_input:
	li $v0, -1
	b cleanup	
			
cleanup:
	lw $ra, 36($sp)
	addi $sp, $sp, 40
	jr $ra
    
.include  "./util.s"
