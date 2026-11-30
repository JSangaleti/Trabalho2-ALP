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
