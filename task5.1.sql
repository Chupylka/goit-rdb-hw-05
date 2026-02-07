SELECT
	od.*,
    o.customer_id
FROM mydb.order_details od
INNER JOIN mydb.orders o
	ON o.id = od.order_id;