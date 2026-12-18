# 01. Databases and the relational model

[Español](_concepts.md) · [English](_concepts.en.md)

[Execution guide](../../RUNNING.en.md) · [Compatibility](../../COMPATIBILITY.en.md)

## Exactly what this file teaches

Database, engine, table, row, column, primary key, and a 1:N relationship.

## Step by step

1. Review the [schema and seed data](../../setup/_schema.sql): customers and orders form a 1:N relationship.
2. Predict result rows; do not rely on order without ORDER BY.
3. Run using SQLite without installing servers:

```sh
python tools/run.py 1
```

The runner creates an in-memory SQLite database for each lesson, enables foreign keys, and discards data on exit. For other engines use a dedicated practice database and the guide commands; load the schema before each lesson.

## Code by engine

### SQL común / Common SQL

[_concepts.sql](_concepts.sql)

```sql
-- ES: SELECT elige columnas; FROM identifica la tabla; ORDER BY fija el orden.
-- EN: SELECT chooses columns; FROM identifies the table; ORDER BY fixes ordering.
SELECT id, name, country FROM lesson_customers ORDER BY id;
```

## Expected result

Last result set using the seed data:

```text
[[1, "Ana", "CR"], [2, "Ben", "MX"], [3, "Cami", null]]
```

## Practice and teach

Explain which clause transforms each part of the result. Change one value or condition, predict rows, and rerun. Compare engine variants when provided and record one observed difference.

[README](../../README.en.md)
