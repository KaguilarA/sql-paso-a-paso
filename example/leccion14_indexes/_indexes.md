# 14. Índices y planes

[Español](_indexes.md) · [English](_indexes.en.md)

[Guía de ejecución](../../GUIA_EJECUCION.md) · [Compatibilidad](../../COMPATIBILIDAD.md)

## Qué enseña exactamente este archivo

CREATE INDEX, coste de escritura, selectividad y EXPLAIN/SHOWPLAN según motor.

## Paso a paso

1. Revisa el [esquema y datos iniciales](../../setup/_schema.sql): clientes y pedidos forman una relación 1:N.
2. Predice las filas de salida; no confíes en un orden si falta ORDER BY.
3. Ejecuta con SQLite, sin instalar servidores:

```sh
python tools/run.py 14
```

El ejecutor crea una base SQLite en memoria para cada lección, activa claves foráneas y descarta los datos al salir. Para otros motores usa una base dedicada de práctica y los comandos de la guía; carga el esquema antes de cada lección.

En una tabla de tres filas el optimizador puede preferir un recorrido completo. Crear un índice no demuestra una mejora. Para examinar planes usa EXPLAIN QUERY PLAN en SQLite, EXPLAIN en PostgreSQL/MySQL o el plan de ejecución de SQL Server; su sintaxis y métricas no son intercambiables.

## Código por motor

### SQL común / Common SQL

[_indexes.sql](_indexes.sql)

```sql
-- ES: Un índice puede acelerar búsquedas, pero ocupa espacio y cuesta mantenerlo.
-- EN: An index can accelerate lookups but uses space and costs maintenance.
CREATE INDEX lesson_orders_customer_idx ON lesson_orders(customer_id);
SELECT id FROM lesson_orders WHERE customer_id = 1 ORDER BY id;
```

## Resultado esperado

Último conjunto de filas, con los datos iniciales:

```text
[[1], [2]]
```

## Practica y enseña

Explica qué cláusula transforma cada parte del resultado. Cambia un dato o condición, predice las filas y vuelve a ejecutar. Compara las variantes del motor cuando existan y registra una diferencia observada.

[README](../../README.md)
