#================================================================
# Instructions.asm 
# This file contains instructions for the binary game 
# The user can opt to read through the instructions 
#================================================================

# String data required for this module 
#----------------------------------------------------------------------------------------------------
.data 
header: .asciiz "\n----GAME INSTRUCTIONS----\n" 
lineBreak: .asciiz "--------------------------------------\n" 
instruction1: .asciiz "\nWelcome to the Binary Game!\n" 
instruction2: .asciiz "\nYou will play 10 levels of converting between binary and decimal representations.\n" 
instruction3: .asciiz "\nThere will be 2 modes which will be chosen at random.\n" 
mode1: .asciiz "\n1. Binary -> Decimal: You will be given an 8-bit binary number and you must enter the decimal equivalent.\n" 
mode2: .asciiz "\n2. Decimal -> Binary: You will be given a decimal number and you must enter the binary representation.\n" 
instruction4: .asciiz "\nEach correct answer will earn you 1 point. Try to earn all 10 points!\n" 
instruction5: .asciiz "\nPress ENTER to return back to the game.\n" 
continue: .asciiz "\n(Press ENTER to continue...)\n" 
newline: .asciiz "\n" 
#----------------------------------------------------------------------------------------------------

.text
.globl instructions

instructions: 
    la $a0, header
    li $v0, 4
    syscall 
    
    la $a0, lineBreak
    li $v0, 4
    syscall 
    
    la $a0, instruction1
    li $v0, 4
    syscall 
    
    la $a0, instruction2
    li $v0, 4
    syscall 
    
    la $a0, instruction3
    li $v0, 4
    syscall 
    
    la $a0, mode1
    li $v0, 4
    syscall 
    
    la $a0, mode2
    li $v0, 4
    syscall 
    
    la $a0, instruction4
    li $v0, 4
    syscall 
    
    la $a0, instruction5
    li $v0, 4
    syscall 
    
    # Let the user press ENTER 
    la $a0, continue
    li $v0, 4
    syscall 
    
    li $v0, 8
    la $a0, newline
    li $a1, 2
    syscall 
    
    # Return to main 
    jr $ra 
    
