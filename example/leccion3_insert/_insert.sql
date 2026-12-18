-- ES: Indicamos las columnas para no depender del orden físico de la tabla.
-- EN: Name columns instead of relying on the table’s physical order.
INSERT INTO lesson_customers (id, name, country) VALUES (4, 'Dani', 'CR');
SELECT id, name FROM lesson_customers WHERE id = 4;
