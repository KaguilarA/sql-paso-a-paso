-- ES: EXISTS pregunta si existe al menos un pedido; la subconsulta usa el cliente externo.
-- EN: EXISTS asks whether at least one order exists; the subquery uses the outer customer.
SELECT c.name FROM lesson_customers c
WHERE EXISTS (SELECT 1 FROM lesson_orders o WHERE o.customer_id = c.id AND o.status = 'paid')
ORDER BY c.id;
