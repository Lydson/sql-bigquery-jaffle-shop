-- ============================================================
-- 00_basico | Exercício 0.4 – Lojas abertas em 2025
-- Dataset: jaffle_shop_raw (BigQuery sandbox)
-- Obs.: rodar com o projeto jaffle-shop ativo no BigQuery.
-- ============================================================
-- Pergunta de negócio:
--   Quais lojas abriram em 2025?
-- ============================================================


-- 1) Distribuição de lojas por ano de abertura (validação)
select
  extract(year from opened_at) as year,
  count(*) as number_stores
from `jaffle_shop_raw.raw_stores`
group by year
order by year;
-- resultado:
--   year | number_stores
--   2016 | 1
--   2017 | 1
--   2018 | 2
--   2019 | 2
-- validação: 1 + 1 + 2 + 2 = 6, igual ao count(*) de raw_stores
-- conclusão: todas as lojas abriram entre 2016 e 2019


-- 2) Teste do filtro com um ano que existe (2018)
-- Se o filtro funciona aqui, um resultado vazio em 2025 é resposta real
-- e não erro de filtro.
select
  name,
  opened_at,
  tax_rate
from `jaffle_shop_raw.raw_stores`
where
  opened_at >= '2018-01-01'
  and opened_at < '2019-01-01'
order by name;
-- resultado:
--   name          | opened_at           | tax_rate
--   Chicago       | 2018-04-29 00:00:00 | 0.0625
--   San Francisco | 2018-05-09 00:00:00 | 0.075


-- 3) Resposta: lojas abertas em 2025
-- Filtro por intervalo (>= início e < início do ano seguinte) em vez de
-- extract(year ...) no where: compara o valor direto, sem calcular o ano
-- de cada linha, e funciona bem com partições em tabelas grandes.
-- Também evita surpresa de fuso horário em TIMESTAMP (extract usa UTC).
select
  name,
  opened_at,
  tax_rate
from `jaffle_shop_raw.raw_stores`
where
  opened_at >= '2025-01-01'
  and opened_at < '2026-01-01'
order by name;
-- resultado: 0 linhas -> nenhuma loja abriu em 2025


-- ============================================================
-- O que aprendi
-- ============================================================
-- - Resultado vazio também é resposta, mas só vale depois de
--   testar o filtro com um valor que existe.
-- - Filtro de data por intervalo é mais seguro e mais barato do
--   que extract() no where.
-- - Validar a distribuição completa (soma = total da tabela) é
--   melhor do que testar ano por ano.
