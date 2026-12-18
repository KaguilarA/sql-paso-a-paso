# 04. Filtering data

[Español](_filtering.md) · [English](_filtering.en.md)

[Execution guide](../../RUNNING.en.md) · [Compatibility](../../COMPATIBILITY.en.md)

## Exactly what this file teaches

WHERE, comparisons, AND, OR, IN, BETWEEN, and LIKE.

## Step by step

1. Review the [schema and seed data](../../setup/_schema.sql): customers and orders form a 1:N relationship.
2. Predict result rows; do not rely on order without ORDER BY.
3. Run using SQLite without installing servers:

```sh
python tools/run.py 4
```

The runner creates an in-memory SQLite database for each lesson, enables foreign keys, and discards data on exit. For other engines use a dedicated practice database and the guide commands; load the schema before each lesson.

## Code by engine

### SQL común / Common SQL

[_filtering.sql](_filtering.sql)

```sql
-- ES: WHERE filtra filas antes de agrupar; los paréntesis hacen explícita la precedencia.
-- EN: WHERE filters rows before grouping; parentheses make precedence explicit.
SELECT id, amount FROM lesson_orders
WHERE status IN ('paid', 'pending')
  AND amount BETWEEN 50 AND 120
  AND (status = 'paid' OR amount > 100)
ORDER BY id;
-- ES: LIKE usa % para una secuencia de caracteres; sensibilidad a mayúsculas depende de la colación.
-- EN: LIKE uses % for a character sequence; case sensitivity depends on collation.
SELECT name FROM lesson_customers WHERE name LIKE 'A%' ORDER BY name;
```

## Expected result

Last result set using the seed data:

```text
[["Ana"]]
```

## Practice and teach

Explain which clause transforms each part of the result. Change one value or condition, predict rows, and rerun. Compare engine variants when provided and record one observed difference.

[README](../../README.en.md)
