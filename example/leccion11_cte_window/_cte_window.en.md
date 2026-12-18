# 11. CTEs and window functions

[Español](_cte_window.md) · [English](_cte_window.en.md)

[Execution guide](../../RUNNING.en.md) · [Compatibility](../../COMPATIBILITY.en.md)

## Exactly what this file teaches

WITH, named queries, ROW_NUMBER, OVER, and ranking without collapsing rows.

## Step by step

1. Review the [schema and seed data](../../setup/_schema.sql): customers and orders form a 1:N relationship.
2. Predict result rows; do not rely on order without ORDER BY.
3. Run using SQLite without installing servers:

```sh
python tools/run.py 11
```

The runner creates an in-memory SQLite database for each lesson, enables foreign keys, and discards data on exit. For other engines use a dedicated practice database and the guide commands; load the schema before each lesson.

## Code by engine

### SQL común / Common SQL

[_cte_window.sql](_cte_window.sql)

```sql
-- ES: WITH nombra un resultado intermedio; no garantiza materialización ni mejor rendimiento.
-- EN: WITH names an intermediate result; it guarantees neither materialization nor better performance.
WITH ranked AS (
    SELECT id, amount, ROW_NUMBER() OVER (ORDER BY amount DESC, id) AS position
    FROM lesson_orders
)
SELECT id, amount, position FROM ranked WHERE position <= 2 ORDER BY position;
```

## Expected result

Last result set using the seed data:

```text
[[1, 120, 1], [2, 80, 2]]
```

## Practice and teach

Explain which clause transforms each part of the result. Change one value or condition, predict rows, and rerun. Compare engine variants when provided and record one observed difference.

[README](../../README.en.md)
