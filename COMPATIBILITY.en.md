# Compatibility and differences

[Español](COMPATIBILIDAD.md) · [English](COMPATIBILITY.en.md)

| Concept | SQLite 3.25+ | SQL Server 2022+ | MySQL 8.4 | PostgreSQL 17 |
| --- | --- | --- | --- | --- |
| SELECT / WHERE / JOIN / GROUP BY | Sí / Yes | Sí / Yes | Sí / Yes | Sí / Yes |
| CTE / ROW_NUMBER | Sí / Yes | Sí / Yes | Sí / Yes | Sí / Yes |
| Pagination | LIMIT / OFFSET | OFFSET / FETCH | LIMIT / OFFSET | LIMIT / OFFSET |
| Transactions | BEGIN / SAVEPOINT | BEGIN TRANSACTION / SAVE TRANSACTION | START TRANSACTION / SAVEPOINT | BEGIN / SAVEPOINT |
| Stored procedures | No | CREATE PROCEDURE / EXEC | CREATE PROCEDURE / CALL | CREATE PROCEDURE / CALL |
| Custom functions | Application API | CREATE FUNCTION | CREATE FUNCTION | CREATE FUNCTION |
| Triggers | NEW / OLD; row | inserted / deleted; statement | NEW / OLD; row | NEW / OLD; row in example |
| Generated IDs | INTEGER PRIMARY KEY | IDENTITY | AUTO_INCREMENT | GENERATED AS IDENTITY |
| Boolean | Typically 0 / 1 | BIT | BOOLEAN alias | BOOLEAN |

Base examples use explicit IDs for comparable results. SQLite does not enforce DECIMAL or VARCHAR(n) like other engines; we enable PRAGMA foreign_keys on each connection. Collation, dates, isolation, permissions, autocommit, and DDL rules also differ. MySQL requires InnoDB and CHECK enforcement (8.0.16+); we target 8.4. Other versions or engines require adaptation and testing, not merely renaming.

`GO` belongs to sqlcmd and `DELIMITER` to the mysql client. Do not send them to the server as SQL through a generic library. CI credentials belong to an ephemeral practice database, not production configuration.
