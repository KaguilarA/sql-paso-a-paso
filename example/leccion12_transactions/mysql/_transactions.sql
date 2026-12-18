-- ES: Variante de mysql; no ejecutar en otro motor.
-- EN: mysql variant; do not execute on another engine.
START TRANSACTION;
SAVEPOINT lesson_change;
UPDATE lesson_orders SET status = 'paid' WHERE id = 2;
ROLLBACK TO SAVEPOINT lesson_change;
RELEASE SAVEPOINT lesson_change;
COMMIT;
SELECT id, status FROM lesson_orders WHERE id = 2;
