-- ============================================================
-- 00_basico | Exercício 0.1 – Exploração das tabelas
-- Dataset: jaffle_shop_raw (BigQuery sandbox)
-- Obs.: rodar com o projeto jaffle-shop ativo no BigQuery.
-- ============================================================
-- Pergunta de negócio:
--   Qual é o tamanho de cada tabela e os dados de pedidos
--   têm uma chave (id) confiável?
--
-- Atenção ao dataset:
--   - valores monetários em CENTAVOS (inteiros)
--   - todos os IDs são STRING
-- ============================================================


-- 1) Quantos pedidos existem?
select
  count(*) as total_orders
from `jaffle_shop_raw.raw_orders`;
-- resultado: 61948


-- 2) Algum id de pedido é nulo?
-- count(coluna) ignora NULL; count(*) conta todas as linhas.
select
  count(id) as total_ids
from `jaffle_shop_raw.raw_orders`;
-- resultado: 61948 -> igual ao count(*), logo nenhum id é nulo


-- 3) Algum id de pedido está duplicado?
select
  count(distinct id) as total_distinct_ids
from `jaffle_shop_raw.raw_orders`;
-- resultado: 61948 -> igual ao total de linhas, logo cada id é único
-- (id não nulo + único = serve como chave primária)


-- 4) Quantos clientes?
select
  count(*) as total_customers
from `jaffle_shop_raw.raw_customers`;
-- resultado: 935


-- 5) Quantos itens de pedido?
select
  count(*) as total_items
from `jaffle_shop_raw.raw_items`;
-- resultado: 90900


-- 6) Quantos produtos?
select
  count(*) as total_products
from `jaffle_shop_raw.raw_products`;
-- resultado: 10


-- 7) Quantas lojas?
select
  count(*) as total_stores
from `jaffle_shop_raw.raw_stores`;
-- resultado: 6


-- 8) Quantas linhas de insumos (supplies)?
-- raw_supplies tem 1 linha por insumo POR produto.
select
  count(*) as total_supplies
from `jaffle_shop_raw.raw_supplies`;
-- resultado: 65


-- 9) Contagem de todas as tabelas de uma vez (metadado)
-- __TABLES__ é um atalho legado do BigQuery: lê o metadado do dataset
-- sem processar bytes. Sem order by a ordem não é garantida.
select
  table_id,
  row_count
from `jaffle_shop_raw.__TABLES__`
order by row_count desc;
-- resultado:
--   raw_items       90900
--   raw_orders      61948
--   raw_customers     935
--   raw_supplies       65
--   raw_products       10
--   raw_stores          6


-- ============================================================
-- O que aprendi
-- ============================================================
-- - count(*) conta linhas; count(coluna) ignora NULL;
--   count(distinct coluna) conta valores únicos.
--   Para validar uma chave: não nula E única.
-- - Granularidade importa:
--     90900 itens / 61948 pedidos ≈ 1,47 itens por pedido
--     65 supplies / 10 produtos   = 6,5 insumos por produto
--   Ao juntar tabelas de granularidades diferentes, as linhas
--   se multiplicam (fan-out). O join pedido -> item -> supply
--   é o mais perigoso do dataset.
-- - __TABLES__ dá a contagem de linhas de todo o dataset
--   sem custo de bytes processados, mas é metadado, não
--   uma contagem ao vivo.
-- - Sem order by, a ordem das linhas nunca é garantida.
