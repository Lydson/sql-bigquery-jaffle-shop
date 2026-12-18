-- made by lydson
-- ==========================================================
-- Módulo 01 · CASE
-- Exercício 1.5 · % da receita vinda de pedidos de US$ 25+
-- ==========================================================
--
-- Pergunta de negócio:
--   Para cada loja, quanto da receita vem de pedidos de US$ 25 ou mais,
--   comparado com a receita total, e qual o % que isso representa?
-- ==========================================================

select
  store_id,
  round(sum(order_total) / 100, 2) as revenue_usd,
  round(sum(case when order_total >= 2500 then order_total else 0 end) / 100, 2) as revenue_25_plus_usd,
  round(safe_divide(sum(case when order_total >= 2500 then order_total else 0 end), sum(order_total)) * 100, 1) as pct_revenue_25_plus
from `jaffle-shop-517115.jaffle_shop_raw.raw_orders`
group by store_id;


-- Resultado:
-- | store_id    | revenue_usd | revenue_25_plus_usd | pct_revenue_25_plus |
-- |-------------|-------------|---------------------|---------------------|
-- | 4b6c2304... | 450969.65   | 135167.08           | 30.0                |
-- | 40e6ddd6... | 220455.72   | 53042.76            | 24.1                |
--
-- Insight:
--   Pedidos de US$ 25+ são ~8% dos pedidos da loja 4b6c2304, mas ~30% da receita.
--
-- O que aprendi:
--   - Numa query com GROUP BY, toda coluna precisa estar no GROUP BY ou dentro
--     de uma agregação (sum, count, avg...). Esqueci o sum() no numerador e deu
--     o erro "neither grouped nor aggregated".
--   - Centavos ÷ centavos dá o mesmo %: não precisa converter para dólar antes.
--   - Este exercício junta tudo do módulo: CASE, SUM com CASE, SAFE_DIVIDE e ROUND.
