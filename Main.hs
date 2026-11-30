import Analisador
import LeEntrada
import ManipulaArquivo
import Imprime

main :: IO ()
main = do
    let exemplo = "Programação funcional utiliza funções. Funções podem ser combinadas e funções podem ser reutilizadas."
        palavras = separarPalavras exemplo
    putStrLn "Palavras:"
    putStrLn (unwords palavras)
    putStrLn "Frequências:"
    mapM_ exibirFrequencia (contarFrequencias palavras)
