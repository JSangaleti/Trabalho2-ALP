module ManipulaArquivo where

lerDeArquivo :: String -> IO String
lerDeArquivo caminho = readFile caminho