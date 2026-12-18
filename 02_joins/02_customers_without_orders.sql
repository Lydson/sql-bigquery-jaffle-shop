-- made by lydson
-- ==========================================================
-- Módulo 02 · JOINs
-- Exercício 2.2 · Clientes sem pedidos (LEFT JOIN + IS NULL)
-- ==========================================================
--
-- Pergunta de negócio:
--   Existem clientes cadastrados que nunca fizeram um pedido? Quantos?
-- ==========================================================

select
  count(*) as customers_without_orders
from `jaffle_shop_raw.raw_customers` as c
left join `jaffle_shop_raw.raw_orders` as o
  on c.id = o.customer
where o.id is null;


-- Resultado:
-- | customers_without_orders |
-- |--------------------------|
-- | 0                        |
--
-- Insight:
--   Todo cliente cadastrado tem pelo menos um pedido (neste dataset, o cliente
--   é criado na primeira compra).
--
-- O que aprendi:
--   - LEFT JOIN mantém todas as linhas da tabela da esquerda; sem par,
--     as colunas da direita vêm NULL.
--   - LEFT JOIN + "where <coluna da direita> is null" encontra o que está
--     faltando (é a lógica de uma conciliação).
--   - O JOIN tem que ligar colunas que significam a mesma coisa:
--     c.id (cliente) = o.customer (cliente do pedido), e não o.id (pedido).
--   - Com INNER JOIN, os registros sem par somem sem aviso.
