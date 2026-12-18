# 12. Transactions and savepoints

[Español](_transactions.md) · [English](_transactions.en.md)

[Execution guide](../../RUNNING.en.md) · [Compatibility](../../COMPATIBILITY.en.md)

## Exactly what this file teaches

Atomicity, BEGIN/START TRANSACTION, SAVEPOINT, ROLLBACK, and COMMIT; DDL differences.

## Step by step

1. Review the [schema and seed data](../../setup/_schema.sql): customers and orders form a 1:N relationship.
2. Predict result rows; do not rely on order without ORDER BY.
3. Run using SQLite without installing servers:

```sh
python tools/run.py 12
```

The runner creates an in-memory SQLite database for each lesson, enables foreign keys, and discards data on exit. For other engines use a dedicated practice database and the guide commands; load the schema before each lesson.

The lesson rolls an UPDATE back to a savepoint, then commits the original state. Isolation and autocommit settings also matter. Do not assume transactional DDL behaves identically across engines: MySQL can implicitly commit DDL.

## Code by engine

### sqlite

[_transactions.sql](sqlite/_transactions.sql)

```sql
-- ES: Variante de sqlite; no ejecutar en otro motor.
-- EN: sqlite variant; do not execute on another engine.
BEGIN;
SAVEPOINT lesson_change;
UPDATE lesson_orders SET status = 'paid' WHERE id = 2;
ROLLBACK TO lesson_change;
RELEASE lesson_change;
COMMIT;
SELECT id, status FROM lesson_orders WHERE id = 2;
```

### postgresql

[_transactions.sql](postgresql/_transactions.sql)

```sql
-- ES: Variante de postgresql; no ejecutar en otro motor.
-- EN: postgresql variant; do not execute on another engine.
BEGIN;
SAVEPOINT lesson_change;
UPDATE lesson_orders SET status = 'paid' WHERE id = 2;
ROLLBACK TO SAVEPOINT lesson_change;
RELEASE SAVEPOINT lesson_change;
COMMIT;
SELECT id, status FROM lesson_orders WHERE id = 2;
```

### mysql

[_transactions.sql](mysql/_transactions.sql)

```sql
-- ES: Variante de mysql; no ejecutar en otro motor.
-- EN: mysql variant; do not execute on another engine.
START TRANSACTION;
SAVEPOINT lesson_change;
UPDATE lesson_orders SET status = 'paid' WHERE id = 2;
ROLLBACK TO SAVEPOINT lesson_change;
RELEASE SAVEPOINT lesson_change;
COMMIT;
SELECT id, status FROM lesson_orders WHERE id = 2;
```

### sqlserver

[_transactions.sql](sqlserver/_transactions.sql)

```sql
-- ES: Variante de sqlserver; no ejecutar en otro motor.
-- EN: sqlserver variant; do not execute on another engine.
BEGIN TRANSACTION;
SAVE TRANSACTION lesson_change;
UPDATE lesson_orders SET status = 'paid' WHERE id = 2;
ROLLBACK TRANSACTION lesson_change;
COMMIT TRANSACTION;
SELECT id, status FROM lesson_orders WHERE id = 2;
```

## Expected result

Last result set using the seed data:

```text
[[2, "pending"]]
```

## Practice and teach

Explain which clause transforms each part of the result. Change one value or condition, predict rows, and rerun. Compare engine variants when provided and record one observed difference.

[README](../../README.en.md)
