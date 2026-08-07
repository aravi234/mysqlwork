create database sales_report;
use sales_report;
create table sales_orders(
    order_id int,
    order_date date,
    customer_id int,
    product_name varchar(50),
    sales_amount decimal(10,2)
);
insert into sales_orders values
(501, '2024-01-05', 1, 'Laptop', 60000),
(502, '2024-01-06', 2, 'Mobile', 28000),
(503, '2024-01-06', 1, 'Laptop', 55000),
(504, '2024-01-10', 3, 'Headphones', 4000),
(505, '2024-01-12', 4, 'Mobile', 30000),
(506, '2024-01-15', 2, 'Laptop', 62000),
(507, '2024-01-18', 5, 'Tablet', 22000),
(508, '2024-01-20', 3, 'Mobile', 29000),
(509, '2024-01-22', 1, 'Tablet', 21000),
(510, '2024-01-25', 4, 'Laptop', 58000);
select SUM(sales_amount) as Total_Revenue -- first question
from sales_orders;
select product_name, SUM(sales_amount) as Total_Sales -- second question
from sales_orders group by product_name; 

SELECT product_name,SUM(sales_amount) AS total_revenue -- third question
FROM sales_orders GROUP BY product_name ORDER BY total_revenue DESC LIMIT 1;

SELECT customer_id, COUNT(*) AS orders_count -- fourth question
FROM sales_orders GROUP BY customer_id;

select product_name, SUM(sales_amount) as total_sales -- fifth question
from sales_orders group by product_name order by total_sales desc;