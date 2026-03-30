.data

a:    .word 5
b_:    .word 3
r:    .word 0

.text
	# soma a e b_ e salva resultado em r
	
	lw $t0, a
	lw $t1, b_
	
	add $t2, $t0, $t1
	sw $t2, r

	li $v0, 1
	move $a0, $t2
	syscall

	# program end
	li $v0, 10
	syscall