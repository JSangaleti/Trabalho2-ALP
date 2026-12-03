import Analisador
import LeEntrada
import ManipulaArquivo
import Imprime


executar :: IO String -> IO ()
executar leitura = do
    texto <- leitura
    mostrarResultado texto
    main -- Recursão entre executar e main.

mostrarResultado :: String -> IO ()
mostrarResultado texto = do
    let palavras = separarPalavras texto
        total = contarPalavras palavras
        frequencias = contarFrequencias palavras

    let palavras_sem_stopwords = removerStopwords palavras
        total_sem_stopwords = contarPalavras palavras_sem_stopwords
        frequencias_sem_stopwords = contarFrequencias palavras_sem_stopwords

    putStrLn "!!! COM AS STOPWORDS !!!"
    putStrLn "Palavras:"
    putStrLn (unwords palavras)

    exibirQuantidade total

    putStrLn "Frequências:"
    mapM_ exibirFrequencia frequencias -- Ordem superior.

    putStrLn "Frequências relativas:"
    mapM_ exibirFrequenciaRelativa -- Ordem superior.
        (frequenciaRelativa frequencias total)

    putStrLn "!!! SEM AS STOPWORDS !!!"
    putStrLn "Palavras:"
    putStrLn (unwords palavras_sem_stopwords)

    exibirQuantidade total_sem_stopwords

    putStrLn "Frequências:"
    mapM_ exibirFrequencia frequencias_sem_stopwords -- Ordem superior.

    putStrLn "Frequências relativas:"
    mapM_ exibirFrequenciaRelativa -- Ordem superior.
        (frequenciaRelativa frequencias_sem_stopwords total_sem_stopwords)

    putStrLn "Quantas palavras mais frequentes deseja visualizar?"
    n <- readLn

    -- Apresenta as N palavras mais frequentes, onde 
    -- N é informado pelo usuário (desconsiderando as stopwords)
    putStrLn "Palavras mais frequentes:"
    mapM_ exibirFrequencia (palavrasMaisFrequentes frequencias_sem_stopwords n) -- Ordem superior.


main :: IO ()
main = do
    putStrLn "1 — Inserir texto"
    putStrLn "2 — Informar o caminho (relativo) de um arquivo de texto"
    putStrLn "3 — Sair"

    opcao <- lerDaEntrada

    case opcao of
        "1" -> do
            putStrLn "Digite o texto:"
            executar lerDaEntrada

        "2" -> do
            putStrLn "Digite o caminho relativo do arquivo:"
            caminho <- lerDaEntrada
            executar (lerDeArquivo caminho)

        "3" -> putStrLn "Até mais!"

        _ -> do
            putStrLn "Opção inválida."
            main -- Recursão.
