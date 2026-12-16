-- PART 3
-- List all products priced between 500 and 5000, sorted by price (highest first).
USE shopeasy;
SELECT * FROM products WHERE price BETWEEN 500 AND 5000 ORDER BY PRICE DESC;

-- Find all customers from a given city.
SELECT * FROM customers WHERE city = "chennai";

-- Show the top 5 most expensive products.
SELECT * FROM products ORDER BY price DESC LIMIT 5;

-- List products with stock below 10.
SELECT * FROM products WHERE stock_qty < 10;

-- Search products whose name contains "phone" 
SELECT * FROM products WHERE name LIKE '%phone%';

-- Count the total number of customers and products.
SELECT COUNT(*) AS total_customers FROM customers;

SELECT COUNT(*) AS total_products FROM products;

-- PART 4
-- Show each order with the customer name, order date, and total amount
SELECT orders.order_id,customers.name, orders.order_date, orders.total_amount FROM customers INNER JOIN orders ON customers.customer_id = orders.customer_id;

--  List all customers and their orders, including customers who have never ordered
SELECT customers.customer_id, customers.name, orders.order_id, orders.total_amount FROM customers LEFT JOIN orders ON customers.customer_id = orders.customer_id;

-- Show product name with its category name.
SELECT products.name, categories.category_name FROM products INNER JOIN categories ON products.category_id = categories.category_id;

--  Find the total sales amount per category
SELECT
    categories.category_name,
    SUM(order_items.quantity * order_items.unit_price) AS total_sales
FROM categories
INNER JOIN products
ON categories.category_id = products.category_id

INNER JOIN order_items
ON products.product_id = order_items.product_id

GROUP BY categories.category_name;

--  Find the number of orders placed per customer, only for customers with more than 2 orders 
SELECT customers.customer_id, customers.name, COUNT(orders.order_id) AS total_orders 
FROM customers INNER JOIN orders ON customers.customer_id = orders.customer_id 
GROUP BY customers.customer_id, customers.name HAVING COUNT(orders.order_id > 2);

--  Find monthly revenue for the current year.
SELECT
    MONTH(orders.order_date) AS month_number,
    MONTHNAME(orders.order_date) AS month_name,
    SUM(orders.total_amount) AS monthly_revenue
FROM orders
INNER JOIN payments
ON orders.order_id = payments.order_id

WHERE YEAR(orders.order_date) = YEAR(CURDATE())
AND payments.payment_status = 'Paid'
AND orders.status <> 'Cancelled'

GROUP BY
    MONTH(orders.order_date),
    MONTHNAME(orders.order_date)

ORDER BY month_number;

-- Find the average rating for each product.
SELECT products.name, products.product_id, AVG(reviews.rating) AS average_rating FROM products 
INNER JOIN reviews ON products.product_id = reviews.product_id 
GROUP BY products.name, products.product_id ;

--  List the top 3 best-selling products by quantity sold
SELECT products.product_id, products.name, SUM(order_items.quantity) AS total_sold_quantity 
FROM products INNER JOIN order_items 
ON products.product_id = order_items.product_id
GROUP BY products.product_id, products.name 
ORDER BY total_sold_quantity DESC
LIMIT 3;

-- PART 5
-- Find products that have never been ordered.
SELECT * FROM products WHERE product_id NOT IN (SELECT product_id FROM order_items);

-- Find customers who spent more than the average order value.
SELECT
    customers.customer_id,
    customers.name,
    SUM(orders.total_amount) AS total_spent
FROM customers
INNER JOIN orders
ON customers.customer_id = orders.customer_id
WHERE orders.status <> 'Cancelled'
GROUP BY customers.customer_id, customers.name
HAVING SUM(orders.total_amount) > (
    SELECT AVG(total_amount)
    FROM orders
    WHERE status <> 'Cancelled'
);

-- 25. Find the second highest priced product.
SELECT * FROM products WHERE price = (SELECT MAX(price) FROM products 
WHERE price < (SELECT MAX(price) FROM products));

--  List customers who ordered products from every category
SELECT
    customers.customer_id,
    customers.name,
    COUNT(DISTINCT products.category_id) AS categories_ordered
FROM customers
INNER JOIN orders
ON customers.customer_id = orders.customer_id
INNER JOIN order_items
ON orders.order_id = order_items.order_id
INNER JOIN products
ON order_items.product_id = products.product_id
WHERE orders.status <> 'Cancelled'
GROUP BY customers.customer_id, customers.name
HAVING COUNT(DISTINCT products.category_id) = 2;


