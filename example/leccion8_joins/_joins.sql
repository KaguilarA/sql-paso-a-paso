-- ES: LEFT JOIN conserva clientes sin pedidos; COUNT(o.id) no cuenta el NULL de la fila sin coincidencia.
-- EN: LEFT JOIN retains customers without orders; COUNT(o.id) excludes the NULL in an unmatched row.
SELECT c.name, COUNT(o.id) AS order_count
FROM lesson_customers c LEFT JOIN lesson_orders o ON o.customer_id = c.id
GROUP BY c.id, c.name ORDER BY c.id;
