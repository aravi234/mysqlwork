create database sales_analytics;
create table salesperson (
    sales_id int auto_increment primary key,
    sales_name varchar(50) not null,
    region varchar(50) not null,
    email varchar(50) unique,
    joining_date date,
    _status varchar(20) default 'active',
); --creating table salesperson
create table sales_order (
    order_id int auto_increment primary key,
    sales_id int,
    order_amount decimal(10,2),
    order_date date,
    constraint fk_salesperson
        foreign key (sales_id) references salespersons(sales_id)
);  --creating table sales_order 
insert into salesperson (sales_name, region, email, joining_date, _status) values
('John Doe', 'North', 'john.doe@example.com', '2023-01-01', 'active'),
('Jane Smith', 'South', 'jane.smith@example.com', '2023-01-01', 'active'),
('Mike Johnson', 'East', 'mike.johnson@example.com', '2023-01-01', 'active'),
('Emily Davis', 'West', 'emily.davis@example.com', '2023-01-01', 'active'),
('David Brown', 'North', 'david.brown@example.com', '2023-01-01', 'active'),
('Sarah Wilson', 'South', 'sarah.wilson@example.com', '2023-01-01', 'active'),
('Chris Lee', 'East', 'chris.lee@example.com', '2023-01-01', 'active'),
('Anna White', 'West', 'anna.white@example.com', '2023-01-01', 'active');
insert into sales_order (sales_id, order_amount, order_date) values
(1, 1000.00, '2023-01-15'),
(2, 1500.00, '2023-01-20'),
(3, 2000.00, '2023-01-25'),
(4, 2500.00, '2023-01-30'),
(5, 3000.00, '2023-02-05'),
(6, 3500.00, '2023-02-10'),
(7, 4000.00, '2023-02-15'),
(8, 4500.00, '2023-02-20'),
(9, 18000.00, '2024-02-01'),
(10, 24000.00, '2024-02-03'),
(11, 13000.00, '2024-02-06'),
(12, 17000.00, '2024-02-08'),
(13, 28500.00, '2024-02-10'),
(14, 21000.00, '2024-02-12'),
(15, 39000.00, '2024-02-15');
select * from salesperson; --show all data in salesperson table
select distinct region from salesperson;
select sales_name as executive_name from salespersons; --showing sales_name as exectutive_name
select order_amount as total_value from sales_orders;
create index idx_region on salespersons(region);
