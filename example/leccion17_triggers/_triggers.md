# 17. Triggers y auditoría

[Español](_triggers.md) · [English](_triggers.en.md)

[Guía de ejecución](../../GUIA_EJECUCION.md) · [Compatibilidad](../../COMPATIBILIDAD.md)

## Qué enseña exactamente este archivo

Eventos, AFTER UPDATE, NEW/OLD frente a inserted/deleted, y disparadores por fila o sentencia.

## Paso a paso

1. Revisa el [esquema y datos iniciales](../../setup/_schema.sql): clientes y pedidos forman una relación 1:N.
2. Predice las filas de salida; no confíes en un orden si falta ORDER BY.
3. Ejecuta con SQLite, sin instalar servidores:

```sh
python tools/run.py 17
```

El ejecutor crea una base SQLite en memoria para cada lección, activa claves foráneas y descarta los datos al salir. Para otros motores usa una base dedicada de práctica y los comandos de la guía; carga el esquema antes de cada lección.

SQL Server dispara una vez por sentencia y expone conjuntos inserted/deleted: el trigger debe soportar varias filas. Los otros ejemplos son por fila. El trigger registra cambios de status no nulo; no depende del orden de eventos. Evita usar triggers para ocultar flujos de negocio difíciles de descubrir.

## Código por motor

### sqlite

[_triggers.sql](sqlite/_triggers.sql)

```sql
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
```

### postgresql

[_triggers.sql](postgresql/_triggers.sql)

```sql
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
```

### mysql

[_triggers.sql](mysql/_triggers.sql)

```sql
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
```

### sqlserver

[_triggers.sql](sqlserver/_triggers.sql)

```sql
-- ES: Variante de sqlserver; no ejecutar en otro motor.
-- EN: sqlserver variant; do not execute on another engine.
CREATE TABLE lesson_audit (order_id INTEGER, old_status VARCHAR(20), new_status VARCHAR(20));
GO
CREATE OR ALTER TRIGGER dbo.lesson_status_audit ON dbo.lesson_orders AFTER UPDATE
AS
BEGIN
    SET NOCOUNT ON;
    INSERT INTO lesson_audit (order_id, old_status, new_status)
    SELECT i.id, d.status, i.status FROM inserted i JOIN deleted d ON d.id = i.id
    WHERE i.status <> d.status;
END;
GO
UPDATE lesson_orders SET status = 'paid' WHERE id = 2;
SELECT order_id, old_status, new_status FROM lesson_audit;
```

## Resultado esperado

Último conjunto de filas, con los datos iniciales:

```text
[[2, "pending", "paid"]]
```

## Practica y enseña

Explica qué cláusula transforma cada parte del resultado. Cambia un dato o condición, predice las filas y vuelve a ejecutar. Compara las variantes del motor cuando existan y registra una diferencia observada.

[README](../../README.md)
