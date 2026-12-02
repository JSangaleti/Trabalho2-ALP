# Parte 1

## Checklist

- [x] **Leitura de texto:** permitir que o usuário informe um texto diretamente ou carregue o conteúdo de um arquivo.
- [x] **Contagem de palavras:** identificar a quantidade total de palavras presentes no texto.
- [x] **Frequência de palavras:** contabilizar quantas vezes cada palavra aparece no texto, com `contarFrequencias`.
- [x] **Palavras mais frequentes:** apresentar as palavras que aparecem com maior frequência, permitindo ao usuário definir quantas deseja visualizar.
- [x] **Remoção de palavras comuns:** permitir desconsiderar palavras pouco relevantes para a análise, como artigos, preposições e conjunções (stopwords).
- [x] **Ordenação:** apresentar os resultados ordenados por frequência ou alfabeticamente.
- [x] **Frequência relativa:** calcular a proporção de ocorrência de cada palavra em  relação ao total de palavras consideradas na análise.

## Implementação em Haskell

O código de análise está em `parte-i/src/Analisador.hs`:

- `separarPalavras :: String -> [String]`: `map` converte letras em minúsculas com `toLower` e os demais caracteres em espaços. Depois, `words` separa as palavras.
- Letras acentuadas são preservadas. Por exemplo, `AÇÃO` vira `ação`.
- `contarPalavras :: [String] -> Int`: conta a lista recursivamente. A lista vazia vale zero, e cada palavra soma um à contagem do restante.
- `contarFrequencias :: [String] -> [(String, Int)]`: `sort` ordena e `group` reúne palavras iguais. A list comprehension separa cada grupo em `palavra : outras` e conta `1 + length outras`.
- `removerStopwords :: [String] -> [String]`: mantém as palavras que não pertencem à lista local de stopwords. A seleção é feita com list comprehension e `notElem`.
- `frequenciaRelativa :: [(String, Int)] -> Int -> [(String, Float)]`: divide a quantidade de cada palavra pelo total considerado. `fromIntegral` converte os inteiros para a divisão, e a recursão percorre os pares.
- `palavrasMaisFrequentes :: [(String, Int)] -> Int -> [(String, Int)]`: `sortBy` ordena pela quantidade, da maior para a menor, e `take` seleciona os primeiros N pares.

Essas funções são puras. A leitura do terminal fica em `parte-i/src/LeEntrada.hs`, a leitura de arquivo em `parte-i/src/ManipulaArquivo.hs` e as funções de impressão em `parte-i/src/Imprime.hs`. O menu e as chamadas dessas funções ficam em `parte-i/Main.hs`.

O programa mostra duas análises: com e sem stopwords. Cada uma usa seu próprio total no cálculo das frequências relativas. O top N é calculado sem stopwords.

Exemplo das etapas da contagem:

```haskell
sort ["uva", "pera", "uva"]
-- ["pera", "uva", "uva"]

group ["pera", "uva", "uva"]
-- [["pera"], ["uva", "uva"]]

contarFrequencias ["uva", "pera", "uva"]
-- [("pera", 1), ("uva", 2)]
```

## Conceitos funcionais

| Conceito                         | Aplicação concreta                                                              |
| -------------------------------- | ------------------------------------------------------------------------------- |
| `map`                            | Transformar caracteres para separar palavras.                                   |
| Lambda                           | Definir a transformação do `map` e a comparação do `sortBy`.                    |
| Funções de ordem superior        | Passar funções como argumentos para `map` e `sortBy`.                           |
| Composição (`.`)                 | Juntar `map` e `words` em `separarPalavras`.                                    |
| Recursão                         | Percorrer as listas em `contarPalavras` e `frequenciaRelativa`.                 |
| List comprehension               | Montar os pares de frequência e selecionar palavras que não são stopwords.      |
| Imutabilidade e funções puras    | Retornar listas sem alterar os argumentos.                                      |
| Ordenação com critério funcional | Usar a comparação do `sortBy` para ordenar as frequências de forma decrescente. |

Um exemplo de execução está no [README](../README.md).
