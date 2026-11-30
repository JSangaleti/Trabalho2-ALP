# Parte 1

## Checklist

- [x] **Leitura de texto:** permitir que o usuário informe um texto diretamente ou carregue o conteúdo de um arquivo.
- [ ] **Contagem de palavras:** identificar a quantidade total de palavras presentes no texto.
- [x] **Frequência de palavras:** contabilizar quantas vezes cada palavra aparece no texto, com `contarFrequencias`.
- [ ] **Palavras mais frequentes:** apresentar as palavras que aparecem com maior frequência, permitindo ao usuário definir quantas deseja visualizar.
- [ ] **Remoção de palavras comuns:** permitir desconsiderar palavras pouco relevantes para a análise, como artigos, preposições e conjunções (stopwords).
- [x] **Ordenação:** apresentar os resultados ordenados por frequência ou alfabeticamente.
- [ ] **Frequência relativa:** calcular a proporção de ocorrência de cada palavra em  relação ao total de palavras consideradas na análise.

## Implementação em Haskell

O código está em `src/Analisador.hs`:

- `separarPalavras :: String -> [String]`: `map` converte letras em minúsculas com `toLower` e os demais caracteres em espaços. Depois, `words` separa as palavras.
- Letras acentuadas são preservadas. A conversão usa minúsculas simples: `AÇÃO` vira `ação`. Não realiza case folding completo: `Straße` vira `straße`.
- `contarFrequencias :: [String] -> [(String, Int)]`: `sort` ordena e `group` reúne palavras iguais. A list comprehension separa cada grupo em `palavra : outras` e conta `1 + length outras`.
- As duas funções são puras. A saída no terminal fica em `app/Main.hs`, separada do processamento.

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

| Conceito | Aplicação concreta | Estado |
| --- | --- | --- |
| `map` | Transformar caracteres para separar palavras. | Implementado |
| Lambda | Definir as transformações passadas a `map`. | Implementado |
| Funções de ordem superior | Usar `map`, que recebe funções como argumento. | Implementado |
| Composição (`.`) | Combinar normalização, transformação e separação. | Implementado |
| Imutabilidade e funções puras | Retornar listas sem alterar os argumentos. | Implementado |
| `filter` | Selecionar palavras que não são stopwords. | Planejado |
| Ordenação com critério funcional | Ordenar por frequência ou alfabeticamente. | Planejado |
