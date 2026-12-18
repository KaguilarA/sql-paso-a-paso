-- ES: Variante de sqlserver; no ejecutar en otro motor.
-- EN: sqlserver variant; do not execute on another engine.
SELECT id, amount FROM lesson_orders ORDER BY amount DESC, id OFFSET 0 ROWS FETCH NEXT 2 ROWS ONLY;
