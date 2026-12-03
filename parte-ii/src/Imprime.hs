-- Serve apenas para padronizar como os resultados
-- são mostrados no terminal

module Imprime where

-- Converte as células em caracteres e imprime cada linha
exibirTabuleiro :: [[Bool]] -> IO ()
exibirTabuleiro tabuleiro =
    mapM_ (putStrLn . map (\viva -> if viva then 'o' else '.')) tabuleiro -- map, lambda, composição e ordem superior.

exibirGeracao :: Int -> [[Bool]] -> IO ()
exibirGeracao geracao tabuleiro = do
    putStrLn ("Geração: " ++ show geracao)
    exibirTabuleiro tabuleiro
    putStrLn ""
