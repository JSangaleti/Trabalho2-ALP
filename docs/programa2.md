# Parte 2 — Jogo da Vida de Conway

## Estado atual

Implementado em Haskell, usando apenas a biblioteca padrão. A lógica fica em `parte-ii/src/JogoDaVida.hs`, separada da leitura, da impressão e do controle da execução em `IO`.

## Checklist

- [x] Permitir definir a disposição inicial das células.
- [x] Calcular a próxima geração pelas quatro regras de Conway.
- [x] Exibir células vivas e mortas de forma distinta.
- [x] Avançar uma geração por vez.
- [x] Executar várias gerações com pausa configurável.
- [x] Permitir interromper a execução e visualizar a geração atual.

## Implementação em Haskell

O tabuleiro é uma lista de listas de valores booleanos (`[[Bool]]`). Cada lista interna representa uma linha. `True` significa viva e `False` significa morta. As posições começam em zero, e as posições fora do tabuleiro são consideradas mortas.

Em `parte-ii/src/JogoDaVida.hs`:

- `estaViva :: [[Bool]] -> Int -> Int -> Bool`: consulta uma célula pela linha e coluna, verificando os limites antes de acessar a lista com `!!`.
- `contarVizinhas :: [[Bool]] -> Int -> Int -> Int`: conta as células vivas nas oito posições ao redor, incluindo as diagonais e excluindo a própria célula.
- `proximoEstado :: [[Bool]] -> Int -> Int -> Bool`: uma célula viva sobrevive com duas ou três vizinhas vivas. Uma célula morta nasce com exatamente três. Nos demais casos, fica morta.
- `proximaGeracao :: [[Bool]] -> [[Bool]]`: monta um novo tabuleiro com list comprehensions. Todas as posições usam exclusivamente o tabuleiro anterior.

O valor `tabuleiroInicial` contém o Blinker do professor para experimentos e testes. A execução pelo menu usa o tabuleiro informado pelo usuário.

A leitura fica em `parte-ii/src/LeEntrada.hs`, e a impressão fica em `parte-ii/src/Imprime.hs`. O `Main.hs` mantém o tabuleiro e o número da geração nos argumentos das funções recursivas.

Na execução automática, `hWaitForInput` aguarda uma entrada durante o intervalo informado, em milissegundos. Se o usuário pressionar Enter, o programa volta ao menu e exibe a geração atual. Se o intervalo terminar, calcula e mostra a próxima geração.

## Conceitos funcionais

| Conceito | Aplicação concreta |
| --- | --- |
| List comprehension | Selecionar vizinhas vivas e construir o novo tabuleiro. |
| Funções puras e imutabilidade | Calcular novas gerações sem modificar o tabuleiro recebido. |
| `map` e lambda | Transformar células em caracteres para impressão. |
| Composição (`.`) | Combinar a transformação de uma linha com sua impressão. |
| Funções de ordem superior | Passar funções para `map`, `mapM_` e `all`. |
| Recursão | Ler as linhas e continuar a execução com o novo tabuleiro. |

## Testes

Na raiz do projeto:

```sh
runghc -iparte-ii/src test/Spec.hs
```

Os casos verificam tabuleiro vazio, limites, contagem de vizinhas, sobrevivência, isolamento, superpopulação, reprodução, um bloco estável e o Blinker. Para o Blinker, conferimos a configuração horizontal após uma geração e o retorno à configuração inicial após duas gerações.

As instruções de execução e o exemplo do enunciado estão no [README](../README.md).
