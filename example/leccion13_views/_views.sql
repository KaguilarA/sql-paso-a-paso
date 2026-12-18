DROP VIEW IF EXISTS lesson_paid_orders;
-- ES: Una vista guarda una consulta, no una copia estática de estas filas.
-- EN: A view stores a query, not a static copy of these rows.
CREATE VIEW lesson_paid_orders AS
SELECT id, customer_id, amount FROM lesson_orders WHERE status = 'paid';
SELECT id, amount FROM lesson_paid_orders ORDER BY id;
