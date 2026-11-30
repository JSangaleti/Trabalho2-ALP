import Analisador
import LeEntrada
import ManipulaArquivo
import Imprime

main :: IO ()
main = do
    putStrLn "1 — Inserir texto"
    putStrLn "2 — Informar o caminho (relativo) de um arquivo de texto"
    putStrLn "3 — Sair"

    opcao <- lerDaEntrada

    case opcao of
        "1" -> do
            putStrLn "Digite o texto:"
            texto <- lerDaEntrada
            mostrarResultado texto
            main

        "2" -> do
            putStrLn "Digite o caminho relativo do arquivo:"
            caminho <- lerDaEntrada
            texto <- lerDeArquivo caminho
            mostrarResultado texto
            main

        "3" -> putStrLn "Até mais!"

        _ -> do
            putStrLn "Opção inválida."
            main

mostrarResultado :: String -> IO ()
mostrarResultado texto = do
    let palavras = separarPalavras texto
    putStrLn "Palavras:"
    putStrLn (unwords palavras)
    putStrLn "Frequências:"
    mapM_ exibirFrequencia (contarFrequencias palavras)