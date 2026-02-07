WITH OrderDetailsWithProductInfo AS (
    SELECT
		order_id,
        AVG(quantity) AS avg_quantity
    FROM mydb.order_details
    WHERE quantity > 10
    GROUP BY order_id
)
SELECT 
	order_id,
    avg_quantity
FROM OrderDetailsWithProductInfo
WHERE avg_quantity > 10;