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
