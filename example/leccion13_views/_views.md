# 13. Vistas

[Español](_views.md) · [English](_views.en.md)

[Guía de ejecución](../../GUIA_EJECUCION.md) · [Compatibilidad](../../COMPATIBILIDAD.md)

## Qué enseña exactamente este archivo

CREATE VIEW, consulta reutilizable, ausencia de almacenamiento materializado y límites de actualización.

## Paso a paso

1. Revisa el [esquema y datos iniciales](../../setup/_schema.sql): clientes y pedidos forman una relación 1:N.
2. Predice las filas de salida; no confíes en un orden si falta ORDER BY.
3. Ejecuta con SQLite, sin instalar servidores:

```sh
python tools/run.py 13
```

El ejecutor crea una base SQLite en memoria para cada lección, activa claves foráneas y descarta los datos al salir. Para otros motores usa una base dedicada de práctica y los comandos de la guía; carga el esquema antes de cada lección.

## Código por motor

### SQL común / Common SQL

[_views.sql](_views.sql)

```sql
DROP VIEW IF EXISTS lesson_paid_orders;
-- ES: Una vista guarda una consulta, no una copia estática de estas filas.
-- EN: A view stores a query, not a static copy of these rows.
CREATE VIEW lesson_paid_orders AS
SELECT id, customer_id, amount FROM lesson_orders WHERE status = 'paid';
SELECT id, amount FROM lesson_paid_orders ORDER BY id;
```

## Resultado esperado

Último conjunto de filas, con los datos iniciales:

```text
[[1, 120], [3, 50]]
```

## Practica y enseña

Explica qué cláusula transforma cada parte del resultado. Cambia un dato o condición, predice las filas y vuelve a ejecutar. Compara las variantes del motor cuando existan y registra una diferencia observada.

[README](../../README.md)

### SQL Server

[sqlserver/_views.sql](sqlserver/_views.sql)

```sql
-- ES: CREATE VIEW debe comenzar su lote en SQL Server; GO separa lotes en sqlcmd.
-- EN: CREATE VIEW must begin its batch on SQL Server; GO separates batches in sqlcmd.
DROP VIEW IF EXISTS lesson_paid_orders;
GO
CREATE VIEW lesson_paid_orders AS
SELECT id, customer_id, amount FROM lesson_orders WHERE status = 'paid';
GO
SELECT id, amount FROM lesson_paid_orders ORDER BY id;
```
