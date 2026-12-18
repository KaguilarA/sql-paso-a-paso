-- ES: Variante de sqlserver; no ejecutar en otro motor.
-- EN: sqlserver variant; do not execute on another engine.
BEGIN TRANSACTION;
SAVE TRANSACTION lesson_change;
UPDATE lesson_orders SET status = 'paid' WHERE id = 2;
ROLLBACK TRANSACTION lesson_change;
COMMIT TRANSACTION;
SELECT id, status FROM lesson_orders WHERE id = 2;
