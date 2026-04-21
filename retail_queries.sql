CREATE DATABASE IF NOT EXISTS retail_store_analysis;
USE retail_store_analysis;

CREATE TABLE customers_data (
    cust_id INT PRIMARY KEY,
    cust_name VARCHAR(50),
    city VARCHAR(50)
);

CREATE TABLE product_data (
    prod_id INT PRIMARY KEY,
    prod_name VARCHAR(50),
    category VARCHAR(50),
    price DECIMAL(10,2)
);

CREATE TABLE order_data (
    order_id INT PRIMARY KEY,
    cust_id INT,
    order_date DATE,
    FOREIGN KEY (cust_id) REFERENCES customers_data(cust_id)
);

CREATE TABLE order_items (
    order_id INT,
    prod_id INT,
    quantity INT,
    FOREIGN KEY (order_id) REFERENCES order_data(order_id),
    FOREIGN KEY (prod_id) REFERENCES product_data(prod_id)
);

INSERT INTO customers_data VALUES
(1, 'Rahul', 'Hyderabad'),
(2, 'Ananya', 'Bangalore'),
(3, 'Kiran', 'Chennai');

INSERT INTO product_data VALUES
(201, 'Headphones', 'Electronics', 3000),
(202, 'Mobile', 'Electronics', 25000),
(203, 'Jacket', 'Fashion', 4000);

INSERT INTO order_data VALUES
(1, 1, '2026-04-01'),
(2, 2, '2026-04-03'),
(3, 1, '2026-04-15');
INSERT INTO order_items VALUES
(1, 201, 2),
(2, 202, 1),
(3, 203, 1);

SELECT p.prod_name, SUM(oi.quantity) AS total_sold
FROM product_data p
JOIN order_items oi ON p.prod_id = oi.prod_id
GROUP BY p.prod_name
ORDER BY total_sold DESC;

SELECT MONTH(o.order_date) AS month,
       SUM(p.price * oi.quantity) AS revenue
FROM order_data o
JOIN order_items oi ON o.order_id = oi.order_id
JOIN product_data p ON p.prod_id = oi.prod_id
GROUP BY month;

SELECT c.cust_name,
       SUM(p.price * oi.quantity) AS total_spent
FROM customers_data c
JOIN order_data o ON c.cust_id = o.cust_id
JOIN order_items oi ON o.order_id = oi.order_id
JOIN product_data p ON p.prod_id = oi.prod_id
GROUP BY c.cust_name
ORDER BY total_spent DESC;

SELECT p.category,
       SUM(p.price * oi.quantity) AS category_sales
FROM product_data p
JOIN order_items oi ON p.prod_id = oi.prod_id
GROUP BY p.category;

SELECT cust_name
FROM customers_data
WHERE cust_id NOT IN (
    SELECT DISTINCT cust_id FROM order_data
);
