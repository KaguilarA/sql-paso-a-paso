-- ES: Una fila de cliente y sus pedidos se relacionan por claves, no por referencias a objetos.
-- EN: A customer row and its orders relate through keys, not object references.
SELECT c.id, c.name, SUM(o.amount) AS total
FROM lesson_customers c JOIN lesson_orders o ON o.customer_id = c.id
GROUP BY c.id, c.name ORDER BY c.id;
