# 10. Subqueries and EXISTS

[Español](_subqueries.md) · [English](_subqueries.en.md)

[Execution guide](../../RUNNING.en.md) · [Compatibility](../../COMPATIBILITY.en.md)

## Exactly what this file teaches

Correlated subqueries and EXISTS to test relationships without duplicating customers.

## Step by step

1. Review the [schema and seed data](../../setup/_schema.sql): customers and orders form a 1:N relationship.
2. Predict result rows; do not rely on order without ORDER BY.
3. Run using SQLite without installing servers:

```sh
python tools/run.py 10
```

The runner creates an in-memory SQLite database for each lesson, enables foreign keys, and discards data on exit. For other engines use a dedicated practice database and the guide commands; load the schema before each lesson.

## Code by engine

### SQL común / Common SQL

[_subqueries.sql](_subqueries.sql)

```sql
-- ES: EXISTS pregunta si existe al menos un pedido; la subconsulta usa el cliente externo.
-- EN: EXISTS asks whether at least one order exists; the subquery uses the outer customer.
SELECT c.name FROM lesson_customers c
WHERE EXISTS (SELECT 1 FROM lesson_orders o WHERE o.customer_id = c.id AND o.status = 'paid')
ORDER BY c.id;
```

## Expected result

Last result set using the seed data:

```text
[["Ana"], ["Ben"]]
```

## Practice and teach

Explain which clause transforms each part of the result. Change one value or condition, predict rows, and rerun. Compare engine variants when provided and record one observed difference.

[README](../../README.en.md)
