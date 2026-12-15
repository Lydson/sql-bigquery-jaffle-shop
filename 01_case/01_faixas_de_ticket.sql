-- made by lydson
-- ==========================================================
-- Módulo 01 · CASE
-- Exercício 1.1 · Mix de ticket
-- ==========================================================
--
-- Pergunta de negócio:
--   O time de finanças quer entender o mix de ticket.
--   Nosso faturamento vem de muitos pedidos pequenos ou de poucos pedidos grandes?
--
-- Regras (order_total está em centavos):
--   Small  = abaixo de US$ 10
--   Medium = de US$ 10 a US$ 24,99
--   Large  = de US$ 25 a US$ 49,99
--   XL     = US$ 50 ou mais
-- ==========================================================


-- Passo 1: classificar cada pedido (conferência, maiores pedidos primeiro)
select
  id,
  order_total,
  order_total / 100 as total_usd,
  case
    when order_total < 1000 then 'Small'
    when order_total < 2500 then 'Medium'
    when order_total < 5000 then 'Large'
    else 'XL'
  end as ticket_band
from `jaffle-shop-517115.jaffle_shop_raw.raw_orders`
order by order_total desc
limit 20;


-- Passo 2: tabela resumo por faixa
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
order by min(order_total);


-- Resultado:
-- | ticket_band | orders | revenue_usd | avg_ticket_usd |
-- |-------------|--------|-------------|----------------|
-- | Small       | 45004  | 263738.08   | 5.86           |
-- | Medium      | 12678  | 219477.45   | 17.31          |
-- | Large       | 3050   | 103867.72   | 34.05          |
-- | XL          | 1216   | 84342.12    | 69.36          |
--
-- Insight:
--   Pedidos Small são ~73% dos pedidos, mas só ~39% do faturamento.
--   Large + XL são ~7% dos pedidos, mas ~28% do faturamento.
--   O volume vem dos tickets pequenos; os tickets grandes pesam bem mais do que o tamanho sugere.
--
-- O que aprendi:
--   - O CASE testa as condições de cima para baixo; a primeira verdadeira vence,
--     então "< 2500" depois de "< 1000" já significa "entre 10 e 25 dólares".
--   - Use o número redondo da próxima faixa como limite (< 2500, e não < 2499).
--   - Compare em centavos (inteiros): é exato e evita uma divisão por linha.
--   - Some os centavos primeiro e divida por 100 só uma vez, no final.
--   - Um alias criado no SELECT não pode ser usado no mesmo SELECT,
--     mas o BigQuery permite usá-lo no GROUP BY.
--   - ORDER BY MIN(order_total) ordena as faixas de forma lógica sem precisar de outro CASE.
