# Compatibilidad y diferencias

[Español](COMPATIBILIDAD.md) · [English](COMPATIBILITY.en.md)

| Concepto | SQLite 3.25+ | SQL Server 2022+ | MySQL 8.4 | PostgreSQL 17 |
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

Los ejemplos base usan IDs explícitos para comparar resultados. SQLite no aplica DECIMAL ni VARCHAR(n) como los otros motores; habilitamos PRAGMA foreign_keys en cada conexión. Las reglas de colación, fechas, aislamiento, permisos, autocommit y DDL también cambian. MySQL necesita InnoDB y una versión que aplique CHECK (8.0.16+); aquí apuntamos a 8.4. Otras versiones o motores requieren adaptar y probar, no solo cambiar el nombre.

`GO` pertenece al cliente sqlcmd y `DELIMITER` al cliente mysql. No los envíes como SQL al servidor mediante una librería genérica. Las credenciales de CI son de una base efímera de práctica; no son configuración de producción.
