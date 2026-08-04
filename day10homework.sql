create database sales_reporting;
use sales_reporting;
create table sales_orders(
    order_id int,
    customer_name varchar(50),
    email varchar(50),
    order_date date,
    delivery_date date,
    sale_amount decimal(10,2)
);
insert into sales_orders(order_id, customer_name, email, order_date, delivery_date, sale_amount) values
(101,'RAVI kumar','RAVI@MAIL.COM','2024-01-10','2024-01-15',8500.00),
(102,'Sneha Rao','sneha@mail.com','2024-01-22','2024-01-28',9200.00),
(103,'Amit Shah','AMIT@mail.com','2024-02-05','2024-02-12',7800.00),
(104,'pooja mehta','pooja@mail.com','2024-02-18','2024-02-25',8600.00),
(105,'Karan Patel','KARAN@mail.com','2024-03-08','2024-03-16',9900.00),
(106,'Neha Singh','neha@mail.com','2024-03-20','2024-03-29',8700.00);
select trim (customer_name) from sales_orders;
select lower(email) from sales_orders;
select datediff(delivery_date, order_date) from sales_orders;
select date_add(order_date,interval 7 day) from sales_orders;
select date_format(order_date, '%Y-%m') as month,
sum(order_amount) as monthly_sales 
from orders 
group by month 
order by month;
select date_format(order_date, '%d-%b-%Y') as report_date,
sum(order_amount) as total_sales from orders group by report_date;