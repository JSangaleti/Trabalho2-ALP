# Trabalho 2 — Aspectos de Linguagens de Programação

Trabalho de Aspectos de Linguagens de Programação da UTFPR. A proposta é fazer um analisador de textos e o Jogo da Vida de Conway usando programação funcional.

## Integrantes

- Juliano Rubio Sangaleti — 2134586
- Maria Vitória Polido de Souza — 2251868
- Esther Lyra da Silva Zavan — 2682273

## Linguagem

Escolhemos **Haskell** para praticar os conceitos de programação funcional vistos na disciplina. Usamos apenas a biblioteca padrão, com listas e funções básicas.

Esta foi a linguagem escolhida porque, sendo funcional por natureza, não fugiríamos dos paradigmas de programação funcional enquanto estivemos desenvolvendo o trabalho. Utilizando Python, por outro lado, seria mais fácil de escrever mais trechos com paradigmas imperativos. Além disso, o fato de ser altamente tipada permitiu um maior conforto para equipe, além de ser mais eficiente para executar.

## Como executar

É preciso ter o GHC instalado. Na pasta do projeto, execute:

```sh
cd parte-i
runghc -isrc Main.hs
```

O `-isrc` indica onde procurar os módulos. O menu permite digitar um texto, informar o caminho relativo de um arquivo de texto ou sair. Na opção de arquivo, podemos usar `arquivo.txt`, que está na pasta `parte-i`.

Depois da leitura, o programa mostra os resultados com e sem as stopwords. Em cada caso, são apresentadas as palavras, a quantidade total, a frequência de cada uma e a frequência relativa. Os resultados aparecem em ordem alfabética.

Por fim, informamos quantas palavras mais frequentes queremos visualizar. Esse top N usa a lista com as stopwords e mostra primeiro as palavras com maior quantidade de ocorrências.

Também dá para experimentar as funções no GHCi, dentro da pasta `parte-i`. Por exemplo:

```sh
ghci src/Analisador.hs
```

```haskell
separarPalavras "Oi, OI!"
-- ["oi","oi"]

contarFrequencias ["uva", "pera", "uva"]
-- [("pera",1),("uva",2)]
```

## Como executar a parte 2

Na pasta do projeto, execute:

```sh
cd parte-ii
runghc -isrc Main.hs
```

Informamos a quantidade de linhas e colunas e depois digitamos cada linha do tabuleiro. Usamos `o` para célula viva e `.` para célula morta. Cada linha deve ter a quantidade de colunas informada.

O programa mostra a geração inicial, numerada como zero. O menu permite avançar uma geração, executar automaticamente ou sair. Na execução automática, informamos o intervalo em milissegundos. Por exemplo, `1000` corresponde a um segundo. Para interromper, pressionamos Enter; o programa mostra a geração atual e volta ao menu. Ao sair, a geração final também é exibida.

O tabuleiro tem tamanho fixo e as posições fora dele são consideradas mortas. Assim como na parte 1, as entradas numéricas são feitas com `readLn`, esperando números inteiros.

Para executar os testes da parte 2, use este comando na raiz do projeto:

```sh
runghc -iparte-ii/src test/Spec.hs
```

## Conceitos utilizados

A tabela reúne os conceitos e as funções em que aparecem nas duas partes:

| Conceito                  | Parte 1 — Analisador de textos                                                                                                                                                               | Parte 2 — Jogo da Vida                                                                                    |
| ------------------------- | -------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | --------------------------------------------------------------------------------------------------------- |
| `map`                     | `separarPalavras`: transforma os caracteres do texto.                                                                                                                                        | `lerLinhas`: converte caracteres em booleanos. `exibirTabuleiro`: converte booleanos em caracteres.       |
| Lambda                    | `separarPalavras`: transforma cada caractere. `palavrasMaisFrequentes`: compara as quantidades no `sortBy`.                                                                                  | `exibirTabuleiro`: escolhe `o` ou `.` para cada célula.                                                   |
| Funções de ordem superior | `separarPalavras` usa `map`; `palavrasMaisFrequentes` usa `sortBy`; `mostrarResultado` usa `mapM_`. Essas funções recebem outras funções.                                                    | `exibirTabuleiro` usa `map` e `mapM_`; `lerLinhas` usa `map` e `all`, passando funções como argumentos.   |
| Composição (`.`)          | `separarPalavras`: combina `map` com `words`.                                                                                                                                                | `exibirTabuleiro`: combina `map` com `putStrLn`.                                                          |
| Recursão                  | `contarPalavras` e `frequenciaRelativa`: percorrem as listas. `main` e `executar`: repetem o menu.                                                                                           | `lerTabuleiro` e `lerLinhas`: repetem a leitura. `executar` e `executarContinuamente`: continuam o jogo.  |
| List comprehension        | `contarFrequencias`: monta os pares de palavra e quantidade. `removerStopwords`: seleciona as palavras.                                                                                      | `contarVizinhas`: seleciona vizinhas vivas. `proximaGeracao`: monta o novo tabuleiro.                     |
| Funções puras             | `contarPalavras`, `separarPalavras`, `contarFrequencias`, `removerStopwords`, `frequenciaRelativa` e `palavrasMaisFrequentes`: calculam resultados apenas a partir dos argumentos, sem `IO`. | `estaViva`, `contarVizinhas`, `proximoEstado` e `proximaGeracao`: calculam o estado das células sem `IO`. |
| Imutabilidade             | `separarPalavras`, `removerStopwords` e `palavrasMaisFrequentes`: retornam listas sem modificar as recebidas.                                                                                | `proximaGeracao`: produz um novo tabuleiro, preservando a geração anterior.                               |

