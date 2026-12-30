-- made by lydson
-- ==========================================================
-- Módulo 03 · Subqueries
-- Exercício 3.4 · Média de pedidos por cliente (subquery no FROM)
-- ==========================================================
--
-- Pergunta de negócio:
--   Em média, quantos pedidos um cliente faz?
-- ==========================================================

select
  round(avg(orders), 1) as avg_orders_per_customer
from (
  select
    customer,
    count(*) as orders
  from `jaffle_shop_raw.raw_orders`
  group by customer
) as per_customer;


-- Resultado:
-- | avg_orders_per_customer |
-- |-------------------------|
-- | 66.3                    |
--
-- Conferência:
--   61.948 pedidos / 66,3 ≈ 935 clientes = 442 (Philadelphia) + 493 (Brooklyn)
--   do exercício 2.3. Ou seja: nenhum cliente comprou nas duas lojas.
--
-- O que aprendi:
--   - A subquery no FROM vira uma tabela temporária; o alias (per_customer)
--     é o nome dela, como se fosse "from per_customer".
--   - avg() recebe uma coluna (orders), não o nome da tabela.
--   - Serve para agregar em duas etapas: primeiro por cliente, depois a média.
