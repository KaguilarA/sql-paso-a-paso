-- ES: WITH nombra un resultado intermedio; no garantiza materialización ni mejor rendimiento.
-- EN: WITH names an intermediate result; it guarantees neither materialization nor better performance.
WITH ranked AS (
    SELECT id, amount, ROW_NUMBER() OVER (ORDER BY amount DESC, id) AS position
    FROM lesson_orders
)
SELECT id, amount, position FROM ranked WHERE position <= 2 ORDER BY position;
