SELECT *
FROM mydb.order_details od
WHERE od.order_id IN (
	SELECT o.id
    FROM mydb.orders o
    WHERE o.shipper_id=3
);