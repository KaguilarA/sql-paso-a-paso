-- ES: Variante de sqlite; no ejecutar en otro motor.
-- EN: sqlite variant; do not execute on another engine.
BEGIN;
SAVEPOINT lesson_change;
UPDATE lesson_orders SET status = 'paid' WHERE id = 2;
ROLLBACK TO lesson_change;
RELEASE lesson_change;
COMMIT;
SELECT id, status FROM lesson_orders WHERE id = 2;
