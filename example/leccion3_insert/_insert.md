# 03. Insertar filas

[Español](_insert.md) · [English](_insert.en.md)

[Guía de ejecución](../../GUIA_EJECUCION.md) · [Compatibilidad](../../COMPATIBILIDAD.md)

## Qué enseña exactamente este archivo

INSERT con lista explícita de columnas, literales y NULL.

## Paso a paso

1. Revisa el [esquema y datos iniciales](../../setup/_schema.sql): clientes y pedidos forman una relación 1:N.
2. Predice las filas de salida; no confíes en un orden si falta ORDER BY.
3. Ejecuta con SQLite, sin instalar servidores:

```sh
python tools/run.py 3
```

El ejecutor crea una base SQLite en memoria para cada lección, activa claves foráneas y descarta los datos al salir. Para otros motores usa una base dedicada de práctica y los comandos de la guía; carga el esquema antes de cada lección.

## Código por motor

### SQL común / Common SQL

[_insert.sql](_insert.sql)

```sql
-- ES: Indicamos las columnas para no depender del orden físico de la tabla.
-- EN: Name columns instead of relying on the table’s physical order.
INSERT INTO lesson_customers (id, name, country) VALUES (4, 'Dani', 'CR');
SELECT id, name FROM lesson_customers WHERE id = 4;
```

## Resultado esperado

Último conjunto de filas, con los datos iniciales:

```text
[[4, "Dani"]]
```

## Practica y enseña

Explica qué cláusula transforma cada parte del resultado. Cambia un dato o condición, predice las filas y vuelve a ejecutar. Compara las variantes del motor cuando existan y registra una diferencia observada.

[README](../../README.md)
