


.globl pos
.globl UniqueNum
.text

#Initializes and prepares for generating a unique position randomly 1-16
pos:

addi $a1, $zero , 17 #upperbound of random gen
addi $v0 , $zero, 42 #random number gen

syscall
addi $t4,$0,0 #resett4 to 0
j UniqueNum #jump to unique number generator


#checks to see if generated card position is unique we use this to ensure question and answers are mixed up and not first hald aswers and second half questions
UniqueNum:
bgt $t4 , $t3, RaJumper #If $t4 > $t3 (checked all possible positions), jump to RaJumper

move $t6, $ra #save ra
jal getPosition #jumps to getPosition to retrieve postion value in t5
move $ra, $t6 #switch back ra
beq $t5 , $a0 , pos #If the retrieved position ($t5) matches $a0, restart at pos (not unique
addi $t4, $t4, 4 #Increment $t4 by 4 to check the next position
j UniqueNum #loop back to top


RaJumper: #exits
jr $ra





	
