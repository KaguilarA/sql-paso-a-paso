# 08. Relationships and joins

[Español](_joins.md) · [English](_joins.en.md)

[Execution guide](../../RUNNING.en.md) · [Compatibility](../../COMPATIBILITY.en.md)

## Exactly what this file teaches

Aliases, INNER JOIN, LEFT JOIN, ON, cardinality, and unmatched rows.

## Step by step

1. Review the [schema and seed data](../../setup/_schema.sql): customers and orders form a 1:N relationship.
2. Predict result rows; do not rely on order without ORDER BY.
3. Run using SQLite without installing servers:

```sh
python tools/run.py 8
```

The runner creates an in-memory SQLite database for each lesson, enables foreign keys, and discards data on exit. For other engines use a dedicated practice database and the guide commands; load the schema before each lesson.

## Code by engine

### SQL común / Common SQL

[_joins.sql](_joins.sql)

```sql
-- ES: LEFT JOIN conserva clientes sin pedidos; COUNT(o.id) no cuenta el NULL de la fila sin coincidencia.
-- EN: LEFT JOIN retains customers without orders; COUNT(o.id) excludes the NULL in an unmatched row.
SELECT c.name, COUNT(o.id) AS order_count
FROM lesson_customers c LEFT JOIN lesson_orders o ON o.customer_id = c.id
GROUP BY c.id, c.name ORDER BY c.id;
```

## Expected result

Last result set using the seed data:

```text
[["Ana", 2], ["Ben", 1], ["Cami", 0]]
```

## Practice and teach

Explain which clause transforms each part of the result. Change one value or condition, predict rows, and rerun. Compare engine variants when provided and record one observed difference.

[README](../../README.en.md)
