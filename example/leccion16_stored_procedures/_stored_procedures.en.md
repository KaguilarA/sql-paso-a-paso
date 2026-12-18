# 16. Stored procedures and alternatives

[Español](_stored_procedures.md) · [English](_stored_procedures.en.md)

[Execution guide](../../RUNNING.en.md) · [Compatibility](../../COMPATIBILITY.en.md)

## Exactly what this file teaches

CREATE PROCEDURE, parameters, CALL/EXEC, and separating common SQL from engine routines. SQLite has no native procedures.

## Step by step

1. Review the [schema and seed data](../../setup/_schema.sql): customers and orders form a 1:N relationship.
2. Predict result rows; do not rely on order without ORDER BY.
3. Run using SQLite without installing servers:

```sh
python tools/run.py 16
```

The runner creates an in-memory SQLite database for each lesson, enables foreign keys, and discards data on exit. For other engines use a dedicated practice database and the guide commands; load the schema before each lesson.

## Procedures: supported and unsupported features

SQL Server uses T-SQL and `EXEC`; MySQL and PostgreSQL use `CALL` with different bodies and syntax. `GO` is a sqlcmd client separator, not server SQL. `DELIMITER` is a mysql client command, not standard SQL.

**SQLite has no CREATE PROCEDURE or CALL.** Its variant executes a parameterized query from Python using `execute(sql, (2,))`. This demonstrates an application alternative, not an emulated or real stored procedure. Views encapsulate queries and triggers react to events; neither is an invocable procedure. Parameters avoid concatenating user input into SQL; permissions and transactions still require attention.

Examples change an order’s status without committing inside the procedure. Rules for COMMIT inside procedures vary by engine and calling context.

## Code by engine

### sqlite

[_stored_procedures.sql](sqlite/_stored_procedures.sql)

```sql
-- ES: Variante de sqlite; no ejecutar en otro motor.
-- EN: sqlite variant; do not execute on another engine.
-- ES: Alternativa: consulta parametrizada ejecutada desde la aplicación, NO un stored procedure.
-- EN: Alternative: application-executed parameterized query, NOT a stored procedure.
UPDATE lesson_orders SET status = 'paid' WHERE id = ?;
SELECT id, status FROM lesson_orders WHERE id = 2;
```

### postgresql

[_stored_procedures.sql](postgresql/_stored_procedures.sql)

```sql
-- ES: Variante de postgresql; no ejecutar en otro motor.
-- EN: postgresql variant; do not execute on another engine.
CREATE OR REPLACE PROCEDURE lesson_mark_paid(p_order_id INTEGER)
LANGUAGE SQL AS $$ UPDATE lesson_orders SET status = 'paid' WHERE id = p_order_id $$;
CALL lesson_mark_paid(2);
SELECT id, status FROM lesson_orders WHERE id = 2;
```

### mysql

[_stored_procedures.sql](mysql/_stored_procedures.sql)

```sql
-- ES: Variante de mysql; no ejecutar en otro motor.
-- EN: mysql variant; do not execute on another engine.
DROP PROCEDURE IF EXISTS lesson_mark_paid;
DELIMITER //
CREATE PROCEDURE lesson_mark_paid(IN p_order_id INTEGER)
BEGIN
    UPDATE lesson_orders SET status = 'paid' WHERE id = p_order_id;
END//
DELIMITER ;
CALL lesson_mark_paid(2);
SELECT id, status FROM lesson_orders WHERE id = 2;
```

### sqlserver

[_stored_procedures.sql](sqlserver/_stored_procedures.sql)

```sql
-- ES: Variante de sqlserver; no ejecutar en otro motor.
-- EN: sqlserver variant; do not execute on another engine.
CREATE OR ALTER PROCEDURE dbo.lesson_mark_paid @order_id INTEGER
AS
BEGIN
    SET NOCOUNT ON;
    UPDATE lesson_orders SET status = 'paid' WHERE id = @order_id;
END;
GO
EXEC dbo.lesson_mark_paid @order_id = 2;
SELECT id, status FROM lesson_orders WHERE id = 2;
```

## Expected result

Last result set using the seed data:

```text
[[2, "paid"]]
```

## Practice and teach

Explain which clause transforms each part of the result. Change one value or condition, predict rows, and rerun. Compare engine variants when provided and record one observed difference.

[README](../../README.en.md)
