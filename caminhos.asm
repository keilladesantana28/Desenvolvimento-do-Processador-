.globl main

main:
    li a0, 1                # linha
    li a1, 1                # coluna
    li a2, 3                # n_linhas  (mudei para 3x3 para testar a recursão -> 6)
    li a3, 3                # n_colunas

    jal soma_caminho

    li a7, 1                # imprime a0
    ecall

    li a7, 10               # encerra o programa
    ecall

soma_caminho:
    # Caso-base 1: fora da grade
    bgt a0, a2, retorna_zero
    bgt a1, a3, retorna_zero

    # Caso-base 2: chegou ao destino (linha == n_linhas && coluna == n_colunas)
    bne a0, a2, programa_recursivo
    bne a1, a3, programa_recursivo
    li a0, 1
    ret

retorna_zero:
    li a0, 0
    ret

programa_recursivo:
    # --- PRÓLOGO ---
    addi sp, sp, -16
    sw ra, 12(sp)
    sw s0, 8(sp)
    sw s1, 4(sp)
    sw s2, 0(sp)

    mv s0, a0               # salva linha
    mv s1, a1               # salva coluna

    # Chamada para a direita: (linha, coluna + 1)
    mv a0, s0
    addi a1, s1, 1
    jal soma_caminho
    mv s2, a0               # guarda resultado da direita

    # Chamada para baixo: (linha + 1, coluna)
    addi a0, s0, 1
    mv a1, s1
    jal soma_caminho

    # Soma: baixo (a0) + direita (s2)
    add a0, a0, s2

epilogo:
    # --- EPÍLOGO ---
    lw s2, 0(sp)
    lw s1, 4(sp)
    lw s0, 8(sp)
    lw ra, 12(sp)
    addi sp, sp, 16
    ret


  
   
