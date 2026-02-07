DROP FUNCTION IF EXISTS divide_float;
DELIMITER //
CREATE FUNCTION divide_float(a FLOAT, b FLOAT)
RETURNS FLOAT
DETERMINISTIC
BEGIN
    IF b = 0 THEN
        RETURN NULL;
    END IF;
    RETURN a / b;
END//
DELIMITER ;
SELECT
    od.*,
    divide_float(CAST(od.quantity AS FLOAT), 25.0) AS quantity_div_25
FROM mydb.order_details od;