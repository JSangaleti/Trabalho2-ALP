module Main (main) where

import Analisador (contarFrequencias, separarPalavras)
import Control.Monad (forM_)
import qualified Data.Map.Strict as Map
import System.Exit (exitFailure)

main :: IO ()
main = do
    let exemplo = "Programação funcional utiliza funções. Funções podem ser combinadas e funções podem ser reutilizadas."
        testes =
            [ ("texto vazio", null (separarPalavras ""))
            , ("pontuação e números", null (separarPalavras "123_!? ٤٥٦"))
            , ("acentos e maiúsculas", separarPalavras "AÇÃO, funções!" == ["ação", "funções"])
            , ("espaços em branco", separarPalavras "  um\tdois\ntrês  " == ["um", "dois", "três"])
            , ("separadores entre letras", separarPalavras "abc123def_ghi-jkl" == ["abc", "def", "ghi", "jkl"])
            , ("case folding Unicode", separarPalavras "Straße STRASSE Σ σ ς" == ["strasse", "strasse", "σ", "σ", "σ"])
            , ("números Unicode não decimais", separarPalavras "abc²Ⅻ" == ["abc²ⅻ"])
            , ("contagem vazia", Map.null (contarFrequencias []))
            , ("palavras repetidas", contarFrequencias ["a", "b", "a"] == Map.fromList [("a", 2), ("b", 1)])
            , ("separação do exemplo", separarPalavras exemplo == ["programação", "funcional", "utiliza", "funções", "funções", "podem", "ser", "combinadas", "e", "funções", "podem", "ser", "reutilizadas"])
            , ("frequências do exemplo", contarFrequencias (separarPalavras exemplo) == Map.fromList [("programação", 1), ("funcional", 1), ("utiliza", 1), ("funções", 3), ("podem", 2), ("ser", 2), ("combinadas", 1), ("e", 1), ("reutilizadas", 1)])
            ]
        falhas = [nome | (nome, passou) <- testes, not passou]
    forM_ falhas (putStrLn . ("FALHOU: " ++))
    if null falhas
        then putStrLn (show (length testes) ++ " testes passaram.")
        else exitFailure
