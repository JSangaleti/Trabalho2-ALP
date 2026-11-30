module Main (main) where

import Analisador (contarFrequencias, separarPalavras)
import qualified Data.Map.Strict as Map

main :: IO ()
main = do
    let exemplo = "Programação funcional utiliza funções. Funções podem ser combinadas e funções podem ser reutilizadas."
        palavras = separarPalavras exemplo
    -- Os efeitos de entrada/saída ficam separados das funções puras.
    putStrLn "Palavras:"
    putStrLn (unwords palavras)
    putStrLn "Frequências:"
    mapM_ exibirFrequencia (Map.toAscList (contarFrequencias palavras))

exibirFrequencia :: (String, Int) -> IO ()
exibirFrequencia (palavra, frequencia) =
    putStrLn (palavra ++ ": " ++ show frequencia)
