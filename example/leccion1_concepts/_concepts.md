# 01. Bases de datos y modelo relacional

[Español](_concepts.md) · [English](_concepts.en.md)

[Guía de ejecución](../../GUIA_EJECUCION.md) · [Compatibilidad](../../COMPATIBILIDAD.md)

## Qué enseña exactamente este archivo

Base de datos, motor, tabla, fila, columna, clave primaria y relación 1:N.

## Paso a paso

1. Revisa el [esquema y datos iniciales](../../setup/_schema.sql): clientes y pedidos forman una relación 1:N.
2. Predice las filas de salida; no confíes en un orden si falta ORDER BY.
3. Ejecuta con SQLite, sin instalar servidores:

```sh
python tools/run.py 1
```

El ejecutor crea una base SQLite en memoria para cada lección, activa claves foráneas y descarta los datos al salir. Para otros motores usa una base dedicada de práctica y los comandos de la guía; carga el esquema antes de cada lección.

## Código por motor

### SQL común / Common SQL

[_concepts.sql](_concepts.sql)

```sql
-- ES: SELECT elige columnas; FROM identifica la tabla; ORDER BY fija el orden.
-- EN: SELECT chooses columns; FROM identifies the table; ORDER BY fixes ordering.
SELECT id, name, country FROM lesson_customers ORDER BY id;
```

## Resultado esperado

Último conjunto de filas, con los datos iniciales:

```text
[[1, "Ana", "CR"], [2, "Ben", "MX"], [3, "Cami", null]]
```

## Practica y enseña

Explica qué cláusula transforma cada parte del resultado. Cambia un dato o condición, predice las filas y vuelve a ejecutar. Compara las variantes del motor cuando existan y registra una diferencia observada.

[README](../../README.md)
