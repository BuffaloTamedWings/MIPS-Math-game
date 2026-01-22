.data
	FirstLinePre: .asciiz    "    |   |   |   \n ---+---+---+---\n"
	FirstLinePost: .asciiz   "    |   |   |   \n ---+---+---+---\n"
	SecondLinePre: .asciiz   "    |   |   |   \n ---+---+---+---\n"
	SecondLinePost: .asciiz  "    |   |   |   \n ---+---+---+---\n"
	ThirdLinePre: .asciiz    "    |   |   |   \n ---+---+---+---\n"
	ThirdLinePost: .asciiz   "    |   |   |   \n ---+---+---+---\n"
	FourthLinePre: .asciiz	 "    |   |   |   \n"
	FourthLinePost: .asciiz  "    |   |   |   \n"
	
.globl Flipper
.globl GridUpdate
.globl GridRevert

.text
Flipper:
	#This computes the linear memory position of the selected card on the grid.
	#calcualtes card postion off of user input
	add $t4 , $t1 , $0 #Copy user input ($t1) to $t4
	addi $t2, $0, 4  # Initialize multiplier for the grid row calculation
       
        addi $t4, $t4, -1  #Adjust index by -1 for zero based mips system
        mul $t2, $t2, $t4 #Calculate offset based on the row
        addi $t2, $t2, 1	#Add column offset
	
	
	#Converts the card position to ASCII for display
	 li $v0,4
        
        
         addi $t4 , $zero , 0 #reset t4
         jal QuestionFinder #jump to QuestionFinder to find the type of card
         bgt $t7 , $zero , AnsFlipper #If it's an answer card, jump to `AnsFlipper
         
              
        addi $t5, $t5, 48  #Convert first number of question card to ASCII
        addi $t9, $t9, 48  #Convert second number in question card to ASCII
         
         
         
         #------------------------------------------------------------------
             
        bgt $t1 , 4, Second  # If the card is not in the first row, jump to Second
       
       sb $t5 , FirstLinePost($t2) # Store first number at calculated position of first card row
       addi $t2, $t2, 1 #change postion by one
       addi $t8 , $zero , 42 #set t8 to * to be used as a multiplication symbol
       sb $t8 , FirstLinePost($t2) # Store * in the middel of the  right box and right row
       addi $t2, $t2, 1 #change postion by one
       sb $t9 , FirstLinePost($t2)  #stores the second number in teh last slot in teh question card
      
      #Prints all the updated card grid with user inputed cards being revealed
        la $a0, FirstLinePost
       syscall 
       
       la $a0, SecondLinePost
       
       syscall 
       
       la $a0, ThirdLinePost
       
       syscall 
	
	la $a0, FourthLinePost
       syscall
       
       j InputJumper # jumps to imput jumper
 
 
 #Does teh same thing as before but on the second row finds right box and postion then pritns the |#*#| then jumps away
        Second:
        bgt $t1, 8 , Third
        sub $t2, $t2, 16 #used to update correct position from formula above
        
        la $a0, FirstLinePost
        syscall 
        
        sb $t5 , SecondLinePost($t2) 
       addi $t2, $t2, 1
       addi $t8 , $zero , 42
       sb $t8 , SecondLinePost($t2)
       addi $t2, $t2, 1
       sb $t9 , SecondLinePost($t2)      
       li $v0,4 
        la $a0, SecondLinePost
       syscall
       
       la $a0, ThirdLinePost
       
       syscall 
	
	la $a0, FourthLinePost
       syscall
       
       j InputJumper
       
        #Does the same thing as before but on the Third row finds right box and postion then pritns the |#*#| then jumps away 
        Third:
        bgt $t1 , 12 , Fourth
        sub $t2, $t2, 32 #used to update correct position from formula above
        
        
        la $a0, FirstLinePost
        syscall
        
        la $a0, SecondLinePost
       
       syscall 
        
         sb $t5 , ThirdLinePost($t2) 
       addi $t2, $t2, 1
       addi $t8 , $zero , 42
       sb $t8 , ThirdLinePost($t2)
       addi $t2, $t2, 1
       sb $t9 , ThirdLinePost($t2)  
       li $v0,4 
        la $a0, ThirdLinePost
       syscall
       
        
       
       
	
	la $a0, FourthLinePost
       syscall
       
       j InputJumper
       #Does the same thing as before but on the fourth row finds right box and postion then pritns the |#*#| then jumps away 
        Fourth:
        sub $t2, $t2, 48 #used to update correct position from formula above
        
        la $a0, FirstLinePost
        syscall
        
        la $a0, SecondLinePost
       
       syscall 
       
       la $a0, ThirdLinePost
       
       syscall
       
         
        
   	sb $t5 , FourthLinePost($t2) 
       addi $t2, $t2, 1
       addi $t8 , $zero , 42
       sb $t8 , FourthLinePost($t2)
       addi $t2, $t2, 1
       sb $t9 , FourthLinePost($t2)  
       li $v0,4 
        la $a0, FourthLinePost
       syscall
  
  	j InputJumper
  	
  	
  	
 
 InputJumper:
  	
  	j CardMatcher #jumps to card matcher
  	
  	
  	
  #--------------------------------------------
  
  
  AnsFlipper:
  
  # Separate tens and ones digits
    li $s3, 10              # Load 10 into $t1 (used for division)
    div $t5, $s3            # Divide $t5 by 10
    mflo $t5                # $t2 now has the tens digit
    mfhi $t9               # $t3 now has the ones digit
     
     
     #Splits the card value into tens and ones, then converts these to ASCII for display.
     addi $t5, $t5, 48	 #Convert tens digit to ASCII
     addi $t9, $t9, 48	#Convert ones digit to ASCII
         
         #------------------------------------------------------------------
        #same thing as the questions above checks to see the correct row stores the correct valuetehn print teh tens and ones next to eachother     
        bgt $t1 , 4, SecondANS
       
       sb $t5 , FirstLinePost($t2) 
       addi $t2, $t2, 1
       sb $t9 , FirstLinePost($t2)
        la $a0, FirstLinePost
       syscall 
       
       la $a0, SecondLinePost
       
       syscall 
       
       la $a0, ThirdLinePost
       
       syscall 
	
	la $a0, FourthLinePost
       syscall
       
       j InputJumper #extits
 
 #same thing for second row
        SecondANS:
        bgt $t1, 8 , ThirdANS
        sub $t2, $t2, 16
        
        la $a0, FirstLinePost
        syscall 
        
        sb $t5 , SecondLinePost($t2) 
       addi $t2, $t2, 1
       
       sb $t9 , SecondLinePost($t2)
       
           
       li $v0,4 
        la $a0, SecondLinePost
       syscall
       
       la $a0, ThirdLinePost
       
       syscall 
	
	la $a0, FourthLinePost
       syscall
       
       j InputJumper
        #same thing for 3rd row
        ThirdANS:
        bgt $t1 , 12 , FourthANS
        sub $t2, $t2, 32
        
        
        la $a0, FirstLinePost
        syscall
        
        la $a0, SecondLinePost
       
       syscall 
        
         sb $t5 , ThirdLinePost($t2) 
       addi $t2, $t2, 1
       
       sb $t9 , ThirdLinePost($t2)
        
       li $v0,4 
        la $a0, ThirdLinePost
       syscall
       
        
       
       
	
	la $a0, FourthLinePost
       syscall
       
       j InputJumper
        
        
        #same thing for fourht row
        
        FourthANS:
        sub $t2, $t2, 48
        
        la $a0, FirstLinePost
        syscall
        
        la $a0, SecondLinePost
       
       syscall 
       
       la $a0, ThirdLinePost
       
       syscall
       
         
        
   	sb $t5 , FourthLinePost($t2) 
       addi $t2, $t2, 1
       sb $t9 , FourthLinePost($t2)  
       li $v0,4 
        la $a0, FourthLinePost
       syscall
  
  	j InputJumper
  	
  	
  	
  	#-------------------------------------------------------------------------------------------#
  	#grid changes
  	
  	
  
  
  GridUpdate:
  
  # Copies the flipped grid state to the pre-grid state has to go through each line in order to update everything
  
  
    la $s5, FirstLinePost    # Load address of source string into $t0
    la $s6, FirstLinePre    # Load address of destination string into $t1
    addi $t0,$t0 ,1

