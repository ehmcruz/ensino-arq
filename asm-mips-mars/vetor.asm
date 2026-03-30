.data

xx: .word 50
vetor: .word 0:8  # reserva espaço para 8 words
yy: .word 100

.text

	# $t1 conterá os endereços de memória
	
	la $t1, vetor          # $t1 = &vetor[0]
	li $t2, 10
	sw $t2, ($t1)          # vetor[0] = 10
	
	# $t1 = &vetor[1]
	add $t1, $t1, 4
	li $t2, 11
	sw $t2, ($t1)          # vetor[1] = 11
	
	# program end
	li $v0, 10
	syscall