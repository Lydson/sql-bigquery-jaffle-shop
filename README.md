# Prática de SQL – BigQuery - Jaffle Shop

<!-- made by lydson -->

Prática de SQL no **Google BigQuery** usando o dataset [jaffle shop da dbt](https://github.com/dbt-labs/jaffle-shop), uma rede fictícia de lanchonetes com lojas, clientes, pedidos, produtos e insumos (2024–2025).

Cada exercício parte de uma **pergunta de negócio** — do tipo que um analista de operações ou de finanças recebe no dia a dia — e é resolvido com uma query escrita por mim e depois revisada com ajuda do Claude.

## Objetivo

Construir uma base sólida de SQL focada em análise de dados e finanças, com temas que mais pesam em análises reais:

1. `CASE` e agregação condicional
2. `JOIN`s (incluindo os casos de borda do `LEFT JOIN` e duplicação de linhas)
3. Subqueries
4. CTEs
5. Window functions
6. Capstone: DRE mensal por loja e retenção de clientes

## Dataset

Dataset `jaffle_shop_raw` no BigQuery (sandbox).

| Tabela | Granularidade | Colunas principais |
|---|---|---|
| `raw_customers` | 1 linha por cliente | `id`, `name` |
| `raw_orders` | 1 linha por pedido | `id`, `customer`, `ordered_at`, `store_id`, `subtotal`, `tax_paid`, `order_total` |
| `raw_items` | 1 linha por item do pedido | `id`, `order_id`, `sku` |
| `raw_products` | 1 linha por produto | `sku`, `name`, `type`, `price` |
| `raw_stores` | 1 linha por loja | `id`, `name`, `opened_at`, `tax_rate` |
| `raw_supplies` | 1 linha por insumo **por produto** | `id`, `name`, `cost`, `perishable`, `sku` |

**Pontos de atenção:**

- 💰 Todos os valores monetários estão em **centavos (inteiros)** — divida por 100 para ter dólares. Some em centavos primeiro e converta uma vez só, no final.
- 🔑 Todos os IDs são `STRING`.
- ⚠️ `raw_supplies` tem várias linhas por `sku`, então o join com os itens multiplica linhas (fan-out).

## Estrutura

```
sql-bigquery-jaffle-shop/
├── README.md
├── 01_case/
├── 02_joins/
├── 03_subqueries/
├── 04_ctes/
├── 05_window_functions/
└── 06_capstone/
```

Cada arquivo `.sql` traz a pergunta de negócio, a query final, o resultado e o que aprendi.

## Progresso

| Módulo | Exercícios | Status |
|---|---|---|
| 01 – CASE | 5 / 5 | ✅ Concluído |
| 02 – JOINs | 3 / 5 | 🟡 Em andamento |
| 03 – Subqueries | 0 / 5 | ⚪ Não iniciado |
| 04 – CTEs | 0 / 5 | ⚪ Não iniciado |
| 05 – Window functions | 0 / 7 | ⚪ Não iniciado |
| 06 – Capstone | 0 / 1 | ⚪ Não iniciado |

## Principais aprendizados até o momento

- O `CASE` é avaliado de cima para baixo; a primeira condição verdadeira vence.
- Um alias criado no `SELECT` não pode ser usado em outra coluna do mesmo `SELECT`.
- `LIMIT` não reduz o custo no BigQuery — a cobrança é pelas colunas lidas, não pelas linhas retornadas.
- Sem `ORDER BY`, a ordem das linhas nunca é garantida.
- `COUNTIF(condição)` funciona como o CONT.SE do Sheets e, com `GROUP BY`, transforma linhas em colunas.
- Em SQL, `1000 <= x < 2500` não funciona: use `x >= 1000 AND x < 2500`.
- `SAFE_DIVIDE(a, b)` substitui `a / b` e devolve `NULL` em vez de erro quando `b = 0`.
- `WHERE` filtra linhas antes do agrupamento; `HAVING` filtra grupos depois (com `count`, `sum`...).
- O BigQuery não tem `SUMIF`: use `sum(case when ... then valor else 0 end)`, o SOMASE do SQL.
- Duas colunas que deveriam ser diferentes saindo iguais (ou um % de 100%) costuma ser erro de unidade (centavos!).
- Numa query com `GROUP BY`, toda coluna precisa estar no `GROUP BY` ou dentro de uma agregação (`sum`, `count`, `avg`...).

---

Lydson · [LinkedIn](https://linkedin.com/in/lydson) · [GitHub](https://github.com/Lydson)
