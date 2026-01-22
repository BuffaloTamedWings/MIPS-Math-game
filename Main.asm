.data
        CardArray: .space 64
        Positions: .space 64
        Answer: .space 32 
        Combonations: .asciiz "\nCongrats you have   matches\n"
        newline: .asciiz " seconds\n"        
	LineOne: .asciiz  "    |   |   |   \n ---+---+---+---\n"
	EndLine: .asciiz  "    |   |   |   \n"
	Welcome: .asciiz "Welcome to the matching game\n"
	LoopPromptOne: .asciiz "\n Please enter a box (1-16) \n"
	LoopPromptTwo: .asciiz "\n Please enter a second box (1-16) \n" 
	WINNER: .asciiz "You have found all 8 matches! You have completed the game!"
	ErrorMsg: .asciiz "\n Invalid Input please try again"
	TimeStatement: .asciiz "Time elapsed "
	
	
	
	
.globl main
.globl getPosition
.globl genPos	
.globl getQuestion
.globl getAnswer
.globl InputLoop
.globl SecondInput
.text

main:
 #TImer starts
 
# Get the initial time
       jal startTime
    
    
       #addi $s4 , $zero , 0 #sets s0 for card matches card mathces
       addi $t3,$0,0
       addi $t4,$0,0
       addi $t0, $0, 0
       
       
       
       #method that generates all question cards used in the game only ran once
	
	genQues:     
        
        beq $t3, 64 , poss # if t3 an which is used to count number of numbers used in cards is greater than 16 jumps to a position matcher
        			# 16 numbers since each question card has 2 I.e 2 * 5
        jal Start	#jumps to a RandomMips which generates a random number and stores it in selected spot
        #add $t4,$a0,$0
        sw $a0, CardArray($t3) #stores randomly generated number into the CardArray with postion a0
        addi $t3, $t3, 4 #adds t3 by 4 for incrementation
        j genQues #jumps to start of the loop
	
	#used to set $t3 to 0 and jump to genPos
	poss: 
	addi $t3,$0,0
	j genPos
	
	#used to set t3 and t8 to 0 tehn jump to genAnswers
	h:
	addi $t3,$0,0
	addi $t8,$0,0
	j genAnswers
	
	#generates the first screen when starting game
	Cards:
	
	li $v0, 4
	la $a0, Welcome
	syscall    #prints the welcome message
	
	#prints the whole initial card grid below
	
	li $v0, 4
	la $a0, LineOne
	syscall
	
	li $v0, 4
	la $a0, LineOne
	syscall
	
	li $v0, 4
	la $a0, LineOne
	syscall
	
	li $v0, 4
	la $a0, EndLine
	syscall

#gets user input for what card to choose	
InputLoop: 
	# Get the current time
    #li $v0, 30             # Syscall to get the current time
    #syscall
    #move $t4, $a0   
    
    jal currTime
    
    #sub $t4, $t4 , $t1
    #div $t4 , $t4, 1000
    
    li $v0, 4              # Syscall for printing a string
    la $a0, TimeStatement         # Load address of the prompt
    syscall
    
    
    li $v0, 1              # Syscall for printing an integer
    move $a0, $t4          # Move elapsed time to $a0
    syscall

    li $v0, 4              # Print a newline
    la $a0, newline
    syscall
     
     
      
	
	
	li $t2 , 19  #Set $t2 to 19 which is teh index for combonations
	addi $t0 , $t0 , 48 #Add 48 to $t0 to turn input into ascii
	
	sb $t0 , Combonations($t2) #Store the ASCII value into the Combinations array
	li $v0, 4 #print
	la $a0, Combonations  #Load the address of the Combinations message
	syscall			#print how many combonations the user has found
	addi $t0 , $t0 , -48 #return t0 back to originbal value
	
	addi $s0, $0, 0 #sets s0 to 0 this is used to determine if it is teh users first or second card flip
	
	#asking for box from user
	beq $t0, 8, EndGame #if t0 (matches found) is equal to 8 jump to teh endGame method
	li $v0, 4
	la $a0, LoopPromptOne
	syscall
	#getting user input
	
	li $v0, 5
	syscall
	addi $t1, $v0 , 0 #store userInput in $t1
	
	j InputValBox #jump to method to check if a valid input wsa entered (1-16)
	
	   
	
	
#Handle second input scenario	
SecondInput:
	addi $s0, $0, 1  #Set $s0 to 1, used later to tell we are on the second input
	
	#asking for row from user
	beq $t0, 8, EndGame 
	li $v0, 4
	la $a0, LoopPromptTwo
	syscall
	#getting user input
	
	li $v0, 5
	syscall
	addi $t1, $v0 , 0
	j InputValBox #same code as the first input loop except prints different message saying its the second.
	

	
	
	
# Input validation checker	
InputValBox: 
	blt $t1, 1 , Error # If $t1 < 1, jump to error
	bgt $t1 , 16 , Error # If $t1 > 16, jump
	j Flipper #Call the 'Flipper' subroutine 
	
	
	#make above jal if not work
	
	#j InputLoop #go back to input loop



Error:
	li $v0, 4
	la $a0, ErrorMsg
	syscall #pritns input message and jumps back to First Input loop
	beq $s0,1,SecondInput
	j InputLoop
	

        
# generates the position of the question cards
genPos:
      
       beq $t3, 64 , h #If $t3 (index) reaches 64, jump to h
       jal pos #Jump to the 'pos' subroutine
       sw $a0, Positions($t3) # Store the generated position from a0 into Positions array at index $t3
       addi $t4, $0, 0 #Reset $t4 to 0
       addi $t3, $t3, 4 # Increment $t3 by 4 to move to the next position slot
       j genPos #jump to start of loop

getPosition:   
        lw $t5, Positions($t4) #Load the position from the Positions array using $t4 as an index
        jr $ra #jump back to previous jal in PostionGen file
        
getQuestion:   
        lw $t5, CardArray($t3) # Load the question card from the CardArray using $t3 as an index
        jr $ra #jump back to previous jal in CardFinder file
getAnswer:   
        lw $t5, Answer($t3) #Load the answer from the Answer array using $t3 as an index
        jr $ra #jump back to previous jal in CardFinder file
 #__________________________________________
 
 #Generates the answers for the question cards
genAnswers:
        
        
        addi $t4,$t3,4 #Set $t4 to $t3 + 4 so it increments
        beq $t3, 64, Cards #If $t3 reaches 64, jump to Cards method in main to display cards
        lw $t5, CardArray($t3) #Load the current card value from CardArray into $t5
        lw $t6, CardArray($t4) #Load the next card value from CardArray into $t6
        mul $t7, $t5,$t6 #Multiply the two card values and store the result in $t7 this gives us an answer card to match a question
        sw $t7, Answer($t8)  #Store the result (answer) in the Answer array at index $t8
        addi $t3,$t3,8 #Increment $t3 by 8 to skip to the next pair of cards
        addi $t8,$t8,4 #Increment $t8 by 4 to move to the next answer slot
        j genAnswers #Loop back to start of loop
        
 
# EndGame sequence to declare the winner and terminate the program
EndGame:
	li $v0, 4
	la $a0, WINNER #load and print Winner String
	syscall
	li $v0, 10
	syscall #end program

	
	

