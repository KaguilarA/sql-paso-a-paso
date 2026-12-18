# 04. Filtrado de datos

[Español](_filtering.md) · [English](_filtering.en.md)

[Guía de ejecución](../../GUIA_EJECUCION.md) · [Compatibilidad](../../COMPATIBILIDAD.md)

## Qué enseña exactamente este archivo

WHERE, comparaciones, AND, OR, IN, BETWEEN y LIKE.

## Paso a paso

1. Revisa el [esquema y datos iniciales](../../setup/_schema.sql): clientes y pedidos forman una relación 1:N.
2. Predice las filas de salida; no confíes en un orden si falta ORDER BY.
3. Ejecuta con SQLite, sin instalar servidores:

```sh
python tools/run.py 4
```

El ejecutor crea una base SQLite en memoria para cada lección, activa claves foráneas y descarta los datos al salir. Para otros motores usa una base dedicada de práctica y los comandos de la guía; carga el esquema antes de cada lección.

## Código por motor

### SQL común / Common SQL

[_filtering.sql](_filtering.sql)

```sql
-- ES: WHERE filtra filas antes de agrupar; los paréntesis hacen explícita la precedencia.
-- EN: WHERE filters rows before grouping; parentheses make precedence explicit.
SELECT id, amount FROM lesson_orders
WHERE status IN ('paid', 'pending')
  AND amount BETWEEN 50 AND 120
  AND (status = 'paid' OR amount > 100)
ORDER BY id;
-- ES: LIKE usa % para una secuencia de caracteres; sensibilidad a mayúsculas depende de la colación.
-- EN: LIKE uses % for a character sequence; case sensitivity depends on collation.
SELECT name FROM lesson_customers WHERE name LIKE 'A%' ORDER BY name;
```

## Resultado esperado

Último conjunto de filas, con los datos iniciales:

```text
[["Ana"]]
```

## Practica y enseña

Explica qué cláusula transforma cada parte del resultado. Cambia un dato o condición, predice las filas y vuelve a ejecutar. Compara las variantes del motor cuando existan y registra una diferencia observada.

[README](../../README.md)
