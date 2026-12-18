-- ES: Variante de postgresql; no ejecutar en otro motor.
-- EN: postgresql variant; do not execute on another engine.
CREATE OR REPLACE PROCEDURE lesson_mark_paid(p_order_id INTEGER)
LANGUAGE SQL AS $$ UPDATE lesson_orders SET status = 'paid' WHERE id = p_order_id $$;
CALL lesson_mark_paid(2);
SELECT id, status FROM lesson_orders WHERE id = 2;
