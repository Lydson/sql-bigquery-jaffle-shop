-- made by lydson
-- ==========================================================
-- Módulo 02 · JOINs
-- Exercício 2.5 · Receita e % por tipo de produto
-- ==========================================================
--
-- Pergunta de negócio:
--   As bebidas trazem mais dinheiro que os jaffles? Mostrar itens vendidos,
--   receita e % da receita por tipo de produto.
-- ==========================================================

select
  p.type as product_type,
  count(*) as items_sold,
  round(sum(p.price) / 100, 2) as revenue_usd,
  round(safe_divide(sum(p.price), sum(sum(p.price)) over ()) * 100, 1) as pct_revenue
from `jaffle_shop_raw.raw_items` as i
join `jaffle_shop_raw.raw_products` as p
  on i.sku = p.sku
group by p.type;


-- Resultado:
-- | product_type | items_sold | revenue_usd | pct_revenue |
-- |--------------|------------|-------------|-------------|
-- | beverage     | 70819      | 396567.00   | 62.2        |
-- | jaffle       | 20081      | 240877.00   | 37.8        |
--
-- Conferência:

select round(sum(subtotal) / 100, 2) from `jaffle_shop_raw.raw_orders`;

--   396.567 + 240.877 = 637.444 = sum(subtotal) de raw_orders. Bateu!
--
-- Insight:
--   Bebidas: 78% dos itens e 62% da receita (~US$ 5,60 cada).
--   Jaffles: 22% dos itens e 38% da receita (~US$ 12,00 cada).
--
-- O que aprendi:
--   - Cada linha de raw_items é 1 unidade vendida; depois do JOIN o preço se
--     repete por unidade, então sum(price) já é quantidade × preço.
--   - sum(sum(x)) over (): o sum de dentro é por grupo; o over () soma todos
--     os grupos e repete o total em cada linha (como SUM($B$2:$B$3) no Sheets).
--   - Conferir o total contra outra tabela (subtotal) valida a query.
