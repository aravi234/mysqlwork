create database retail_analytics;
create table customers(
    customer_id int primary key,
    full_name varchar(100),
    gender enum('Male', 'Female'),
    city varchar(50),
    is_active boolean
);
create table products(
    product_id int primary key,
    product_name varchar(100),
    category varchar(50),
    price decimal(10,2),
    manufacturing_year year
);
alter table products add stock_count int;
create table orders(
    order_id int primary key,
    customer_id int,
    order_date date,
    total_amount decimal(10,2)
);
