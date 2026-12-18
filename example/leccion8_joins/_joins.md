# 08. Relaciones y joins

[Español](_joins.md) · [English](_joins.en.md)

[Guía de ejecución](../../GUIA_EJECUCION.md) · [Compatibilidad](../../COMPATIBILIDAD.md)

## Qué enseña exactamente este archivo

Alias, INNER JOIN, LEFT JOIN, ON, cardinalidad y filas sin coincidencia.

## Paso a paso

1. Revisa el [esquema y datos iniciales](../../setup/_schema.sql): clientes y pedidos forman una relación 1:N.
2. Predice las filas de salida; no confíes en un orden si falta ORDER BY.
3. Ejecuta con SQLite, sin instalar servidores:

```sh
python tools/run.py 8
```

El ejecutor crea una base SQLite en memoria para cada lección, activa claves foráneas y descarta los datos al salir. Para otros motores usa una base dedicada de práctica y los comandos de la guía; carga el esquema antes de cada lección.

## Código por motor

### SQL común / Common SQL

[_joins.sql](_joins.sql)

```sql
-- ES: LEFT JOIN conserva clientes sin pedidos; COUNT(o.id) no cuenta el NULL de la fila sin coincidencia.
-- EN: LEFT JOIN retains customers without orders; COUNT(o.id) excludes the NULL in an unmatched row.
SELECT c.name, COUNT(o.id) AS order_count
FROM lesson_customers c LEFT JOIN lesson_orders o ON o.customer_id = c.id
GROUP BY c.id, c.name ORDER BY c.id;
```

## Resultado esperado

Último conjunto de filas, con los datos iniciales:

```text
[["Ana", 2], ["Ben", 1], ["Cami", 0]]
```

## Practica y enseña

Explica qué cláusula transforma cada parte del resultado. Cambia un dato o condición, predice las filas y vuelve a ejecutar. Compara las variantes del motor cuando existan y registra una diferencia observada.

[README](../../README.md)
