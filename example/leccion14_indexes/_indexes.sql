-- ES: Un índice puede acelerar búsquedas, pero ocupa espacio y cuesta mantenerlo.
-- EN: An index can accelerate lookups but uses space and costs maintenance.
CREATE INDEX lesson_orders_customer_idx ON lesson_orders(customer_id);
SELECT id FROM lesson_orders WHERE customer_id = 1 ORDER BY id;
