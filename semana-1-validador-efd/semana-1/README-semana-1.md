# Semana 1 — Validador de EFD (Delphi + QA)

Objetivo da semana: um programa de console em Delphi que lê um TXT delimitado por `|`, conta quantos registros de cada tipo existem e não quebra com arquivo vazio, linha em branco ou linha sem `|`.

Console primeiro: foco em lógica + testes, não em tela.

## Antes de codar — Bloco 1 (2h): ambiente e Git

- [ ] Instalar o Delphi 13 Community Edition pela página oficial da Embarcadero, com e-mail pessoal: https://www.embarcadero.com/products/delphi/starter
    - Licença gratuita de um ano, uso pessoal/estudo. Só no seu PC pessoal, sem código ou dados da TOTVS.
    - No instalador, escolher só a plataforma Windows (instala mais rápido).
- [ ] Instalar o Git para Windows: https://git-scm.com/download/win
- [ ] Criar conta pessoal no GitHub (se ainda não tiver) e o repositório `validador-efd`
- [ ] Primeiro commit: este README (adaptado), `exemplos/exemplo_efd.txt` e `testes/semana-1.md`

Estrutura sugerida do repositório:

```text
validador-efd/
  README.md
  src/              <- projeto Delphi (console)
  exemplos/
    exemplo_efd.txt
  testes/
    semana-1.md
```

## Bloco 2 (2h): ler e imprimir

- [ ] Criar aplicação de console no Delphi (File > New > Console Application)
- [ ] Receber o caminho do arquivo (parâmetro ou digitado)
- [ ] Ler linha a linha e imprimir cada linha
- [ ] Commit: `feat: le arquivo txt e imprime linhas`

Pistas de Object Pascal para pesquisar/tentar antes de pedir a solução pronta:
`TFile.ReadAllLines`, `TStringList.LoadFromFile`, `for Linha in Linhas do`, `Writeln`, `ParamStr(1)`, `FileExists`.

## Bloco 3 (2h): contar por tipo + testar

- [ ] Extrair o código do registro de cada linha (o trecho entre o primeiro e o segundo `|`)
- [ ] Contar quantas vezes cada código aparece
- [ ] Imprimir no formato abaixo + total de linhas lidas
- [ ] Rodar CT-01 a CT-06 e registrar em `testes/semana-1.md`
- [ ] Commit: `feat: conta registros por tipo`

Pistas: `SplitString` / `Linha.Split(['|'])`, `TDictionary<string, Integer>`, `Trim`, `try/except`.

Saída esperada para `exemplos/exemplo_efd.txt`:

```text
0000: 1
0150: 2
C100: 1
C170: 2
9999: 1
Total de linhas lidas: 7
```

## Bloco 4 (1h): QA e fechamento

- [ ] Corrigir o que os testes pegaram (cada correção = um commit pequeno)
- [ ] Decidir e documentar o CT-07 (espaços extras: aceita ou sinaliza? por quê?)
- [ ] Atualizar o README do repositório: o que o programa faz, como rodar, exemplo de saída
- [ ] Anotar: o que foi mais difícil e o que atacar na Semana 2
- [ ] Commit final da semana

## Critério de pronto

- [ ] Programa roda com o arquivo de exemplo e bate com a saída esperada
- [ ] CT-01 a CT-07 executados e registrados, com defeitos anotados
- [ ] Repositório no GitHub com README e histórico de commits da semana
- [ ] Anotação curta do que foi mais difícil