# 09. NULL and three-valued logic

[Español](_nulls.md) · [English](_nulls.en.md)

[Execution guide](../../RUNNING.en.md) · [Compatibility](../../COMPATIBILITY.en.md)

## Exactly what this file teaches

IS NULL, IS NOT NULL, COALESCE, and why = NULL does not test absence.

## Step by step

1. Review the [schema and seed data](../../setup/_schema.sql): customers and orders form a 1:N relationship.
2. Predict result rows; do not rely on order without ORDER BY.
3. Run using SQLite without installing servers:

```sh
python tools/run.py 9
```

The runner creates an in-memory SQLite database for each lesson, enables foreign keys, and discards data on exit. For other engines use a dedicated practice database and the guide commands; load the schema before each lesson.

## Code by engine

### SQL común / Common SQL

[_nulls.sql](_nulls.sql)

```sql
-- ES: NULL significa ausencia/desconocido, no cero ni cadena vacía.
-- EN: NULL means missing/unknown, not zero or an empty string.
SELECT name, COALESCE(country, 'unknown') AS country
FROM lesson_customers WHERE country IS NULL ORDER BY id;
```

## Expected result

Last result set using the seed data:

```text
[["Cami", "unknown"]]
```

## Practice and teach

Explain which clause transforms each part of the result. Change one value or condition, predict rows, and rerun. Compare engine variants when provided and record one observed difference.

[README](../../README.en.md)
