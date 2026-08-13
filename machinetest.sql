create database ecommerce_analytics;
use ecommerce_analytics;
create table customers (
    customer_id int primary key,
    customer_name varchar(100),
    email varchar(100),
    city varchar(50),
    signup_date date
);
create table products (
    product_id int,
    product_name varchar(100),
    category varchar(50),
    price decimal(10, 2)
);
create table orders (
    order_id int,
    customer_id int,
    order_date date,
    order_status varchar(20),
    total_amount decimal(10, 2),
    foreign key (customer_id) references customers(customer_id)
);
create table payments (
    payment_id int,
    order_id int,
    payment_date date,
    payment_mode varchar(50),
    payment_amount decimal(10, 2),
    foreign key (order_id) references orders(order_id)
);

LOAD DATA INFILE 'customers.csv'
INTO TABLE customers
FIELDS TERMINATED BY ','
IGNORE 1 ROWS;

LOAD DATA INFILE 'products.csv'
INTO TABLE products
FIELDS TERMINATED BY ','
IGNORE 1 ROWS;

LOAD DATA INFILE 'orders.csv'
INTO TABLE orders
FIELDS TERMINATED BY ','
IGNORE 1 ROWS;

LOAD DATA INFILE 'payments.csv'
INTO TABLE payments         
FIELDS TERMINATED BY ','
IGNORE 1 ROWS;

CREATE INDEX idx_orders_order_date
ON orders(order_date);

ALTER TABLE orders
MODIFY order_status VARCHAR(20) NOT NULL DEFAULT 'Pending';

ALTER TABLE customers
RENAME COLUMN city TO customer_city;

                  --section 2 DATA POPULATION

INSERT INTO customers
(customer_name, email, customer_city, signup_date)
VALUES
('Arjun Kumar', 'arjun.kumar@gmail.com', 'Chennai', '2025-01-15'),
('Priya Nair', 'priya.nair@gmail.com', 'Kochi', '2025-02-20'),
('Rahul Menon', 'rahul.menon@gmail.com', 'Bengaluru', '2025-03-10'),
('Sneha Thomas', 'sneha.thomas@gmail.com', 'Thiruvananthapuram', '2025-04-05'),
('Vishnu Raj', 'vishnu.raj@gmail.com', NULL, '2025-05-18'),
('Anjali Sharma', 'anjali.sharma@gmail.com', 'Mumbai', '2025-06-25'),
('Kiran Das', 'kiran.das@gmail.com', 'Coimbatore', '2025-07-12'),
('Meera Joseph', 'meera.joseph@gmail.com', 'Kochi', '2025-08-30');

INSERT INTO products
(product_name, category, price)
VALUES
('Laptop', 'Electronics', 65000.00),
('Wireless Mouse', 'Accessories', 1200.00),
('Keyboard', 'Accessories', 2500.00),
('Smartphone', 'Electronics', 32000.00),
('Headphones', 'Accessories', 4500.00),
('Smart Watch', 'Wearables', 8500.00),
('Tablet', 'Electronics', 28000.00),
('USB-C Charger', 'Accessories', 1800.00);

INSERT INTO orders
(customer_id, order_date, order_status, total_amount)
VALUES
(1, '2025-01-20', 'Delivered', 65000.00),
(2, '2025-02-15', 'Delivered', 33700.00),
(3, '2025-03-25', 'Shipped', 5700.00),
(1, '2025-04-10', 'Delivered', 32000.00),
(4, '2025-05-05', 'Processing', 8500.00),
(5, '2025-06-18', 'Pending', 29800.00),
(6, '2025-07-22', 'Delivered', 4500.00),
(2, '2025-08-14', 'Shipped', 34500.00),
(3, '2025-09-02', 'Pending', 28000.00),
(1, '2025-10-12', 'Cancelled', 1200.00),
(4, '2025-11-08', 'Delivered', 68000.00),
(6, '2025-12-20', 'Processing', 10300.00);

INSERT INTO payments
(order_id, payment_date, payment_mode, payment_amount)
VALUES
(1, '2025-01-20', 'Card', 65000.00),
(2, '2025-02-15', 'UPI', 33700.00),
(3, '2025-03-25', 'Cash', 5700.00),
(4, '2025-04-10', 'Card', 32000.00),
(5, '2025-05-05', 'UPI', 8500.00),
(7, '2025-07-22', 'Net Banking', 4500.00),
(8, '2025-08-14', NULL, 34500.00),
(11, '2025-11-08', 'Card', 68000.00),
(12, '2025-12-20', 'UPI', 10300.00);

                      --SECTION 3: Data Retrieval & Conditional Analysis

SELECT * FROM customers;

