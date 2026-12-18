# Running each lesson

[Español](GUIA_EJECUCION.md) · [English](RUNNING.en.md)

## SQLite without a server

Open a terminal in the root of `sql-paso-a-paso`. Install Python 3.10+ and run a lesson by number:

| Lesson | Command |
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

Each run resets an in-memory database and prints the last result. `python tools/verify.py` compares all 18 lessons against expected rows.

## SQL Server, MySQL, and PostgreSQL

Create a database **dedicated exclusively to practice**, such as `sql_learning`, and install its client (`sqlcmd`, `mysql`, or `psql`). The runner resets objects prefixed `lesson_`: do not target a work database. Supply a password through the client mechanism (PGPASSWORD, secure mysql client configuration, or SQLCMDPASSWORD). Do not publish credentials.

```sh
python tools/run_engine.py postgresql 16 --database sql_learning --user learner
python tools/run_engine.py mysql 16 --database sql_learning --user learner
python tools/run_engine.py sqlserver 16 --database sql_learning --user learner
```

Replace user and host for your installation; `--host` accepts the client’s format. Replace `16` with 1–18 for another lesson. The script loads setup/_schema.sql and the correct variant in one session. To open files manually, load the schema first and then the selected engine file; SQLite lessons 15 and 16 require the Python adapter.

An error-free run does not guarantee correct results: compare rows with the guide. SQLite verification checks rows automatically; other engine clients here check execution errors.
