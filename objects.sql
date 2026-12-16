-- PART 6
-- Create a view order_summary showing order id, customer name, items count, total, and status.
USE shopeasy;
CREATE VIEW order_summary AS
SELECT orders.order_id, customers.name, COUNT(order_items.order_item_id) AS items_count,orders.total_amount, orders.status 
FROM orders INNER JOIN customers ON orders.customer_id = customers.customer_id
LEFT JOIN order_items ON orders.order_id = order_items.order_id
GROUP BY orders.order_id, customers.name, orders.total_amount, orders.status ;

-- DISPLAY THE VIEW
SELECT * FROM order_summary;

--  Create an index on products(name) and on orders(customer_id). Use EXPLAIN to compare query performance before and after.
CREATE INDEX idx_product_name ON products(name);
CREATE INDEX idx_orders_customer ON orders(customer_id);

EXPLAIN
SELECT * FROM products WHERE name = 'Samsung Phone';

EXPLAIN
SELECT * FROM orders WHERE customer_id = 1;

SHOW INDEX FROM products;
SHOW INDEX FROM orders;

-- CREATE PROCEDURE
DELIMITER //

CREATE PROCEDURE place_order(
    IN p_customer_id INT,
    IN p_product_id INT,
    IN p_qty INT
)
BEGIN
    DECLARE v_stock INT DEFAULT NULL;
    DECLARE v_price DECIMAL(10,2);
    DECLARE v_order_id INT;

    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        RESIGNAL;
    END;

    START TRANSACTION;

    -- Check quantity
    IF p_qty <= 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Quantity must be greater than zero';
    END IF;

    -- Get product stock and price
    SELECT stock_qty, price
    INTO v_stock, v_price
    FROM products
    WHERE product_id = p_product_id
    FOR UPDATE;

    -- Check product availability
    IF v_stock IS NULL THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Product not found';
    END IF;

    IF v_stock < p_qty THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Insufficient stock';
    END IF;

    -- Insert order
    INSERT INTO orders
    (customer_id, total_amount, status)
    VALUES
    (p_customer_id, v_price * p_qty, 'Pending');

    -- Get generated order ID
    SET v_order_id = LAST_INSERT_ID();

    -- Insert order item
    INSERT INTO order_items
    (order_id, product_id, quantity, unit_price)
    VALUES
    (v_order_id, p_product_id, p_qty, v_price);

    -- Reduce stock
    UPDATE products
    SET stock_qty = stock_qty - p_qty
    WHERE product_id = p_product_id;

    COMMIT;
END //
DELIMITER ;

CALL place_order(1, 1, 2);
SELECT *
FROM orders
ORDER BY order_id DESC
LIMIT 1;

--  Write a trigger that reduces stock automatically after an insert into order_items .
DELIMITER //

CREATE TRIGGER reduce_stock
AFTER INSERT ON order_items
FOR EACH ROW
BEGIN

    UPDATE products
    SET stock_qty = stock_qty - NEW.quantity
    WHERE product_id = NEW.product_id;

END //

DELIMITER ;

SHOW TRIGGERS;

--  Write a trigger that logs price changes into a price_history table.

CREATE TABLE price_history (
    history_id INT PRIMARY KEY AUTO_INCREMENT,
    product_id INT,
    old_price DECIMAL(10,2),
    new_price DECIMAL(10,2),
    changed_at DATETIME DEFAULT CURRENT_TIMESTAMP
);

DELIMITER //

CREATE TRIGGER log_price_changes
BEFORE UPDATE ON products
FOR EACH ROW
BEGIN

    IF OLD.price <> NEW.price THEN

        INSERT INTO price_history
        (product_id, old_price, new_price)
        VALUES
        (OLD.product_id, OLD.price, NEW.price);

    END IF;

END //

DELIMITER ;

SELECT product_id, name, price
FROM products
WHERE product_id = 1;

UPDATE products
SET price = 30000
WHERE product_id = 1;

SELECT *
FROM price_history;