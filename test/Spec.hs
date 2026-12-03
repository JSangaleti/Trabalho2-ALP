import JogoDaVida (contarVizinhas, estaViva, proximaGeracao,
    proximoEstado, tabuleiroInicial)
import System.Exit (exitFailure)

-- Mostra o nome de cada caso e encerra se algum resultado
-- for diferente do esperado
verificar :: String -> Bool -> IO ()
verificar nome resultado =
    if resultado
        then putStrLn ("OK — " ++ nome)
        else do
            putStrLn ("FALHOU — " ++ nome)
            exitFailure

-- Permite escrever os exemplos no mesmo formato do enunciado
tabuleiro :: [String] -> [[Bool]]
tabuleiro = map (map (== 'o'))

main :: IO ()
main = do
    let isolada = tabuleiro ["...", ".o.", "..."]
        umaVizinha = tabuleiro ["o..", ".o.", "..."]
        duasVizinhas = tabuleiro ["o..", ".o.", "..o"]
        tresVizinhas = tabuleiro ["oo.", ".o.", "..o"]
        superpopulacao = tabuleiro ["ooo", ".o.", ".o."]
        reproducao = tabuleiro ["oo.", "...", "..o"]
        mortaComDuas = tabuleiro ["o..", "...", "..o"]
        bloco = tabuleiro ["....", ".oo.", ".oo.", "...."]
        blinkerHorizontal = tabuleiro [".....", ".....", ".ooo.", ".....", "....."]

    verificar "Tabuleiro vazio" (proximaGeracao [] == [])
    verificar "Posições fora do tabuleiro são mortas"
        (not (estaViva tabuleiroInicial (-1) 2)
        && not (estaViva tabuleiroInicial 5 2)
        && not (estaViva tabuleiroInicial 2 (-1))
        && not (estaViva tabuleiroInicial 2 5))
    verificar "A própria célula não é sua vizinha"
        (contarVizinhas isolada 1 1 == 0)
    verificar "Contagem inclui as diagonais"
        (contarVizinhas duasVizinhas 1 1 == 2)
    verificar "Contagem no canto do tabuleiro"
        (contarVizinhas (tabuleiro ["oo", "oo"]) 0 0 == 3)
    verificar "Morte sem vizinhas" (not (proximoEstado isolada 1 1))
    verificar "Morte com uma vizinha" (not (proximoEstado umaVizinha 1 1))
    verificar "Sobrevivência com duas vizinhas" (proximoEstado duasVizinhas 1 1)
    verificar "Sobrevivência com três vizinhas" (proximoEstado tresVizinhas 1 1)
    verificar "Morte por superpopulação" (not (proximoEstado superpopulacao 1 1))
    verificar "Reprodução com três vizinhas" (proximoEstado reproducao 1 1)
    verificar "Célula morta com duas vizinhas continua morta"
        (not (proximoEstado mortaComDuas 1 1))
    verificar "Bloco permanece estável" (proximaGeracao bloco == bloco)
    verificar "Blinker após uma geração"
        (proximaGeracao tabuleiroInicial == blinkerHorizontal)
    verificar "Blinker retorna ao início após duas gerações"
        (proximaGeracao (proximaGeracao tabuleiroInicial) == tabuleiroInicial)

    putStrLn "Todos os testes passaram."
