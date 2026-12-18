-- ES: Variante de sqlserver; no ejecutar en otro motor.
-- EN: sqlserver variant; do not execute on another engine.
CREATE OR ALTER FUNCTION dbo.lesson_discount(@value DECIMAL(10,2)) RETURNS DECIMAL(10,2)
AS BEGIN RETURN @value * 0.90; END;
GO
SELECT dbo.lesson_discount(100) AS discounted;
