# 03. Inserting rows

[Español](_insert.md) · [English](_insert.en.md)

[Execution guide](../../RUNNING.en.md) · [Compatibility](../../COMPATIBILITY.en.md)

## Exactly what this file teaches

INSERT with an explicit column list, literals, and NULL.

## Step by step

1. Review the [schema and seed data](../../setup/_schema.sql): customers and orders form a 1:N relationship.
2. Predict result rows; do not rely on order without ORDER BY.
3. Run using SQLite without installing servers:

```sh
python tools/run.py 3
```

The runner creates an in-memory SQLite database for each lesson, enables foreign keys, and discards data on exit. For other engines use a dedicated practice database and the guide commands; load the schema before each lesson.

## Code by engine

### SQL común / Common SQL

[_insert.sql](_insert.sql)

```sql
-- ES: Indicamos las columnas para no depender del orden físico de la tabla.
-- EN: Name columns instead of relying on the table’s physical order.
INSERT INTO lesson_customers (id, name, country) VALUES (4, 'Dani', 'CR');
SELECT id, name FROM lesson_customers WHERE id = 4;
```

## Expected result

Last result set using the seed data:

```text
[[4, "Dani"]]
```

## Practice and teach

Explain which clause transforms each part of the result. Change one value or condition, predict rows, and rerun. Compare engine variants when provided and record one observed difference.

[README](../../README.en.md)
