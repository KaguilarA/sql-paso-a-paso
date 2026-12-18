-- ES: Variante de mysql; no ejecutar en otro motor.
-- EN: mysql variant; do not execute on another engine.
DROP PROCEDURE IF EXISTS lesson_mark_paid;
DELIMITER //
CREATE PROCEDURE lesson_mark_paid(IN p_order_id INTEGER)
BEGIN
    UPDATE lesson_orders SET status = 'paid' WHERE id = p_order_id;
END//
DELIMITER ;
CALL lesson_mark_paid(2);
SELECT id, status FROM lesson_orders WHERE id = 2;
