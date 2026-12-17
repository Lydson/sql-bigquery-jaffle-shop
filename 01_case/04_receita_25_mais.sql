-- made by lydson
-- ==========================================================
-- Módulo 01 · CASE
-- Exercício 1.4 · SUM com CASE: receita de pedidos de US$ 25+
-- ==========================================================
--
-- Pergunta de negócio:
--   Para cada loja, quanto da receita vem de pedidos de US$ 25 ou mais,
--   comparado com a receita total da loja?
-- ==========================================================

select
  store_id,
  round(sum(order_total) / 100, 2) as revenue_usd,
  round(sum(case when order_total >= 2500 then order_total else 0 end) / 100, 2) as revenue_25_plus_usd
from `jaffle-shop-517115.jaffle_shop_raw.raw_orders`
group by store_id;


-- Resultado:
-- | store_id    | revenue_usd | revenue_25_plus_usd |
-- |-------------|-------------|---------------------|
-- | 4b6c2304... | 450969.65   | 135167.08           |
-- | 40e6ddd6... | 220455.72   | 53042.76            |
--
-- Conferência:
--   135.167,08 + 53.042,76 = 188.209,84 = Large + XL do exercício 1.1.
--
-- Insight:
--   Na loja 4b6c2304, ~30% da receita vem de pedidos de US$ 25+;
--   na 40e6ddd6, ~24%. Bate com o exercício 1.2 (7,9% x 5,1% dos pedidos).
--
-- O que aprendi:
--   - O BigQuery não tem SUMIF: usa-se sum(case when ... then valor else 0 end),
--     o equivalente ao SOMASE do Sheets.
--   - Primeira versão usou "order_total > 25" (25 centavos!) e as duas colunas
--     saíram iguais. Colunas idênticas ou 100% são sinal de erro de unidade.
--   - "US$ 25 ou mais" é >= 2500, não > 2500.
