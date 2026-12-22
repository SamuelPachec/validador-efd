# Validador de EFD

Projeto de estudo em Delphi (Object Pascal) para validar arquivos de escrituração fiscal digital (EFD/SPED) delimitados por `|`, usando apenas dados fictícios.

Desenvolvido como portfólio de transição de carreira: suporte técnico fiscal → QA / desenvolvimento Delphi. Cada funcionalidade é construída em Delphi e testada como QA, com casos de teste registrados em `testes/`.

## Status

Semana 1 em andamento: programa de console que lê um arquivo TXT delimitado por `|` e conta os registros por tipo (ex.: `0000`, `0150`, `C100`, `C170`), sem quebrar com arquivo vazio, linha em branco ou linha sem delimitador.

## Estrutura

```text
exemplos/   arquivos fictícios de exemplo
testes/     casos de teste e resultados por semana
docs/       roteiros de estudo
src/        código-fonte Delphi (a partir da Semana 1, Bloco 2)
```

## Exemplo

Entrada: `exemplos/exemplo_efd.txt`

Saída esperada:

```text
0000: 1
0150: 2
C100: 1
C170: 2
9999: 1
Total de linhas lidas: 7
```
