create database company_analytics;
create table employee(
    emp_id INT,
    emp_name VARCHAR(50),
    department VARCHAR(50),
    salary INT
);
insert into employee (emp_id, emp_name, department, salary) values
(1, 'Rahul', 'IT', 60000),
(2, 'Anita', 'IT', 52000),
(3, 'Karan', 'HR', 45000),
(4, 'Neha', 'HR', 48000),
(5, 'Amit', 'Finance', 70000),
(6, 'Pooja', 'Finance', 65000);
select emp_id, emp_name, department, salary from employee e1
where salary > ( select avg(salary) from employee e2 where e1.department = e2.department);
create table customers (
    customer_id INT,
    customer_name VARCHAR(50)
);
create table orders (
    order_id INT,
    customer_id INT,
    amount INT
);
insert into customers (customer_id, customer_name) values
(1, 'Arun'),
(2, 'Meera'),
(3, 'John'),
(4, 'Priya'),
(5, 'Ravi');
insert into orders (order_id, customer_id, amount) values
(1, 1, 500),
(2, 2, 1000),
(3, 1, 1500),
(4, 3, 2000),
(5, 4, 2500),
(6, 5, 3000);
select * from customers c where exists (select * from orders o where c.customer_id = o.customer_id);
select * from customers c where not exists (select * from orders o where c.customer_id = o.customer_id);
select * from employees where salary > ANY (select salary from employees where department = 'HR');
select * from employees where salary > ALL (select salary from employees where department = 'HR'); --