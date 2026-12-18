# 07. Grouping and aggregates

[Español](_aggregation.md) · [English](_aggregation.en.md)

[Execution guide](../../RUNNING.en.md) · [Compatibility](../../COMPATIBILITY.en.md)

## Exactly what this file teaches

COUNT, SUM, GROUP BY, and the difference between WHERE and HAVING.

## Step by step

1. Review the [schema and seed data](../../setup/_schema.sql): customers and orders form a 1:N relationship.
2. Predict result rows; do not rely on order without ORDER BY.
3. Run using SQLite without installing servers:

```sh
python tools/run.py 7
```

The runner creates an in-memory SQLite database for each lesson, enables foreign keys, and discards data on exit. For other engines use a dedicated practice database and the guide commands; load the schema before each lesson.

## Code by engine

### SQL común / Common SQL

[_aggregation.sql](_aggregation.sql)

```sql
-- ES: WHERE filtra pedidos; GROUP BY forma grupos; HAVING filtra grupos agregados.
-- EN: WHERE filters orders; GROUP BY forms groups; HAVING filters aggregated groups.
SELECT customer_id, COUNT(*) AS order_count, SUM(amount) AS total
FROM lesson_orders WHERE amount > 0
GROUP BY customer_id HAVING SUM(amount) >= 100
ORDER BY customer_id;
```

## Expected result

Last result set using the seed data:

```text
[[1, 2, 200]]
```

## Practice and teach

Explain which clause transforms each part of the result. Change one value or condition, predict rows, and rerun. Compare engine variants when provided and record one observed difference.

[README](../../README.en.md)
