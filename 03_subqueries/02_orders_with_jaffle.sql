-- made by lydson
-- ==========================================================
-- Módulo 03 · Subqueries
-- Exercício 3.2 · Pedidos com pelo menos um jaffle (subquery com IN)
-- ==========================================================
--
-- Pergunta de negócio:
--   Quantos pedidos contêm pelo menos um jaffle?
-- ==========================================================

select
  count(*) as orders_with_jaffle
from `jaffle_shop_raw.raw_orders`
where id in (
  select i.order_id
  from `jaffle_shop_raw.raw_items` as i
  join `jaffle_shop_raw.raw_products` as p
    on i.sku = p.sku
  where p.type = 'jaffle'
);


-- Resultado:
-- | orders_with_jaffle |
-- |--------------------|
-- | 13759              |
--
-- Insight:
--   22% dos pedidos têm jaffle (~1,5 jaffle por pedido desses);
--   a maioria dos pedidos é só bebida.
--
-- O que aprendi:
--   - raw_orders não sabe o que tem dentro do pedido; o caminho é
--     orders.id -> items.order_id -> items.sku -> products.sku (type).
--   - Subquery com IN: "o id deste pedido está na lista?" Conta cada pedido 1 vez.
--   - Juntar orders + items + products e usar count(*) contaria o pedido uma vez
--     por jaffle (fan-out): daria 20.081 em vez de 13.759.
--   - count(distinct o.id) no JOIN também resolveria.
