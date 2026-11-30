module Imprime where

exibirFrequencia :: (String, Int) -> IO ()
exibirFrequencia (palavra, frequencia) =
    putStrLn (palavra ++ ": " ++ show frequencia)

