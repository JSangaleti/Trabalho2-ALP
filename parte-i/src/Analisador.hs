module Analisador where

import Data.Char (isAlpha, toLower)
import Data.List (group, sort)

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

-- palavrasMaisFrequentes :: [(String, Int)] -> Int -> [String]

-- removerStopwords :: [String] -> String

-- Calcula a frequência; importante pela conversão de Int para Float
frequencia :: Int -> Int -> Float
frequencia _ 0 = 0
frequencia quantidade total = fromIntegral quantidade / fromIntegral total

-- Calcula a frequência relativa de cada palavra (proporção; porcentagem)
frequenciaRelativa :: [(String, Int)] -> Int -> [(String, Float)]
frequenciaRelativa [] _ = []
frequenciaRelativa ((palavra, quantidade):resto) total = (palavra, frequencia quantidade total) : frequenciaRelativa resto total