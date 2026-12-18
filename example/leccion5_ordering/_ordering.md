# 05. Orden y paginación

[Español](_ordering.md) · [English](_ordering.en.md)

[Guía de ejecución](../../GUIA_EJECUCION.md) · [Compatibilidad](../../COMPATIBILIDAD.md)

## Qué enseña exactamente este archivo

ORDER BY, desempate estable, LIMIT y OFFSET/FETCH según motor.

## Paso a paso

1. Revisa el [esquema y datos iniciales](../../setup/_schema.sql): clientes y pedidos forman una relación 1:N.
2. Predice las filas de salida; no confíes en un orden si falta ORDER BY.
3. Ejecuta con SQLite, sin instalar servidores:

```sh
python tools/run.py 5
```

El ejecutor crea una base SQLite en memoria para cada lección, activa claves foráneas y descarta los datos al salir. Para otros motores usa una base dedicada de práctica y los comandos de la guía; carga el esquema antes de cada lección.

## Código por motor

### sqlite

[_ordering.sql](sqlite/_ordering.sql)

```sql
-- ES: Variante de sqlite; no ejecutar en otro motor.
-- EN: sqlite variant; do not execute on another engine.
SELECT id, amount FROM lesson_orders ORDER BY amount DESC, id LIMIT 2;
```

### postgresql

[_ordering.sql](postgresql/_ordering.sql)

```sql
-- ES: Variante de postgresql; no ejecutar en otro motor.
-- EN: postgresql variant; do not execute on another engine.
SELECT id, amount FROM lesson_orders ORDER BY amount DESC, id LIMIT 2;
```

### mysql

[_ordering.sql](mysql/_ordering.sql)

```sql
-- ES: Variante de mysql; no ejecutar en otro motor.
-- EN: mysql variant; do not execute on another engine.
SELECT id, amount FROM lesson_orders ORDER BY amount DESC, id LIMIT 2;
```

### sqlserver

[_ordering.sql](sqlserver/_ordering.sql)

```sql
-- ES: Variante de sqlserver; no ejecutar en otro motor.
-- EN: sqlserver variant; do not execute on another engine.
SELECT id, amount FROM lesson_orders ORDER BY amount DESC, id OFFSET 0 ROWS FETCH NEXT 2 ROWS ONLY;
```

## Resultado esperado

Último conjunto de filas, con los datos iniciales:

```text
[[1, 120], [2, 80]]
```

## Practica y enseña

Explica qué cláusula transforma cada parte del resultado. Cambia un dato o condición, predice las filas y vuelve a ejecutar. Compara las variantes del motor cuando existan y registra una diferencia observada.

[README](../../README.md)
