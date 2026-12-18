-- ES: CREATE VIEW debe comenzar su lote en SQL Server; GO separa lotes en sqlcmd.
-- EN: CREATE VIEW must begin its batch on SQL Server; GO separates batches in sqlcmd.
DROP VIEW IF EXISTS lesson_paid_orders;
GO
CREATE VIEW lesson_paid_orders AS
SELECT id, customer_id, amount FROM lesson_orders WHERE status = 'paid';
GO
SELECT id, amount FROM lesson_paid_orders ORDER BY id;
