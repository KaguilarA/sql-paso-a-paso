# SQL paso a paso

[Español](README.md) · [English](README.en.md)

Aprendiendo bases de datos y SQL en público con ayuda de la IA, probando consultas y explicándolas en español e inglés. Material para aprender y enseñar desde cero.

SQL es un lenguaje declarativo: describes qué datos necesitas y el motor decide un plan. No es un servidor ni un único producto. SQLite, SQL Server, MySQL y PostgreSQL comparten conceptos, pero no toda su sintaxis, tipos ni comportamiento. Este repositorio enseña una base común y variantes explícitas; no promete una consulta universal ni cubrir todas las funciones de todos los motores.

[Desde cero](docs/es/00_start_here.md) · [Ejecutar cada lección](GUIA_EJECUCION.md) · [Compatibilidad](COMPATIBILIDAD.md)

## Empezar con SQLite

Solo requiere Python 3.10+; usa SQLite en memoria y no modifica bases existentes.

```sh
python tools/run.py 1
python tools/run.py 4
python tools/verify.py
```

## Ruta de aprendizaje

| Lección | Guía |
| --- | --- |
| 1 | [Bases de datos y modelo relacional](example/leccion1_concepts/_concepts.md) |
| 2 | [Tipos y restricciones](example/leccion2_types_constraints/_types_constraints.md) |
| 3 | [Insertar filas](example/leccion3_insert/_insert.md) |
| 4 | [Filtrado de datos](example/leccion4_filtering/_filtering.md) |
| 5 | [Orden y paginación](example/leccion5_ordering/_ordering.md) |
| 6 | [Actualizar y eliminar](example/leccion6_update_delete/_update_delete.md) |
| 7 | [Agrupaciones y agregados](example/leccion7_aggregation/_aggregation.md) |
| 8 | [Relaciones y joins](example/leccion8_joins/_joins.md) |
| 9 | [NULL y lógica de tres valores](example/leccion9_nulls/_nulls.md) |
| 10 | [Subconsultas y EXISTS](example/leccion10_subqueries/_subqueries.md) |
| 11 | [CTE y funciones de ventana](example/leccion11_cte_window/_cte_window.md) |
| 12 | [Transacciones y savepoints](example/leccion12_transactions/_transactions.md) |
| 13 | [Vistas](example/leccion13_views/_views.md) |
| 14 | [Índices y planes](example/leccion14_indexes/_indexes.md) |
| 15 | [Funciones SQL](example/leccion15_functions/_functions.md) |
| 16 | [Stored procedures y alternativas](example/leccion16_stored_procedures/_stored_procedures.md) |
| 17 | [Triggers y auditoría](example/leccion17_triggers/_triggers.md) |
| 18 | [Objetos frente al modelo relacional](example/leccion18_oop_relational/_oop_relational.md) |

## Qué cambia por motor

Stored procedures, funciones, triggers, transacciones y paginación tienen variantes. SQLite no ofrece procedimientos almacenados nativos: enseñamos la alternativa desde la aplicación sin inventar CREATE PROCEDURE. SQL Server usa T-SQL y EXEC; MySQL y PostgreSQL usan CALL.

Las guías incluyen objetivos, código comentado y resultados esperados. SQLite se comprueba con resultados reales; CI está configurado para ejecutar además los scripts en PostgreSQL 17, MySQL 8.4 y SQL Server 2022. La ejecución en cada motor es una comprobación separada; pasar SQLite no demuestra compatibilidad con los otros.

[SQLite](https://www.sqlite.org/lang.html) · [SQL Server](https://learn.microsoft.com/en-us/sql/t-sql/language-reference) · [MySQL](https://dev.mysql.com/doc/refman/8.4/en/) · [PostgreSQL](https://www.postgresql.org/docs/17/tutorial.html)

## Memoria y recursos

[Garbage collector y limpieza de memoria](MEMORIA.md) explica qué hace el runtime y qué debes liberar explícitamente.
