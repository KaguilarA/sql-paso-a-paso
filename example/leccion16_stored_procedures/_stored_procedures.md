# 16. Stored procedures y alternativas

[Español](_stored_procedures.md) · [English](_stored_procedures.en.md)

[Guía de ejecución](../../GUIA_EJECUCION.md) · [Compatibilidad](../../COMPATIBILIDAD.md)

## Qué enseña exactamente este archivo

CREATE PROCEDURE, parámetros, CALL/EXEC y separación entre SQL común y rutinas del motor. SQLite no tiene procedimientos nativos.

## Paso a paso

1. Revisa el [esquema y datos iniciales](../../setup/_schema.sql): clientes y pedidos forman una relación 1:N.
2. Predice las filas de salida; no confíes en un orden si falta ORDER BY.
3. Ejecuta con SQLite, sin instalar servidores:

```sh
python tools/run.py 16
```

El ejecutor crea una base SQLite en memoria para cada lección, activa claves foráneas y descarta los datos al salir. Para otros motores usa una base dedicada de práctica y los comandos de la guía; carga el esquema antes de cada lección.

## Procedimientos: qué sí y qué no

SQL Server usa T-SQL y `EXEC`; MySQL y PostgreSQL usan `CALL` con cuerpos y sintaxis diferentes. `GO` es un separador del cliente sqlcmd, no SQL del servidor. `DELIMITER` es una instrucción del cliente mysql, no SQL estándar.

**SQLite no tiene CREATE PROCEDURE ni CALL.** La variante SQLite ejecuta una consulta parametrizada desde Python: `execute(sql, (2,))`. Esto demuestra la alternativa desde la aplicación, no emula ni crea un procedimiento almacenado. Las vistas encapsulan consultas y los triggers reaccionan a eventos; ninguno equivale a un procedimiento invocable. Los parámetros evitan concatenar entrada del usuario en SQL; los permisos y las transacciones requieren atención adicional.

Los ejemplos cambian el estado de un pedido, no confirman transacciones dentro del procedimiento. Las reglas para COMMIT dentro de procedimientos varían por motor y contexto.

## Código por motor

### sqlite

[_stored_procedures.sql](sqlite/_stored_procedures.sql)

```sql
-- ES: Variante de sqlite; no ejecutar en otro motor.
-- EN: sqlite variant; do not execute on another engine.
-- ES: Alternativa: consulta parametrizada ejecutada desde la aplicación, NO un stored procedure.
-- EN: Alternative: application-executed parameterized query, NOT a stored procedure.
UPDATE lesson_orders SET status = 'paid' WHERE id = ?;
SELECT id, status FROM lesson_orders WHERE id = 2;
```

### postgresql

[_stored_procedures.sql](postgresql/_stored_procedures.sql)

```sql
-- ES: Variante de postgresql; no ejecutar en otro motor.
-- EN: postgresql variant; do not execute on another engine.
CREATE OR REPLACE PROCEDURE lesson_mark_paid(p_order_id INTEGER)
LANGUAGE SQL AS $$ UPDATE lesson_orders SET status = 'paid' WHERE id = p_order_id $$;
CALL lesson_mark_paid(2);
SELECT id, status FROM lesson_orders WHERE id = 2;
```

### mysql

[_stored_procedures.sql](mysql/_stored_procedures.sql)

```sql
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
```

### sqlserver

[_stored_procedures.sql](sqlserver/_stored_procedures.sql)

```sql
-- ES: Variante de sqlserver; no ejecutar en otro motor.
-- EN: sqlserver variant; do not execute on another engine.
CREATE OR ALTER PROCEDURE dbo.lesson_mark_paid @order_id INTEGER
AS
BEGIN
    SET NOCOUNT ON;
    UPDATE lesson_orders SET status = 'paid' WHERE id = @order_id;
END;
GO
EXEC dbo.lesson_mark_paid @order_id = 2;
SELECT id, status FROM lesson_orders WHERE id = 2;
```

## Resultado esperado

Último conjunto de filas, con los datos iniciales:

```text
[[2, "paid"]]
```

## Practica y enseña

Explica qué cláusula transforma cada parte del resultado. Cambia un dato o condición, predice las filas y vuelve a ejecutar. Compara las variantes del motor cuando existan y registra una diferencia observada.

[README](../../README.md)
