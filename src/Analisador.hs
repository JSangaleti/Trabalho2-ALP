module Analisador
    ( separarPalavras
    , contarFrequencias
    ) where

import Data.Char (GeneralCategory (DecimalNumber), generalCategory, isAlphaNum)
import qualified Data.List as List
import Data.Map.Strict (Map)
import qualified Data.Map.Strict as Map
import qualified Data.Text as Text

-- Função pura: composição e map normalizam o texto antes da separação.
-- Case folding Unicode preserva a normalização usada no analisador original.
separarPalavras :: String -> [String]
separarPalavras =
    words . map separarCaractere . Text.unpack . Text.toCaseFold . Text.pack
  where
    separarCaractere caractere
        | isAlphaNum caractere && generalCategory caractere /= DecimalNumber = caractere
        | otherwise = ' '

-- Fold com lambda: cada inserção produz um novo mapa, sem modificar o anterior.
contarFrequencias :: [String] -> Map String Int
contarFrequencias =
    List.foldl' (\contagens palavra -> Map.insertWith (+) palavra 1 contagens) Map.empty
