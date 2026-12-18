# 02. Types and constraints

[Español](_types_constraints.md) · [English](_types_constraints.en.md)

[Execution guide](../../RUNNING.en.md) · [Compatibility](../../COMPATIBILITY.en.md)

## Exactly what this file teaches

INTEGER, VARCHAR, DECIMAL, PRIMARY KEY, UNIQUE, NOT NULL, CHECK, and FOREIGN KEY; SQLite typing limitations.

## Step by step

1. Review the [schema and seed data](../../setup/_schema.sql): customers and orders form a 1:N relationship.
2. Predict result rows; do not rely on order without ORDER BY.
3. Run using SQLite without installing servers:

```sh
python tools/run.py 2
```

The runner creates an in-memory SQLite database for each lesson, enables foreign keys, and discards data on exit. For other engines use a dedicated practice database and the guide commands; load the schema before each lesson.

SQLite uses type affinity: VARCHAR(40) does not itself enforce 40 characters, and DECIMAL does not guarantee fixed decimal precision. Use explicit CHECK constraints, STRICT tables where appropriate, or domain validation; do not assume identical guarantees across engines.

## Code by engine

### SQL común / Common SQL

[_types_constraints.sql](_types_constraints.sql)

```sql
-- ES: Este ejemplo adicional no altera clientes ni pedidos.
-- EN: This extra example does not change customers or orders.
DROP TABLE IF EXISTS lesson_tags;
CREATE TABLE lesson_tags (
    id INTEGER PRIMARY KEY,
    name VARCHAR(40) NOT NULL UNIQUE,
    priority INTEGER NOT NULL CHECK (priority BETWEEN 1 AND 3)
);
INSERT INTO lesson_tags (id, name, priority) VALUES (1, 'learning', 2);
SELECT id, name, priority FROM lesson_tags;
```

## Expected result

Last result set using the seed data:

```text
[[1, "learning", 2]]
```

## Practice and teach

Explain which clause transforms each part of the result. Change one value or condition, predict rows, and rerun. Compare engine variants when provided and record one observed difference.

[README](../../README.en.md)
