CREATE DATABASE business_analysis;
USE business_analysis;

-- Create Sales Table
CREATE TABLE sales (
    sale_id INT PRIMARY KEY,
    customer_name VARCHAR(100),
    product_name VARCHAR(100),
    category VARCHAR(50),
    quantity INT,
    price DECIMAL(10,2),
    region VARCHAR(50),
    sale_date DATE
);

-- Insert Sales Data
INSERT INTO sales VALUES
(1,'Arun','Laptop','Electronics',2,45000,'Chennai','2026-01-05'),
(2,'Priya','Mobile','Electronics',3,15000,'Coimbatore','2026-01-08'),
(3,'Kumar','Chair','Furniture',5,2500,'Chennai','2026-01-10'),
(4,'Divya','Table','Furniture',2,5000,'Madurai','2026-01-12'),
(5,'Rahul','Headphones','Electronics',4,2000,'Trichy','2026-01-15'),
(6,'Sneha','Laptop','Electronics',1,45000,'Madurai','2026-01-18'),
(7,'Vijay','Chair','Furniture',3,2500,'Coimbatore','2026-01-20'),
(8,'Meena','Mobile','Electronics',2,15000,'Chennai','2026-01-22'),
(9,'Ajay','Table','Furniture',4,5000,'Trichy','2026-01-25'),
(10,'Kavya','Headphones','Electronics',5,2000,'Madurai','2026-01-28');

-- Create Products Table
CREATE TABLE products (
    product_name VARCHAR(100) PRIMARY KEY,
    supplier VARCHAR(100),
    stock INT
);

INSERT INTO products VALUES
('Laptop','Dell Suppliers',20),
('Mobile','Samsung Suppliers',50),
('Chair','Furniture World',30),
('Table','Furniture World',15),
('Headphones','Audio Tech',40);

-- Basic Analysis
SELECT * FROM sales;

SELECT * FROM sales
WHERE region = 'Chennai';

SELECT * FROM sales
ORDER BY price DESC;

-- Category Analysis
SELECT category, COUNT(*) AS total_sales
FROM sales
GROUP BY category;

-- Revenue Analysis
SELECT SUM(quantity * price) AS total_revenue
FROM sales;

-- Average Price
SELECT AVG(price) AS average_price
FROM sales;

-- Region Analysis
SELECT region, COUNT(*) AS total_orders,
SUM(quantity * price) AS revenue
FROM sales
GROUP BY region;

-- JOIN
SELECT sales.customer_name, sales.product_name,
sales.quantity, products.supplier, products.stock
FROM sales
INNER JOIN products
ON sales.product_name = products.product_name;

-- Highest Revenue Product
SELECT product_name,
SUM(quantity * price) AS total_revenue
FROM sales
GROUP BY product_name
ORDER BY total_revenue DESC;

-- HAVING
SELECT category,
SUM(quantity * price) AS revenue
FROM sales
GROUP BY category
HAVING revenue > 50000;

-- Business Insights
SELECT product_name, SUM(quantity) AS total_quantity
FROM sales
GROUP BY product_name
ORDER BY total_quantity DESC;

SELECT region, SUM(quantity * price) AS revenue
FROM sales
GROUP BY region
ORDER BY revenue DESC LIMIT 1;

SELECT customer_name, SUM(quantity * price) AS total_spent
FROM sales
GROUP BY customer_name
ORDER BY total_spent DESC LIMIT 1;