SELECT
customer_name,
customer_city
FROM customers;

SELECT
customer_city,
COUNT(*) AS customer_count
FROM customers
WHERE customer_city IS NOT NULL
GROUP BY customer_city
HAVING COUNT(*) > 1;

SELECT
customer_id AS `Customer ID`,
customer_name AS `Customer Name`,
email AS `Email Address`,
customer_city AS `Customer City`,
signup_date AS `Signup Date`
FROM customers;

SELECT
order_id AS `Order ID`,
customer_id AS `Customer ID`,
order_date AS `Order Date`,
order_status AS `Order Status`,
total_amount AS `Order Amount`
FROM orders
WHERE order_status IN ('Delivered', 'Shipped')
AND order_status = 'Cancelled';

SELECT
order_id,
customer_id,
order_date,
order_status,
total_amount
FROM orders
WHERE customer_id IN (1, 2, 4, 6);

SELECT
order_id,
customer_id,
order_date,
order_status,
total_amount
FROM orders
WHERE total_amount BETWEEN 10000 AND 50000;

SELECT
customer_id,
customer_name,
customer_city
FROM customers
WHERE customer_name LIKE 'A%';

SELECT
customer_id,
customer_name,
email
FROM customers
WHERE customer_city IS NULL;

SELECT
order_id AS `Order ID`,
customer_id AS `Customer ID`,
order_date AS `Order Date`,
order_status AS `Status`,
total_amount AS `Order Amount`
FROM orders
ORDER BY order_date DESC
LIMIT 5;

                     --SECTION 4: DATA AGGREGATION & ANALYTICAL INSIGHTS

SELECT
COUNT(*) AS total_customers
FROM customers;

SELECT
SUM(total_amount) AS total_revenue
FROM orders
WHERE total_amount IS NOT NULL;

SELECT
ROUND(AVG(total_amount), 2) AS average_order_value
FROM orders
WHERE total_amount IS NOT NULL;

SELECT
MIN(total_amount) AS minimum_order_value,
MAX(total_amount) AS maximum_order_value
FROM orders
WHERE total_amount IS NOT NULL;

SELECT
order_status AS `Order Status`,
COUNT(*) AS `Number of Orders`,
SUM(total_amount) AS `Total Revenue`,
ROUND(AVG(total_amount), 2) AS `Average Order Value`
FROM orders
GROUP BY order_status
ORDER BY `Total Revenue` DESC;

SELECT
customer_id AS `Customer ID`,
COUNT(order_id) AS `Total Orders`,
SUM(total_amount) AS `Total Spending`
FROM orders
GROUP BY customer_id
HAVING SUM(total_amount) > 50000
ORDER BY `Total Spending` DESC;

SELECT
order_status AS `Order Status`,
COUNT(*) AS `Order Count`,
SUM(total_amount) AS `Revenue`
FROM orders
GROUP BY order_status;

SELECT
customer_id AS `Customer ID`,
SUM(total_amount) AS `Total Spending`,
RANK() OVER 
(ORDER BY SUM(total_amount) DESC) AS `Customer Rank`
FROM orders
WHERE total_amount IS NOT NULL
GROUP BY customer_id
ORDER BY `Customer Rank`;

SELECT
order_id AS `Order ID`,
customer_id AS `Customer ID`,
order_date AS `Order Date`,
order_status AS `Order Status`,
total_amount AS `Order Value`
FROM orders
WHERE total_amount IS NOT NULL
ORDER BY total_amount DESC
LIMIT 5;

            -- SECTION 5: Relationships, Logic & Data Quality

SELECT
c.customer_id AS `Customer ID`,
c.customer_name AS `Customer Name`,
c.customer_city AS `Customer City`,
o.order_id AS `Order ID`,
o.order_date AS `Order Date`,
o.order_status AS `Order Status`,
o.total_amount AS `Order Amount`
FROM customers c
INNER JOIN orders o
ON c.customer_id = o.customer_id
ORDER BY o.order_date;

SELECT
c.customer_id AS `Customer ID`,
c.customer_name AS `Customer Name`,
c.customer_city AS `Customer City`
FROM customers c
LEFT JOIN orders o
ON c.customer_id = o.customer_id
WHERE o.order_id IS NULL;

SELECT
o.order_id AS `Order ID`,
o.customer_id AS `Customer ID`,
o.order_date AS `Order Date`,
o.total_amount AS `Order Amount`,
p.payment_id AS `Payment ID`,
p.payment_date AS `Payment Date`,
p.payment_mode AS `Payment Mode`,
p.payment_amount AS `Payment Amount`
FROM orders o
INNER JOIN payments p
ON o.order_id = p.order_id
ORDER BY o.order_date;

