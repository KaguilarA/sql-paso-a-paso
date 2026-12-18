# Bases de datos desde cero

Una base almacena datos organizados; el motor los guarda, consulta y protege. Una tabla representa una relación, cada fila una ocurrencia y cada columna un atributo. PRIMARY KEY identifica filas; FOREIGN KEY expresa vínculos. Un esquema agrupa objetos, pero la palabra tiene matices diferentes por motor. SQL DDL define estructura; DML consulta o cambia datos.

El modelo de práctica contiene clientes y pedidos: un cliente tiene cero o muchos pedidos; cada pedido pertenece a un cliente. Separamos entidades para evitar repetir nombres en cada pedido. Normalizar exige estudiar claves y dependencias, no solo dividir tablas: 1NF evita grupos repetidos, 2NF evita dependencias parciales de claves candidatas compuestas y 3NF trata dependencias transitivas no clave.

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

Lee una consulta como FROM/JOIN → WHERE → GROUP BY → HAVING → SELECT → ORDER BY, como modelo lógico simplificado, no como promesa del plan físico. Usa comillas simples para literales; evita identificadores con comillas específicas del motor. NULL no se compara con =. Sin ORDER BY no hay orden garantizado.

ACID describe atomicidad, consistencia de invariantes, aislamiento y durabilidad; el nivel de aislamiento modifica qué anomalías son posibles. Un índice no sustituye un buen modelo ni las pruebas. Los parámetros protegen valores frente a inyección; no convierten nombres de tablas arbitrarios en seguros.

[README](../../README.md) · [Ejecutar](../../GUIA_EJECUCION.md)
