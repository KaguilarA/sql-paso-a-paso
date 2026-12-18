# 05. Ordering and pagination

[Español](_ordering.md) · [English](_ordering.en.md)

[Execution guide](../../RUNNING.en.md) · [Compatibility](../../COMPATIBILITY.en.md)

## Exactly what this file teaches

ORDER BY, stable tie-breaking, LIMIT, and engine-specific OFFSET/FETCH.

## Step by step

1. Review the [schema and seed data](../../setup/_schema.sql): customers and orders form a 1:N relationship.
2. Predict result rows; do not rely on order without ORDER BY.
3. Run using SQLite without installing servers:

```sh
python tools/run.py 5
```

The runner creates an in-memory SQLite database for each lesson, enables foreign keys, and discards data on exit. For other engines use a dedicated practice database and the guide commands; load the schema before each lesson.

## Code by engine

### sqlite

[_ordering.sql](sqlite/_ordering.sql)

```sql
-- ES: Variante de sqlite; no ejecutar en otro motor.
-- EN: sqlite variant; do not execute on another engine.
SELECT id, amount FROM lesson_orders ORDER BY amount DESC, id LIMIT 2;
```

### postgresql

[_ordering.sql](postgresql/_ordering.sql)

```sql
-- ES: Variante de postgresql; no ejecutar en otro motor.
-- EN: postgresql variant; do not execute on another engine.
SELECT id, amount FROM lesson_orders ORDER BY amount DESC, id LIMIT 2;
```

### mysql

[_ordering.sql](mysql/_ordering.sql)

```sql
-- ES: Variante de mysql; no ejecutar en otro motor.
-- EN: mysql variant; do not execute on another engine.
SELECT id, amount FROM lesson_orders ORDER BY amount DESC, id LIMIT 2;
```

### sqlserver

[_ordering.sql](sqlserver/_ordering.sql)

```sql
-- ES: Variante de sqlserver; no ejecutar en otro motor.
-- EN: sqlserver variant; do not execute on another engine.
SELECT id, amount FROM lesson_orders ORDER BY amount DESC, id OFFSET 0 ROWS FETCH NEXT 2 ROWS ONLY;
```

## Expected result

Last result set using the seed data:

```text
[[1, 120], [2, 80]]
```

## Practice and teach

Explain which clause transforms each part of the result. Change one value or condition, predict rows, and rerun. Compare engine variants when provided and record one observed difference.

[README](../../README.en.md)
