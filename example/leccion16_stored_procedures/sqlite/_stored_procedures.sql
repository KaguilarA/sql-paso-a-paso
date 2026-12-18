-- ES: Variante de sqlite; no ejecutar en otro motor.
-- EN: sqlite variant; do not execute on another engine.
-- ES: Alternativa: consulta parametrizada ejecutada desde la aplicación, NO un stored procedure.
-- EN: Alternative: application-executed parameterized query, NOT a stored procedure.
UPDATE lesson_orders SET status = 'paid' WHERE id = ?;
SELECT id, status FROM lesson_orders WHERE id = 2;
