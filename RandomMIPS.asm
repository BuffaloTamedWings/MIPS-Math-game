#.data
#CardArray: .space 64
.text

#Mips file that generates a random number 1-9 and stores it into a0 for cardarray
.globl Start
Start:
addi $a1, $zero , 9
addi $v0 , $zero, 42
syscall
addi $a0,$a0,1

jr $ra
