-- Parte em que está todo o processamento principal
-- do trabalho, em paradigma funcional puro

module Analisador where

import Data.Char
import Data.List

-- Conta as palavras recursivamente
contarPalavras :: [String] -> Int
contarPalavras [] = 0
contarPalavras (_:cauda) = 1 + contarPalavras cauda

-- Converte letras em minúsculas e troca o restante por espaços
separarPalavras :: String -> [String]
separarPalavras = words . map (\c -> if isAlpha c then toLower c else ' ')

-- Ordena, agrupa palavras iguais e conta cada grupo
contarFrequencias :: [String] -> [(String, Int)]
contarFrequencias palavras =
    [(palavra, 1 + length outras) | palavra : outras <- group (sort palavras)]

palavrasMaisFrequentes :: [(String, Int)] -> Int -> [(String, Int)]
palavrasMaisFrequentes frequencias n =
    take n (sortBy (\(_, a) (_, b) -> compare b a) frequencias)

-- Remove as palavras pouco relevantes para a análise,
-- como artigos, preposições e conjunções
removerStopwords :: [String] -> [String]
removerStopwords palavras =
    [x | x <- palavras, x `notElem` stopwords]
    where
        stopwords = ["a", "o", "as", "os", "um", "uma", "de", "da", "do",
                    "em", "com", "para", "por", "e", "ou", "mas"]

-- Calcula a frequência relativa de cada palavra (proporção; porcentagem)
frequenciaRelativa :: [(String, Int)] -> Int -> [(String, Float)]
frequenciaRelativa [] _ = []
frequenciaRelativa ((palavra, quantidade):resto) total =
    (palavra, frequencia) : frequenciaRelativa resto total
    where
        frequencia = fromIntegral quantidade / fromIntegral total