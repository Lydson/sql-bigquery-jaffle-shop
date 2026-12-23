-- ============================================================
-- 00_basico | Exercício 0.5 – Pedidos e receita por mês
-- Dataset: jaffle_shop_raw (BigQuery sandbox)
-- Obs.: rodar com o projeto jaffle-shop ativo no BigQuery.
-- ============================================================
-- Pergunta de negócio:
--   Quantos pedidos e qual a receita total (order_total)
--   houve em cada mês?
--
-- Atenção ao dataset:
--   - order_total está em CENTAVOS (dividir por 100)
--   - ordered_at é TIMESTAMP (date_trunc com month)
-- ============================================================


-- 1) Pedidos e receita (em dólares) por mês
-- Somamos em centavos (inteiros, sem erro) e convertemos para dólares
-- DEPOIS da soma, arredondando só no final. Arredondar linha a linha
-- antes de somar acumularia erro de arredondamento em 61 mil pedidos.
select
  date_trunc(ordered_at, month) as order_month,
  count(*) as number_orders,
  round(sum(order_total) / 100, 2) as revenue_usd
from `jaffle_shop_raw.raw_orders`
group by order_month
order by order_month;
-- resultado:
--   order_month | number_orders | revenue_usd
--   2024-09-01  | 1497          | 16130.21
--   2024-10-01  | 1698          | 20586.06
--   2024-11-01  | 2262          | 25581.53
--   2024-12-01  | 2932          | 34093.98
--   2025-01-01  | 3449          | 40091.08
--   2025-02-01  | 3446          | 39242.23
--   2025-03-01  | 6181          | 67451.41
--   2025-04-01  | 6748          | 76376.39
--   2025-05-01  | 7986          | 85911.93
--   2025-06-01  | 8316          | 86755.85
--   2025-07-01  | 8044          | 85052.07
--   2025-08-01  | 9389          | 94152.63


-- 2) Validação: totais da tabela inteira e período coberto
-- Os totais abaixo precisam bater com a soma dos 12 meses da query 1:
--   soma dos pedidos mensais = 61948
--   soma da receita mensal   = 671425.37
-- first_order e last_order mostram se o primeiro/último mês é completo.
select
  count(*) as total_orders,
  round(sum(order_total) / 100, 2) as total_revenue_usd,
  min(ordered_at) as first_order,
  max(ordered_at) as last_order
from `jaffle_shop_raw.raw_orders`;
-- resultado:
--   total_orders | total_revenue_usd | first_order         | last_order
--   61948        | 671425.37         | 2024-09-01 07:01 UTC | 2025-08-31 18:46 UTC
-- validação: pedidos (61948) e receita (671425.37) batem com a soma
-- dos 12 meses da query 1.
-- período: do primeiro dia de setembro de 2024 ao último dia de agosto
-- de 2025, então os 12 meses são completos, inclusive o primeiro e o último.


-- ============================================================
-- Observações sobre os dados
-- ============================================================
-- - Período: 12 meses, de 2024-09 a 2025-08.
-- - Crescimento forte: de ~1,5 mil para ~9,4 mil pedidos/mês (6x).
-- - Salto em 2025-03: pedidos quase dobram (3446 -> 6181, +79%).
--   Todas as lojas abriram entre 2016 e 2019 (ver 04), então o salto
--   não vem de abertura de loja. Hipótese a investigar depois, com a
--   quebra por loja.
-- - Ticket médio mensal (receita / pedidos) fica entre ~US$ 10 e ~12:
--   o crescimento vem de VOLUME de pedidos, não de ticket maior.
-- - Primeiro e último mês são completos (query 2: primeiro pedido em
--   01/09/2024, último em 31/08/2025). Setembro de 2024 é pequeno por
--   ser o início da operação, não por falta de dados.


-- ============================================================
-- O que aprendi
-- ============================================================
-- - date_trunc(timestamp, month) agrupa por mês.
-- - Em group by / order by dá para usar o alias do select no
--   BigQuery, evitando repetir a expressão.
-- - Somar em centavos e converter/arredondar só no final evita
--   erro acumulado de arredondamento.
-- - Validar uma agregação: a soma das partes (meses) tem que bater
--   com o total da tabela.
-- - Erro de sintaxe "Expected end of input but got identifier": olhar
--   o fim da linha anterior (vírgula esquecida no select).
-- - Crescimento mensal precisa ser lido junto com ticket médio para
--   saber se vem de volume ou de preço.
