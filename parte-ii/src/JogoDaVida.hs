-- Arquivo principal em que funciona toda a lógica do
-- jogo da vida
-- Funções puras: resultados dependem apenas dos argumentos.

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

-- Consulta uma célula. As posições fora do tabuleiro
-- são consideradas mortas.
estaViva :: [[Bool]] -> Int -> Int -> Bool
estaViva tabuleiro linha coluna
    | linha < 0 || linha >= length tabuleiro = False
    | coluna < 0 || coluna >= length (tabuleiro !! linha) = False
    | otherwise = (tabuleiro !! linha) !! coluna

-- Conta as células vizinhas em todas as direções,
-- sem incluir a própria célula na contagem
contarVizinhas :: [[Bool]] -> Int -> Int -> Int
contarVizinhas tabuleiro linha coluna =
    length [(l, c) | l <- [linha - 1 .. linha + 1], -- List comprehension.
        c <- [coluna - 1 .. coluna + 1],
        (l, c) /= (linha, coluna), estaViva tabuleiro l c]

-- Uma célula viva sobrevive com duas ou três vizinhas vivas.
-- Uma célula morta nasce apenas se tiver três vizinhas vivas.
-- True = viva; False = morta
proximoEstado :: [[Bool]] -> Int -> Int -> Bool
proximoEstado tabuleiro linha coluna
    | estaViva tabuleiro linha coluna = vizinhas == 2 || vizinhas == 3
    | otherwise = vizinhas == 3
    where
        vizinhas = contarVizinhas tabuleiro linha coluna

-- Gera uma nova lista, calculando todas as células
-- apenas com os valores do tabuleiro anterior
proximaGeracao :: [[Bool]] -> [[Bool]]
proximaGeracao tabuleiro = -- Imutabilidade: cria um novo tabuleiro.
    [ [proximoEstado tabuleiro linha coluna -- List comprehensions.
        | coluna <- [0 .. length (tabuleiro !! linha) - 1]]
    | linha <- [0 .. length tabuleiro - 1]
    ]
