DROP VIEW IF EXISTS lesson_paid_orders;
DROP TABLE IF EXISTS lesson_audit;

-- ES: Solo datos de práctica: reinicia las tablas lesson_ en una base dedicada.
-- EN: Practice data only: resets lesson_ tables in a dedicated database.
DROP TABLE IF EXISTS lesson_orders;
DROP TABLE IF EXISTS lesson_customers;
-- ES: PRIMARY KEY identifica cada fila; NOT NULL exige un valor.
-- EN: PRIMARY KEY identifies each row; NOT NULL requires a value.
CREATE TABLE lesson_customers (
    id INTEGER PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    country VARCHAR(2)
);
-- ES: FOREIGN KEY representa una relación 1:N; DECIMAL expresa una escala decimal en motores que la aplican.
-- EN: FOREIGN KEY represents a 1:N relationship; DECIMAL expresses a decimal scale on engines that enforce it.
CREATE TABLE lesson_orders (
    id INTEGER PRIMARY KEY,
    customer_id INTEGER NOT NULL,
    amount DECIMAL(10,2) NOT NULL CHECK (amount >= 0),
    status VARCHAR(20) NOT NULL,
    FOREIGN KEY (customer_id) REFERENCES lesson_customers(id)
);
INSERT INTO lesson_customers (id, name, country) VALUES
    (1, 'Ana', 'CR'), (2, 'Ben', 'MX'), (3, 'Cami', NULL);
INSERT INTO lesson_orders (id, customer_id, amount, status) VALUES
    (1, 1, 120.00, 'paid'), (2, 1, 80.00, 'pending'), (3, 2, 50.00, 'paid');
