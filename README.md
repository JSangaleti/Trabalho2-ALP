# Trabalho2-ALP

## Integrantes

**Juliano Rubio Sangaleti** — 2134586

**Maria Vitória Polido de Souza** — 2251868

## Objetivo

O objetivo deste trabalho é desenvolver duas aplicações utilizando conceitos de programação funcional, explorando recursos como funções puras, funções de ordem superior, funções anônimas (lambda), recursão, composição de funções, operações sobre listas e estruturas de dados imutáveis.

O trabalho busca proporcionar uma experiência prática com os conceitos estudados na disciplina, permitindo compreender como o paradigma funcional pode ser utilizado na resolução de problemas computacionais.

## Requisitos de programação funcional

As duas aplicações deverão ser desenvolvidas utilizando construções e conceitos de programação funcional.

O grupo deverá demonstrar a utilização de pelo menos cinco dos seguintes recursos, considerando o conjunto das duas aplicações:

- Funções anônimas (lambda): definição de funções sem a necessidade de atribuir nomes a elas.
- Funções de ordem superior: funções que recebem outras funções como
parâmetros ou retornam funções.
- Map: aplicação de uma função a todos os elementos de uma coleção;
- Filter: seleção de elementos de uma coleção a partir de um critério;
- Fold (foldl/foldr/reduce): redução de uma coleção a um único resultado por meio de uma função;
- Composição de funções: combinação de funções menores para construir operações mais complexas;
- Recursão: utilização de chamadas recursivas para resolver problemas, em substituição ou complemento a estruturas de repetição;
- Imutabilidade e funções puras: evitar alterações de estado compartilhado e priorizar funções cujo resultado depende apenas de seus argumentos;
- List comprehensions: construção de listas a partir de expressões e condições, quando disponível na linguagem;
- Avaliação preguiçosa (lazy evaluation): quando suportada pela linguagem, demonstrar como a avaliação sob demanda pode ser utilizada.

Os recursos deverão ser efetivamente utilizados na implementação, e não apenas mencionados na documentação.

O grupo deverá identificar, no código-fonte e no README, onde os conceitos funcionais foram aplicados e explicar sua contribuição para a solução dos problemas.

## Linguagem e ferramentas

A linguagem escolhida é **Haskell**, por oferecer funções puras, estruturas imutáveis e funções de ordem superior como parte central da linguagem. Isso permite demonstrar diretamente os conceitos de programação funcional exigidos pelo trabalho.

- **GHC 9.4 ou superior:** compilador e interpretador de Haskell.
- **Cabal:** gerenciamento do projeto, compilação e testes.
- **Bibliotecas:** `base`, `containers` (mapas imutáveis) e `text` (normalização Unicode).

Os limites de versão das dependências estão em `trabalho2-alp.cabal`. O ambiente virtual Python deixou de ser necessário.

## Instruções de instalação e execução

Instale GHC e Cabal, por exemplo com o [GHCup](https://www.haskell.org/ghcup/). Na raiz do repositório:

```sh
cabal build
cabal run trabalho2-alp
```

O executável separa as palavras do texto de exemplo e mostra as frequências em ordem alfabética. A palavra `funções` tem frequência `3`, e `podem` e `ser` têm frequência `2`.

Para testar ou explorar as funções no interpretador:

```sh
cabal test --test-show-details=direct
cabal repl lib:trabalho2-alp
```

Exemplo no GHCi:

```haskell
mapM_ putStrLn (separarPalavras "AÇÃO, ação!")
-- ação
-- ação
sum (contarFrequencias (separarPalavras "AÇÃO, ação!"))
-- 2
```

## Estrutura do projeto

- `src/Analisador.hs`: funções puras `separarPalavras` e `contarFrequencias`.
- `app/Main.hs`: execução do exemplo e saída no terminal.
- `test/Spec.hs`: testes de normalização Unicode, separação e frequências.
- `docs/programa1.md` e `docs/programa2.md`: andamento e conceitos de cada aplicação.
- `trabalho2-alp.cabal` e `cabal.project`: configuração do projeto.
- `Trabalho 2 (2026-2).pdf`: enunciado da disciplina.

## Estado atual e conceitos implementados

A migração mantém a base já iniciada: separação de palavras com normalização de maiúsculas/minúsculas e contagem de frequências. A leitura de entrada, os demais recursos do analisador e o Jogo da Vida ainda estão pendentes, conforme os documentos abaixo.

| Conceito | Aplicação no código |
| --- | --- |
| Funções puras e imutabilidade | As duas funções de `src/Analisador.hs` recebem dados e retornam novos valores sem efeitos externos. |
| Composição | `separarPalavras` combina normalização, substituição de separadores e `words` com `(.)`. |
| `map` | `separarPalavras` transforma cada caractere para identificar os separadores. |
| Fold | `contarFrequencias` usa `foldl'` para acumular ocorrências em um `Map`. |
| Lambda e funções de ordem superior | A lambda passada a `foldl'` insere cada ocorrência em um novo mapa. |

Os efeitos de saída ficam em `app/Main.hs`. Os próximos recursos devem preservar essa separação entre lógica pura e `IO`.

## Sobre as implementações

[> Conceitos utilizados na parte **1** <](docs/programa1.md)

[> Conceitos utilizados na parte **2** <](docs/programa2.md)
