# Term project for CS2340 - Implementing a binary game in MIPS environment 
#-------------------------------------------------------------------------
# This is the main module - the main driver for the program 

# String data required for the program 
#-------------------------------------------------------------------------
.data 
introMessage: .asciiz "-----BINARY GAME-----"
askInstructChoice: .asciiz "\nWould you like to read the instructions before starting the game? (1 = Yes, 0 = No): " 
invalidInput: .asciiz "\nError! please enter either 1 or 0.\n" 
levelMessage: .asciiz "\n---Level---"
endGameMessage: .asciiz "\nGame Over! Thank you for playing.\n" 
scoreMessage: .asciiz "\nYour final score is: " 
newline: .asciiz "\n" 
#-------------------------------------------------------------------------
# Variable data required for the program
#-------------------------------------------------------------------------
Input: .word 0
level: .word 1
score: .word 0 
#-------------------------------------------------------------------------
.text 
.globl main 

main: 
     # Print the introduction message to the player 
     la $a0, introMessage          
     li $v0, 4
     syscall 
     
     # Ask the user if they wish to read the instructions before playing
AskInstructions: 
     la $a0, askInstructChoice
     li $v0, 4
     syscall 
     
     # get the user's input 
     li $v0, 5
     syscall 
     sw $v0, Input
     lw $t0, Input
     
     # if the user enters 1, show instructions, if user enters 0, skip the instructions 
     beq $t0, 1, ShowInstructions 
     beq $t0, 0, SkipInstructions 
     
     # if the user enters a value other than 0 and 1, display error and get the input again 
     la $a0, invalidInput
     li $v0, 4
     syscall 
     j AskInstructions 
     
     # User entered 1 and wishes to read the instructions 
ShowInstructions: 
     jal instructions  # function call 
     j Begin           # after the user clicks enter, begin the game 

     # USer entered 0 and does not want to read the instructions 
SkipInstructions: 
     j Begin           # Begin the game 

Begin: 
     # The game has 10 levels so we need to initialize variables to keep track 
     li $t1, 1        # level = 1 initially, will be incremented later 
     li $t2, 0        # score = 0, updated whenever the user enters a correct answer 
     sw $t1, level
     sw $t2, score 
     
     # THe main loop 
Loop: 
     la $a0, levelMessage     # prints the level currently running 
     li $v0, 4
     syscall 
     
     lw $a0, level            # prints the level number 
     li $v0, 1
     syscall 
       
     la $a0, newline          # line break 
     li $v0, 4
     syscall 
     
     # Generating a random number from 0 to 1 
     li $a1, 2              
     li $v0, 42              # 42 is the syscall instruction for random generation 
     syscall 
     
     move $t3, $a0
     addi $t3, $t3, 1 # Convert to 1 or 2 instead of 0 or 1 
     
     beq $t3, 1, call_BTD    # if 1 is generated, the question is binary to decimal 
     beq $t3, 2, call_DTB    # if 2 is generated, the question is decimal to binary 
   
call_BTD: 
     jal binaryToDecimal    # Call the function binaryToDecimal 
     move $t4, $v0          # store the return value from binaryToDecimal in $t4 
     j AfterRound           # After implementing the current level, to move to the next level 
     
call_DTB: 
     jal decimalToBinary   # Call the function decimalToBinary
     move $t4, $v0         # Store the return value from decimalToBinary in $t4
     j AfterRound          # After implementing the current level, to move to the next level 

#=====================================================================
AfterRound: 
     beq $t4, 1, IncrementScore       # if correct -> increment score 
     j SkipScore                      # if incorrect -> do not increment 

IncrementScore: 
     lw $t5, score          
     addi $t5, $t5, 1                 # score = score + 1 
     sw $t5, score
     j SkipScore

SkipScore: 
     # Increment level 
     lw $t6, level
     addi $t6, $t6, 1
     sw $t6, level 
     
     # Continue the game for 10 levels 
     ble $t6, 10, Loop 
     j EndGame

#-------------------------------------------------------------
# END GAME 
#-------------------------------------------------------------
EndGame: 
     la $a0, scoreMessage         # Prints the score header 
     li $v0, 4
     syscall 
     
     lw $a0, score                # Prints the total score 
     li $v0, 1
     syscall 
     
     la $a0, endGameMessage       # Prints endGameMessage   
     li $v0, 4
     syscall 
     
     li $v0, 10                   # exit the program
     syscall 