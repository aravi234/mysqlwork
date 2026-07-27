create database company_analytics;
create table employees(
    emp_id INT Auto_increment,
    emp_name VARCHAR(50) NOT NULL,
    department VARCHAR(30) NOT NULL,
    city VARCHAR(30),
    email VARCHAR(50) UNIQUE,
    salary DECIMAL(10, 2) DEFAULT 25000,
    age INT
); 
insert into employees(emp_name, department, city, email, salary, age) values
('Tech Solutions', 'IT', 'New York', 'john.doe@techsolutions.com', 75000, 30),
('Green Energy', 'Engineering', 'San Francisco', 'jane.smith@greenenergy.com', 80000, 35),
('Health Plus', 'Healthcare', 'Chicago', 'bob.johnson@healthplus.com', 70000, 40),
('EduTech', 'Education', 'Boston', 'alice.brown@edutech.com', 65000, 28),
('FinCorp', 'Finance', 'New York', 'charlie.davis@fincorp.com', 85000, 45),
('AutoMakers', 'Manufacturing', 'Detroit', 'david Wilson@automakers.com', 72000, 38),
('Foodies', 'Hospitality', 'Los Angeles', 'emma.garcia@foodies.com', 60000, 32),
('TravelCo', 'Tourism', 'Miami', 'frank.miller@travelco.com', 70000, 36),
('MediaWorks', 'Media', 'Los Angeles', 'grace.lee@mediaworks.com', 75000, 34),
('RetailHub', 'Retail', 'Chicago', 'henry.wilson@retailhub.com', 68000, 31);
select * from employees;
select emp_name, department,salary from employees;
select distinct department from employees;
select emp_name as employee_name from employees;
select e.emp_name, e.city from employees as e;
select * from employees where salary > 70000; -- whole data will be printed where  salary is greater than 70000
select emp_name,salary from employees where salary > 70000; /* only emp_name and salary will be printed where salary is greater than 70000
here name and salary column will only be printed */ 


