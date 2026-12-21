# Testes — Semana 1

Registrar cada execução: data, resultado (passou/falhou), evidência (saída obtida) e defeito aberto, se houver.

| ID | Cenário | Entrada | Resultado esperado | Resultado obtido | Status |
|---|---|---|---|---|---|
| CT-01 | Arquivo válido | `exemplos/exemplo_efd.txt` | 0000: 1, 0150: 2, C100: 1, C170: 2, 9999: 1, Total: 7 |  |  |
| CT-02 | Arquivo vazio | TXT sem nenhuma linha | Mensagem clara de arquivo vazio, sem erro |  |  |
| CT-03 | Linha em branco no meio | Linha vazia entre registros | Linha ignorada, contagem dos demais correta |  |  |
| CT-04 | Linha sem delimitador | `LINHA INVALIDA SEM PIPE` | Linha sinalizada como inválida, programa continua |  |  |
| CT-05 | Registro repetido | Três linhas `C170` | `C170: 3` |  |  |
| CT-06 | Arquivo inexistente | Caminho que não existe | Mensagem de erro amigável, sem exceção na tela |  |  |
| CT-07 | Espaços extras | `\| C100 \|NF002\|...` | Decisão documentada abaixo |  |  |

## Decisão do CT-07

Aceita espaços extras ou sinaliza como inválido? Justificativa (pensar como QA: o que um arquivo EFD real faria? o que o validador deve garantir?):

> _preencher_

## Defeitos encontrados

| ID | Descrição | Caso que pegou | Correção (commit) |
|---|---|---|---|
|  |  |  |  |

## Retrospectiva da semana

- O que foi mais difícil:
- O que atacar na Semana 2:
