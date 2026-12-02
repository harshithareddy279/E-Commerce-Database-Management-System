# E-COMMERCE DATABASE MANAGEMENT SYSTEM
# Database: MySQL
# Project: E-Commerce Database Management System

CREATE DATABASE IF NOT EXISTS ecommerce_db;
USE ecommerce_db;

-- ==========================================
-- 1. CREATE TABLES
-- ==========================================

CREATE TABLE Customers (
    customer_id INT AUTO_INCREMENT PRIMARY KEY,
    customer_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    phone VARCHAR(15),
    city VARCHAR(50),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE Categories (
    category_id INT AUTO_INCREMENT PRIMARY KEY,
    category_name VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE Products (
    product_id INT AUTO_INCREMENT PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL,
    category_id INT NOT NULL,
    price DECIMAL(10,2) NOT NULL,
    description VARCHAR(255),
    FOREIGN KEY (category_id)
        REFERENCES Categories(category_id),
    CHECK (price >= 0)
);

CREATE TABLE Orders (
    order_id INT AUTO_INCREMENT PRIMARY KEY,
    customer_id INT NOT NULL,
    order_date DATETIME DEFAULT CURRENT_TIMESTAMP,
    order_status ENUM(
        'Pending',
        'Confirmed',
        'Shipped',
        'Delivered',
        'Cancelled'
    ) DEFAULT 'Pending',
    FOREIGN KEY (customer_id)
        REFERENCES Customers(customer_id)
);

CREATE TABLE Order_Items (
    order_item_id INT AUTO_INCREMENT PRIMARY KEY,
    order_id INT NOT NULL,
    product_id INT NOT NULL,
    quantity INT NOT NULL,
    unit_price DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (order_id)
        REFERENCES Orders(order_id),
    FOREIGN KEY (product_id)
        REFERENCES Products(product_id),
    CHECK (quantity > 0),
    CHECK (unit_price >= 0),
    UNIQUE (order_id, product_id)
);

CREATE TABLE Payments (
    payment_id INT AUTO_INCREMENT PRIMARY KEY,
    order_id INT NOT NULL,
    payment_date DATETIME DEFAULT CURRENT_TIMESTAMP,
    payment_amount DECIMAL(10,2) NOT NULL,
    payment_method ENUM(
        'UPI',
        'Card',
        'Net Banking',
        'Cash'
    ) NOT NULL,
    payment_status ENUM(
        'Pending',
        'Successful',
        'Failed',
        'Refunded'
    ) DEFAULT 'Pending',
    FOREIGN KEY (order_id)
        REFERENCES Orders(order_id),
    CHECK (payment_amount >= 0)
);

CREATE TABLE Returns (
    return_id INT AUTO_INCREMENT PRIMARY KEY,
    order_item_id INT NOT NULL,
    return_date DATETIME DEFAULT CURRENT_TIMESTAMP,
    return_reason VARCHAR(255),
    return_status ENUM(
        'Requested',
        'Approved',
        'Rejected',
        'Completed'
    ) DEFAULT 'Requested',
    FOREIGN KEY (order_item_id)
        REFERENCES Order_Items(order_item_id),
    UNIQUE (order_item_id)
);

CREATE TABLE Inventory (
    inventory_id INT AUTO_INCREMENT PRIMARY KEY,
    product_id INT NOT NULL UNIQUE,
    stock_quantity INT NOT NULL DEFAULT 0,
    last_updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP
        ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (product_id)
        REFERENCES Products(product_id),
    CHECK (stock_quantity >= 0)
);

-- ==========================================
-- 2. INSERT CUSTOMER DATA
-- ==========================================

INSERT INTO Customers
(customer_name, email, phone, city)
VALUES
('Rahul Sharma', 'rahul@gmail.com', '9876543210', 'Hyderabad'),
('Priya Reddy', 'priya@gmail.com', '9876543211', 'Vijayawada'),
('Arjun Kumar', 'arjun@gmail.com', '9876543212', 'Guntur'),
('Sneha Rao', 'sneha@gmail.com', '9876543213', 'Vizag'),
('Kiran Varma', 'kiran@gmail.com', '9876543214', 'Eluru'),
('Anjali Das', 'anjali@gmail.com', '9876543215', 'Chennai'),
('Vikram Singh', 'vikram@gmail.com', '9876543216', 'Bangalore');

-- ==========================================
-- 3. INSERT CATEGORY DATA
-- ==========================================

INSERT INTO Categories (category_name)
VALUES
('Electronics'),
('Clothing'),
('Books'),
('Home Appliances'),
('Accessories');

-- ==========================================
-- 4. INSERT PRODUCT DATA
-- ==========================================

INSERT INTO Products
(product_name, category_id, price, description)
VALUES
('Laptop', 1, 55000, 'High performance laptop'),
('Smartphone', 1, 25000, 'Android smartphone'),
('Headphones', 1, 1500, 'Wireless headphones'),
('T-Shirt', 2, 500, 'Cotton T-shirt'),
('Jeans', 2, 1200, 'Denim jeans'),
('SQL Programming Book', 3, 650, 'Learn SQL programming'),
('Mixer Grinder', 4, 3000, 'Kitchen mixer grinder'),
('Smart Watch', 5, 2500, 'Digital smart watch'),
('Keyboard', 1, 900, 'Computer keyboard'),
('Backpack', 5, 1100, 'Travel backpack');

-- ==========================================
-- 5. INSERT INVENTORY DATA
-- ==========================================

INSERT INTO Inventory
(product_id, stock_quantity)
VALUES
(1, 20),
(2, 30),
(3, 50),
(4, 100),
(5, 60),
(6, 40),
(7, 25),
(8, 35),
(9, 45),
(10, 30);

-- ==========================================
-- 6. INSERT ORDER DATA
-- ==========================================

INSERT INTO Orders
(customer_id, order_date, order_status)
VALUES
(1, '2026-11-01 10:30:00', 'Delivered'),
(2, '2026-11-02 11:00:00', 'Delivered'),
(3, '2026-11-03 12:15:00', 'Shipped'),
(4, '2026-11-04 14:00:00', 'Confirmed'),
(5, '2026-11-05 15:30:00', 'Pending'),
(6, '2026-11-06 16:00:00', 'Delivered'),
(7, '2026-11-07 17:00:00', 'Cancelled'),
(1, '2026-11-08 18:30:00', 'Confirmed');

-- ==========================================
-- 7. INSERT ORDER ITEM DATA
-- ==========================================

INSERT INTO Order_Items
(order_id, product_id, quantity, unit_price)
VALUES
(1, 1, 1, 55000),
(1, 3, 2, 1500),
(2, 4, 3, 500),
(2, 5, 1, 1200),
(3, 2, 1, 25000),
(3, 8, 1, 2500),
(4, 6, 2, 650),
(4, 9, 1, 900),
(5, 7, 1, 3000),
(6, 10, 2, 1100),
(6, 3, 1, 1500),
(7, 4, 2, 500),
(8, 1, 1, 55000),
(2, 3, 2, 1500);

-- ==========================================
-- 8. INSERT PAYMENT DATA
-- ==========================================

INSERT INTO Payments
(order_id, payment_amount, payment_method, payment_status)
VALUES
(1, 58000, 'UPI', 'Successful'),
(2, 2700, 'Card', 'Successful'),
(3, 27500, 'UPI', 'Successful'),
(4, 2200, 'Net Banking', 'Pending'),
(5, 3000, 'Card', 'Pending'),
(6, 3700, 'UPI', 'Successful'),
(7, 1000, 'Card', 'Failed'),
(8, 55000, 'UPI', 'Successful');

-- ==========================================
-- 9. INSERT RETURN DATA
-- ==========================================

INSERT INTO Returns
(order_item_id, return_reason, return_status)
VALUES
(3, 'Wrong size', 'Requested'),
(6, 'Product not working', 'Approved');

-- ==========================================
-- 10. BASIC SELECT QUERIES
-- ==========================================

SELECT * FROM Customers;

SELECT * FROM Products;

SELECT *
FROM Products
WHERE price > 1000;

SELECT *
FROM Customers
WHERE city = 'Vijayawada';

SELECT *
FROM Orders
WHERE order_status = 'Pending';

-- ==========================================
-- 11. UPDATE QUERIES
-- ==========================================

UPDATE Customers
SET phone = '9999999999'
WHERE customer_id = 1;

UPDATE Orders
SET order_status = 'Shipped'
WHERE order_id = 4;

UPDATE Orders
SET order_status = 'Confirmed'
WHERE order_id = 5;

UPDATE Products
SET price = 950
WHERE product_id = 9;

-- ==========================================
-- 12. DELETE QUERY EXAMPLE
-- ==========================================

-- Example only. This finds products that are not
-- referenced by any order item or inventory record.

SELECT p.*
FROM Products p
LEFT JOIN Order_Items oi
    ON p.product_id = oi.product_id
LEFT JOIN Inventory i
    ON p.product_id = i.product_id
WHERE oi.product_id IS NULL
AND i.product_id IS NULL;

-- ==========================================
-- 13. INNER JOIN
-- ==========================================

SELECT
    c.customer_name,
    o.order_id,
    o.order_date,
    o.order_status
FROM Customers c
INNER JOIN Orders o
    ON c.customer_id = o.customer_id;

-- ==========================================
-- 14. LEFT JOIN
-- ==========================================

SELECT
    c.customer_name,
    o.order_id,
    o.order_status
FROM Customers c
LEFT JOIN Orders o
    ON c.customer_id = o.customer_id;

-- ==========================================
-- 15. JOIN PRODUCTS AND CATEGORIES
-- ==========================================

SELECT
    p.product_name,
    c.category_name,
    p.price
FROM Products p
INNER JOIN Categories c
    ON p.category_id = c.category_id;

-- ==========================================
-- 16. JOIN FOUR TABLES
-- ==========================================

SELECT
    c.customer_name,
    o.order_id,
    p.product_name,
    pay.payment_amount,
    pay.payment_method,
    pay.payment_status
FROM Customers c
INNER JOIN Orders o
    ON c.customer_id = o.customer_id
INNER JOIN Order_Items oi
    ON o.order_id = oi.order_id
INNER JOIN Products p
    ON oi.product_id = p.product_id
INNER JOIN Payments pay
    ON o.order_id = pay.order_id;

-- ==========================================
-- 17. AGGREGATE FUNCTIONS
-- ==========================================

SELECT COUNT(*) AS total_customers
FROM Customers;

SELECT SUM(stock_quantity) AS total_stock
FROM Inventory;

SELECT AVG(price) AS average_price
FROM Products;

SELECT MAX(price) AS highest_price
FROM Products;

SELECT MIN(price) AS lowest_price
FROM Products;

-- ==========================================
-- 18. GROUP BY
-- ==========================================

SELECT
    c.category_name,
    COUNT(p.product_id) AS total_products
FROM Categories c
INNER JOIN Products p
    ON c.category_id = p.category_id
GROUP BY c.category_name;

-- ==========================================
-- 19. HAVING
-- ==========================================

SELECT
    c.category_name,
    COUNT(p.product_id) AS total_products
FROM Categories c
INNER JOIN Products p
    ON c.category_id = p.category_id
GROUP BY c.category_name
HAVING COUNT(p.product_id) > 1;

-- ==========================================
-- 20. SUBQUERIES
-- ==========================================

-- Products costing more than average price

SELECT product_name, price
FROM Products
WHERE price > (
    SELECT AVG(price)
    FROM Products
);

-- Customers who have placed orders

SELECT customer_name
FROM Customers
WHERE customer_id IN (
    SELECT customer_id
    FROM Orders
);

-- Most expensive product

SELECT product_name, price
FROM Products
WHERE price = (
    SELECT MAX(price)
    FROM Products
);

-- ==========================================
-- 21. CREATE VIEWS
-- ==========================================

CREATE VIEW Customer_Order_Details AS
SELECT
    c.customer_id,
    c.customer_name,
    c.email,
    o.order_id,
    o.order_date,
    o.order_status
FROM Customers c
INNER JOIN Orders o
    ON c.customer_id = o.customer_id;

SELECT * FROM Customer_Order_Details;

CREATE VIEW Product_Details AS
SELECT
    p.product_id,
    p.product_name,
    c.category_name,
    p.price,
    i.stock_quantity
FROM Products p
INNER JOIN Categories c
    ON p.category_id = c.category_id
INNER JOIN Inventory i
    ON p.product_id = i.product_id;

SELECT * FROM Product_Details;

-- ==========================================
-- 22. STORED PROCEDURE 1
-- ==========================================

DELIMITER //

CREATE PROCEDURE GetCustomerDetails(
    IN input_customer_id INT
)
BEGIN
    SELECT *
    FROM Customers
    WHERE customer_id = input_customer_id;
END //

DELIMITER ;

CALL GetCustomerDetails(1);

-- ==========================================
-- 23. STORED PROCEDURE 2
-- ==========================================

DELIMITER //

CREATE PROCEDURE UpdateOrderStatus(
    IN input_order_id INT,
    IN new_status VARCHAR(20)
)
BEGIN
    UPDATE Orders
    SET order_status = new_status
    WHERE order_id = input_order_id;
END //

DELIMITER ;

CALL UpdateOrderStatus(5, 'Confirmed');

-- ==========================================
-- 24. TRIGGER: STOCK VALIDATION
-- ==========================================

DELIMITER //

CREATE TRIGGER Check_Product_Stock
BEFORE INSERT ON Order_Items
FOR EACH ROW
BEGIN
    DECLARE available_stock INT DEFAULT NULL;

    SELECT stock_quantity
    INTO available_stock
    FROM Inventory
    WHERE product_id = NEW.product_id;

    IF available_stock IS NULL THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Inventory record not found';
    END IF;

    IF NEW.quantity > available_stock THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Insufficient stock available';
    END IF;
END //

DELIMITER ;

-- ==========================================
-- 25. TRIGGER: AUTOMATIC STOCK REDUCTION
-- ==========================================

DELIMITER //

CREATE TRIGGER Reduce_Product_Stock
AFTER INSERT ON Order_Items
FOR EACH ROW
BEGIN
    UPDATE Inventory
    SET stock_quantity = stock_quantity - NEW.quantity
    WHERE product_id = NEW.product_id;
END //

DELIMITER ;

-- ==========================================
-- 26. TRIGGER: RESTORE RETURNED STOCK
-- ==========================================

DELIMITER //

CREATE TRIGGER Restore_Returned_Stock
AFTER UPDATE ON Returns
FOR EACH ROW
BEGIN
    IF NEW.return_status = 'Completed'
       AND OLD.return_status <> 'Completed' THEN

        UPDATE Inventory
        JOIN Order_Items
            ON Inventory.product_id = Order_Items.product_id
        SET Inventory.stock_quantity =
            Inventory.stock_quantity + Order_Items.quantity
        WHERE Order_Items.order_item_id = NEW.order_item_id;

    END IF;
END //

DELIMITER ;

-- ==========================================
-- 27. INDEXES
-- ==========================================

CREATE INDEX idx_product_name
ON Products(product_name);

CREATE INDEX idx_order_date
ON Orders(order_date);

CREATE INDEX idx_order_status
ON Orders(order_status);

-- ==========================================
-- 28. TRANSACTION EXAMPLES
-- ==========================================

-- ROLLBACK example:
-- START TRANSACTION;
-- UPDATE Products SET price = 60000
-- WHERE product_id = 1;
-- ROLLBACK;

-- COMMIT example:
-- START TRANSACTION;
-- UPDATE Products SET price = 950
-- WHERE product_id = 9;
-- COMMIT;

-- ==========================================
-- 29. FINAL VERIFICATION
-- ==========================================

SHOW TABLES;

SELECT * FROM Customers;
SELECT * FROM Categories;
SELECT * FROM Products;
SELECT * FROM Orders;
SELECT * FROM Order_Items;
SELECT * FROM Payments;
SELECT * FROM Returns;
SELECT * FROM Inventory;

SELECT * FROM Customer_Order_Details;
SELECT * FROM Product_Details;

SHOW TRIGGERS FROM ecommerce_db;

SHOW PROCEDURE STATUS
WHERE Db = 'ecommerce_db';

SHOW INDEX FROM Products;
SHOW INDEX FROM Orders;

-- END OF PROJECT