.data
Time: .word 4
.globl startTime
.globl currTime
.text

startTime:
li $v0, 30
syscall
sw $a0, Time
jr $ra

currTime:

li $v0,30
syscall
lw $t4, Time
sub $t4,$a0,$t4
div $t4,$t4,1000
jr $ra