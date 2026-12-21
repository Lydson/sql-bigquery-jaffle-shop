-- made by lydson
-- ==========================================================
-- Módulo 02 · JOINs
-- Exercício 2.3 · Clientes distintos por loja (COUNT DISTINCT)
-- ==========================================================
--
-- Pergunta de negócio:
--   Quantos clientes diferentes compraram em cada loja (pelo nome da loja)?
-- ==========================================================

select
  s.name as store_name,
  count(*) as orders,
  count(distinct o.customer) as customers
from `jaffle_shop_raw.raw_orders` as o
join `jaffle_shop_raw.raw_stores` as s
  on o.store_id = s.id
group by s.name;


-- Resultado:
-- | store_name   | orders | customers |
-- |--------------|--------|-----------|
-- | Philadelphia | 39931  | 442       |
-- | Brooklyn     | 22017  | 493       |
--
-- Insight:
--   Brooklyn tem mais clientes, mas metade dos pedidos: na Philadelphia cada
--   cliente fez ~90 pedidos, no Brooklyn ~45. A receita da Philadelphia vem
--   da frequência (fidelidade), não de ter mais clientes.
--
-- O que aprendi:
--   - count(*) conta linhas (pedidos); count(distinct x) conta valores diferentes.
--   - Contagens distintas não somam entre grupos: um cliente que comprou nas
--     duas lojas aparece nas duas linhas.
