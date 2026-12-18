# 09. NULL y lógica de tres valores

[Español](_nulls.md) · [English](_nulls.en.md)

[Guía de ejecución](../../GUIA_EJECUCION.md) · [Compatibilidad](../../COMPATIBILIDAD.md)

## Qué enseña exactamente este archivo

IS NULL, IS NOT NULL, COALESCE y por qué = NULL no es una comparación válida de ausencia.

## Paso a paso

1. Revisa el [esquema y datos iniciales](../../setup/_schema.sql): clientes y pedidos forman una relación 1:N.
2. Predice las filas de salida; no confíes en un orden si falta ORDER BY.
3. Ejecuta con SQLite, sin instalar servidores:

```sh
python tools/run.py 9
```

El ejecutor crea una base SQLite en memoria para cada lección, activa claves foráneas y descarta los datos al salir. Para otros motores usa una base dedicada de práctica y los comandos de la guía; carga el esquema antes de cada lección.

## Código por motor

### SQL común / Common SQL

[_nulls.sql](_nulls.sql)

```sql
-- ES: NULL significa ausencia/desconocido, no cero ni cadena vacía.
-- EN: NULL means missing/unknown, not zero or an empty string.
SELECT name, COALESCE(country, 'unknown') AS country
FROM lesson_customers WHERE country IS NULL ORDER BY id;
```

## Resultado esperado

Último conjunto de filas, con los datos iniciales:

```text
[["Cami", "unknown"]]
```

## Practica y enseña

Explica qué cláusula transforma cada parte del resultado. Cambia un dato o condición, predice las filas y vuelve a ejecutar. Compara las variantes del motor cuando existan y registra una diferencia observada.

[README](../../README.md)
