# 06. Updating and deleting

[Español](_update_delete.md) · [English](_update_delete.en.md)

[Execution guide](../../RUNNING.en.md) · [Compatibility](../../COMPATIBILITY.en.md)

## Exactly what this file teaches

UPDATE, SET, DELETE, WHERE, and reviewing scope before mutation.

## Step by step

1. Review the [schema and seed data](../../setup/_schema.sql): customers and orders form a 1:N relationship.
2. Predict result rows; do not rely on order without ORDER BY.
3. Run using SQLite without installing servers:

```sh
python tools/run.py 6
```

The runner creates an in-memory SQLite database for each lesson, enables foreign keys, and discards data on exit. For other engines use a dedicated practice database and the guide commands; load the schema before each lesson.

## Code by engine

### SQL común / Common SQL

[_update_delete.sql](_update_delete.sql)

```sql
-- ES: Primero inspeccionamos la fila objetivo; no confundas DELETE con DROP TABLE.
-- EN: Inspect the target row first; do not confuse DELETE with DROP TABLE.
SELECT id, status FROM lesson_orders WHERE id = 2;
UPDATE lesson_orders SET status = 'paid' WHERE id = 2;
DELETE FROM lesson_orders WHERE id = 3;
SELECT id, status FROM lesson_orders ORDER BY id;
```

## Expected result

Last result set using the seed data:

```text
[[1, "paid"], [2, "paid"]]
```

## Practice and teach

Explain which clause transforms each part of the result. Change one value or condition, predict rows, and rerun. Compare engine variants when provided and record one observed difference.

[README](../../README.en.md)
