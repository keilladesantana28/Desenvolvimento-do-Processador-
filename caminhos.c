#include <assert.h>
#include <inttypes.h>
#include <stdint.h>
#include <stdio.h>

int32_t soma_caminhos(int32_t linha, int32_t coluna, int32_t n_linhas, int32_t n_colunas) {
    /*
     * Otimização: removidas as verificações (linha < 1) e (coluna < 1).
     * Como a água só se move para a direita (coluna + 1) e para baixo (linha + 1),
     * partindo de (1, 1), os índices nunca diminuem.
     * No Assembly, isso elimina 2 instruções de comparação e 2 saltos condicionais
     * a cada chamada recursiva.
     */
    if (linha > n_linhas || coluna > n_colunas) {
        return 0;
    }
    if (linha == n_linhas && coluna == n_colunas) {
        return 1;
    }
    return soma_caminhos(linha, coluna + 1, n_linhas, n_colunas)
         + soma_caminhos(linha + 1, coluna, n_linhas, n_colunas);
}

int main(void) {
    // Pré-condição: a chamada inicial deve sempre partir de índices >= 1
    assert(soma_caminhos(1, 1, 1, 1) == 1);
    assert(soma_caminhos(1, 1, 2, 2) == 2);
    assert(soma_caminhos(1, 1, 3, 3) == 6);
    assert(soma_caminhos(1, 1, 3, 4) == 10);
    assert(soma_caminhos(1, 1, 1, 5) == 1);

    printf("Todos os testes passaram!\n");
    return 0;
}