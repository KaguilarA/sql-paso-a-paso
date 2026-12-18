-- ES: WHERE filtra filas antes de agrupar; los paréntesis hacen explícita la precedencia.
-- EN: WHERE filters rows before grouping; parentheses make precedence explicit.
SELECT id, amount FROM lesson_orders
WHERE status IN ('paid', 'pending')
  AND amount BETWEEN 50 AND 120
  AND (status = 'paid' OR amount > 100)
ORDER BY id;
-- ES: LIKE usa % para una secuencia de caracteres; sensibilidad a mayúsculas depende de la colación.
-- EN: LIKE uses % for a character sequence; case sensitivity depends on collation.
SELECT name FROM lesson_customers WHERE name LIKE 'A%' ORDER BY name;
