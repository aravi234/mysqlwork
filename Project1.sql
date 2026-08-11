CREATE DATABASE project1;
USE project1;
CREATE TABLE employee_data (
employee_id INT,
first_name VARCHAR(50),
last_name VARCHAR(50),
email VARCHAR(100),
department VARCHAR(50),
hire_date DATE,
salary INT,
phone_number VARCHAR(20),
city VARCHAR(50),
state VARCHAR(10)
);
INSERT INTO employee_data VALUES
(1,'John','Doe','john.doe@example.com','HR','2020-01-15',60000,'555-1234','New York','NY'),
(2,'Jane','Smith','jane.smith@company.com','IT','2021-03-21',70000,'555-5678','Los Angeles','CA'),
(3,'Michael','Johnson','michael.johnson@domain.com','HR','2022-06-13',55000,'555-9876','Chicago','IL'),
(4,'Emily','Davis','emily.davis@example.com','Sales','2019-11-02',80000,'555-3456','Boston','MA'),
(5,NULL,'Brown',NULL,'Marketing','2018-08-25',75000,'555-6543','Dallas','TX'),
(6,'Robert',NULL,'robert.smith@domain.com','IT','2020-02-05',72000,'555-2345','Miami','FL'),
(7,NULL,NULL,'sarah.white@example.com','HR','2019-01-01',NULL,'555-5432','Austin','TX'),
(8,'Sarah','White','sarah.white@example.com','Marketing','2021-11-15',65000,'555-7654','Denver','CO'),
(9,'Andy','Lee','andy.lee@company.com','Sales','2023-03-09',60000,'555-8765','Atlanta','GA'),
(10,'Peter',NULL,'peter.jones@company.com','IT','2020-09-14',73000,'555-4321','Orlando','FL'),
(11,'Jessica','Taylor','jessica.taylor@example.com','Sales','2022-07-07',68000,NULL,'San Diego','CA'),
(12,NULL,NULL,NULL,'HR','2020-05-30',70000,NULL,'Seattle','WA'),
(13,'John','Doe','john.doe@example.com','HR','2021-10-01',61000,'555-1234','New York','NY'),
(14,'Karen','Green','karen.green@domain.com','Sales','2017-04-18',75000,'555-6789','Portland','OR'),
(15,'Tim','White','tim.white@company.com','Marketing','2019-12-01',74000,'555-3456','Houston','TX'),
(16,NULL,'Johnson',NULL,'HR','2018-06-22',56000,'555-9876','Phoenix','AZ'),
(17,'Claire','Miller','claire.miller@domain.com','IT','2023-01-10',70000,'555-8765','Miami','FL'),
(18,'Steve','Moore','steve.moore@company.com','Marketing','2020-03-20',67000,NULL,'Tampa','FL'),
(19,'Mary','Thomas','mary.thomas@domain.com','Sales','2021-06-30',75000,'555-4321','Chicago','IL'),
(20,'Adam','Clark','adam.clark@example.com','HR','2021-04-10',71000,'555-8765','Los Angeles','CA');

SELECT 
    department,
    COUNT(*) AS employee_count
FROM employee_data
GROUP BY department
ORDER BY employee_count DESC;        --first question ans

SELECT 
    department,
    COUNT(*) AS employee_count,
    ROUND(AVG(DATEDIFF(CURDATE(), hire_date) / 365.25), 2) 
    AS average_years_with_company
FROM employee_data
WHERE hire_date IS NOT NULL
GROUP BY department
ORDER BY average_years_with_company DESC; --second question ans

SELECT
    department,
    COUNT(salary) AS employees_with_salary,
    ROUND(AVG(salary), 2) AS average_salary,
    MIN(salary) AS minimum_salary,
    MAX(salary) AS maximum_salary
FROM employee_data
WHERE salary IS NOT NULL
GROUP BY department
ORDER BY average_salary DESC;   --third question ans

SELECT
    YEAR(hire_date) AS hire_year,
    COUNT(*) AS employees_hired
FROM employee_data
WHERE hire_date IS NOT NULL
GROUP BY YEAR(hire_date)
ORDER BY hire_year;      --fourth question ans

SELECT
    state,city,
    COUNT(*) AS employee_count
FROM employee_data
WHERE state IS NOT NULL
  AND city IS NOT NULL
GROUP BY state, city
ORDER BY employee_count DESC, state, city;  --sixth question ans
 
SELECT
    CASE
        WHEN TIMESTAMPDIFF(YEAR, hire_date, CURDATE()) BETWEEN 0 AND 2
            THEN '0-2 years'
        WHEN TIMESTAMPDIFF(YEAR, hire_date, CURDATE()) BETWEEN 2 AND 5
            THEN '2-5 years'
        ELSE 'More than 5 years'
    END AS tenure_group,
    COUNT(*) AS employee_count
FROM employee_data
WHERE hire_date IS NOT NULL
GROUP BY tenure_group
ORDER BY employee_count DESC;    -- eighth question ans

SELECT
    department,
    COUNT(salary) AS employee_count,
    ROUND(AVG(salary), 2) AS average_salary,
    MIN(salary) AS minimum_salary,
    MAX(salary) AS maximum_salary
FROM employee_data
WHERE salary IS NOT NULL
GROUP BY department
ORDER BY average_salary DESC;  -- ninth question ans

SELECT
    CORR(DATEDIFF(hire_date, '2017-01-01'),
    salary) AS salary_hire_date_correlation
FROM employee_data
WHERE hire_date IS NOT NULL
  AND salary IS NOT NULL;   -- tenth question ans


























































