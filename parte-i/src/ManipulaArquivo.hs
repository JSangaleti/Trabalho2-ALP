-- Código responsável por carregar o arquivo de texto

module ManipulaArquivo where


lerDeArquivo :: String -> IO String
lerDeArquivo caminho = readFile caminho