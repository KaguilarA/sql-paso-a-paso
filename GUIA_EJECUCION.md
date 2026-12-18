# Guía para ejecutar cada lección

[Español](GUIA_EJECUCION.md) · [English](RUNNING.en.md)

## SQLite sin servidor

Abre la terminal en la raíz de `sql-paso-a-paso`. Instala Python 3.10+ y ejecuta una lección por número:

| Lección | Comando |
| --- | --- |
| leccion1_concepts | `python tools/run.py 1` |
| leccion2_types_constraints | `python tools/run.py 2` |
| leccion3_insert | `python tools/run.py 3` |
| leccion4_filtering | `python tools/run.py 4` |
| leccion5_ordering | `python tools/run.py 5` |
| leccion6_update_delete | `python tools/run.py 6` |
| leccion7_aggregation | `python tools/run.py 7` |
| leccion8_joins | `python tools/run.py 8` |
| leccion9_nulls | `python tools/run.py 9` |
| leccion10_subqueries | `python tools/run.py 10` |
| leccion11_cte_window | `python tools/run.py 11` |
| leccion12_transactions | `python tools/run.py 12` |
| leccion13_views | `python tools/run.py 13` |
| leccion14_indexes | `python tools/run.py 14` |
| leccion15_functions | `python tools/run.py 15` |
| leccion16_stored_procedures | `python tools/run.py 16` |
| leccion17_triggers | `python tools/run.py 17` |
| leccion18_oop_relational | `python tools/run.py 18` |

Cada ejecución reinicia datos en una base en memoria y muestra el último resultado. `python tools/verify.py` compara las 18 lecciones con sus filas esperadas.

## SQL Server, MySQL y PostgreSQL

Crea una base **dedicada exclusivamente a práctica**, por ejemplo `sql_learning`, e instala su cliente (`sqlcmd`, `mysql` o `psql`). El ejecutor reinicia objetos con prefijo `lesson_`: no lo apuntes a una base de trabajo. Define la contraseña mediante el mecanismo de tu cliente (PGPASSWORD, configuración segura del cliente mysql o SQLCMDPASSWORD). No publiques credenciales.

```sh
python tools/run_engine.py postgresql 16 --database sql_learning --user learner
python tools/run_engine.py mysql 16 --database sql_learning --user learner
python tools/run_engine.py sqlserver 16 --database sql_learning --user learner
```

Sustituye usuario y host según tu instalación; `--host` acepta el formato del cliente. Cambia `16` por 1–18 para otra lección. El script carga setup/_schema.sql y la variante correcta en una sola sesión. Para abrir los archivos manualmente, carga primero el esquema y después el archivo del motor elegido; en SQLite las lecciones 15 y 16 requieren el adaptador Python.

Una ejecución sin errores no garantiza resultados correctos: compara también las filas con la guía. El runner de SQLite hace esa comparación automáticamente en verify.py; los clientes de otros motores aquí comprueban errores de ejecución.
