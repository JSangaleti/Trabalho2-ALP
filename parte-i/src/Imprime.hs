-- Serve apenas para padronizar a forma que é impresso o resultado

module Imprime where


exibirFrequencia :: (String, Int) -> IO ()
exibirFrequencia (palavra, frequencia) =
    putStrLn (palavra ++ ": " ++ show frequencia)

exibirQuantidade :: Int -> IO ()
exibirQuantidade quantidade =
    putStrLn ("Quantidade de palavras: " ++ show quantidade)

exibirFrequenciaRelativa :: (String, Float) -> IO ()
exibirFrequenciaRelativa (palavra, frequencia) =
    putStrLn (palavra ++ ": " ++ show frequencia)