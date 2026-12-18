# 18. Objects versus the relational model

[Español](_oop_relational.md) · [English](_oop_relational.en.md)

[Execution guide](../../RUNNING.en.md) · [Compatibility](../../COMPATIBILITY.en.md)

## Exactly what this file teaches

Identity, relationships, normalization, composition, object-relational mismatch, and ORMs. SQL does not portably implement classes.

## Step by step

1. Review the [schema and seed data](../../setup/_schema.sql): customers and orders form a 1:N relationship.
2. Predict result rows; do not rely on order without ORDER BY.
3. Run using SQLite without installing servers:

```sh
python tools/run.py 18
```

The runner creates an in-memory SQLite database for each lesson, enables foreign keys, and discards data on exit. For other engines use a dedicated practice database and the guide commands; load the schema before each lesson.

A class can contain a list of orders; the relational model uses two tables and a foreign key. Do not copy whole objects into each row or repeat customer names in all orders: separate entities and explain functional dependencies (1NF/2NF/3NF). An ORM maps queries and rows to objects; it does not eliminate joins, transactions, indexes, or the N+1 problem. The database still needs constraints even when application code has classes. SQL does not require OOP, and a table is not a class with methods.

## Code by engine

### SQL común / Common SQL

[_oop_relational.sql](_oop_relational.sql)

```sql
-- ES: Una fila de cliente y sus pedidos se relacionan por claves, no por referencias a objetos.
-- EN: A customer row and its orders relate through keys, not object references.
SELECT c.id, c.name, SUM(o.amount) AS total
FROM lesson_customers c JOIN lesson_orders o ON o.customer_id = c.id
GROUP BY c.id, c.name ORDER BY c.id;
```

## Expected result

Last result set using the seed data:

```text
[[1, "Ana", 200], [2, "Ben", 50]]
```

## Practice and teach

Explain which clause transforms each part of the result. Change one value or condition, predict rows, and rerun. Compare engine variants when provided and record one observed difference.

[README](../../README.en.md)
