-- ES: Variante de postgresql; no ejecutar en otro motor.
-- EN: postgresql variant; do not execute on another engine.
CREATE TABLE lesson_audit (order_id INTEGER, old_status VARCHAR(20), new_status VARCHAR(20));
CREATE OR REPLACE FUNCTION lesson_audit_status() RETURNS TRIGGER LANGUAGE plpgsql AS $$
BEGIN
    IF OLD.status IS DISTINCT FROM NEW.status THEN
        INSERT INTO lesson_audit VALUES (NEW.id, OLD.status, NEW.status);
    END IF;
    RETURN NEW;
END $$;
CREATE TRIGGER lesson_status_audit AFTER UPDATE OF status ON lesson_orders
FOR EACH ROW EXECUTE FUNCTION lesson_audit_status();
UPDATE lesson_orders SET status = 'paid' WHERE id = 2;
SELECT order_id, old_status, new_status FROM lesson_audit;
