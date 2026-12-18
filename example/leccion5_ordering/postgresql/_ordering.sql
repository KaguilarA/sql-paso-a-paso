-- ES: Variante de postgresql; no ejecutar en otro motor.
-- EN: postgresql variant; do not execute on another engine.
SELECT id, amount FROM lesson_orders ORDER BY amount DESC, id LIMIT 2;
