# 06. Actualizar y eliminar

[Español](_update_delete.md) · [English](_update_delete.en.md)

[Guía de ejecución](../../GUIA_EJECUCION.md) · [Compatibilidad](../../COMPATIBILIDAD.md)

## Qué enseña exactamente este archivo

UPDATE, SET, DELETE, WHERE y revisar el alcance antes de mutar.

## Paso a paso

1. Revisa el [esquema y datos iniciales](../../setup/_schema.sql): clientes y pedidos forman una relación 1:N.
2. Predice las filas de salida; no confíes en un orden si falta ORDER BY.
3. Ejecuta con SQLite, sin instalar servidores:

```sh
python tools/run.py 6
```

El ejecutor crea una base SQLite en memoria para cada lección, activa claves foráneas y descarta los datos al salir. Para otros motores usa una base dedicada de práctica y los comandos de la guía; carga el esquema antes de cada lección.

## Código por motor

### SQL común / Common SQL

[_update_delete.sql](_update_delete.sql)

```sql
-- ES: Primero inspeccionamos la fila objetivo; no confundas DELETE con DROP TABLE.
-- EN: Inspect the target row first; do not confuse DELETE with DROP TABLE.
SELECT id, status FROM lesson_orders WHERE id = 2;
UPDATE lesson_orders SET status = 'paid' WHERE id = 2;
DELETE FROM lesson_orders WHERE id = 3;
SELECT id, status FROM lesson_orders ORDER BY id;
```

## Resultado esperado

Último conjunto de filas, con los datos iniciales:

```text
[[1, "paid"], [2, "paid"]]
```

## Practica y enseña

Explica qué cláusula transforma cada parte del resultado. Cambia un dato o condición, predice las filas y vuelve a ejecutar. Compara las variantes del motor cuando existan y registra una diferencia observada.

[README](../../README.md)
