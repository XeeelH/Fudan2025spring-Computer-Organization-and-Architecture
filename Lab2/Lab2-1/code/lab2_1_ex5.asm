	.data
array:	.word	7, 8, 9, 10, 8
length:	.word	5
min:	.ascii	"The minimum = "

	.text
main:	la	$a1, array 
	la	$t1, length
	lw	$t1, 0($t1)
	li	$t2, 0x7FFFFFFF
	
loop:	lw	$t0, 0($a1)
	addiu   $v0, $v0, 1
	slt	$t3, $t2, $t0
	beq	$t3, $zero, change
next:	addiu   $a1, $a1, 4    
        bne     $v0, $t1, loop
        
finish:	la	$a0, min
	li	$v0, 4
	syscall
	
	move	$a0, $t2
	li	$v0, 1
	syscall
	
	li	$v0, 10
	syscall
	
change: move	$t2, $t0
	j	next