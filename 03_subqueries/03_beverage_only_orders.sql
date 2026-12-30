-- made by lydson
-- ==========================================================
-- Módulo 03 · Subqueries
-- Exercício 3.3 · Pedidos só de bebida (subquery com NOT IN)
-- ==========================================================
--
-- Pergunta de negócio:
--   Quantos pedidos são só de bebida (sem nenhum jaffle)?
--   Qual o ticket médio deles em dólares?
-- ==========================================================

select
  count(*) as drinks_only_orders,
  round(avg(order_total) / 100, 2) as avg_ticket_usd
from `jaffle_shop_raw.raw_orders`
where id not in (
  select i.order_id
  from `jaffle_shop_raw.raw_items` as i
  join `jaffle_shop_raw.raw_products` as p
    on i.sku = p.sku
  where p.type = 'jaffle'
    and i.order_id is not null
);


-- Resultado:
-- | drinks_only_orders | avg_ticket_usd |
-- |--------------------|----------------|
-- | 48189              | 6.29           |
--
-- Conferência: 48.189 + 13.759 (com jaffle) = 61.948 pedidos.
--
-- Insight:
--   Pedidos só de bebida: 78% dos pedidos, ticket médio US$ 6,29.
--   Pedidos com jaffle: ~US$ 26,77 (cerca de 4x). Oportunidade: combos.
--
-- O que aprendi:
--   - NOT IN mantém as linhas cujo valor NÃO está na lista.
--   - Armadilha: se a lista tiver um NULL, NOT IN não retorna nada.
--     Por segurança, filtrar "is not null" dentro da subquery.
--   - Nome de coluna claro: "drinks_only" e não "with_drinks".
