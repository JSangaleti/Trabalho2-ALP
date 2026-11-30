# Parte 1

## Checklist

- [ ] **Leitura de texto:** permitir que o usuário informe um texto diretamente ou carregue o conteúdo de um arquivo.
- [ ] **Contagem de palavras:** identificar a quantidade total de palavras presentes no texto.
- [x] **Frequência de palavras:** contabilizar quantas vezes cada palavra aparece no texto, com `contarFrequencias`.
- [ ] **Palavras mais frequentes:** apresentar as palavras que aparecem com maior frequência, permitindo ao usuário definir quantas deseja visualizar.
- [ ] **Remoção de palavras comuns:** permitir desconsiderar palavras pouco relevantes para a análise, como artigos, preposições e conjunções (stopwords).
- [ ] **Ordenação:** apresentar os resultados ordenados por frequência ou alfabeticamente.
- [ ] **Frequência relativa:** calcular a proporção de ocorrência de cada palavra em  relação ao total de palavras consideradas na análise.

## Implementação em Haskell

O código está em `src/Analisador.hs`:

- `separarPalavras :: String -> [String]` normaliza o texto com `Text.toCaseFold`, substitui separadores por espaços usando `map` e extrai palavras com `words`.
- Letras acentuadas são preservadas. Pontuação, sublinhados e dígitos decimais separam palavras. O case folding Unicode também normaliza casos como `Straße` para `strasse`.
- `contarFrequencias :: [String] -> Map String Int` usa `foldl'` e `Map.insertWith (+)` para acumular as ocorrências em um mapa imutável.
- As duas funções são puras. A saída no terminal fica em `app/Main.hs`, separada do processamento.

Os testes em `test/Spec.hs` incluem o exemplo do enunciado, entradas vazias, pontuação, números, espaços em branco, acentos e normalização Unicode. Execute `cabal test --test-show-details=direct`.

## Conceitos funcionais

| Conceito | Aplicação concreta | Estado |
| --- | --- | --- |
| `map` | Transformar caracteres para separar palavras. | Implementado |
| Fold (`foldl'`) | Construir o mapa de ocorrências. | Implementado |
| Lambda e funções de ordem superior | Passar a função de atualização das contagens para `foldl'`. | Implementado |
| Composição (`.`) | Combinar normalização, transformação e separação. | Implementado |
| Imutabilidade e funções puras | Retornar listas e mapas sem alterar os argumentos. | Implementado |
| `filter` | Selecionar palavras que não são stopwords. | Planejado |
| Ordenação com critério funcional | Ordenar por frequência ou alfabeticamente. | Planejado |
