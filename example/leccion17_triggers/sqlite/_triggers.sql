-- ES: Variante de sqlite; no ejecutar en otro motor.
-- EN: sqlite variant; do not execute on another engine.
CREATE TABLE lesson_audit (order_id INTEGER, old_status VARCHAR(20), new_status VARCHAR(20));
CREATE TRIGGER lesson_status_audit AFTER UPDATE OF status ON lesson_orders
FOR EACH ROW WHEN OLD.status <> NEW.status
BEGIN
    INSERT INTO lesson_audit VALUES (NEW.id, OLD.status, NEW.status);
END;
UPDATE lesson_orders SET status = 'paid' WHERE id = 2;
SELECT order_id, old_status, new_status FROM lesson_audit;
