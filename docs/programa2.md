# Parte 2 — Jogo da Vida de Conway

## Estado atual

Ainda não implementado. A migração para Haskell contempla a base existente do analisador de textos. O módulo do jogo deverá ser criado em `src/JogoDaVida.hs`, mantendo o cálculo das gerações separado da interface em `IO`.

## Checklist

- [ ] Permitir definir a disposição inicial das células.
- [ ] Calcular a próxima geração pelas quatro regras de Conway.
- [ ] Exibir células vivas e mortas de forma distinta.
- [ ] Avançar uma geração por vez.
- [ ] Executar várias gerações com pausa configurável.
- [ ] Permitir interromper a execução e visualizar a geração atual.

## Diretrizes de implementação

Cada geração deve produzir uma nova grade imutável. Todas as células devem ser calculadas exclusivamente a partir da grade anterior. A entrada, a visualização e as pausas devem ficar na camada de `IO`.

Ao implementar o módulo, acrescente testes de sobrevivência, isolamento, superpopulação, reprodução e do padrão Blinker, que retorna ao estado inicial após duas gerações.