Em `parte-i/src/Analisador.hs`:

- **`map`:** usado em `separarPalavras` para transformar cada caractere. As letras ficam minúsculas e os demais caracteres viram espaços.
- **Lambda:** define a transformação passada ao `map` e a comparação das quantidades no `sortBy`.
- **Funções de ordem superior:** `map` e `sortBy` recebem funções como argumentos, uma para transformar os caracteres e outra para definir a ordem das palavras.
- **Composição (`.`):** em `separarPalavras`, junta a transformação dos caracteres com a separação feita por `words`.
- **Recursão:** `contarPalavras` conta os elementos da lista, e `frequenciaRelativa` calcula a proporção de cada palavra, seguindo até a lista ficar vazia.
- **List comprehension:** usada em `contarFrequencias` para montar os pares de palavra e quantidade, e em `removerStopwords` para manter as palavras que não estão na lista de stopwords.
- **Funções puras e imutabilidade:** as funções do analisador recebem os dados e retornam novos valores, sem alterar os anteriores. A leitura e a impressão ficam nos outros módulos.

As anotações da parte 1 estão em [docs/programa1.md](docs/programa1.md).

Na parte 2:

- **List comprehension:** `contarVizinhas`, em `parte-ii/src/JogoDaVida.hs`, seleciona as posições vizinhas com células vivas. `proximaGeracao` monta as linhas do novo tabuleiro.
- **Funções puras e imutabilidade:** as funções de `JogoDaVida.hs` retornam novos valores. Todas as células da próxima geração são calculadas usando apenas o tabuleiro anterior.
- **`map` e lambda:** `exibirTabuleiro`, em `parte-ii/src/Imprime.hs`, transforma os valores booleanos em `o` e `.`. A função anônima define qual caractere representa cada célula.
- **Composição (`.`):** em `exibirTabuleiro`, junta a transformação de uma linha com sua impressão.
- **Funções de ordem superior:** `map` transforma as células, `mapM_` imprime as linhas e `all` verifica os caracteres da entrada.
- **Recursão:** `lerLinhas`, em `parte-ii/src/LeEntrada.hs`, lê o tabuleiro. `executar` e `executarContinuamente`, em `parte-ii/Main.hs`, repetem o menu e a evolução das gerações, passando os novos valores nas chamadas.

As anotações da parte 2 estão em [docs/programa2.md](docs/programa2.md).

## Observação!!

Algumas melhorias que poderiam ser interessantes de acrescentar, mas que não foram, como tratamentos de entrada, não ocorreram pela ausência de sua especificação no trabalho. Como esta equipe tem receio de acrescentar partes que não foram especificadas na atividade devido a experiências ruins quando tivemos "capricho excessivo", por assim dizer, fizemos exatamente conforme estava nos enunciados e na explicação do professor sobre o trabalho em sala de aula.

## Exemplo de execução da parte 1

Escolhendo a opção 1, podemos digitar o texto abaixo e depois informar `2` para o top N:

```text
O gato e a gata. O gato dorme.
```

Trecho da saída, a partir da análise do texto:

```text
!!! COM AS STOPWORDS !!!
Palavras:
o gato e a gata o gato dorme
Quantidade de palavras: 8
Frequências:
a: 1
dorme: 1
e: 1
gata: 1
gato: 2
o: 2
Frequências relativas:
a: 0.125
dorme: 0.125
e: 0.125
gata: 0.125
gato: 0.25
o: 0.25
!!! SEM AS STOPWORDS !!!
Palavras:
gato gata gato dorme
Quantidade de palavras: 4
Frequências:
dorme: 1
gata: 1
gato: 2
Frequências relativas:
dorme: 0.25
gata: 0.25
gato: 0.5
Quantas palavras mais frequentes deseja visualizar?
2
Palavras mais frequentes:
gato: 2
o: 2
```

A frequência relativa usa o total de cada caso. Por exemplo, `gato` aparece duas vezes: sua proporção é `0.25` entre as 8 palavras originais e `0.5` entre as 4 palavras consideradas sem stopwords.

## Exemplo de execução da parte 2

Informamos `5` para linhas e colunas e digitamos o Blinker do enunciado:

```text
.....
..o..
..o..
..o..
.....
```

O programa mostra:

```text
Geração: 0
.....
..o..
..o..
..o..
.....

1 — Avançar uma geração
2 — Executar automaticamente
3 — Sair
```

Escolhendo `1`, aparece:

```text
Geração: 1
.....
.....
.ooo.
.....
.....
```

Avançando mais uma vez, o Blinker volta à disposição inicial. Para observar a alternância automaticamente, escolhemos `2`, informamos o intervalo e pressionamos Enter quando quisermos interromper.
