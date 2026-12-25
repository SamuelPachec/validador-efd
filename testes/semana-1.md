# Testes — Semana 1

Casos de teste do ValidadorEFD. Arquivos de entrada em `testes/casos/`.

| Caso | Entrada | Resultado esperado |
|---|---|---|
| CT-01 | Arquivo válido com 7 linhas | 0000: 1, 0150: 2, C100: 1, C170: 2, 9999: 1, total 7 |
| CT-02 | Arquivo vazio (0 bytes) | Nenhuma contagem, total 0, sem erro |
| CT-03 | Linha em branco no meio | Linha ignorada, contagem igual à do CT-01, total 8 |
| CT-04 | Linha sem delimitador | Linha sinalizada como inválida, demais contadas |
| CT-05 | Três linhas C170 | C170: 3 |
| CT-06 | Arquivo inexistente | Mensagem amigável, sem exceção |
| CT-07 | Espaços extras no código, ex.: `| C100 |...` | Linha sinalizada como inválida e pulada |

## Execução de 23/12/2026 (Bloco 3)

| Caso | Resultado | Observação |
|---|---|---|
| CT-01 | ✅ Aprovado | 0000: 1, 0150: 2, C100: 1, C170: 2, 9999: 1, total 7 |
| CT-02 | ✅ Aprovado | Arquivo vazio: total 0, sem erro |
| CT-03 | ✅ Aprovado | Linha em branco ignorada, total 8 |
| CT-04 | ✅ Aprovado | Linha sem pipe sinalizada e pulada |
| CT-05 | ✅ Aprovado | C170: 3 |
| CT-06 | ✅ Aprovado | Arquivo inexistente: mensagem amigável, sem exceção |
| CT-07 | ✅ Aprovado | Espaços extras no código: linha sinalizada como inválida e pulada |

Defeito encontrado pelo CT-01: ordenação alfabética colocava 9999 antes de C100.
Correção: imprimir na ordem da primeira aparição de cada código.

## Decisão do CT-07 (25/12/2026, Bloco 4)

Linha com espaços extras ao redor do código (`| C100 |...`) é sinalizada
como inválida e pulada, em vez de normalizada com Trim. Justificativa:
um validador existe para apontar desvio de formato, não para corrigir
escondido. Antes da correção, `C100` e ` C100 ` eram contados como
tipos diferentes. Regressão no exemplo: contagem inalterada.