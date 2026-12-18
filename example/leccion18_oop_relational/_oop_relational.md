# 18. Objetos frente al modelo relacional

[Español](_oop_relational.md) · [English](_oop_relational.en.md)

[Guía de ejecución](../../GUIA_EJECUCION.md) · [Compatibilidad](../../COMPATIBILIDAD.md)

## Qué enseña exactamente este archivo

Identidad, relaciones, normalización, composición, desajuste objeto-relacional y ORM. SQL no implementa clases de forma portable.

## Paso a paso

1. Revisa el [esquema y datos iniciales](../../setup/_schema.sql): clientes y pedidos forman una relación 1:N.
2. Predice las filas de salida; no confíes en un orden si falta ORDER BY.
3. Ejecuta con SQLite, sin instalar servidores:

```sh
python tools/run.py 18
```

El ejecutor crea una base SQLite en memoria para cada lección, activa claves foráneas y descarta los datos al salir. Para otros motores usa una base dedicada de práctica y los comandos de la guía; carga el esquema antes de cada lección.

Una clase puede contener una lista de pedidos; el modelo relacional usa dos tablas y una clave foránea. No copies un objeto completo en cada fila ni repitas nombres de clientes en todos sus pedidos: separa entidades y explica dependencias funcionales (1NF/2NF/3NF). Un ORM transforma consultas y filas en objetos; no elimina joins, transacciones, índices ni el problema N+1. La base sigue necesitando restricciones aunque la aplicación tenga clases. SQL no exige OOP, y una tabla no es una clase con métodos.

## Código por motor

### SQL común / Common SQL

[_oop_relational.sql](_oop_relational.sql)

```sql
-- ES: Una fila de cliente y sus pedidos se relacionan por claves, no por referencias a objetos.
-- EN: A customer row and its orders relate through keys, not object references.
SELECT c.id, c.name, SUM(o.amount) AS total
FROM lesson_customers c JOIN lesson_orders o ON o.customer_id = c.id
GROUP BY c.id, c.name ORDER BY c.id;
```

## Resultado esperado

Último conjunto de filas, con los datos iniciales:

```text
[[1, "Ana", 200], [2, "Ben", 50]]
```

## Practica y enseña

Explica qué cláusula transforma cada parte del resultado. Cambia un dato o condición, predice las filas y vuelve a ejecutar. Compara las variantes del motor cuando existan y registra una diferencia observada.

[README](../../README.md)