copy_loop1:
    lb $s7, 0($s5)           # Load byte from source string
    sb $s7, 0($s6)           # Store byte into destination string

    beq $s7, $zero, SecondUpdate # If we reached null terminator, end copy
    addi $s5, $s5, 1         # Move to next byte in source string
    addi $s6, $s6, 1         # Move to next byte in destination string
    j copy_loop1              # Repeat the loop
    
    
 SecondUpdate:
    la $s5, SecondLinePost    # Load address of source string into $t0
    la $s6, SecondLinePre
  copy_loop2:
    lb $s7, 0($s5)           # Load byte from source string
    sb $s7, 0($s6)           # Store byte into destination string

    beq $s7, $zero, ThirdUpdate # If we reached null terminator, end copy
    addi $s5, $s5, 1         # Move to next byte in source string
    addi $s6, $s6, 1         # Move to next byte in destination string
    j copy_loop2              #repeat loop
    
    
  ThirdUpdate:
    la $s5, ThirdLinePost    # Load address of source string into $t0
    la $s6, ThirdLinePre
  copy_loop3:
    lb $s7, 0($s5)           # Load byte from source string
    sb $s7, 0($s6)           # Store byte into destination string

    beq $s7, $zero, FourthUpdate # If we reached null terminator, end copy
    addi $s5, $s5, 1         # Move to next byte in source string
    addi $s6, $s6, 1         # Move to next byte in destination string
    j copy_loop3              # Repeat the  loop
    
    
    FourthUpdate:
    la $s5, FourthLinePost    # Load address of source string into $t0
    la $s6, FourthLinePre
    copy_loop4:
    lb $s7, 0($s5)           # Load byte from source string
    sb $s7, 0($s6)           # Store byte into destination string

    beq $s7, $zero, InputLoop # If we reached null terminator, end copy
    addi $s5, $s5, 1         # Move to next byte in source string
    addi $s6, $s6, 1         # Move to next byte in destination string
    j copy_loop4              # Repeat the loop
    
   
  
  #########################################################################################################################
  
  
  GridRevert:
 #Reverts grid to the state before the current flip if no match, basically copies pre into post so teh card gets flipped back over

  addi $s4, $s4 , 1 #updates mathces by one
  
  
    la $s5, FirstLinePre    # Load address of source string into $t0
    la $s6, FirstLinePost    # Load address of destination string into $t1

