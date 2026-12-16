USE shopeasy;

-- INSERT 5 CATEGORIES
INSERT INTO categories VALUES
		(1,'Electronics'),
        (2,'Fashion'),
        (3,'Home Applicances'),
        (4,'Books'),
        (5,'Accessories');
SELECT * FROM categories;


-- INSERT 20 PRODUCTS
INSERT INTO products (name, description, price,stock_qty,category_id) VALUES
		('Samsung Phone',"Android Phone",25000,15,1),
        ("iPhone","Apple Smartphone",65000,10,1),
        ('HP Laptop','Laptop for students',55000,8,1),
        ('Dell Laptop','Business Laptop',60000,12,1),
        ('Bluetooth Speaker','Wireless Speaker',2500,20,1),
        
        ('Men T-Shirt', 'Cotton T-shirt', 700, 30, 2),
		('Women Dress', 'Casual dress', 1500, 20, 2),
		('Jeans', 'Denim jeans', 1800, 25, 2),
		('Shoes', 'Sports shoes', 2200, 15, 2),
		('Jacket', 'Winter jacket', 3000, 10, 2),
        
        ('Washing Machine', 'Automatic washing machine', 28000, 5, 3),
		('Refrigerator', 'Double door refrigerator', 35000, 7, 3),
		('Mixer Grinder', 'Kitchen mixer', 3500, 18, 3),
		('Microwave Oven', 'Kitchen microwave', 12000, 9, 3),
		('Electric Kettle', 'Water heating kettle', 1200, 25, 3),

		('Python Programming', 'Python learning book', 600, 40, 4),
		('SQL Guide', 'Database learning book', 500, 35, 4),
		('Data Science', 'Data science textbook', 900, 20, 4),
		('Mouse', 'Wireless computer mouse', 800, 30, 5),
		('Keyboard', 'Mechanical keyboard', 1800, 15, 5);
        
SELECT * FROM products;

-- INSERT 10 customers
INSERT INTO customers (name,email,phone,password_hash,city,created_at) VALUES
		('Divya', 'divya@gmail.com', '987650001', 'hash_001', 'Chennai',NOW()),
		('Jayashree', 'jayashree@gmail.com', '987650002', 'hash_002', 'Bangalore',NOW()),
		('Arun', 'arun@gmail.com', '987650003', 'hash_003', 'Chennai',NOW()),
		('Prem', 'prem@gmail.com', '987650004', 'hash_004', 'Coimbatore',NOW()),
		('Devi', 'devi@gmail.com', '987650005', 'hash_005', 'Madurai',NOW()),
		('Hari', 'hari@gmail.com', '987650006', 'hash_006', 'Chennai',NOW()),
		('Anirudh', 'anirudh@gmail.com', '987650007', 'hash_007', 'Salem',NOW()),
		('Vijay', 'vijay@gmail.com', '987650008', 'hash_008', 'Bangalore',NOW()),
		('Anu', 'anu@gmail.com', '987650009', 'hash_009', 'Trichy',NOW()),
		('Vishwa', 'vishwa@gmail.com', '987650010', 'hash_010', 'Chennai',NOW());
        
SELECT * FROM customers;

-- INSERT 15 orders
INSERT INTO orders (customer_id,status,total_amount) VALUES
		(1, 'Delivered', 25000),
		(2, 'Shipped', 65000),
		(3, 'Pending', 55000),
		(4, 'Delivered', 2200),
		(5, 'Cancelled', 1500),
		(1, 'Delivered', 3500),
		(6, 'Shipped', 60000),
		(7, 'Pending', 900),
		(8, 'Delivered', 12000),
		(2, 'Delivered', 1800),
		(3, 'Shipped', 28000),
		(4, 'Pending', 800),
		(5, 'Delivered', 35000),
		(6, 'Cancelled', 700),
		(7, 'Delivered', 2500);
        
SELECT * FROM orders;

-- INSERT order_items
INSERT INTO order_items (order_id, product_id, quantity, unit_price) VALUES
		(1, 1, 1, 25000),
		(2, 2, 1, 65000),
		(3, 3, 1, 55000),
		(4, 9, 1, 2200),
		(5, 7, 1, 1500),
		(6, 13, 1, 3500),
		(7, 4, 1, 60000),
		(8, 18, 1, 900),
		(9, 14, 1, 12000),
		(10, 8, 1, 1800),
		(11, 11, 1, 28000),
		(12, 19, 1, 800),
		(13, 12, 1, 35000),
		(14, 6, 1, 700),
		(15, 5, 1, 2500);
        
SELECT * FROM order_items;

-- INSERT PAYMENT METHODS
INSERT INTO payments (order_id, payment_method, payment_status, paid_at) VALUES
		(1, 'UPI', 'Paid', NOW()),
		(2, 'Card', 'Paid', NOW()),
		(3, 'UPI', 'Pending', NULL),
		(4, 'Cash', 'Paid', NOW()),
		(5, 'UPI', 'Failed', NULL),
		(6, 'Card', 'Paid', NOW()),
		(7, 'UPI', 'Paid', NOW()),
		(8, 'Cash', 'Pending', NULL),
		(9, 'Card', 'Paid', NOW()),
		(10, 'UPI', 'Paid', NOW()),
		(11, 'Card', 'Paid', NOW()),
		(12, 'UPI', 'Pending', NULL),
		(13, 'Cash', 'Paid', NOW()),
		(14, 'Card', 'Failed', NULL),
		(15, 'UPI', 'Paid', NOW());
        
-- CHECK COUNT OF EACH TABLE
SELECT COUNT(*) FROM categories;
SELECT COUNT(*) FROM products;
SELECT COUNT(*) FROM customers;
SELECT COUNT(*) FROM orders;
SELECT COUNT(*) FROM order_items;
SELECT COUNT(*) FROM payments;

-- UPDATE PRODUCT PRICE
CREATE INDEX idx_category_id
ON products(category_id);
UPDATE products SET price = price * 1.10 WHERE category_id = 1;
SELECT * FROM products;

-- DELETE CUSTOMERS
SELECT * FROM customers WHERE customer_id NOT IN(SELECT customer_id FROM orders);
DELETE FROM customers WHERE customer_id = 10;
SELECT * FROM customers;

-- ADD COLUMN 
ALTER TABLE products ADD discount_percent DECIMAL(10,2) DEFAULT 0;
DESC products;