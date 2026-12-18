-- ES: Variante de postgresql; no ejecutar en otro motor.
-- EN: postgresql variant; do not execute on another engine.
CREATE OR REPLACE FUNCTION lesson_discount(value DECIMAL) RETURNS DECIMAL
LANGUAGE SQL AS $$ SELECT value * 0.90 $$;
SELECT lesson_discount(100) AS discounted;
