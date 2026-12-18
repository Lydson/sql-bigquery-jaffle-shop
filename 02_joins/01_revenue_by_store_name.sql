-- made by lydson
-- ==========================================================
-- Módulo 02 · JOINs
-- Exercício 2.1 · Receita por loja com o nome da loja (INNER JOIN)
-- ==========================================================
--
-- Pergunta de negócio:
--   Mostrar a receita total por loja, com o nome da loja em vez do ID.
-- ==========================================================

select
  s.name as store_name,
  round(sum(o.order_total) / 100, 2) as revenue_usd
from `jaffle_shop_raw.raw_orders` as o
join `jaffle_shop_raw.raw_stores` as s
  on o.store_id = s.id
group by s.name;


-- Resultado:
-- | store_name   | revenue_usd |
-- |--------------|-------------|
-- | Philadelphia | 450969.65   |
-- | Brooklyn     | 220455.72   |
--
-- Conferência: mesmos totais do exercício 1.4 (por store_id).
--
-- O que aprendi:
--   - JOIN liga duas tabelas por uma coluna em comum, como o PROCV do Sheets.
--   - orders.store_id corresponde a stores.id (nomes diferentes, mesmo valor).
--   - Apelidos (o, s) deixam claro de qual tabela vem cada coluna.
--   - JOIN sozinho = INNER JOIN: só mantém linhas que têm par nas duas tabelas.
