-- ============================================================
-- 00_basico | Exercício 0.2 – Maiores pedidos
-- Dataset: jaffle_shop_raw (BigQuery sandbox)
-- Obs.: rodar com o projeto jaffle-shop ativo no BigQuery.
-- ============================================================
-- Pergunta de negócio:
--   Quais são os 5 pedidos de maior valor, em dólares?
--
-- Atenção ao dataset:
--   - valores monetários em CENTAVOS (dividir por 100)
--   - ordered_at é TIMESTAMP; ids são STRING
-- ============================================================


-- 1) Qual coluna representa o "valor do pedido"?
-- Hipótese: order_total = subtotal + tax_paid.
-- Em vez de olhar linhas, contamos as EXCEÇÕES na tabela inteira.

-- 1a) Quantos pedidos violam order_total = subtotal + tax_paid?
select
  count(*) as violating_orders
from `jaffle_shop_raw.raw_orders`
where order_total != (subtotal + tax_paid);
-- resultado: ___ (preencher; esperado 0)

-- 1b) Quantos pedidos têm algum dos 3 valores nulo?
-- Importante: se houvesse NULL, a comparação da 1a daria NULL (não false)
-- e o where descartaria a linha sem avisar. Por isso esta checagem existe.
select
  count(*) as orders_with_nulls
from `jaffle_shop_raw.raw_orders`
where
  order_total is null
  or subtotal is null
  or tax_paid is null;
-- resultado: ___ (preencher; esperado 0)

-- Conclusão: com 1a = 0 e 1b = 0, order_total é o valor total do pedido
-- (subtotal + imposto), e é a coluna usada abaixo.


-- 2) Os 5 pedidos de maior valor, em dólares
select
  id,
  round(order_total / 100, 2) as order_usd
from `jaffle_shop_raw.raw_orders`
order by order_usd desc
limit 5;
-- valores esperados no topo: 104.94, 103.88, 102.81, 102.81, 101.76
-- ATENÇÃO: o 5º lugar tem empate (ver query 3). O pedido exibido
-- com 101.76 é escolhido sem critério entre 3 pedidos.


-- 3) Há empate na fronteira do top 5?
-- Agrupamos por valor e contamos quantos pedidos têm cada valor.
select
  count(*) as orders_count,
  round(order_total / 100, 2) as order_usd
from `jaffle_shop_raw.raw_orders`
group by order_total
order by order_total desc
limit 4;
-- resultado:
--   orders_count | order_usd
--              1 | 104.94
--              1 | 103.88
--              2 | 102.81
--              3 | 101.76
-- Pedidos acumulados: 1, 2, 4, 7. O 5º pedido cai dentro do grupo de
-- 101.76 (posições 5, 6 e 7), então o LIMIT 5 deixa 2 pedidos de fora.
-- Solução definitiva: dense_rank() (módulo de window functions).


-- ============================================================
-- O que aprendi
-- ============================================================
-- - Validar uma hipótese = contar as exceções na tabela toda
--   (where + count(*)), não olhar uma página de resultado.
-- - Comparações com NULL retornam NULL, não false. O where descarta
--   NULL em silêncio, então é preciso checar nulos separadamente.
-- - Alias definido no select não pode ser criado nem usado no where.
-- - Para contar nulos de uma coluna também vale:
--   count(*) - count(coluna).
-- - LIMIT N corta no meio de empates e a escolha é arbitrária.
--   Para detectar: group by valor + count(*).
-- - Alias descritivo (orders_count) vale mais que f0_ ou total_orders.
