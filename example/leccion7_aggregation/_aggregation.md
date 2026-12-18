# 07. Agrupaciones y agregados

[Español](_aggregation.md) · [English](_aggregation.en.md)

[Guía de ejecución](../../GUIA_EJECUCION.md) · [Compatibilidad](../../COMPATIBILIDAD.md)

## Qué enseña exactamente este archivo

COUNT, SUM, GROUP BY y diferencia entre WHERE y HAVING.

## Paso a paso

1. Revisa el [esquema y datos iniciales](../../setup/_schema.sql): clientes y pedidos forman una relación 1:N.
2. Predice las filas de salida; no confíes en un orden si falta ORDER BY.
3. Ejecuta con SQLite, sin instalar servidores:

```sh
python tools/run.py 7
```

El ejecutor crea una base SQLite en memoria para cada lección, activa claves foráneas y descarta los datos al salir. Para otros motores usa una base dedicada de práctica y los comandos de la guía; carga el esquema antes de cada lección.

## Código por motor

### SQL común / Common SQL

[_aggregation.sql](_aggregation.sql)

```sql
-- ES: WHERE filtra pedidos; GROUP BY forma grupos; HAVING filtra grupos agregados.
-- EN: WHERE filters orders; GROUP BY forms groups; HAVING filters aggregated groups.
SELECT customer_id, COUNT(*) AS order_count, SUM(amount) AS total
FROM lesson_orders WHERE amount > 0
GROUP BY customer_id HAVING SUM(amount) >= 100
ORDER BY customer_id;
```

## Resultado esperado

Último conjunto de filas, con los datos iniciales:

```text
[[1, 2, 200]]
```

## Practica y enseña

Explica qué cláusula transforma cada parte del resultado. Cambia un dato o condición, predice las filas y vuelve a ejecutar. Compara las variantes del motor cuando existan y registra una diferencia observada.

[README](../../README.md)
