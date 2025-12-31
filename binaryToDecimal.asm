# This module implements the situation where a binary to decimal question is generated 
#----------------------------------------------------------------------------------------------------
# This module is called from the main module and returns a value (true or false) to the main module 
#----------------------------------------------------------------------------------------------------

# String data required for this module 
#----------------------------------------------------------------------------------------------------
.data
getUserAnswer: .asciiz "Convert binary to decimal: " 
correct: .asciiz "\nCorrect Answer!\n" 
Incorrect: .asciiz "\nWrong Answer:(\n" 
#----------------------------------------------------------------------------------------------------

# Variables required for this module 
#----------------------------------------------------------------------------------------------------
binaryQuestion: .word 0
userDecimalAnswer: .word 0
answerToCompare: .word 0 
#----------------------------------------------------------------------------------------------------

.text 
.globl binaryToDecimal 

binaryToDecimal: 
      # Preserve return address 
      addi $sp, $sp, -4         # reserve space for return address 
      sw $ra, 0($sp)            # save return address 
      
      # Generate a binary representation of a random number 0-255
      li $a1, 256               # upper bound = 256
      li $v0, 42                # syscall instruction for random generation 
      syscall  
      
      move $t0, $a0
      sw $t0, binaryQuestion    # copy the randomly generated number as the question 
      sw $t0, answerToCompare   # copy the randomly generated number as the answer 
      
      #----------------------------------------------------------------------------------------------------
      # Displays empty board: Shows binary digits with an empty box for the user's answer 
      #----------------------------------------------------------------------------------------------------
      lw $a0, binaryQuestion
      li $a1, 0
      jal draw_board_BTD        # Call the function draw_board_BTD to display empty board 
      
      # Ask the user to enter the answer 
      la $a0, getUserAnswer    
      li $v0, 4
      syscall 
      
      # Get user's decimal input 
      li $v0, 5
      syscall 
      sw $v0, userDecimalAnswer
      
      #----------------------------------------------------------------------------------------------------
      # Displays filled board with the user's answer 
      #----------------------------------------------------------------------------------------------------
      lw $a0, binaryQuestion
      lw $a1, userDecimalAnswer
      jal draw_filled_board_BTD   # Call the function to display the filled board 
      
      # compare user's answer to the correct answer 
      lw $t1, userDecimalAnswer
      lw $t2, answerToCompare 
      
      beq $t1, $t2, correct_answer  # if user enters correct answer 
      j wrong_answer                # if user enters wrong answer 
      
correct_answer: 
      la $a0, correct               # Print correct 
      li $v0, 4
      syscall 
      
      li $v0, 1                     # set return value to 1 
      j return_btd                  # jump to return to main 
      
wrong_answer: 
      la $a0, Incorrect             # Print incorrect 
      li $v0, 4
      syscall 
      
      li $v0, 0                     # set return value to 0 
      j return_btd                  # jump to return to main 
  
return_btd: 
      lw $ra, 0($sp)                # Restore return address 
      addi $sp, $sp, 4              
      jr $ra                        # Return to main
      
      
      
      
      
      
      
      
      
      
      
      
      
      