SELECT customer_id, name, email, password_hash FROM customers WHERE email = 'divya@gmail.com';

SELECT * FROM products WHERE category_id = 1 LIMIT 5 OFFSET 0;

CALL place_order(1, 1, 2);

SELECT * FROM orders ORDER BY order_id DESC LIMIT 1;

SELECT orders.order_id, orders.order_date, orders.status, orders.total_amount
FROM orders WHERE orders.customer_id = 1 ORDER BY orders.order_date DESC;

SELECT product_id, name, stock_qty
FROM products WHERE stock_qty < 10 ORDER BY stock_qty ASC;