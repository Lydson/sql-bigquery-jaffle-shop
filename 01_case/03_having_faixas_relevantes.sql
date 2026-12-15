-- made by lydson
-- ==========================================================
-- Módulo 01 · CASE
-- Exercício 1.3 · HAVING: faixas relevantes
-- ==========================================================
--
-- Pergunta de negócio:
--   O time de finanças só quer ver as faixas de ticket relevantes,
--   ou seja, com mais de 5.000 pedidos.
-- ==========================================================

select
  case
    when order_total < 1000 then 'Small'
    when order_total < 2500 then 'Medium'
    when order_total < 5000 then 'Large'
    else 'XL'
  end as ticket_band,
  count(*) as orders,
  round(sum(order_total) / 100, 2) as revenue_usd,
  round(avg(order_total) / 100, 2) as avg_ticket_usd
from `jaffle-shop-517115.jaffle_shop_raw.raw_orders`
group by ticket_band
having count(*) > 5000
order by min(order_total);


-- Resultado:
-- | ticket_band | orders | revenue_usd | avg_ticket_usd |
-- |-------------|--------|-------------|----------------|
-- | Small       | 45004  | 263738.08   | 5.86           |
-- | Medium      | 12678  | 219477.45   | 17.31          |
--
-- Large (3.050) e XL (1.216) ficaram de fora por terem menos de 5.000 pedidos.
--
-- O que aprendi:
--   - WHERE filtra linhas antes do agrupamento; HAVING filtra grupos depois.
--   - HAVING normalmente usa uma agregação: count, sum, avg...
--   - HAVING não muda colunas: só remove linhas (grupos) do resultado.
--   - "having ticket_band > 5000" dá erro: compara texto ('Small') com número.
--   - BigQuery aceita alias no HAVING, mas o PostgreSQL não;
--     count(*) funciona em qualquer banco.
