# 17. Triggers and auditing

[Español](_triggers.md) · [English](_triggers.en.md)

[Execution guide](../../RUNNING.en.md) · [Compatibility](../../COMPATIBILITY.en.md)

## Exactly what this file teaches

Events, AFTER UPDATE, NEW/OLD versus inserted/deleted, and row- versus statement-level triggers.

## Step by step

1. Review the [schema and seed data](../../setup/_schema.sql): customers and orders form a 1:N relationship.
2. Predict result rows; do not rely on order without ORDER BY.
3. Run using SQLite without installing servers:

```sh
python tools/run.py 17
```

The runner creates an in-memory SQLite database for each lesson, enables foreign keys, and discards data on exit. For other engines use a dedicated practice database and the guide commands; load the schema before each lesson.

SQL Server fires once per statement and exposes inserted/deleted sets: the trigger must handle multiple rows. The other examples are row-level. This trigger records changes to non-null status; it does not rely on event ordering. Avoid hiding hard-to-discover business workflows in triggers.

## Code by engine

### sqlite

[_triggers.sql](sqlite/_triggers.sql)

```sql
-- ES: Variante de sqlite; no ejecutar en otro motor.
-- EN: sqlite variant; do not execute on another engine.
CREATE TABLE lesson_audit (order_id INTEGER, old_status VARCHAR(20), new_status VARCHAR(20));
CREATE TRIGGER lesson_status_audit AFTER UPDATE OF status ON lesson_orders
FOR EACH ROW WHEN OLD.status <> NEW.status
BEGIN
    INSERT INTO lesson_audit VALUES (NEW.id, OLD.status, NEW.status);
END;
UPDATE lesson_orders SET status = 'paid' WHERE id = 2;
SELECT order_id, old_status, new_status FROM lesson_audit;
```

### postgresql

[_triggers.sql](postgresql/_triggers.sql)

```sql
-- ES: Variante de postgresql; no ejecutar en otro motor.
-- EN: postgresql variant; do not execute on another engine.
CREATE TABLE lesson_audit (order_id INTEGER, old_status VARCHAR(20), new_status VARCHAR(20));
CREATE OR REPLACE FUNCTION lesson_audit_status() RETURNS TRIGGER LANGUAGE plpgsql AS $$
BEGIN
    IF OLD.status IS DISTINCT FROM NEW.status THEN
        INSERT INTO lesson_audit VALUES (NEW.id, OLD.status, NEW.status);
    END IF;
    RETURN NEW;
END $$;
CREATE TRIGGER lesson_status_audit AFTER UPDATE OF status ON lesson_orders
FOR EACH ROW EXECUTE FUNCTION lesson_audit_status();
UPDATE lesson_orders SET status = 'paid' WHERE id = 2;
SELECT order_id, old_status, new_status FROM lesson_audit;
```

### mysql

[_triggers.sql](mysql/_triggers.sql)

```sql
-- ES: Variante de mysql; no ejecutar en otro motor.
-- EN: mysql variant; do not execute on another engine.
CREATE TABLE lesson_audit (order_id INTEGER, old_status VARCHAR(20), new_status VARCHAR(20));
DELIMITER //
CREATE TRIGGER lesson_status_audit AFTER UPDATE ON lesson_orders
FOR EACH ROW
BEGIN
    IF NOT (OLD.status <=> NEW.status) THEN
        INSERT INTO lesson_audit VALUES (NEW.id, OLD.status, NEW.status);
    END IF;
END//
DELIMITER ;
UPDATE lesson_orders SET status = 'paid' WHERE id = 2;
SELECT order_id, old_status, new_status FROM lesson_audit;
```

### sqlserver

[_triggers.sql](sqlserver/_triggers.sql)

```sql
-- ES: Variante de sqlserver; no ejecutar en otro motor.
-- EN: sqlserver variant; do not execute on another engine.
CREATE TABLE lesson_audit (order_id INTEGER, old_status VARCHAR(20), new_status VARCHAR(20));
GO
CREATE OR ALTER TRIGGER dbo.lesson_status_audit ON dbo.lesson_orders AFTER UPDATE
AS
BEGIN
    SET NOCOUNT ON;
    INSERT INTO lesson_audit (order_id, old_status, new_status)
    SELECT i.id, d.status, i.status FROM inserted i JOIN deleted d ON d.id = i.id
    WHERE i.status <> d.status;
END;
GO
UPDATE lesson_orders SET status = 'paid' WHERE id = 2;
SELECT order_id, old_status, new_status FROM lesson_audit;
```

## Expected result

Last result set using the seed data:

```text
[[2, "pending", "paid"]]
```

## Practice and teach

Explain which clause transforms each part of the result. Change one value or condition, predict rows, and rerun. Compare engine variants when provided and record one observed difference.

[README](../../README.en.md)
