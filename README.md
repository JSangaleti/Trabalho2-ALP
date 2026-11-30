# Trabalho 2 — Aspectos de Linguagens de Programação

Trabalho de Aspectos de Linguagens de Programação da UTFPR. A proposta é fazer um analisador de textos e o Jogo da Vida de Conway usando programação funcional.

## Integrantes

- Juliano Rubio Sangaleti — 2134586
- Maria Vitória Polido de Souza — 2251868
- Esther Lyra da Silva Zavan

## Linguagem

Escolhemos **Haskell** para praticar os conceitos de programação funcional vistos na disciplina. Usamos apenas a biblioteca padrão, com listas e funções básicas.

Esta foi a linguagem escolhida porque, sendo funcional por natureza, não fugiríamos dos paradigmas de programação funcional enquanto estivemos desenvolvendo o trabalho. Utilizando Python, por outro lado, seria mais fácil de escrever mais trechos com paradigmas imperativos. Além disso, o fato de ser altamente tipada permitiu um maior conforto para equipe, além de ser mais eficiente para executar.

## Como executar

É preciso ter o GHC instalado. Na pasta do projeto, execute:

```sh
runghc -isrc Main.hs
```

O `-isrc` indica onde procurar o módulo `Analisador`. O programa usa um texto de exemplo e mostra as palavras e suas frequências em ordem alfabética.

Também dá para experimentar as funções no GHCi. Por exemplo:

```sh
ghci src/Analisador.hs
```

```haskell
separarPalavras "Oi, OI!"
-- ["oi","oi"]

contarFrequencias ["uva", "pera", "uva"]
-- [("pera",1),("uva",2)]
```

## Conceitos utilizados

Em `src/Analisador.hs`:

- `map`;
- Lambda;
- Funções de ordem superior;
- Composição (`.`);
- List comprehension;
- Funções puras e imutabilidade.
