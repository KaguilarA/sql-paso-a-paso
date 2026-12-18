# 14. Indexes and plans

[Español](_indexes.md) · [English](_indexes.en.md)

[Execution guide](../../RUNNING.en.md) · [Compatibility](../../COMPATIBILITY.en.md)

## Exactly what this file teaches

CREATE INDEX, write cost, selectivity, and engine-specific EXPLAIN/SHOWPLAN.

## Step by step

1. Review the [schema and seed data](../../setup/_schema.sql): customers and orders form a 1:N relationship.
2. Predict result rows; do not rely on order without ORDER BY.
3. Run using SQLite without installing servers:

```sh
python tools/run.py 14
```

The runner creates an in-memory SQLite database for each lesson, enables foreign keys, and discards data on exit. For other engines use a dedicated practice database and the guide commands; load the schema before each lesson.

With a three-row table, an optimizer may prefer a full scan. Creating an index does not demonstrate a speedup. Inspect plans using SQLite EXPLAIN QUERY PLAN, PostgreSQL/MySQL EXPLAIN, or SQL Server execution plans; syntax and metrics are not interchangeable.

## Code by engine

### SQL común / Common SQL

[_indexes.sql](_indexes.sql)

```sql
-- ES: Un índice puede acelerar búsquedas, pero ocupa espacio y cuesta mantenerlo.
-- EN: An index can accelerate lookups but uses space and costs maintenance.
CREATE INDEX lesson_orders_customer_idx ON lesson_orders(customer_id);
SELECT id FROM lesson_orders WHERE customer_id = 1 ORDER BY id;
```

## Expected result

Last result set using the seed data:

```text
[[1], [2]]
```

## Practice and teach

Explain which clause transforms each part of the result. Change one value or condition, predict rows, and rerun. Compare engine variants when provided and record one observed difference.

[README](../../README.en.md)
