-- ES: Variante de mysql; no ejecutar en otro motor.
-- EN: mysql variant; do not execute on another engine.
CREATE TABLE lesson_audit (order_id INTEGER, old_status VARCHAR(20), new_status VARCHAR(20));
DELIMITER //
CREATE TRIGGER lesson_status_audit AFTER UPDATE ON lesson_orders
FOR EACH ROW
BEGIN
    IF NOT (OLD.status <=> NEW.status) THEN
        INSERT INTO lesson_audit VALUES (NEW.id, OLD.status, NEW.status);
    END IF;
END//
DELIMITER ;
UPDATE lesson_orders SET status = 'paid' WHERE id = 2;
SELECT order_id, old_status, new_status FROM lesson_audit;
