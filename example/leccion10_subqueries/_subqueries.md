# 10. Subconsultas y EXISTS

[Español](_subqueries.md) · [English](_subqueries.en.md)

[Guía de ejecución](../../GUIA_EJECUCION.md) · [Compatibilidad](../../COMPATIBILIDAD.md)

## Qué enseña exactamente este archivo

Subconsulta correlacionada y EXISTS para comprobar relaciones sin duplicar clientes.

## Paso a paso

1. Revisa el [esquema y datos iniciales](../../setup/_schema.sql): clientes y pedidos forman una relación 1:N.
2. Predice las filas de salida; no confíes en un orden si falta ORDER BY.
3. Ejecuta con SQLite, sin instalar servidores:

```sh
python tools/run.py 10
```

El ejecutor crea una base SQLite en memoria para cada lección, activa claves foráneas y descarta los datos al salir. Para otros motores usa una base dedicada de práctica y los comandos de la guía; carga el esquema antes de cada lección.

## Código por motor

### SQL común / Common SQL

[_subqueries.sql](_subqueries.sql)

```sql
-- ES: EXISTS pregunta si existe al menos un pedido; la subconsulta usa el cliente externo.
-- EN: EXISTS asks whether at least one order exists; the subquery uses the outer customer.
SELECT c.name FROM lesson_customers c
WHERE EXISTS (SELECT 1 FROM lesson_orders o WHERE o.customer_id = c.id AND o.status = 'paid')
ORDER BY c.id;
```

## Resultado esperado

Último conjunto de filas, con los datos iniciales:

```text
[["Ana"], ["Ben"]]
```

## Practica y enseña

Explica qué cláusula transforma cada parte del resultado. Cambia un dato o condición, predice las filas y vuelve a ejecutar. Compara las variantes del motor cuando existan y registra una diferencia observada.

[README](../../README.md)