revert_loop1:
    lb $s7, 0($s5)           # Load byte from source string
    sb $s7, 0($s6)           # Store byte into destination string

    beq $s7, $zero, SecondRevert # If we reached null terminator, end copy
    addi $s5, $s5, 1         # Move to next byte in source string
    addi $s6, $s6, 1         # Move to next byte in destination string
    j revert_loop1              # Repeat the 
    
    
 SecondRevert:
    la $s5, SecondLinePre    # Load address of source string into $t0
    la $s6, SecondLinePost
  revert_loop2:
    lb $s7, 0($s5)           # Load byte from source string
    sb $s7, 0($s6)           # Store byte into destination string

    beq $s7, $zero, ThirdRevert # If we reached null terminator, end copy
    addi $s5, $s5, 1         # Move to next byte in source string
    addi $s6, $s6, 1         # Move to next byte in destination string
    j revert_loop2              # Repeat the
    
    
  ThirdRevert:
    la $s5, ThirdLinePre    # Load address of source string into $t0
    la $s6, ThirdLinePost
  revert_loop3:
    lb $s7, 0($s5)           # Load byte from source string
    sb $s7, 0($s6)           # Store byte into destination string

    beq $s7, $zero, FourthRevert # If we reached null terminator, end copy
    addi $s5, $s5, 1         # Move to next byte in source string
    addi $s6, $s6, 1         # Move to next byte in destination string
    j revert_loop3              # Repeat the  
    
    
    FourthRevert:
    la $s5, FourthLinePre   # Load address of source string into $t0
    la $s6, FourthLinePost
    revert_loop4:
    lb $s7, 0($s5)           # Load byte from source string
    sb $s7, 0($s6)           # Store byte into destination string

    beq $s7, $zero, InputLoop # If we reached null terminator, end copy
    addi $s5, $s5, 1         # Move to next byte in source string
    addi $s6, $s6, 1         # Move to next byte in destination string
    j revert_loop4              # Repeat the
         
         
         
         
         
         
         
         
   
    
    
    
    
    
   
        
        
        
       
