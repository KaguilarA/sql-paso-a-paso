-- ES: NULL significa ausencia/desconocido, no cero ni cadena vacía.
-- EN: NULL means missing/unknown, not zero or an empty string.
SELECT name, COALESCE(country, 'unknown') AS country
FROM lesson_customers WHERE country IS NULL ORDER BY id;
