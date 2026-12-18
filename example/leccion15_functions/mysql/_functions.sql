-- ES: Variante de mysql; no ejecutar en otro motor.
-- EN: mysql variant; do not execute on another engine.
DROP FUNCTION IF EXISTS lesson_discount;
CREATE FUNCTION lesson_discount(value DECIMAL(10,2)) RETURNS DECIMAL(10,2) DETERMINISTIC
RETURN value * 0.90;
SELECT lesson_discount(100) AS discounted;
