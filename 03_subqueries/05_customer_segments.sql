-- made by lydson
-- ==========================================================
-- Módulo 03 · Subqueries
-- Exercício 3.5 · Segmentos de clientes (CASE + subquery no FROM)
-- ==========================================================
--
-- Pergunta de negócio:
--   Marketing quer separar os clientes pela frequência de compra:
--   Frequent (100+ pedidos), Regular (30 a 99) e Occasional (< 30).
--   Quantos clientes há em cada segmento?
-- ==========================================================

select
  case
    when orders >= 100 then 'Frequent'
    when orders >= 30 then 'Regular'
    else 'Occasional'
  end as segment,
  count(*) as customers
from (
  select
    customer,
    count(*) as orders
  from `jaffle_shop_raw.raw_orders`
  group by customer
) as per_customer
group by segment;


-- Resultado:
-- | segment    | customers |
-- |------------|-----------|
-- | Frequent   | 216       |
-- | Regular    | 458       |
-- | Occasional | 261       |
--
-- Conferência: 216 + 458 + 261 = 935 clientes.
--
-- Insight:
--   Quase metade dos clientes (49%) é Regular. Os Frequent são 23% dos
--   clientes, mas provavelmente concentram uma fatia bem maior dos pedidos.
--
-- O que aprendi:
--   - Dá para combinar CASE (Módulo 1) com subquery no FROM:
--     primeiro conta por cliente, depois classifica e agrupa.
--   - O CASE roda sobre a coluna da tabela temporária (orders).
--   - Revisar textos entre aspas: um erro de digitação vai para todo relatório.
