.globl QuestionFinder
.text

QuestionFinder:
        addi $t7, $zero , 0 #Initialize $t7 to 0 this tells us its a question
	bgt $t4, 28, AnswerFinder #f $t4 > 28, jump to AnswerFinder as 2nd half of cards are answers
	move $t6 , $ra  #Save the ra to $t6
	jal getPosition #jump to get position to get a postion value which will be stores as t5
	move $ra , $t6 #move ra back to t6
	beq $t1 , $t5 , T4Multi #If user input matches the position ($t5) we jump to T4Multi
	addi $t4, $t4, 4  #Increment $t4 by 4 to check the next position
	j QuestionFinder #jump to start of loop
	
T4Multi:
	addi $t6, $zero , 2  # Load 2 into $t6 
	mul $t4, $t4 , $t6 # Multiply $t4 by 2
	addi $t3, $zero , 0 # make $t3 to 0
	addi $t4, $t4 , 4 #Increment $t4 by 4
	
	j FindQues #jump to findQues
FindQues:
	li $s4, 4 #Load 4 into $s4
	beq $t4,$s4, FirstBoxFinder #If $t4 equals 4, jump to FirstBoxFinder
	
	
	bge $t3 , $t4, Exit #If $t3 >= $t4, exit the loop 
	move $t9 , $t5 #Save the current question position ($t5) into $t9
	move $t6 , $ra #Save the return address ($ra) to $t6
	addi $t3, $t3, 4 #Increment $t3 by 4 to move to the next question
	jal getQuestion #Call getQuestion to retrieve a question into $t5
	move $ra , $t6 #Restore the return address from $t6
	
	
	j FindQues # Loop back to continue searching for the question
	
	FirstBoxFinder:
	li $t3,0 #Reset $t3 to 0
	move $t6 , $ra #Save the ra to $t6
	jal getQuestion #Call getQuestion to retrieve a question into $t5
	move $ra , $t6 #Restore the return address from $t6
	move $t9 , $t5  #Save the current question value ($t5) into $t9
	addi $t3, $t3, 4 #Increment $t3 by 4
	move $t6 , $ra #Save the return address ($ra) to $t6
	jal getQuestion #Call getQuestion again for the next question
	move $ra , $t6#change back ra then exit
	j Exit
	
#---------------------------------------------------------	
#for answer position
AnswerFinder:
	addi $t7 , $zero , 1 #Set $t7 to 1 this tells us its an answer
	bgt $t4, 60, Exit #If $t4 > 60, exit all the answers have been made
	move $t6 , $ra #save ra
	jal getPosition #jump to getPosition to get a location value for t5
	move $ra , $t6 # switrch back ra
	beq $t1 , $t5 , T4MultiANS  #If user input matches the position (t5) jump to T4MultiANS
	addi $t4, $t4, 4 # Increment $t4 by 4 to check the next position
	j AnswerFinder # Loop back to continue searching

#for actual answer
FindAns:	
	bgt $t3 , $t4, Exit #If $t3 > $t4, exit the loop
	move $t6 , $ra #Save ra
	jal getAnswer  #Call getAnswer to retrieve an answer into $t5
	move $ra , $t6 #Restore ra
	addi $t3, $t3, 4  #Increment $t3 by 4 to move to the next answer
	j FindAns #jump back to top of loop

#same thing as T4Multi for questions but subtracts 32 from  t4 and resdet t3
T4MultiANS:
	addi $t6, $zero , 32
	sub $t4, $t4,$t6
	addi $t3, $zero , 0
	j FindAns

Exit: 
	jr $ra #exits
	
