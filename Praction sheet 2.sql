CREATE DATABASE electronic_hub;
USE electronic_hub;

CREATE TABLE customers (
customer_id INT PRIMARY KEY,
customer_name VARCHAR(50),
city VARCHAR(50)
);

INSERT INTO customers (customer_id, customer_name, city)
VALUES
(101, 'Aman', 'Pune'),
(102, 'Riya', 'Mumbai'),
(103, 'Mohit', 'Delhi'),
(104, 'Sneha', 'Pune'),
(105, 'Raj', 'Nagpur');
INSERT INTO customers
VALUES (106, 'Kavya', 'Pune');

SELECT * FROM customers;

CREATE TABLE orders (
order_id INT PRIMARY KEY,
customer_id INT,
product VARCHAR(20),
amount INT NOT NULL,

FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

INSERT INTO orders (order_id, customer_id, product, amount)
VALUES
(201, 101, 'Laptop', 55000),
(202, 102, 'Mobile', 20000),
(203, 101, 'Keyboard', 1500),
(204, 103, 'Laptop', 60000),
(205, 104, 'Mouse', 800),
(206, 105, 'Mobile', 25000),
(207, 102, 'Laptop', 50000);

SELECT * FROM orders;

-- Level 3: SQL JOINs

-- 21. Display customer names along with their orders.
SELECT 
customers.customer_name, orders.order_id, orders.product, orders.amount
FROM customers 
INNER JOIN orders 
ON customers.customer_id = orders.customer_id;

-- 22. Find customers who have placed orders.
SELECT
customers.customer_name, orders.order_id, orders.product, orders.amount
FROM customers
INNER JOIN orders
ON customers.customer_id = orders.customer_id;

-- 23. Find customers who have never placed an order.
SELECT
customers.customer_name,customers.customer_id
FROM customers
LEFT JOIN orders
ON customers.customer_id = orders.customer_id
WHERE orders.order_id IS NULL;

-- 24. Display customer names and their total spending.
SELECT 
customers.customer_name, SUM(orders.amount) AS total_spending
FROM customers
INNER JOIN orders
ON customers.customer_id = orders.customer_id
GROUP BY customers.customer_id, customers.customer_name;

-- 25. Find the highest-value order placed by each customer.
SELECT
customers.customer_name,
MAX(orders.amount) AS highest_order
FROM customers
INNER JOIN orders
ON customers.customer_id = orders.customer_id
GROUP BY customers.customer_id, customers.customer_name;

-- 26. Find customers who purchased a Laptop.
SELECT
c.customer_name, o.product
FROM customers AS c
INNER JOIN orders AS o
ON c.customer_id = o.customer_id
WHERE o.product = "Laptop";

-- 27. Calculate the total revenue generated from all orders.
SELECT
product, SUM(amount)  AS total_revenue,
(SELECT SUM(amount) FROM orders) AS full_revenue
FROM orders
GROUP BY product;

-- 28. Find customers who placed more than one order.
SELECT
c.customer_name, COUNT(o.order_id) AS total_orders
FROM customers AS c
INNER JOIN orders AS o
ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.customer_name
HAVING COUNT(o.order_id) > 1;
