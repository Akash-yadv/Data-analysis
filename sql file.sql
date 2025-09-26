
-- Internship Task 4: SQL for Data Analysis
-- Database: Ecommerce_SQL_Database
-- ==============================================
-- Step 1: Create Database
CREATE DATABASE IF NOT EXISTS ecommerce;
USE ecommerce;

-- Users Table
CREATE TABLE Users (
    user_id INT PRIMARY KEY,
    name VARCHAR(50),
    email VARCHAR(100),
    created_at DATE
);

-- Orders Table
CREATE TABLE Orders (
    order_id INT PRIMARY KEY,
    user_id INT,
    order_date DATE,
    amount DECIMAL(10,2),
    FOREIGN KEY (user_id) REFERENCES Users(user_id)
);

-- Products Table
CREATE TABLE Products (
    product_id INT PRIMARY KEY,
    name VARCHAR(100),
    category VARCHAR(50),
    price DECIMAL(10,2)
);

-- Order_Items Table
CREATE TABLE Order_Items (
    order_item_id INT PRIMARY KEY,
    order_id INT,
    product_id INT,
    quantity INT,
    FOREIGN KEY (order_id) REFERENCES Orders(order_id),
    FOREIGN KEY (product_id) REFERENCES Products(product_id)
);

-- Step 3: Insert Sample Data
INSERT INTO Users VALUES
(1, 'Akash', 'akash@email.com', '2025-01-01'),
(2, 'Sarthak', 'sarthak@email.com', '2025-02-01'),
(3, 'Anshika', 'anshika@email.com', '2025-03-01');

INSERT INTO Orders VALUES
(101, 1, '2025-03-10', 1500.00),
(102, 1, '2025-03-15', 2000.00),
(103, 2, '2025-03-16', 500.00),
(104, 3, '2025-03-20', NULL);  -- Example with NULL

INSERT INTO Products VALUES
(201, 'Laptop', 'Electronics', 50000.00),
(202, 'Mobile', 'Electronics', 20000.00),
(203, 'Book', 'Stationery', 500.00);

INSERT INTO Order_Items VALUES
(301, 101, 201, 1),
(302, 102, 202, 2),
(303, 103, 203, 3);

-- ==============================================
-- Step 4: Analysis Queries
-- ==============================================

-- 1. Basic SELECT, WHERE, ORDER BY, GROUP BY
SELECT order_id, user_id, amount
FROM Orders
WHERE amount > 1000
ORDER BY amount DESC;

SELECT user_id, SUM(amount) AS total_spent
FROM Orders
GROUP BY user_id
ORDER BY total_spent DESC;

-- 2. JOINS (INNER, LEFT, RIGHT)
-- INNER JOIN
SELECT u.user_id, u.name, o.order_id, o.amount
FROM Users u
INNER JOIN Orders o ON u.user_id = o.user_id;

-- LEFT JOIN
SELECT u.user_id, u.name, o.order_id, o.amount
FROM Users u
LEFT JOIN Orders o ON u.user_id = o.user_id;

-- RIGHT JOIN (if supported by your SQL system)
SELECT u.user_id, u.name, o.order_id, o.amount
FROM Users u
RIGHT JOIN Orders o ON u.user_id = o.user_id;

-- 3. Subquery: Users who spent more than average
SELECT user_id, name
FROM Users
WHERE user_id IN (
    SELECT user_id
    FROM Orders
    GROUP BY user_id
    HAVING SUM(amount) > (SELECT AVG(amount) FROM Orders)
);

-- 4. Aggregate Functions
SELECT SUM(amount) AS total_revenue,
       AVG(amount) AS avg_revenue
FROM Orders;

SELECT user_id, COUNT(order_id) AS total_orders
FROM Orders
GROUP BY user_id;

-- 5. Average Revenue per User
SELECT u.user_id, u.name, AVG(o.amount) AS avg_revenue_per_user
FROM Users u
JOIN Orders o ON u.user_id = o.user_id
GROUP BY u.user_id, u.name;

-- 6. Views
CREATE OR REPLACE VIEW TopSpenders AS
SELECT u.user_id, u.name, SUM(o.amount) AS total_spent
FROM Users u
JOIN Orders o ON u.user_id = o.user_id
GROUP BY u.user_id, u.name
ORDER BY total_spent DESC
LIMIT 5;

SELECT * FROM TopSpenders;

-- 7. Index Optimization
CREATE INDEX idx_orders_userid ON Orders(user_id);

-- 8. Handling NULLs
SELECT COALESCE(amount, 0) AS fixed_amount
FROM Orders;

SELECT COALESCE(name, 'Unknown') AS product_name
FROM Products;
