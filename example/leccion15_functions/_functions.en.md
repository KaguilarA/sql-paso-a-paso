# 15. SQL functions

[Español](_functions.md) · [English](_functions.en.md)

[Execution guide](../../RUNNING.en.md) · [Compatibility](../../COMPATIBILITY.en.md)

## Exactly what this file teaches

Scalar functions, parameters, return values, and user-defined-function differences.

## Step by step

1. Review the [schema and seed data](../../setup/_schema.sql): customers and orders form a 1:N relationship.
2. Predict result rows; do not rely on order without ORDER BY.
3. Run using SQLite without installing servers:

```sh
python tools/run.py 15
```

The runner creates an in-memory SQLite database for each lesson, enables foreign keys, and discards data on exit. For other engines use a dedicated practice database and the guide commands; load the schema before each lesson.

SQLite supports built-ins and application-registered functions, not SQL CREATE FUNCTION. The runner registers `lesson_discount` with `connection.create_function`. It lives in the current connection rather than as a stored SQL routine.

## Code by engine

### sqlite

[_functions.sql](sqlite/_functions.sql)

```sql
-- ES: Variante de sqlite; no ejecutar en otro motor.
-- EN: sqlite variant; do not execute on another engine.
-- ES: SQLite no ofrece CREATE FUNCTION en SQL; la función se registra desde Python.
-- EN: SQLite has no SQL CREATE FUNCTION; register the function from Python.
SELECT lesson_discount(100) AS discounted;
```

### postgresql

[_functions.sql](postgresql/_functions.sql)

```sql
-- ES: Variante de postgresql; no ejecutar en otro motor.
-- EN: postgresql variant; do not execute on another engine.
CREATE OR REPLACE FUNCTION lesson_discount(value DECIMAL) RETURNS DECIMAL
LANGUAGE SQL AS $$ SELECT value * 0.90 $$;
SELECT lesson_discount(100) AS discounted;
```

### mysql

[_functions.sql](mysql/_functions.sql)

```sql
-- ES: Variante de mysql; no ejecutar en otro motor.
-- EN: mysql variant; do not execute on another engine.
DROP FUNCTION IF EXISTS lesson_discount;
CREATE FUNCTION lesson_discount(value DECIMAL(10,2)) RETURNS DECIMAL(10,2) DETERMINISTIC
RETURN value * 0.90;
SELECT lesson_discount(100) AS discounted;
```

### sqlserver

[_functions.sql](sqlserver/_functions.sql)

```sql
-- ES: Variante de sqlserver; no ejecutar en otro motor.
-- EN: sqlserver variant; do not execute on another engine.
CREATE OR ALTER FUNCTION dbo.lesson_discount(@value DECIMAL(10,2)) RETURNS DECIMAL(10,2)
AS BEGIN RETURN @value * 0.90; END;
GO
SELECT dbo.lesson_discount(100) AS discounted;
```

## Expected result

Last result set using the seed data:

```text
[[90]]
```

## Practice and teach

Explain which clause transforms each part of the result. Change one value or condition, predict rows, and rerun. Compare engine variants when provided and record one observed difference.

[README](../../README.en.md)
