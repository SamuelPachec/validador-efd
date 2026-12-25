# Validador de EFD

Projeto de estudo em Delphi (Object Pascal) para validar arquivos de escrituração fiscal digital (EFD/SPED) delimitados por `|`, usando apenas dados fictícios.

Desenvolvido como portfólio de transição de carreira: suporte técnico fiscal → QA / desenvolvimento Delphi. Cada funcionalidade é construída em Delphi e testada como QA, com casos de teste registrados em `testes/`.

## Status

Semana 1 concluída: programa de console que lê um arquivo TXT delimitado por `|` e conta os registros por tipo (ex.: `0000`, `0150`, `C100`, `C170`), na ordem da primeira aparição, sem quebrar com arquivo vazio, linha em branco, linha sem delimitador ou código com espaços extras (sinalizada como inválida). Casos CT-01 a CT-07 executados e aprovados — registro em `testes/semana-1.md`.

## Estrutura

```text
exemplos/   arquivos fictícios de exemplo
testes/     casos de teste e resultados por semana
docs/       roteiros de estudo
src/        código-fonte Delphi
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

## Como rodar

Compilar no Delphi (Shift+F9) e executar passando o arquivo como parâmetro:

```powershell
src\Win32\Debug\ValidadorEFD.exe exemplos\exemplo_efd.txt
```