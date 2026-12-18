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