SELECT
c.customer_id AS `Customer ID`,
c.customer_name AS `Customer Name`,
c.customer_city AS `Customer City`,
o.order_id AS `Order ID`,
o.order_date AS `Order Date`,
o.order_status AS `Order Status`,
o.total_amount AS `Order Amount`,
p.payment_id AS `Payment ID`,
p.payment_date AS `Payment Date`,
p.payment_mode AS `Payment Mode`,
p.payment_amount AS `Payment Amount`
FROM customers c
LEFT JOIN orders o
ON c.customer_id = o.customer_id
LEFT JOIN payments p
ON o.order_id = p.order_id
ORDER BY c.customer_id, o.order_date;

        -- PART B 

SELECT
customer_id,
SUM(total_amount) AS total_spending
FROM orders
WHERE total_amount IS NOT NULL
GROUP BY customer_id
HAVING SUM(total_amount) > (SELECT AVG(customer_total)
FROM 
(SELECT customer_id,SUM(total_amount) AS customer_total
FROM orders
WHERE total_amount IS NOT NULL
GROUP BY customer_id) AS customer_summary)
ORDER BY total_spending DESC;

SELECT
    order_id AS `Order ID`,
    total_amount AS `Order Amount`,
    ROUND(
        (total_amount / (
            SELECT SUM(total_amount)
            FROM orders
            WHERE total_amount IS NOT NULL
        )) * 100,
        2
    ) AS `Revenue Contribution %`
FROM orders
WHERE total_amount IS NOT NULL
ORDER BY `Revenue Contribution %` DESC;

SELECT
o.order_id AS `Order ID`,
o.total_amount AS `Order Amount`,
p.payment_amount AS `Payment Amount`
FROM orders o
JOIN payments p
ON o.order_id = p.order_id
WHERE p.payment_amount < o.total_amount;

SELECT
c.customer_id AS `Customer ID`,
c.customer_name AS `Customer Name`
FROM customers c
WHERE EXISTS (SELECT 1 FROM orders o
WHERE o.customer_id = c.customer_id);

SELECT
o.order_id AS `Order ID`,
o.customer_id AS `Customer ID`,
o.total_amount AS `Order Amount`
FROM orders o
WHERE o.total_amount > (SELECT AVG(o2.total_amount)
FROM orders o2
WHERE o2.customer_id = o.customer_id)
ORDER BY o.total_amount DESC;

          -- PART C : DATA CLEANING

SELECT
email, COUNT(*) AS duplicate_count
FROM customers
WHERE email IS NOT NULL
GROUP BY email
HAVING COUNT(*) > 1;

SELECT
customer_id,
customer_name,
customer_city
FROM customers
WHERE customer_city IS NULL
OR TRIM(customer_city) = '';

UPDATE customers
SET customer_city = 'Unknown'
WHERE customer_city IS NULL
OR TRIM(customer_city) = '';

SELECT
payment_id,
order_id,
payment_mode,
payment_amount
FROM payments
WHERE payment_mode IS NULL
OR TRIM(payment_mode) = '';

SELECT
order_id,
DATE(order_date) AS formatted_order_date
FROM orders;

UPDATE customers
SET customer_name = TRIM(customer_name);

UPDATE customers
SET customer_city = TRIM(customer_city);

UPDATE customers
SET email = LOWER(TRIM(email));

                --SECTION 6: Dates, Views & Reporting Readiness

SELECT
order_id AS `Order ID`,
order_date AS `Order Date`,
YEAR(order_date) AS `Year`,
MONTH(order_date) AS `Month Number`,
MONTHNAME(order_date) AS `Month`,
QUARTER(order_date) AS `Quarter`,
DAY(order_date) AS `Day`
FROM orders
ORDER BY order_date;

SELECT
YEAR(order_date) AS `Year`,
COUNT(*) AS `Total Orders`,
SUM(total_amount) AS `Total Revenue`
FROM orders
GROUP BY YEAR(order_date)
ORDER BY `Year`;

SELECT
order_id AS `Order ID`,
DATE_FORMAT(order_date, '%d-%b-%Y') AS `Order Date`,
order_status AS `Order Status`,
total_amount AS `Order Amount`
FROM orders
ORDER BY order_date;

           -- part b

CREATE VIEW high_value_orders AS
SELECT
order_id AS `Order ID`,
customer_id AS `Customer ID`,
order_date AS `Order Date`,
order_status AS `Order Status`,
total_amount AS `Order Amount`
FROM orders
WHERE total_amount >= 50000
AND order_status <> 'Cancelled';

SELECT *
FROM customer_order_summary
ORDER BY `Total Spending` DESC;

DROP VIEW IF EXISTS high_value_orders;

