-- Código responsável pela leitura das opções
-- e da configuração inicial do tabuleiro

module LeEntrada where

lerDaEntrada :: IO String
lerDaEntrada = getLine

lerTabuleiro :: IO [[Bool]]
lerTabuleiro = do
    putStrLn "Quantidade de linhas:"
    linhas <- readLn
    putStrLn "Quantidade de colunas:"
    colunas <- readLn

    if linhas > 0 && colunas > 0
        then do
            putStrLn "Digite cada linha usando o para viva e . para morta:"
            lerLinhas linhas colunas
        else do
            putStrLn "As quantidades devem ser maiores que zero."
            lerTabuleiro

-- Lê as linhas recursivamente e transforma os caracteres
-- em valores booleanos para formar o tabuleiro
lerLinhas :: Int -> Int -> IO [[Bool]]
lerLinhas 0 _ = return []
lerLinhas quantidade colunas = do
    linha <- lerDaEntrada

    if length linha == colunas && all (`elem` ".o") linha
        then do
            restante <- lerLinhas (quantidade - 1) colunas
            return (map (== 'o') linha : restante)
        else do
            putStrLn ("Use exatamente " ++ show colunas ++ " células, com o ou .")
            lerLinhas quantidade colunas
