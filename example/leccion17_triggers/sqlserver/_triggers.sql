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
