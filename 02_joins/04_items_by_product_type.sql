-- made by lydson
-- ==========================================================
-- Módulo 02 · JOINs
-- Exercício 2.4 · Itens vendidos por tipo de produto (JOIN por sku)
-- ==========================================================
--
-- Pergunta de negócio:
--   Quantos itens foram vendidos de cada tipo de produto?
-- ==========================================================

select
  p.type as product_type,
  count(*) as items_sold
from `jaffle_shop_raw.raw_items` as i
join `jaffle_shop_raw.raw_products` as p
  on i.sku = p.sku
group by p.type;


-- Resultado:
-- | product_type | items_sold |
-- |--------------|------------|
-- | beverage     | 70819      |
-- | jaffle       | 20081      |
--
-- Insight:
--   ~3,5 bebidas para cada jaffle. 90.900 itens em 61.948 pedidos (~1,5 item
--   por pedido). Quantidade de itens não é receita: bebidas costumam ser mais baratas.
--
-- O que aprendi:
--   - SKU = Stock Keeping Unit, o código do produto.
--   - raw_items guarda só o sku; os detalhes (tipo, nome, preço) ficam em
--     raw_products. O JOIN liga as duas pela coluna que significa a mesma coisa.
--   - Guardar só o código evita repetir dados e facilita atualizar (preço num lugar só).
