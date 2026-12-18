-- ES: Variante de sqlite; no ejecutar en otro motor.
-- EN: sqlite variant; do not execute on another engine.
-- ES: SQLite no ofrece CREATE FUNCTION en SQL; la función se registra desde Python.
-- EN: SQLite has no SQL CREATE FUNCTION; register the function from Python.
SELECT lesson_discount(100) AS discounted;
