-- made by lydson
-- ==========================================================
-- Módulo 03 · Subqueries
-- Exercício 3.1 · Pedidos acima do ticket médio (subquery escalar)
-- ==========================================================
--
-- Pergunta de negócio:
--   Quantos pedidos têm ticket acima do valor médio dos pedidos?
-- ==========================================================

select
  count(*) as orders_above_average
from `jaffle_shop_raw.raw_orders`
where order_total > (
  select avg(order_total)
  from `jaffle_shop_raw.raw_orders`
);


-- Resultado:
-- | orders_above_average |
-- |----------------------|
-- | 16250                |
--
-- Insight:
select
    round(avg(order_total) / 100, 2) as avg_ticket_usd
  from `jaffle_shop_raw.raw_orders`;
--   Ticket médio: US$ 10,84. Só ~26% dos pedidos ficam acima da média:
--   poucos pedidos grandes puxam a média para cima.
--
-- O que aprendi:
--   - Subquery = query dentro de outra; a de dentro roda primeiro.
--   - Não dá para usar avg() direto no WHERE (WHERE filtra linha a linha);
--     a subquery calcula a média antes, como um único número.
--   - Os dois lados da comparação precisam estar na mesma unidade:
--     dividir por 100 dentro da subquery compararia centavos com dólares.
--   - Para rodar só um pedaço, a seleção precisa ser uma query completa.z
