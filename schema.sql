-- CREATING DATABASE
CREATE DATABASE shopeasy;
USE shopeasy;

-- CREATING TABLES
-- TABLE 1
CREATE TABLE customers (
		customer_id INT PRIMARY KEY AUTO_INCREMENT, 
        name VARCHAR(50) NOT NULL,
        email VARCHAR(50) UNIQUE NOT NULL,
        phone INT UNIQUE,
        password_hash VARCHAR(250) NOT NULL,
		city VARCHAR(100),
        created_at DATETIME DEFAULT CURRENT_TIMESTAMP
);

-- TABLE 2
CREATE TABLE categories (
		category_id INT PRIMARY KEY AUTO_INCREMENT,
        category_name VARCHAR(250) UNIQUE
);

-- TABLE 3
CREATE TABLE products (
		product_id INT PRIMARY KEY AUTO_INCREMENT,
        name VARCHAR(250) NOT NULL,
        description TEXT,
        price DECIMAL(10,2) NOT NULL CHECK (price >= 0),
        stock_qty INT NOT NULL DEFAULT 0,
        category_id INT
);

-- TABLE 4
CREATE TABLE orders (
		order_id INT PRIMARY KEY AUTO_INCREMENT,
        customer_id INT NOT NULL,
        order_date DATETIME DEFAULT CURRENT_TIMESTAMP,
        status VARCHAR(20) DEFAULT 'Pending' CHECK 
        (status IN ('Pending', 'Shipped', 'Delivered', 'Cancelled')),
        total_amount DECIMAL(10,2) NOT NULL DEFAULT 0
);

-- TABLE 5
CREATE TABLE order_items (
		order_item_id INT PRIMARY KEY AUTO_INCREMENT,
        order_id INT NOT NULL,
        product_id INT NOT NULL,
        quantity INT NOT NULL CHECK (quantity > 0),
        unit_price DECIMAL(10,2) NOT NULL CHECK (unit_price >= 0)
);

-- TABLE 6
CREATE TABLE payments (
		payment_id INT PRIMARY KEY AUTO_INCREMENT,
        order_id INT NOT NULL,
        payment_method VARCHAR(50) NOT NULL,
        payment_status VARCHAR(50) NOT NULL DEFAULT "Pending",
        paid_at DATETIME DEFAULT NULL
);

-- TABLE 7
CREATE TABLE reviews (
		review_id INT PRIMARY KEY AUTO_INCREMENT,
        product_id INT NOT NULL,
        customer_id INT NOT NULL,
		rating INT NOT NULL CHECK (rating BETWEEN 1 AND 5),
        comment TEXT
);
        
        
        
	
        
        
        
		
                    
            
