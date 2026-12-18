# 12. Transacciones y savepoints

[Español](_transactions.md) · [English](_transactions.en.md)

[Guía de ejecución](../../GUIA_EJECUCION.md) · [Compatibilidad](../../COMPATIBILIDAD.md)

## Qué enseña exactamente este archivo

Atomicidad, BEGIN/START TRANSACTION, SAVEPOINT, ROLLBACK y COMMIT; diferencias de DDL.

## Paso a paso

1. Revisa el [esquema y datos iniciales](../../setup/_schema.sql): clientes y pedidos forman una relación 1:N.
2. Predice las filas de salida; no confíes en un orden si falta ORDER BY.
3. Ejecuta con SQLite, sin instalar servidores:

```sh
python tools/run.py 12
```

El ejecutor crea una base SQLite en memoria para cada lección, activa claves foráneas y descarta los datos al salir. Para otros motores usa una base dedicada de práctica y los comandos de la guía; carga el esquema antes de cada lección.

La lección revierte un UPDATE hasta un savepoint y después confirma el estado original. La configuración de aislamiento y autocommit también importa. No copies un comportamiento de DDL transaccional entre motores: MySQL puede confirmar implícitamente operaciones DDL.

## Código por motor

### sqlite

[_transactions.sql](sqlite/_transactions.sql)

```sql
-- ES: Variante de sqlite; no ejecutar en otro motor.
-- EN: sqlite variant; do not execute on another engine.
BEGIN;
SAVEPOINT lesson_change;
UPDATE lesson_orders SET status = 'paid' WHERE id = 2;
ROLLBACK TO lesson_change;
RELEASE lesson_change;
COMMIT;
SELECT id, status FROM lesson_orders WHERE id = 2;
```

### postgresql

[_transactions.sql](postgresql/_transactions.sql)

```sql
-- ES: Variante de postgresql; no ejecutar en otro motor.
-- EN: postgresql variant; do not execute on another engine.
BEGIN;
SAVEPOINT lesson_change;
UPDATE lesson_orders SET status = 'paid' WHERE id = 2;
ROLLBACK TO SAVEPOINT lesson_change;
RELEASE SAVEPOINT lesson_change;
COMMIT;
SELECT id, status FROM lesson_orders WHERE id = 2;
```

### mysql

[_transactions.sql](mysql/_transactions.sql)

```sql
-- ES: Variante de mysql; no ejecutar en otro motor.
-- EN: mysql variant; do not execute on another engine.
START TRANSACTION;
SAVEPOINT lesson_change;
UPDATE lesson_orders SET status = 'paid' WHERE id = 2;
ROLLBACK TO SAVEPOINT lesson_change;
RELEASE SAVEPOINT lesson_change;
COMMIT;
SELECT id, status FROM lesson_orders WHERE id = 2;
```

### sqlserver

[_transactions.sql](sqlserver/_transactions.sql)

```sql
-- ES: Variante de sqlserver; no ejecutar en otro motor.
-- EN: sqlserver variant; do not execute on another engine.
BEGIN TRANSACTION;
SAVE TRANSACTION lesson_change;
UPDATE lesson_orders SET status = 'paid' WHERE id = 2;
ROLLBACK TRANSACTION lesson_change;
COMMIT TRANSACTION;
SELECT id, status FROM lesson_orders WHERE id = 2;
```

## Resultado esperado

Último conjunto de filas, con los datos iniciales:

```text
[[2, "pending"]]
```

## Practica y enseña

Explica qué cláusula transforma cada parte del resultado. Cambia un dato o condición, predice las filas y vuelve a ejecutar. Compara las variantes del motor cuando existan y registra una diferencia observada.

[README](../../README.md)
