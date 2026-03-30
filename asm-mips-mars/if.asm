.data

igual: .asciiz "sao iguais\n"
dif: .asciiz "sao diferentes\n"

.text

main:
	li $t0, 5
	li $s0, 7

	# if ($t0 == $s0) goto sao_iguais
	beq $t0, $s0, sao_iguais

sao_dif:
	la $t2, dif
	b end

sao_iguais:
	la $t2, igual

end:
	li $v0, 4
	move $a0, $t2
	syscall

	# fecha o programa
	li $v0, 10
	syscall