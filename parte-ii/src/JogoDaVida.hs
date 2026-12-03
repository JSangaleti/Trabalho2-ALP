-- Arquivo principal em que funciona toda a lógica do
-- jogo da vida

module JogoDaVida where


-- Apenas para testes
tabuleiroInicial :: [[Bool]]
tabuleiroInicial =
    [ [False, False, False, False, False]
    , [False, False, True,  False, False]
    , [False, False, True,  False, False]
    , [False, False, True,  False, False]
    , [False, False, False, False, False]
    ]

estaViva :: [[Bool]] -> Int -> Int -> Bool
estaViva tabuleiro linha coluna
    | linha < 0 || linha >= length tabuleiro = False
    | coluna < 0 || coluna >= length (tabuleiro !! linha) = False
    | otherwise = (tabuleiro !! linha) !! coluna

-- Conta as células vizinhas em todas as direções
contarVizinhas :: [[Bool]] -> Int -> Int -> Int
contarVizinhas tabuleiro linha coluna = 
    length [(l, c) | l <- [linha-1 .. linha+1], c <- [coluna-1 .. coluna+1],
           (l, c) /= (linha, coluna), estaViva tabuleiro l c]

-- Define o estado de uma determinada célula com base na quantidade
-- de células vizinhas: se < 2 ou > 3, é morta. Se == 2 ou == 3, é viva
-- True = viva; False = morta
proximoEstado :: [[Bool]] -> Int -> Int -> Bool
proximoEstado tabuleiro linha coluna
    | estaViva tabuleiro linha coluna = vizinhas == 2 || vizinhas == 3
    | otherwise = vizinhas == 3
    where
        vizinhas = contarVizinhas tabuleiro linha coluna

-- Gera o próximo tabuleiro com base nas condições pré-determinadas
proximaGeracao :: [[Bool]] -> [[Bool]]
proximaGeracao tabuleiro =
    [[proximoEstado tabuleiro linha coluna
    | coluna <- [0 .. length (tabuleiro !! linha) - 1]]
    | linha <- [ 0 .. length tabuleiro - 1]]