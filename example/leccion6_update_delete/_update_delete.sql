-- ES: Primero inspeccionamos la fila objetivo; no confundas DELETE con DROP TABLE.
-- EN: Inspect the target row first; do not confuse DELETE with DROP TABLE.
SELECT id, status FROM lesson_orders WHERE id = 2;
UPDATE lesson_orders SET status = 'paid' WHERE id = 2;
DELETE FROM lesson_orders WHERE id = 3;
SELECT id, status FROM lesson_orders ORDER BY id;
