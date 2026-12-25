# Caderno de Delphi — Samuel

Caderno vivo de anotações do aprendizado de Delphi (Object Pascal), construído sessão a sessão durante o projeto **Validador de EFD** (ciclo de 12 semanas, trilha QA + Dev Delphi).

**Como este caderno funciona**

- Cada sessão de estudo acrescenta ou revisa tópicos aqui — nada entra sem ter sido visto na prática.
- Todo conceito vem com exemplo tirado do próprio ValidadorEFD, quando possível.
- Ao fim de cada capítulo há "para revisar" com perguntas rápidas. Se não souber responder, é o tópico a reler.
- Este arquivo mora no repositório do projeto, em `docs/caderno-delphi.md`, e evolui junto com o código — cada atualização entra num commit.

---

## Índice

1. [O ambiente: IDE, projeto e compilação](#1-o-ambiente-ide-projeto-e-compilação)
2. [Anatomia de um programa de console](#2-anatomia-de-um-programa-de-console)
3. [Imprimir na tela e esperar o usuário](#3-imprimir-na-tela-e-esperar-o-usuário)
4. [Tratamento de erros com try/except](#4-tratamento-de-erros-com-tryexcept)
5. [Comandos e atalhos de produtividade](#5-comandos-e-atalhos-de-produtividade)
6. [Variáveis, parâmetros e leitura de arquivo](#6-variáveis-parâmetros-e-leitura-de-arquivo)
7. [Quebrar a linha e contar por tipo](#7-quebrar-a-linha-e-contar-por-tipo)
8. [Glossário rápido](#8-glossário-rápido)
9. [Registro das sessões](#9-registro-das-sões)

---

## 1. O ambiente: IDE, projeto e compilação

*Visto na sessão de 20–21/12/2026 (Semana 1, Bloco 1 e início do Bloco 2).*

### As peças

| Peça | O que é |
|---|---|
| **Delphi 13 Community Edition** | A IDE (ambiente de desenvolvimento) gratuita da Embarcadero, licença de um ano, para estudo e projeto pessoal no PC próprio. |
| **Object Pascal** | A linguagem. "Delphi" é o produto/IDE; o código que escrevemos é Object Pascal. |
| **Projeto (`.dproj`)** | Arquivo de configuração do projeto: plataforma alvo, opções de compilação, arquivos que fazem parte dele. |
| **Arquivo principal (`.dpr`)** | O código-fonte do programa principal. No nosso caso, `ValidadorEFD.dpr`, dentro de `src\`. |
| **DUnitX** | Framework de testes unitários que já vem na IDE — peça da trilha QA, para as semanas 3–6. |

### Criar um programa de console

1. Na tela inicial da IDE, em *Create New*, escolher **Console Application - Delphi**.
2. Salvar o projeto **dentro do repositório**, na pasta `src\`, com nome sem espaços nem acentos: `ValidadorEFD`.
3. Console primeiro, tela depois: o foco é lógica e testes, não interface.

### Compilar e rodar

- **Ctrl+S** — salvar o arquivo atual.
- **F9** — compilar e executar (com depurador). A IDE mostra o resultado na aba *Messages*: `Success` significa que compilou sem erros.
- O executável gerado fica em `src\Win32\Debug\ValidadorEFD.exe` (plataforma Windows 32-bit, configuração Debug).
- A pasta `Win32\` e arquivos como `.exe` e `.dcu` são **gerados pela compilação** — não vão para o Git. Quem cuida disso é o arquivo `.gitignore` na raiz do repositório.

### Para revisar

- Qual a diferença entre Delphi e Object Pascal?
- Para que serve o arquivo `.dproj`? E o `.dpr`?
- Onde fica o `.exe` depois de compilar? Por que ele não é commitado?

---

## 2. Anatomia de um programa de console

*Visto na sessão de 20–21/12/2026, lendo o template gerado pela IDE.*

O programa completo da primeira noite:

```pascal
program ValidadorEFD;

{$APPTYPE CONSOLE}

{$R *.res}

uses
  System.SysUtils;

begin
  try
    Writeln('Validador de EFD - Semana 1');
    Writeln('Pressione ENTER para sair.');
    Readln;
  except
    on E: Exception do
      Writeln(E.ClassName, ': ', E.Message);
  end;
end.
```

Linha a linha:

- **`program ValidadorEFD;`** — declara o nome do programa. Deve ser igual ao nome do arquivo `.dpr`. Toda instrução termina com **ponto e vírgula** `;`.
- **`{$APPTYPE CONSOLE}`** — diretiva de compilação: diz que é um aplicativo de console (janela preta de texto), sem interface gráfica. Diretivas ficam entre `{$ }` e são ordens para o compilador, não código que roda.
- **`{$R *.res}`** — inclui o arquivo de recursos (`.res`) gerado pela IDE. Por enquanto, só saber que ele existe e não se mexe.
- **`uses System.SysUtils;`** — lista as **units** (bibliotecas) que o programa importa. `System.SysUtils` traz funções básicas do sistema. Sem importar a unit certa, o compilador não reconhece os nomes que você usa.
- **`begin ... end.`** — o bloco principal: é aqui que o programa começa a executar. Repare no **ponto final** depois do último `end` — ele marca o fim do programa. Os `end` internos terminam com `;`.
- **Comentários** ficam entre `{ }`, como o `{ TODO ... }` do template. O compilador ignora comentários.

### Regras de ouro da sintaxe (até aqui)

1. Instrução termina com `;`.
2. Texto (string) fica entre **aspas simples**: `'Validador de EFD'`.
3. O programa termina com `end.` — ponto, não ponto e vírgula.
4. A linguagem **não diferencia maiúsculas de minúsculas** nas palavras-chave: `begin`, `Begin` e `BEGIN` são a mesma coisa. Mesmo assim, seguimos a convenção de escrever palavras-chave em minúsculas e nomes próprios com inicial maiúscula (`Writeln`, `Readln`).

### Para revisar

- Por que o último `end` leva ponto e os outros levam ponto e vírgula?
- O que acontece se eu usar uma função de uma unit que não está no `uses`?
- Qual a diferença entre um comentário `{ }` e uma diretiva `{$ }`?

---

## 3. Imprimir na tela e esperar o usuário

*Visto na sessão de 20–21/12/2026.*

### `Writeln`

Imprime um texto no console e pula para a linha seguinte.

```pascal
Writeln('Validador de EFD - Semana 1');
```

- O texto vai entre aspas simples, dentro dos parênteses.
- Dá para imprimir vários valores de uma vez, separados por vírgula — é o que a linha do `except` faz: `Writeln(E.ClassName, ': ', E.Message);` imprime três pedaços em sequência, na mesma linha.

### `Readln`

Espera o usuário digitar algo e apertar ENTER. Sem parâmetros, como usamos, ele só **pausa** o programa.

```pascal
Readln;
```

Por que ele foi necessário: um programa de console que termina fecha a janela imediatamente. Sem o `Readln`, a mensagem apareceria e sumiria tão rápido que não daria para ler. Com ele, a janela fica aberta até o ENTER.

> Mais adiante, o `Readln` também serve para **ler o que o usuário digitou** e guardar numa variável — por exemplo, o caminho do arquivo EFD a validar. Fica para o Bloco 2.

### Para revisar

- O que o `Writeln` faz depois de imprimir o texto?
- Por que o console "pisca e some" sem o `Readln`?

---

## 4. Tratamento de erros com try/except

*Visto na sessão de 20–21/12/2026, no template da IDE.*

```pascal
  try
    { código principal }
  except
    on E: Exception do
      Writeln(E.ClassName, ': ', E.Message);
  end;
```

- O código que pode dar erro fica dentro do **`try`**.
- Se algo der errado durante a execução (uma **exceção**), o programa pula direto para o **`except`** em vez de quebrar feio.
- `on E: Exception do` captura o erro numa variável chamada `E`, do tipo `Exception`.
- `E.ClassName` é o nome do tipo do erro; `E.Message` é a descrição dele. Juntos, contam **o que** deu errado.
- Repare: o bloco `try/except` termina com `end;` — ele é um bloco interno, então leva ponto e vírgula.

**Conexão com QA:** tratar exceção é a versão em código do que você já faz no suporte — quando algo foge do esperado, registrar o que aconteceu em vez de deixar o sistema cair sem explicação. No validador, isso vai importar muito: arquivo inexistente, linha inválida e arquivo vazio são casos de teste (CT-02, CT-04, CT-06), não motivos para o programa quebrar.

### Para revisar

- Se o código dentro do `try` rodar sem erro, o `except` executa?
- Qual a diferença entre `E.ClassName` e `E.Message`?

---

## 5. Comandos e atalhos de produtividade

*Acrescentado a pedido do Samuel em 21/12/2026. Atalhos da IDE no padrão Delphi (keymapping Default); se algum não responder, conferir em Tools > Options > Editor > Key Mappings.*

### Na IDE do Delphi — o dia a dia

| Atalho | O que faz | Quando usar |
|---|---|---|
| **Ctrl+S** | Salva o arquivo atual | Antes de compilar, sempre |
| **Ctrl+Shift+S** | Salva todos os arquivos abertos | Ao fechar uma sessão de estudo |
| **F9** | Compila e executa com depurador | Rodar o programa |
| **Ctrl+F9** | Só compila, sem executar | Conferir se o código compila, sem abrir o console |
| **Shift+F9** | Build: recompila tudo do zero | Quando algo estranho acontece e você quer garantir que não é cache |
| **Ctrl+Shift+F9** | Executa sem depurador | Rodar "de verdade", como o usuário final |
| **Ctrl+F2** | Para o programa em execução/depuração | Console travado esperando algo |
| **Ctrl+Z / Ctrl+Shift+Z** | Desfazer / refazer | Errou, volta atrás |
| **Ctrl+F** | Buscar texto no arquivo | Achar onde algo foi usado |
| **Ctrl+R** | Buscar e substituir | Renomear algo em vários lugares (com cuidado) |
| **F3** | Próxima ocorrência da busca | Navegar pelos resultados do Ctrl+F |

### Na IDE do Delphi — escrever código mais rápido

| Atalho | O que faz | Quando usar |
|---|---|---|
| **Ctrl+Space** | Code completion: sugere nomes de funções, variáveis e propriedades | Não lembra o nome exato? Começa a digitar e aperta |
| **Ctrl+J** | Modelos de código (templates): insere estruturas prontas como `try`, `for`, `if` | Evitar digitar bloco repetitivo na mão |
| **Ctrl+D** | Formata o código-fonte (indentação e espaçamento) | Depois de colar código ou bagunçar a indentação |
| **Ctrl+/** | Comenta/descomenta a linha ou seleção | Desativar um trecho temporariamente para testar |
| **Ctrl+Y** | Apaga a linha inteira onde está o cursor | Remover linha sem selecionar |
| **Ctrl+Shift+C** | Class completion: gera o corpo dos métodos declarados | Quando começarmos com classes e units próprias |
| **Shift+F11** | Adicionar arquivo ao projeto | Ao criar uma unit nova |
| **F1** | Ajuda sobre a palavra sob o cursor | Dúvida sobre uma função da biblioteca |

### Depuração — investigar como QA

| Atalho | O que faz | Quando usar |
|---|---|---|
| **F5** | Liga/desliga breakpoint na linha atual | Pausar a execução num ponto específico |
| **F8** | Step over: executa a linha atual e vai para a próxima | Acompanhar o programa linha a linha |
| **F7** | Step into: entra dentro da função chamada | Investigar o que acontece dentro de uma rotina |
| **F4** | Executa até a linha do cursor | Pular direto para o trecho suspeito |
| **Ctrl+F7** | Evaluate/Modify: inspeciona o valor de uma variável | Ver o que uma variável contém durante a pausa |

> Depurar é a habilidade que liga suas duas trilhas: o QA reproduz e isola o defeito, o dev usa breakpoint e step para enxergar a causa. Vamos praticar isso no Bloco 3, contando registros.

### No terminal — Git do projeto

Rodar sempre dentro da pasta do repositório: `C:\Pessoal\validador-efd\validador-efd`

| Comando | O que faz |
|---|---|
| `git status` | Mostra o que mudou e ainda não foi commitado. **Primeiro comando de qualquer sessão.** |
| `git add .` | Prepara todas as mudanças para o commit |
| `git add src\ValidadorEFD.dpr` | Prepara só um arquivo específico |
| `git commit -m "mensagem"` | Registra as mudanças preparadas, com descrição do que foi feito |
| `git push` | Envia os commits para o GitHub |
| `git pull` | Baixa do GitHub o que houver de novo |
| `git log --oneline` | Histórico de commits, um por linha |
| `git diff` | Mostra o que mudou nos arquivos ainda não preparados |
| `git mv origem destino` | Move/renomeia arquivo preservando o histórico |

**Ritual de fim de sessão:** `git status` → conferir a lista → `git add .` → `git commit -m "..."` → `git push`. Commit pequeno e frequente vale mais que um commit gigante no fim da semana.

**Mensagens de commit** no padrão que já usamos: prefixo do tipo + descrição curta.
`feat:` funcionalidade nova · `fix:` correção · `docs:` documentação · `chore:` organização/manutenção · `test:` testes.

### No terminal — Windows (Git CMD)

| Comando | O que faz |
|---|---|
| `cd caminho` | Entra numa pasta |
| `cd ..` | Volta uma pasta |
| `dir` | Lista os arquivos da pasta atual |
| `cls` | Limpa a tela do terminal |
| `mkdir nome` | Cria uma pasta |
| Seta para cima ↑ | Repete o comando anterior (evita redigitar) |
| **Tab** | Completa nome de arquivo/pasta automaticamente |

### Para revisar

- Qual a diferença entre **F9**, **Ctrl+F9** e **Shift+F9**?
- Para que serve o **Ctrl+Space** quando você não lembra o nome de uma função?
- Qual é o ritual de comandos Git ao fim de uma sessão de estudo?
- O que um breakpoint (F5) faz durante a execução?

---

## 6. Variáveis, parâmetros e leitura de arquivo

*Visto na sessão de 22/12/2026 (Semana 1, Bloco 2): o ValidadorEFD passou a receber o caminho do TXT por parâmetro, ler o arquivo e imprimir as linhas.*

### Variáveis: declarar antes de usar

Em Object Pascal, toda variável é declarada na seção `var`, antes do `begin`, sempre com tipo:

```pascal
var
  Caminho: string;          // texto
  Linhas: TArray<string>;   // lista de textos
  Linha: string;
```

A atribuição usa `:=` ("recebe"):

```pascal
Caminho := ParamStr(1);
```

### Parâmetros da linha de comando

- `ParamCount` — quantos parâmetros foram passados ao programa.
- `ParamStr(1)` — o primeiro parâmetro (o `ParamStr(0)` é o caminho do próprio `.exe`).

Na IDE, os parâmetros de teste ficam em **Run > Parameters**: o campo *Parameters* recebe o argumento (ex.: `exemplos\exemplo_efd.txt`) e o *Working directory* define a pasta de partida (a raiz do repositório), o que permite usar caminho relativo. No terminal, o equivalente é:

```
src\Win32\Debug\ValidadorEFD.exe exemplos\exemplo_efd.txt
```

### Condição com `if` e saída antecipada com `Exit`

```pascal
if ParamCount < 1 then
begin
  Writeln('Uso: ValidadorEFD <caminho do arquivo>');
  Readln;
  Exit;   // encerra o programa aqui
end;

if not FileExists(Caminho) then
begin
  Writeln('Arquivo nao encontrado: ', Caminho);
  Readln;
  Exit;
end;
```

- `FileExists` confere se o arquivo existe antes de tentar ler — mensagem amigável em vez de exceção (prepara o CT-06).
- `not` nega a condição: "se **não** existe".
- Quando o `then` tem mais de um comando, eles vão dentro de `begin...end`.

### Ler o arquivo inteiro de uma vez

```pascal
uses
  System.SysUtils,
  System.IOUtils;   // onde mora a classe TFile

Linhas := TFile.ReadAllLines(Caminho);
```

`TFile.ReadAllLines` lê o arquivo todo e devolve um `TArray<string>`, uma posição por linha. Sem o `System.IOUtils` no `uses`, o compilador não conhece `TFile`.

### Percorrer a lista com `for...in`

```pascal
for Linha in Linhas do
  Writeln(Linha);
```

Lê-se: "para cada `Linha` dentro de `Linhas`, imprima". Se a lista estiver vazia, o laço simplesmente não executa — foi o que aconteceu quando o `exemplo_efd.txt` estava com 0 bytes: o programa rodou, não imprimiu nada e esperou o ENTER (CT-02 executado sem querer, sem quebrar).

### Erros vistos na prática

- **E2029 — Expression expected but ';' found**: comentário `{ ... }` não é código. `Linhas := { comentário };` deixa o `:=` sem valor, e o compilador reclama do `;`. O número da linha na mensagem aponta onde ele desistiu.
- **Arquivo vazio não é erro de caminho**: antes de culpar o parâmetro, confira o tamanho do arquivo com `dir` — 0 bytes significa que não há o que imprimir.
- **Saída do terminal não é comando**: colar de volta linhas como `R`, `??` ou `Cloning into...` gera "'R' não é reconhecido". Só cole o que estiver dentro dos blocos de comando.

### Para revisar

- Qual a diferença entre `ParamCount`, `ParamStr(0)` e `ParamStr(1)`?
- Por que o `System.IOUtils` precisa estar no `uses` para usar `TFile`?
- O que acontece se o arquivo passado por parâmetro estiver vazio? E se não existir?
- Para que serve o *Working directory* em Run > Parameters?

---

## 7. Quebrar a linha e contar por tipo

*Visto na sessão de 23/12/2026 (Semana 1, Bloco 3): o ValidadorEFD passou a extrair o código de cada registro e contar quantos há de cada tipo, com CT-01 a CT-06 executados.*

### Quebrar texto pelo delimitador: `Split`

Uma `string` sabe se dividir:

```pascal
Partes := Linha.Split(['|']);
```

Para `|C100|NF001|FORN001|1500,00|`, o resultado é um `TArray<string>` com `Partes[0]` vazio (antes do primeiro `|`), `Partes[1] = 'C100'`, `Partes[2] = 'NF001'` etc. Como a linha EFD começa com `|`, **o código do registro é sempre `Partes[1]`**. Arrays começam no índice **0**.

### Dicionário: a folha de contagem

`TDictionary<string, Integer>` guarda pares *chave → valor*: código do registro → quantas vezes apareceu. Mora na unit `System.Generics.Collections`.

```pascal
if Contagem.TryGetValue(Codigo, Quantidade) then
  Contagem[Codigo] := Quantidade + 1
else
begin
  Contagem.Add(Codigo, 1);
  Chaves.Add(Codigo);
end;
```

- `TryGetValue` pergunta "já tem esse código?": se sim, devolve `True` e preenche `Quantidade`; se não, `False` e criamos a linha com `Add`.
- `Chaves` (um `TList<string>`) anota cada código novo na **ordem da primeira aparição**, e é ela que define a ordem de impressão.

### Objetos: `Create`, `Free` e `try...finally`

Dicionário e lista são objetos: nascem com `Create`, morrem com `Free`. O `try...finally` garante o `Free` mesmo se der erro no meio — diferente do `except`, que trata o erro; o `finally` só limpa e deixa o erro seguir.

### Linha em branco e linha inválida

```pascal
if Trim(Linha) = '' then
  Continue;

Partes := Linha.Split(['|']);

if (Length(Partes) < 3) or (Partes[1] = '') then
begin
  Writeln('Linha invalida: ', Linha);
  Continue;
end;
```

- `Trim` remove espaços das pontas; `Trim(Linha) = ''` detecta linha vazia (CT-03).
- `Continue` pula para a próxima volta do `for`.
- Sem a checagem de `Length`, acessar `Partes[1]` numa linha sem `|` daria erro de índice (CT-04).

### Defeitos vistos na prática (lições de QA)

- **Ordenação de texto não é ordem de arquivo**: a primeira versão ordenava as chaves com `Sort` e o `9999` saiu antes do `C100`, porque dígito vem antes de letra. O CT-01 pegou. Correção: imprimir na ordem da primeira aparição, que respeita a estrutura do EFD.
- **Editar o código não atualiza o `.exe`**: rodar pelo terminal executa o executável que já existe. Depois de editar, compilar na IDE (**Shift+F9** ou Project > Build) e conferir o horário com `dir src\Win32\Debug\ValidadorEFD.exe` antes de retestar. Teste rodado contra binário velho gera falso defeito.

### Para revisar

- Por que o código do registro fica em `Partes[1]` e não em `Partes[0]`?
- O que `TryGetValue` devolve quando a chave não existe? E o que fazemos nesse caso?
- Qual a diferença entre `try...except` e `try...finally`?
- Antes de retestar uma correção pelo terminal, o que conferir?

---

## 8. O ValidadorEFD comentado, linha por linha

*Registrado em 23/12/2026, a pedido de Samuel, sobre o código do commit `f449496` (fim do Bloco 3). É o retrato do programa neste ponto do ciclo: confere o caminho, lê o arquivo, valida cada linha, extrai o código, conta por tipo e imprime na ordem da primeira aparição.*

### As bibliotecas — `uses`

```pascal
uses
  System.SysUtils,
  System.IOUtils,
  System.Generics.Collections;
```

- `uses` diz ao compilador quais bibliotecas o programa usa. Sem declarar a unit, o compilador não conhece o nome e dá erro.
- `System.SysUtils` — funções básicas: `ParamCount`, `ParamStr`, `FileExists`, `Trim`, `Exception`.
- `System.IOUtils` — onde mora a classe `TFile`, que lê o arquivo.
- `System.Generics.Collections` — onde moram `TDictionary` e `TList`.

### As variáveis — `var`

```pascal
var
  Caminho: string;
  Linhas: TArray<string>;
  Linha: string;
  Partes: TArray<string>;
  Codigo: string;
  Contagem: TDictionary<string, Integer>;
  Chaves: TList<string>;
  Quantidade: Integer;
```

- Toda variável é declarada antes do `begin`, sempre com tipo.
- `Caminho` — o endereço do arquivo. `Linhas` — todas as linhas lidas. `Linha` — a linha da vez no laço. `Partes` — os pedaços depois de quebrar pelo `|`. `Codigo` — o código do registro, ex.: `C170`.
- `Contagem` — o dicionário código → quantidade. `Chaves` — os códigos na ordem em que apareceram. `Quantidade` — inteiro temporário para somar.

### O começo e a rede de segurança

```pascal
begin
  try
```

- `begin` abre o bloco principal: o programa começa a executar aqui.
- `try` abre a rede de segurança: qualquer erro daqui até o `except` desvia para lá em vez de quebrar feio.

### Primeira conferência: veio parâmetro?

```pascal
    if ParamCount < 1 then
    begin
      Writeln('Uso: ValidadorEFD <caminho do arquivo>');
      Readln;
      Exit;
    end;
```

- `ParamCount` é quantos parâmetros foram passados. Menos que 1 = ninguém informou o arquivo.
- Nesse caso, imprime como se usa, espera o ENTER (`Readln`) para a janela não fechar, e `Exit` encerra ali.
- `begin...end` agrupa vários comandos comandados pelo mesmo `then`.

### Pegando o caminho

```pascal
    Caminho := ParamStr(1);
```

- `ParamStr(1)` é o primeiro parâmetro. `:=` é atribuição ("recebe"); `=` sozinho é comparação.

### Segunda conferência: o arquivo existe?

```pascal
    if not FileExists(Caminho) then
    begin
      Writeln('Arquivo nao encontrado: ', Caminho);
      Readln;
      Exit;
    end;
```

- `FileExists` pergunta ao Windows se o arquivo existe; `not` inverte ("se **não** existe").
- Mostrar o caminho procurado ajuda a enxergar erro de digitação. É o comportamento do CT-06: mensagem amigável, sem exceção.

### Lendo o arquivo e criando as estruturas

```pascal
    Linhas := TFile.ReadAllLines(Caminho);
    Contagem := TDictionary<string, Integer>.Create;
    Chaves := TList<string>.Create;
    try
```

- `TFile.ReadAllLines` lê o arquivo inteiro e devolve a lista de linhas. Arquivo vazio devolve lista vazia — por isso o CT-02 não quebra.
- `Create` constrói o objeto na memória; dicionário e lista não nascem sozinhos.
- Este segundo `try` é o do `finally`: garante a limpeza no fim.

### O laço principal e a linha em branco

```pascal
      for Linha in Linhas do
      begin
        if Trim(Linha) = '' then
          Continue;
```

- `for...in`: uma volta para cada linha do arquivo.
- `Trim` corta espaços das pontas; sobrou vazio = linha em branco. `Continue` pula para a próxima volta (CT-03).
- Um comando só depois do `then` dispensa `begin...end`.

### Quebrando a linha e conferindo se ela presta

```pascal
        Partes := Linha.Split(['|']);

        if (Length(Partes) < 3) or (Partes[1] = '') then
        begin
          Writeln('Linha invalida: ', Linha);
          Continue;
        end;
```

- `Split(['|'])` corta a linha em cada `|`: `|C170|NF001|...|` vira vazio, `C170`, `NF001`, ... Os colchetes indicam o conjunto de delimitadores.
- `Length(Partes) < 3`: linha EFD de verdade gera pelo menos 3 pedaços. Menos que isso não tem estrutura (CT-04). `Partes[1] = ''` pega código vazio, ex.: `||NF001|`.
- A checagem vem **antes** de usar `Partes[1]`: sem ela, linha sem pipe teria 1 pedaço só e o índice 1 daria erro.
- Linha inválida é avisada e pulada; o programa não para por causa dela.

### Extraindo o código e contando

```pascal
        Codigo := Partes[1];

        if Contagem.TryGetValue(Codigo, Quantidade) then
          Contagem[Codigo] := Quantidade + 1
        else
        begin
          Contagem.Add(Codigo, 1);
          Chaves.Add(Codigo);
        end;
```

- Como a linha começa com `|`, o pedaço 0 é o vazio inicial e o código cai no índice 1. Arrays começam no zero.
- `TryGetValue` pergunta "já existe esse código?": se sim, devolve verdadeiro e entrega a contagem atual em `Quantidade`; somamos 1 e gravamos de volta.
- Se não, o `else` cria a entrada com `Add(Codigo, 1)` e anota o código em `Chaves` — só na primeira aparição, porque nas próximas ele já existe.
- **Sem ponto e vírgula antes do `else`**: ele faz parte do mesmo comando `if`.

### Imprimindo o resultado

```pascal
      end;

      for Codigo in Chaves do
        Writeln(Codigo, ': ', Contagem[Codigo]);

      Writeln('Total de linhas lidas: ', Length(Linhas));
```

- O primeiro `end` fecha o laço das linhas; a contagem terminou.
- O segundo `for` percorre `Chaves` (ordem da primeira aparição) e busca cada quantidade no dicionário. O `Writeln` junta os pedaços separados por vírgula: `C170: 2`.
- `Length(Linhas)` conta todas as linhas, incluindo brancas e inválidas — por isso o CT-03 mostra total 8 contando 7 registros.

### Limpando a casa

```pascal
    finally
      Chaves.Free;
      Contagem.Free;
    end;
```

- `Free` devolve a memória dos objetos criados com `Create`. Quem cria, libera.
- No `finally`, a liberação acontece mesmo se um erro interromper o meio do caminho.

### Esperando o usuário e tratando o inesperado

```pascal
    Readln;
  except
    on E: Exception do
      Writeln(E.ClassName, ': ', E.Message);
  end;
end.
```

- `Readln` segura a janela até o ENTER, para dar tempo de ler a saída.
- `except` recebe qualquer erro que escapar das conferências e imprime tipo (`E.ClassName`) e mensagem (`E.Message`) em vez de travar.
- O `end` fecha o `try` principal e o `end.` com ponto final encerra o programa — o ponto marca o fim do arquivo-fonte e é obrigatório.

**Resumo do fluxo:** confere se recebeu um caminho válido, lê o arquivo, para cada linha confere se ela presta, extrai o código, anota na folha de contagem e imprime a folha na ordem do arquivo.

### Para revisar

- Por que não há ponto e vírgula antes do `else`?
- O que aconteceria se a checagem de `Length(Partes)` viesse depois de `Codigo := Partes[1]`?
- Por que o total de linhas do CT-03 é 8, se só 7 registros foram contados?
- Qual a diferença entre o `try` de fora (`except`) e o de dentro (`finally`)?

---

## 9. Funções próprias: `CodigoValido`

Uma `function` é uma pergunta reutilizável: recebe um valor, faz uma checagem e devolve uma resposta.

```pascal
function CodigoValido(const Codigo: string): Boolean;
begin
  Result := (Codigo <> '') and (Trim(Codigo) = Codigo);
end;
```

- Recebe `Codigo`, um texto. No programa, quem chama entrega `Partes[1]`.
- Devolve um `Boolean`: apenas `True` ou `False`.
- `Result` guarda a resposta que a função devolve.
- Só devolve `True` se o código não estiver vazio e se `Trim(Codigo)` for igual ao código original, ou seja, se não houver espaços nas extremidades.
- No laço, `not CodigoValido(Partes[1])` significa: se o código não for válido, sinalizar a linha.

Previsões conferidas em 25/12/2026:

- `CodigoValido('C100')` → `True`
- `CodigoValido(' C100 ')` → `False`
- `CodigoValido('')` → `False`

### Para revisar

- O que a função recebe e o que ela devolve?
- Por que `CodigoValido(' C100 ')` devolve `False`?
- O que significa o `not` em `not CodigoValido(Partes[1])`?

---

## 10. Glossário rápido

| Termo | Significado |
|---|---|
| **IDE** | Ambiente de desenvolvimento: editor, compilador e depurador num programa só. |
| **Unit** | Biblioteca/módulo de código reutilizável, importado com `uses`. |
| **Compilar** | Traduzir o código-fonte (`.dpr`) para executável (`.exe`). |
| **Console** | Programa que roda em janela de texto, sem interface gráfica. |
| **Exceção** | Erro em tempo de execução que interrompe o fluxo normal e pode ser tratado com `try/except`. |
| **Diretiva** | Ordem para o compilador, escrita como `{$...}`. |
| **String** | Texto, escrito entre aspas simples em Object Pascal. |
| **Variável** | Espaço nomeado e tipado para guardar um valor; declarada na seção `var`. |
| **Parâmetro** | Argumento passado ao programa na linha de comando; lido com `ParamStr`. |
| **Array** | Lista de valores do mesmo tipo; `TArray<string>` é uma lista de textos. |
| **Dicionário** | Coleção de pares chave → valor; `TDictionary<string, Integer>` mapeia código para contagem. |
| **Objeto** | Instância de uma classe; nasce com `Create` e é liberado com `Free`. |
| **Função** | Bloco reutilizável que recebe valores e devolve um resultado com `Result`. |
| **Boolean** | Tipo lógico que só guarda `True` ou `False`. |

---

## 11. Registro das sessões

| Data | Semana/Bloco | O que foi visto | Entrega |
|---|---|---|---|
| 20–21/12/2026 | Semana 1 · Blocos 1–2 (início) | Instalação da IDE, Git/GitHub, anatomia do programa de console, `Writeln`, `Readln`, `try/except` | Repositório `validador-efd` publicado; console `ValidadorEFD` compilando e rodando |
| 22/12/2026 | Semana 1 · Bloco 2 | Reorganização do repo (`git mv`, `.gitignore`), variáveis e tipos, `ParamStr`/`ParamCount`, `if`/`Exit`, `FileExists`, `TFile.ReadAllLines`, `for...in`, Run > Parameters | Commit `d0c8e66` com estrutura arrumada; programa lê `exemplo_efd.txt` e imprime as 7 linhas; CT-02 (arquivo vazio) executado sem quebrar |
| 23/12/2026 | Semana 1 · Bloco 3 | `Split` e código em `Partes[1]`, `TDictionary`/`TList`, `TryGetValue`, `Trim`/`Continue`, `try...finally`, defeito de ordenação e binário velho | Contagem por tipo na ordem da primeira aparição; CT-01 a CT-06 verdes |
| 25/12/2026 | Nova didática · sessões curtas hands-on | Consolidação de `Split`/`Partes[1]` (previsões: linha normal, sem pipe inicial, pipe duplicado) e `Length(Partes)` com exercício prático (linha temporária `Writeln('Pecas: ', Length(Partes))`, saída 6,6,6,6,7,7,4, depois removida) | Samuel explicou os dois conceitos com as próprias palavras; formato de um conceito por vez com prática confirmado |
| 25/12/2026 | Semana 1 · Bloco 4 | CT-07: espaços extras no código sinalizados como linha inválida; README e retrospectiva | Semana 1 fechada no commit `f531592`, CT-01 a CT-07 aprovados |
| 25/12/2026 | Semana 2 · Sessão 1 | Primeira função própria, `CodigoValido`: recebe texto, devolve `Boolean` em `Result`; refatoração sem mudar comportamento | Regressão do exemplo, CT-04 e CT-07 verde; previsões `True`/`False`/`False` corretas |

### Próximos tópicos (ainda não vistos)

- Procedimentos (`procedure`): bloco reutilizável que executa uma ação sem devolver valor
- Extrair outra responsabilidade do programa principal, com regressão
