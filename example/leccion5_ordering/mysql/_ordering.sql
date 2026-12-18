-- ES: Variante de mysql; no ejecutar en otro motor.
-- EN: mysql variant; do not execute on another engine.
SELECT id, amount FROM lesson_orders ORDER BY amount DESC, id LIMIT 2;
