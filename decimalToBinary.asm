# This module implements the situation where a decimal to binary question is generated 
#----------------------------------------------------------------------------------------------------
# This module is called from the main module and returns a value (true or false) to the main module 
#----------------------------------------------------------------------------------------------------

# String data required for this module 
#----------------------------------------------------------------------------------------------------
.data 
getUserAnswer: .asciiz "\nEnter the 8-bit binary equivalent: " 
correct: .asciiz "\nCorrect Answer!\n" 
Incorrect: .asciiz "\nWrong answer:(\n"
newline: .asciiz "\n" 
#----------------------------------------------------------------------------------------------------

# Variable data required for this module 
#----------------------------------------------------------------------------------------------------
decimalQuestion: .word 0
userBinaryAnswer: .space 16
answerToCompare: .word 0

.text
.globl decimalToBinary

decimalToBinary: 
      # Preserve return address 
      addi $sp, $sp, -4     # reserve space for return address 
      sw $ra, 0($sp)        # save return address 

       # Generate a random signed decimal number 
       li $a1, 256          # upper bound = 256
       li $v0, 42           # syscall instruction for random generation 
       syscall 
       
       move $t0, $a0
       sw $t0, decimalQuestion      # copy the randomly generated number as the question
       sw $t0, answerToCompare      # copy the randomly generated number as the answer 
       
       #----------------------------------------------------------------------------------------------------
       # Displays empty board: Shows binary digits with an empty box for the user's answer 
       #----------------------------------------------------------------------------------------------------
       la $a0, userBinaryAnswer
       lw $a1, decimalQuestion
       jal draw_board_DTB           # Call the function draw_board_BTD to display empty board 

       
       # Ask the user for the binary equivalent answer 
       la $a0, getUserAnswer
       li $v0, 4
       syscall 
       
       # Reads a string of 15 characters + null terminator 
       li $v0, 8
       la $a0, userBinaryAnswer
       li $a1, 16
       syscall 
       
       #----------------------------------------------------------------------------------------------------
       # Displays filled board with the user's answer 
       #----------------------------------------------------------------------------------------------------      
       la $a0, userBinaryAnswer
       lw $a1, decimalQuestion
       jal draw_filled_board_DTB   # Call the function to display the filled board 

       
       # Convert binary string to decimal 
       la $t1, userBinaryAnswer
       li $t2, 0
       li $t6, 0
       
convert_loop: 
       lb $t4, 0($t1)               # Loads character 
       beqz $t4, check_answer       # if null terminator, go to check the answer 
       beq $t4, 10, check_answer    # if newline, go to check answer 
       beq $t4, 13, check_answer    # if return value, go to check answer 
       beq $t4, 32, next_char       # if blank space, go to check answer 
        
       sll $t2, $t2, 1              # smultiply by 2 
   
       li $t5, '1'
       beq $t4, $t5, add_one        # if 1, add one to the result
       j next_char                  # if 0, move to next character 
       
add_one:
       addi $t2, $t2, 1

next_char: 
       addi $t1, $t1, 1             # move to next char 
       addi $t6, $t6, 1             # increment counter 
       blt $t6, 8, convert_loop     # if less than 8 bits, continue loop 
       
check_answer: 
      # After converting string, check 
      lw $t0, decimalQuestion        
      beq $t2, $t0, correct_answer
      j wrong_answer
      
correct_answer: 
       # if answer is correct, jump to correct 
       la $a0, correct
       li $v0, 4
       syscall 
       
       # Set return value to 1 
       # return to main 
       li $v0, 1
       j return_dtb
       
wrong_answer: 
       # if answer is wrong, jump to incorrect 
       la $a0, Incorrect
       li $v0, 4
       syscall 
       
       # set return value to 0 
       li $v0, 0

return_dtb: 
       # Restore return address 
       # Return to main 
       lw $ra, 0($sp) 
       addi $sp, $sp, 4
       jr $ra 
       
       
       