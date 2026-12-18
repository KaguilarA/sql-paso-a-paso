# SQL paso a paso

[Español](README.md) · [English](README.en.md)

Learning databases and SQL in public with AI support, testing queries and explaining them in Spanish and English. Material for learning and teaching from zero.

SQL is declarative: describe the data you need and the engine chooses a plan. It is neither a server nor one product. SQLite, SQL Server, MySQL, and PostgreSQL share concepts but not all syntax, types, or behavior. This repository teaches common foundations and explicit variants; it does not promise universal queries or every feature of every engine.

[From zero](docs/en/00_start_here.md) · [Run each lesson](RUNNING.en.md) · [Compatibility](COMPATIBILITY.en.md)

## Start with SQLite

Only Python 3.10+ is required; uses in-memory SQLite and does not modify existing databases.

```sh
python tools/run.py 1
python tools/run.py 4
python tools/verify.py
```

## Learning path

| Lesson | Guide |
| --- | --- |
| 1 | [Databases and the relational model](example/leccion1_concepts/_concepts.en.md) |
| 2 | [Types and constraints](example/leccion2_types_constraints/_types_constraints.en.md) |
| 3 | [Inserting rows](example/leccion3_insert/_insert.en.md) |
| 4 | [Filtering data](example/leccion4_filtering/_filtering.en.md) |
| 5 | [Ordering and pagination](example/leccion5_ordering/_ordering.en.md) |
| 6 | [Updating and deleting](example/leccion6_update_delete/_update_delete.en.md) |
| 7 | [Grouping and aggregates](example/leccion7_aggregation/_aggregation.en.md) |
| 8 | [Relationships and joins](example/leccion8_joins/_joins.en.md) |
| 9 | [NULL and three-valued logic](example/leccion9_nulls/_nulls.en.md) |
| 10 | [Subqueries and EXISTS](example/leccion10_subqueries/_subqueries.en.md) |
| 11 | [CTEs and window functions](example/leccion11_cte_window/_cte_window.en.md) |
| 12 | [Transactions and savepoints](example/leccion12_transactions/_transactions.en.md) |
| 13 | [Views](example/leccion13_views/_views.en.md) |
| 14 | [Indexes and plans](example/leccion14_indexes/_indexes.en.md) |
| 15 | [SQL functions](example/leccion15_functions/_functions.en.md) |
| 16 | [Stored procedures and alternatives](example/leccion16_stored_procedures/_stored_procedures.en.md) |
| 17 | [Triggers and auditing](example/leccion17_triggers/_triggers.en.md) |
| 18 | [Objects versus the relational model](example/leccion18_oop_relational/_oop_relational.en.md) |

## What changes by engine

Stored procedures, functions, triggers, transactions, and pagination have variants. SQLite has no native stored procedures: we teach the application alternative without inventing CREATE PROCEDURE. SQL Server uses T-SQL and EXEC; MySQL and PostgreSQL use CALL.

Guides include objectives, commented code, and expected results. SQLite is checked against actual rows; CI is configured to also execute scripts on PostgreSQL 17, MySQL 8.4, and SQL Server 2022. Each engine is a separate check; passing SQLite does not establish compatibility with the others.

[SQLite](https://www.sqlite.org/lang.html) · [SQL Server](https://learn.microsoft.com/en-us/sql/t-sql/language-reference) · [MySQL](https://dev.mysql.com/doc/refman/8.4/en/) · [PostgreSQL](https://www.postgresql.org/docs/17/tutorial.html)

## Memory and resources

[Garbage collection and memory cleanup](MEMORY.en.md) explains what the runtime does and what you must release explicitly.
