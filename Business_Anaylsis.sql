CREATE DATABASE business_analysis;
USE business_analysis;
CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(50),
    city VARCHAR(50)
);
INSERT INTO customers VALUES
(1, 'Arun', 'Chennai'),
(2, 'Bala', 'Cuddalore'),
(3, 'Priya', 'Salem'),
(4, 'Kumar', 'Chennai'),
(5, 'Divya', 'Pondicherry'),
(6, 'Ravi', 'Madurai'),
(7, 'Meena', 'Trichy'),
(8, 'Siva', 'Chennai'),
(9, 'Ram', 'Salem'),
(10, 'Anu', 'Cuddalore');
select * from customers;
CREATE TABLE products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(50),
    category VARCHAR(50),
    price DECIMAL(10,2)
);
INSERT INTO products VALUES
(101, 'Laptop', 'Electronics', 50000.00),
(102, 'Mobile', 'Electronics', 20000.00),
(103, 'Headphones', 'Electronics', 2500.00),
(104, 'Chair', 'Furniture', 5000.00),
(105, 'Table', 'Furniture', 8000.00),
(106, 'Keyboard', 'Electronics', 1500.00),
(107, 'Mouse', 'Electronics', 1000.00),
(108, 'Monitor', 'Electronics', 12000.00),
(109, 'Printer', 'Electronics', 15000.00),
(110, 'Sofa', 'Furniture', 25000.00);
select * from products;
CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_id INT REFERENCES customers(customer_id),
    product_id INT REFERENCES products(product_id),
    quantity INT,
    order_date DATE
);
INSERT INTO orders VALUES
(1, 1, 101, 2, '2026-01-10'),
(2, 2, 102, 1, '2026-01-12'),
(3, 3, 103, 3, '2026-01-15'),
(4, 4, 104, 2, '2026-01-18'),
(5, 5, 105, 1, '2026-01-20');
select * from orders;
CREATE TABLE payments (
    payment_id INT PRIMARY KEY,
    order_id INT REFERENCES orders(order_id),
    payment_date DATE,
    payment_method VARCHAR(30),
    amount DECIMAL(10,2)
);
INSERT INTO payments VALUES
(1, 1, '2026-01-10', 'UPI', 100000),
(2, 2, '2026-01-12', 'Cash', 25000),
(3, 3, '2026-01-15', 'Card', 15000),
(4, 4, '2026-01-18', 'UPI', 16000),
(5, 5, '2026-01-20', 'Cash', 2000);
select * from payments;
-- -where--  
SELECT *
FROM customers
WHERE customer_name LIKE 'A%';

SELECT *
FROM products
WHERE price BETWEEN 500 AND 2000;

SELECT *
FROM customers
WHERE city IN ('Chennai', 'Salem', 'Cuddalore');
-- groupby-- 
SELECT product_id, SUM(quantity) AS total_quantity
FROM orders
GROUP BY product_id;

SELECT customer_id, COUNT(*) AS total_orders
FROM orders
GROUP BY customer_id;

SELECT customer_id, COUNT(*) AS total_orders
FROM orders
GROUP BY customer_id
HAVING COUNT(*) >= 1;

-- join--
SELECT c.customer_name, o.order_id, o.order_date
FROM customers c
INNER JOIN orders o
ON c.customer_id = o.customer_id;

-- subquery-- 
SELECT *
FROM products
WHERE price > (SELECT AVG(price)FROM products);

SELECT *
FROM products
WHERE price = (SELECT MAX(price)FROM products);






