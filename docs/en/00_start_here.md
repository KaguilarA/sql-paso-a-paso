# Databases from zero

A database stores organized data; an engine stores, queries, and protects it. A table represents a relation, each row an occurrence, and each column an attribute. PRIMARY KEY identifies rows; FOREIGN KEY expresses links. A schema groups objects, but the word varies by engine. SQL DDL defines structure; DML queries or changes data.

The practice model has customers and orders: a customer has zero or many orders, and each order belongs to one customer. Separating entities avoids repeating names in every order. Normalization requires keys and dependencies rather than just splitting tables: 1NF avoids repeating groups, 2NF avoids partial dependencies on composite candidate keys, and 3NF addresses transitive non-key dependencies.

```mermaid
erDiagram
  CUSTOMERS ||--o{ ORDERS : places
  CUSTOMERS {
    int id PK
    string name
    string country
  }
  ORDERS {
    int id PK
    int customer_id FK
    decimal amount
    string status
  }
```

Read a query as FROM/JOIN → WHERE → GROUP BY → HAVING → SELECT → ORDER BY as a simplified logical model, not a physical-plan promise. Use single quotes for literals; avoid engine-specific identifier quoting in common examples. Do not compare NULL with =. Without ORDER BY, order is not guaranteed.

ACID describes atomicity, invariant consistency, isolation, and durability; isolation levels change possible anomalies. An index does not replace sound modeling or tests. Parameters protect values against injection; they do not make arbitrary table names safe.

[README](../../README.en.md) · [Run](../../RUNNING.en.md)
