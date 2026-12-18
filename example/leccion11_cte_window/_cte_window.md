# 11. CTE y funciones de ventana

[Español](_cte_window.md) · [English](_cte_window.en.md)

[Guía de ejecución](../../GUIA_EJECUCION.md) · [Compatibilidad](../../COMPATIBILIDAD.md)

## Qué enseña exactamente este archivo

WITH, consulta con nombre, ROW_NUMBER, OVER y ranking sin agrupar filas.

## Paso a paso

1. Revisa el [esquema y datos iniciales](../../setup/_schema.sql): clientes y pedidos forman una relación 1:N.
2. Predice las filas de salida; no confíes en un orden si falta ORDER BY.
3. Ejecuta con SQLite, sin instalar servidores:

```sh
python tools/run.py 11
```

El ejecutor crea una base SQLite en memoria para cada lección, activa claves foráneas y descarta los datos al salir. Para otros motores usa una base dedicada de práctica y los comandos de la guía; carga el esquema antes de cada lección.

## Código por motor

### SQL común / Common SQL

[_cte_window.sql](_cte_window.sql)

```sql
-- ES: WITH nombra un resultado intermedio; no garantiza materialización ni mejor rendimiento.
-- EN: WITH names an intermediate result; it guarantees neither materialization nor better performance.
WITH ranked AS (
    SELECT id, amount, ROW_NUMBER() OVER (ORDER BY amount DESC, id) AS position
    FROM lesson_orders
)
SELECT id, amount, position FROM ranked WHERE position <= 2 ORDER BY position;
```

## Resultado esperado

Último conjunto de filas, con los datos iniciales:

```text
[[1, 120, 1], [2, 80, 2]]
```

## Practica y enseña

Explica qué cláusula transforma cada parte del resultado. Cambia un dato o condición, predice las filas y vuelve a ejecutar. Compara las variantes del motor cuando existan y registra una diferencia observada.

[README](../../README.md)
