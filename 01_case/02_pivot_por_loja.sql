-- made by lydson
-- ==========================================================
-- Módulo 01 · CASE
-- Exercício 1.2 · Pivot por loja (agregação condicional)
-- ==========================================================
--
-- Pergunta de negócio:
--   O time de operações quer comparar as lojas.
--   Para cada store_id em raw_orders, mostrar quantos pedidos caem em cada
--   faixa de ticket (small, medium, large, xl), lado a lado em colunas,
--   e o % de pedidos de US$ 25 ou mais.
--
-- Faixas (order_total está em centavos):
--   small  = abaixo de 1000
--   medium = 1000 a 2499
--   large  = 2500 a 4999
--   xl     = 5000 ou mais
-- ==========================================================

SELECT
  store_id,
  COUNT(*) AS total_orders,
  COUNTIF(order_total < 1000) AS small,
  COUNTIF(order_total >= 1000 AND order_total < 2500) AS medium,
  COUNTIF(order_total >= 2500 AND order_total < 5000) AS large,
  COUNTIF(order_total >= 5000) AS xl,
  ROUND(SAFE_DIVIDE(COUNTIF(order_total >= 2500), COUNT(*)) * 100, 1) AS pct_25_plus
FROM `jaffle_shop_raw.raw_orders`
GROUP BY store_id
ORDER BY pct_25_plus DESC;


-- Resultado:
-- | store_id    | total_orders | small | medium | large | xl  | pct_25_plus |
-- |-------------|--------------|-------|--------|-------|-----|-------------|
-- | 4b6c2304... | 39931        | 28150 | 8645   | 2298  | 838 | 7.9         |
-- | 40e6ddd6... | 22017        | 16854 | 4033   | 752   | 378 | 5.1         |
--
-- Conferência: small + medium + large + xl = total_orders nas duas lojas.
--
-- Insight:
--   A loja 4b6c2304 tem ~64% de todos os pedidos e também a maior fatia
--   de tickets grandes (7,9% contra 5,1%). Como o % é uma proporção, a
--   comparação é justa mesmo com volumes diferentes.
--
-- O que aprendi:
--   - COUNTIF(condição) funciona como o CONT.SE do Sheets e, com GROUP BY,
--     transforma linhas em colunas (um "pivot" sem tabela dinâmica).
--   - Em SQL, "1000 <= x < 2500" não funciona: use "x >= 1000 AND x < 2500".
--   - Fora de um CASE não existe "primeira condição vence", então cada
--     coluna precisa do intervalo completo.
--   - large + xl = pedidos >= 2500, então dá para usar um único COUNTIF
--     em vez de somar aliases (que não existem no mesmo SELECT).
--   - SAFE_DIVIDE(a, b) substitui a / b e devolve NULL em vez de erro se b = 0.
--   - ORDER BY pode usar o alias, porque roda depois do SELECT.
