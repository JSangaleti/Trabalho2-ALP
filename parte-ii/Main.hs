import Imprime (exibirGeracao)
import JogoDaVida (proximaGeracao)
import LeEntrada (lerDaEntrada, lerTabuleiro)
import System.IO (hWaitForInput, stdin)

-- Mostra a geração atual e permite escolher
-- como o jogo deve continuar
executar :: [[Bool]] -> Int -> IO ()
executar tabuleiro geracao = do
    exibirGeracao geracao tabuleiro
    putStrLn "1 — Avançar uma geração"
    putStrLn "2 — Executar automaticamente"
    putStrLn "3 — Sair"

    opcao <- lerDaEntrada

    case opcao of
        "1" -> executar (proximaGeracao tabuleiro) (geracao + 1) -- Recursão com novos valores.

        "2" -> do
            putStrLn "Intervalo entre gerações, em milissegundos (maior que zero):"
            intervalo <- readLn

            if intervalo > 0
                then do
                    putStrLn "Pressione Enter para interromper."
                    executarContinuamente tabuleiro geracao intervalo -- Recursão entre os modos.
                else do
                    putStrLn "O intervalo deve ser maior que zero."
                    executar tabuleiro geracao -- Recursão.

        "3" -> do
            putStrLn "Geração final:"
            exibirGeracao geracao tabuleiro
            putStrLn "Até mais!"

        _ -> do
            putStrLn "Opção inválida."
            executar tabuleiro geracao -- Recursão.

-- Aguarda uma entrada durante a pausa escolhida.
-- Se o usuário pressionar Enter, volta ao menu com a geração atual.
-- Caso contrário, calcula e mostra a próxima geração.
executarContinuamente :: [[Bool]] -> Int -> Int -> IO ()
executarContinuamente tabuleiro geracao intervalo = do
    interromper <- hWaitForInput stdin intervalo

    if interromper
        then do
            _ <- lerDaEntrada
            putStrLn "Execução interrompida."
            executar tabuleiro geracao -- Recursão entre os modos.
        else do
            let novoTabuleiro = proximaGeracao tabuleiro -- Imutabilidade: preserva o anterior.
                novaGeracao = geracao + 1

            exibirGeracao novaGeracao novoTabuleiro
            executarContinuamente novoTabuleiro novaGeracao intervalo -- Recursão.

main :: IO ()
main = do
    tabuleiro <- lerTabuleiro
    executar tabuleiro 0
