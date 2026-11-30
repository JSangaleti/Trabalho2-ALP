# Trabalho2-ALP

Trabalho de Aspectos de Linguagens de Programação da UTFPR. A proposta é fazer um analisador de textos e o Jogo da Vida de Conway usando programação funcional.

## Integrantes

- Juliano Rubio Sangaleti — 2134586
- Maria Vitória Polido de Souza — 2251868
- Esther Lyra da Silva Zavan

## Linguagem

Escolhemos **Haskell** para praticar os conceitos de programação funcional vistos na disciplina. Usamos apenas a biblioteca padrão, com listas e funções básicas.

## Como executar

É preciso ter o GHC instalado. Na pasta do projeto, execute:

```sh
runghc -isrc Main.hs
```

O `-isrc` indica onde procurar o módulo `Analisador`. O programa usa um texto de exemplo e mostra as palavras e suas frequências em ordem alfabética.

Também dá para experimentar as funções no GHCi:

```sh
ghci src/Analisador.hs
```

```haskell
separarPalavras "Oi, OI!"
-- ["oi","oi"]

contarFrequencias ["uva", "pera", "uva"]
-- [("pera",1),("uva",2)]
```

## Arquivos

- `Main.hs`: executa o exemplo e mostra o resultado.
- `src/Analisador.hs`: separa as palavras e conta as frequências.
- `docs/`: anotações e tarefas de cada parte.
- `Trabalho 2 (2026-2).pdf`: enunciado da disciplina.

## Conceitos utilizados

Em `src/Analisador.hs`:

- **`map`:** transforma os caracteres para separar as palavras.
- **Lambda:** define a transformação passada ao `map`.
- **Função de ordem superior:** `map` recebe uma função como argumento.
- **Composição (`.`):** junta as etapas de `separarPalavras`.
- **List comprehension:** monta os pares de palavra e quantidade em `contarFrequencias`.
- **Funções puras e imutabilidade:** as funções retornam novos valores, sem alterar os dados recebidos. A saída fica no `Main.hs`.

## Andamento

Por enquanto, estão prontas a separação de palavras e a contagem de frequências. A entrada de texto pelo usuário, os outros recursos do analisador e o Jogo da Vida ainda precisam ser feitos.

As tarefas estão em [Parte 1](docs/programa1.md) e [Parte 2](docs/programa2.md).
