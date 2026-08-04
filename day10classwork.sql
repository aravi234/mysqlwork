create database ecommerce_analytics;
use ecommerce_analytics;
create table orders(
    order_id int primary key,
    customer_name varchar(100),
    city  varchar(50)
    order_date date,
    order_amount decimal(10,2)
);
insert into order(order_id, customer_name, city, order_date, order_amount) values
(1,'Rahul Kumar','delhi','2024-01-15',4500),
(2,'Anita Sharma','Mumbai','2024-01-20',5200),
(3,'neha singh','Delhi','2024-02-05',6100),
(4,'AMIT Verma','mumbai','2024-02-18',4800),
(5,'Pooja Mehta','Chennai','2024-03-02',7000),
(6,'karan patel','chennai','2024-03-25',5300);
select trim(customer_name) from orders;
select upper(city) from orders;
select customer_name,length(customer_name) from orders;
select year(order_date),month(order_date) from orders;
select order_date, date_format(order_date, '%D %M %Y') as formatted_date from orders;