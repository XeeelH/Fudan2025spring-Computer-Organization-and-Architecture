	.data
array:  .word	7, 8, 9, 10, 8, 1, 1, 1
length: .word	8
avg:    .asciiz	"average = "
	
	
	.text
main:	la	$a1, array 
	la	$t1, length
	lw	$t1, 0($t1)
	li	$t0, 0  # sum

loop:	lw      $v1, 0($a1)
	addiu   $v0, $v0, 1
	add	$t0, $v1, $t0
	addiu   $a1, $a1, 4    
        bne     $v0, $t1, loop
        
caculate:
	div	$t0, $t1
	mflo	$t0
	
finish:
	la	$a0, avg
	li	$v0, 4
	syscall
	
	move	$a0, $t0
	li	$v0, 1
	syscall
	
	li	$v0, 10
	syscall