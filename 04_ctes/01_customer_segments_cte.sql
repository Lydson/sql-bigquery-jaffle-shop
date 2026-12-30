-- made by lydson
-- ==========================================================
-- Módulo 04 · CTEs
-- Exercício 4.1 · Segmentos de clientes reescrito com CTE
-- ==========================================================
--
-- Pergunta de negócio:
--   Mesma do 3.5: quantos clientes há em cada segmento de frequência?
-- ==========================================================

with per_customer as (
  select
    customer,
    count(*) as orders
  from `jaffle_shop_raw.raw_orders`
  group by customer
)
select
  case
    when orders >= 100 then 'Frequent'
    when orders >= 30 then 'Regular'
    else 'Occasional'
  end as segment,
  count(*) as customers
from per_customer
group by segment;


-- Resultado (igual ao 3.5):
-- | segment    | customers |
-- |------------|-----------|
-- | Frequent   | 216       |
-- | Regular    | 458       |
-- | Occasional | 261       |
--
-- O que aprendi:
--   - CTE (WITH) é uma subquery com nome, escrita no topo.
--   - A query fica em etapas, lida de cima para baixo (como uma receita).
--   - Mesmo resultado da subquery, mas mais fácil de ler e de manter.
