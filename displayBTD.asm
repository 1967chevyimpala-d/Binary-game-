# This subroutine will handle displaying binary to decimal instructions to the user 
#----------------------------------------------------------------------------------------------------

# String data required for this module 
#----------------------------------------------------------------------------------------------------
.data 
topBorder: .asciiz "\n=====================================\n"
middleBar: .asciiz "| "
spaceBar: .asciiz " | "
equalsSign: .asciiz " = " 
bottomBorder: .asciiz "======================================\n"
newline: .asciiz "\n" 
#----------------------------------------------------------------------------------------------------

.text
.globl draw_board_BTD
.globl draw_filled_board_BTD

draw_board_BTD: 
    # preserve the registers 
    addi $sp, $sp, -24
    sw $ra, 0($sp) 
    sw $t0, 4($sp) 
    sw $t1, 8($sp) 
    sw $t2, 12($sp) 
    sw $t3, 16($sp) 
    sw $t4, 20($sp) 
    
    move $t0, $a0
    move $t1, $a1
    li $t3, 8
    
    la $a0, topBorder
    li $v0, 4
    syscall 
   
print_bits_empty: 
   la $a0, middleBar
   li $v0, 4
   syscall 
   
   sll $t2, $t0, 24
   sra $t2, $t2, 31
   andi $t2, $t2, 1
   
   li $v0, 1 
   move $a0, $t2
   syscall 
   
   la $a0, spaceBar
   li $v0, 4
   syscall 
   
   sll $t0, $t0, 1
   
   addi $t3, $t3, -1
   bgtz $t3, print_bits_empty
   
   # Add the equals sign 
   la $a0, equalsSign
   li $v0, 4
   syscall
   
   la $a0, middleBar
   li $v0, 4
   syscall 
   
   la $a0, spaceBar
   li $v0, 4
   syscall 
   
   # Bottom Border 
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
# draw_filled_board_BTD
#----------------------------------------------------------------------------------------------------

draw_filled_board_BTD: 
    # Preserve registers 
    addi $sp, $sp, -24
    sw $ra, 0($sp) 
    sw $t0, 4($sp) 
    sw $t1, 8($sp) 
    sw $t2, 12($sp) 
    sw $t3, 16($sp) 
    sw $t4, 20($sp) 
    
    move $t0, $a0    # binary value 
    move $t1, $a1    # user's decimal answer 
    li $t3, 8
    
    # Top Border 
    la $a0, topBorder
    li $v0, 4
    syscall 
    
print_bits_filled: 
    la $a0, middleBar
    li $v0, 4
    syscall 
    
    sll $t2, $t0, 24
    sra $t2, $t2, 31
    andi $t2, $t2, 1
    
    li $v0, 1
    move $a0, $t2
    syscall 
    
    la $a0, spaceBar
    li $v0, 4
    syscall 
    
    sll $t0, $t0, 1
    addi $t3, $t3, -1
    bgtz $t3, print_bits_filled 
    
    # equalsSign 
    la $a0, equalsSign
    li $v0, 4
    syscall 
    
    # Final box = user's decimal answer 
    la $a0, middleBar
    li $v0, 4
    syscall 
    
    li $v0, 1
    move $a0, $t1
    syscall 
    
    la $a0, spaceBar
    li $v0, 4
    syscall 
    
    # Bottom Border 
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
