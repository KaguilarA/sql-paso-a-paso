-- ES: WHERE filtra pedidos; GROUP BY forma grupos; HAVING filtra grupos agregados.
-- EN: WHERE filters orders; GROUP BY forms groups; HAVING filters aggregated groups.
SELECT customer_id, COUNT(*) AS order_count, SUM(amount) AS total
FROM lesson_orders WHERE amount > 0
GROUP BY customer_id HAVING SUM(amount) >= 100
ORDER BY customer_id;
