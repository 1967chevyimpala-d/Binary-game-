# This subroutine will handle displaying decimal to binary instructions to the user 
#----------------------------------------------------------------------------------------------------

# String data required for this module 
#----------------------------------------------------------------------------------------------------
.data 
topBorder: .asciiz "\n================================================\n" 
spaceBar: .asciiz "| "
midBar: .asciiz " | " 
equalsSign: .asciiz " = " 
bottomBorder: .asciiz "================================================\n"
newline: .asciiz "\n" 
#----------------------------------------------------------------------------------------------------

.text
.globl draw_board_DTB
.globl draw_filled_board_DTB

draw_board_DTB: 
    # preserve registers 
    addi $sp, $sp, -24
    sw $ra, 0($sp) 
    sw $t0, 4($sp) 
    sw $t1, 8($sp) 
    sw $t2, 12($sp) 
    sw $t3, 16($sp) 
    sw $t4, 20($sp) 
    
    move $t1, $a1
    li $t3, 8
    
    # Print top border 
    la $a0, topBorder 
    li $v0, 4
    syscall 
    
print_empty_boxes: 
    la $a0, midBar
    li $v0, 4
    syscall 
    
    la $a0, spaceBar
    li $v0, 4
    syscall 
    
    addi $t3, $t3, -1
    bgtz $t3, print_empty_boxes 
    
    # equals Sign
    la $a0, equalsSign
    li $v0, 4
    syscall 
    
    # Print final box with decimal number 
    la $a0, midBar
    li $v0, 4
    syscall 
    
    li $v0, 1
    move $a0, $t1
    syscall 
    
    la $a0, spaceBar
    li $v0, 4
    syscall 
    
    # Bottom border 
    la $a0, newline
    li $v0, 4
    syscall 
    
    la $a0, bottomBorder 
    li $v0, 4
    syscall 
    
    # Restore registers 
    lw $ra, 0($sp) 
    lw $t0, 4($sp) 
    lw $t1, 8($sp) 
    lw $t2, 12($sp) 
    lw $t3, 16($sp) 
    lw $t4, 20($sp) 
    addi $sp, $sp, 24
    
    jr $ra


#----------------------------------------------------------------------------------------------------
# draw_filled_board_DTB
#-----------------------------------------------------------------

draw_filled_board_DTB: 
    # preserve registers 
    addi $sp, $sp, -24
    sw $ra, 0($sp) 
    sw $t0, 4($sp) 
    sw $t1, 8($sp)
    sw $t2, 12($sp) 
    sw $t3, 16($sp) 
    sw $t4, 20($sp) 
    
    move $t0, $a0   # binary string address 
    move $t1, $a1   # decimal question 
    li $t3, 8
    
    # Printing the top border
    la $a0, topBorder
    li $v0, 4
    syscall 
    
    # Printing user's input 
fill_boxes: 
    lb $t2, 0($t0) 
    beqz $t2, fill_remaining
    beq $t2, 10, fill_remaining
    beq $t2, 13, skip_next_char
    
    # printing each bit in the box 
    la $a0, midBar
    li $v0, 4
    syscall 
    
    li $v0, 11
    move $a0, $t2
    syscall 
    
    la $a0, spaceBar 
    li $v0, 4
    syscall 
    
    addi $t3, $t3, -1

skip_next_char: 
    addi $t0, $t0, 1
    j fill_boxes 

fill_remaining: 
    blez $t3, add_equals_sign
    
    la $a0, midBar
    li $v0, 4
    syscall 
    
    li $v0, 11
    li $a0, '0'
    syscall 
    
    la $a0, spaceBar
    li $v0, 4
    syscall 
    
    addi $t3, $t3, -1
    j fill_remaining
    
add_equals_sign: 
    la $a0, equalsSign
    li $v0, 4
    syscall
    
# Printing final boxes with the decimal number 
print_decimal_box: 
    la $a0, midBar
    li $v0, 4
    syscall 
    
    li $v0, 1
    move $a0, $t1
    syscall 
    
    la $a0, spaceBar
    li $v0, 4
    syscall 
    
    la $a0, newline
    li $v0, 4
    syscall 
    
    la $a0, bottomBorder
    li $v0, 4
    syscall 
    
    # Restore registers 
    lw $ra, 0($sp) 
    lw $t0, 4($sp) 
    lw $t1, 8($sp) 
    lw $t2, 12($sp) 
    lw $t3, 16($sp) 
    lw $t4, 20($sp) 
    addi $sp, $sp, 24
    
    jr $ra
    
    
    