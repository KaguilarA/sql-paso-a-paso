# 02. Tipos y restricciones

[Español](_types_constraints.md) · [English](_types_constraints.en.md)

[Guía de ejecución](../../GUIA_EJECUCION.md) · [Compatibilidad](../../COMPATIBILIDAD.md)

## Qué enseña exactamente este archivo

INTEGER, VARCHAR, DECIMAL, PRIMARY KEY, UNIQUE, NOT NULL, CHECK y FOREIGN KEY; límites del tipado en SQLite.

## Paso a paso

1. Revisa el [esquema y datos iniciales](../../setup/_schema.sql): clientes y pedidos forman una relación 1:N.
2. Predice las filas de salida; no confíes en un orden si falta ORDER BY.
3. Ejecuta con SQLite, sin instalar servidores:

```sh
python tools/run.py 2
```

El ejecutor crea una base SQLite en memoria para cada lección, activa claves foráneas y descarta los datos al salir. Para otros motores usa una base dedicada de práctica y los comandos de la guía; carga el esquema antes de cada lección.

SQLite usa afinidad de tipos: VARCHAR(40) no impone por sí solo 40 caracteres y DECIMAL no garantiza precisión decimal fija. Usa CHECK explícitos, tablas STRICT cuando corresponda o validación del dominio; no presupongas garantías idénticas a otros motores.

## Código por motor

### SQL común / Common SQL

[_types_constraints.sql](_types_constraints.sql)

```sql
-- ES: Este ejemplo adicional no altera clientes ni pedidos.
-- EN: This extra example does not change customers or orders.
DROP TABLE IF EXISTS lesson_tags;
CREATE TABLE lesson_tags (
    id INTEGER PRIMARY KEY,
    name VARCHAR(40) NOT NULL UNIQUE,
    priority INTEGER NOT NULL CHECK (priority BETWEEN 1 AND 3)
);
INSERT INTO lesson_tags (id, name, priority) VALUES (1, 'learning', 2);
SELECT id, name, priority FROM lesson_tags;
```

## Resultado esperado

Último conjunto de filas, con los datos iniciales:

```text
[[1, "learning", 2]]
```

## Practica y enseña

Explica qué cláusula transforma cada parte del resultado. Cambia un dato o condición, predice las filas y vuelve a ejecutar. Compara las variantes del motor cuando existan y registra una diferencia observada.

[README](../../README.md)
