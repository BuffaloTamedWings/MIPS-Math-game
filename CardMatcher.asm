.globl CardMatcher
.text




CardMatcher:
	bne $t7 , $zero, AnsMatch  #If $t7 is not 0 (which means its and answer, jump to AnsMatch
	#now we know its a question and continue
	addi $t5 , $t5 , -48  #Convert ASCII digit in $t5 to numerical value
	addi $t9 , $t9 , -48  #Convert ASCII digit in $t9 to numerical value
	bne $s0 , $0 , box2Question  #If $s0 is not 0 meaning it is teh second input loop of program, jump to box2Question
	#we know its the first input loop now
	mul $s1, $t5 , $t9 # Multiply $t5 and $t9 stor into s1 which gives the value of the question card
	j SecondInput	#jump to second user input so we can get a second card value
	
	
	
	
#Handles matching when in answer context	
AnsMatch:
addi $s3, $0 , 10 #Set $s3 to 10 (multiplier for constructing two-digit numbers)
addi $t5 , $t5 , -48 #Convert ASCII digit in $t5 to numerical value
addi $t9 , $t9 , -48 #Convert ASCII digit in $t9 to numerical value
mul $t5 , $t5, $s3 #Multiply $t5 by 10 which gives us teh tnes place
bne $s0 , $0 , box2Ans #check to see if its the first or second input loop
add $s1 , $t5 , $t9 #if first add the tens and one together to get our question card value in s1
j SecondInput #since its first input loop we now jump to second input loop[ to getsnd card



 #Handles question matching for the second box
box2Question: 
mul $s2, $t5 , $t9 #Multiply $t5 and $t9 already broken down into ascii before and store it into s2
j CardCompare #Jump to CardCompare to check match


#Handles answer matching for the second box
box2Ans:
add $s2 , $t5 , $t9      #gets the full 2 digit number back
j CardCompare #Jump to CardCompare to check match
 






#checks if the two cards chosen by the user are equal by comparing their value
#if equal update the card grid by leaving the answers up  if not equal revert the grid to what it was before the cards were chosen
CardCompare:
	beq $s1, $s2 , GridUpdate
	j GridRevert


