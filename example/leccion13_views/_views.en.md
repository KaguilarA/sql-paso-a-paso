# 13. Views

[Español](_views.md) · [English](_views.en.md)

[Execution guide](../../RUNNING.en.md) · [Compatibility](../../COMPATIBILITY.en.md)

## Exactly what this file teaches

CREATE VIEW, reusable queries, no materialized storage, and update limitations.

## Step by step

1. Review the [schema and seed data](../../setup/_schema.sql): customers and orders form a 1:N relationship.
2. Predict result rows; do not rely on order without ORDER BY.
3. Run using SQLite without installing servers:

```sh
python tools/run.py 13
```

The runner creates an in-memory SQLite database for each lesson, enables foreign keys, and discards data on exit. For other engines use a dedicated practice database and the guide commands; load the schema before each lesson.

## Code by engine

### SQL común / Common SQL

[_views.sql](_views.sql)

```sql
DROP VIEW IF EXISTS lesson_paid_orders;
-- ES: Una vista guarda una consulta, no una copia estática de estas filas.
-- EN: A view stores a query, not a static copy of these rows.
CREATE VIEW lesson_paid_orders AS
SELECT id, customer_id, amount FROM lesson_orders WHERE status = 'paid';
SELECT id, amount FROM lesson_paid_orders ORDER BY id;
```

## Expected result

Last result set using the seed data:

```text
[[1, 120], [3, 50]]
```

## Practice and teach

Explain which clause transforms each part of the result. Change one value or condition, predict rows, and rerun. Compare engine variants when provided and record one observed difference.

[README](../../README.en.md)

### SQL Server

[sqlserver/_views.sql](sqlserver/_views.sql)

```sql
-- ES: CREATE VIEW debe comenzar su lote en SQL Server; GO separa lotes en sqlcmd.
-- EN: CREATE VIEW must begin its batch on SQL Server; GO separates batches in sqlcmd.
DROP VIEW IF EXISTS lesson_paid_orders;
GO
CREATE VIEW lesson_paid_orders AS
SELECT id, customer_id, amount FROM lesson_orders WHERE status = 'paid';
GO
SELECT id, amount FROM lesson_paid_orders ORDER BY id;
```
