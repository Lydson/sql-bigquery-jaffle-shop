-- ============================================================
-- 00_basico | Exercício 0.3 – Tipos de produto
-- Dataset: jaffle_shop_raw (BigQuery sandbox)
-- Obs.: rodar com o projeto jaffle-shop ativo no BigQuery.
-- ============================================================
-- Pergunta de negócio:
--   Quais tipos de produto existem e quantos produtos há em cada tipo?
-- ============================================================


-- Desempate no order by (type) para a ordem ser sempre a mesma:
-- os dois tipos têm a mesma contagem.
select
  type,
  count(*) as number_products
from `jaffle_shop_raw.raw_products`
group by type
order by
  number_products desc,
  type;
-- resultado:
--   type      | number_products
--   beverage  | 5
--   jaffle    | 5
-- validação: 5 + 5 = 10, igual ao count(*) de raw_products


-- ============================================================
-- O que aprendi
-- ============================================================
-- - Se todos os grupos de um group by têm contagem 1, a coluna
--   escolhida é quase única e não está agrupando nada
--   (agrupar por name em vez de type).
-- - Validar um agrupamento: a soma das contagens tem que bater
--   com o count(*) da tabela.
-- - order by com empate não tem ordem garantida: adicionar um
--   segundo critério (desempate).
