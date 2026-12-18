# 15. Funciones SQL

[Español](_functions.md) · [English](_functions.en.md)

[Guía de ejecución](../../GUIA_EJECUCION.md) · [Compatibilidad](../../COMPATIBILIDAD.md)

## Qué enseña exactamente este archivo

Funciones escalares, parámetros, retorno y diferencias de funciones definidas por el usuario.

## Paso a paso

1. Revisa el [esquema y datos iniciales](../../setup/_schema.sql): clientes y pedidos forman una relación 1:N.
2. Predice las filas de salida; no confíes en un orden si falta ORDER BY.
3. Ejecuta con SQLite, sin instalar servidores:

```sh
python tools/run.py 15
```

El ejecutor crea una base SQLite en memoria para cada lección, activa claves foráneas y descarta los datos al salir. Para otros motores usa una base dedicada de práctica y los comandos de la guía; carga el esquema antes de cada lección.

SQLite admite funciones incorporadas y funciones registradas por la aplicación; no CREATE FUNCTION en SQL. El ejecutor registra `lesson_discount` con `connection.create_function`. Esta función vive en la conexión actual, no queda almacenada como rutina SQL.

## Código por motor

### sqlite

[_functions.sql](sqlite/_functions.sql)

```sql
-- ES: Variante de sqlite; no ejecutar en otro motor.
-- EN: sqlite variant; do not execute on another engine.
-- ES: SQLite no ofrece CREATE FUNCTION en SQL; la función se registra desde Python.
-- EN: SQLite has no SQL CREATE FUNCTION; register the function from Python.
SELECT lesson_discount(100) AS discounted;
```

### postgresql

[_functions.sql](postgresql/_functions.sql)

```sql
-- ES: Variante de postgresql; no ejecutar en otro motor.
-- EN: postgresql variant; do not execute on another engine.
CREATE OR REPLACE FUNCTION lesson_discount(value DECIMAL) RETURNS DECIMAL
LANGUAGE SQL AS $$ SELECT value * 0.90 $$;
SELECT lesson_discount(100) AS discounted;
```

### mysql

[_functions.sql](mysql/_functions.sql)

```sql
-- ES: Variante de mysql; no ejecutar en otro motor.
-- EN: mysql variant; do not execute on another engine.
DROP FUNCTION IF EXISTS lesson_discount;
CREATE FUNCTION lesson_discount(value DECIMAL(10,2)) RETURNS DECIMAL(10,2) DETERMINISTIC
RETURN value * 0.90;
SELECT lesson_discount(100) AS discounted;
```

### sqlserver

[_functions.sql](sqlserver/_functions.sql)

```sql
-- ES: Variante de sqlserver; no ejecutar en otro motor.
-- EN: sqlserver variant; do not execute on another engine.
CREATE OR ALTER FUNCTION dbo.lesson_discount(@value DECIMAL(10,2)) RETURNS DECIMAL(10,2)
AS BEGIN RETURN @value * 0.90; END;
GO
SELECT dbo.lesson_discount(100) AS discounted;
```

## Resultado esperado

Último conjunto de filas, con los datos iniciales:

```text
[[90]]
```

## Practica y enseña

Explica qué cláusula transforma cada parte del resultado. Cambia un dato o condición, predice las filas y vuelve a ejecutar. Compara las variantes del motor cuando existan y registra una diferencia observada.

[README](../../README.md)
