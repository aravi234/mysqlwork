create database training_analytics;
create table trainees(
trainee_id int primary key,
trainee_name varchar(50),
city varchar(50),
department varchar(50),
stipend decimal(10,2),
age int 
);
INSERT INTO trainees (trainee_id, trainee_name, city, department, stipend, age)
VALUES (1, 'Tony Stark', 'New York', 'Engineering', 5000, 25),
       (2, 'Steve Rogers', 'Washington', 'Marketing', 3000, 24),
       (3, 'Natasha Romanoff', 'Los Angeles', 'Human Resources', 3500, 23),
       (4, 'Bruce Banner', 'Chicago', 'Research', 2800, 26),
       (5, 'Thor Odinson', 'Houston', 'Sales', 4500, 27),
       (6, 'Clint Barton', 'Iowa', 'Iowa', 'USA', 2500, 24),
       (7, 'Wanda Maximoff', 'Sokovia', 'Sokovia', 'Eastern Europe', 3200, 22),
       (8, 'Peter Parker', 'Queens', 'Queens', 'USA', 2200, 20),
       (9, 'Stephen Strange', 'New York', 'New York', 'USA', 4000, 28),
       (10, 'Carol Danvers', 'Boston', 'Boston', 'USA', 3800, 25);
update trainees set stipend = stipend + 500 where department = 'Engineering';
update trainees set city = 'San Francisco' where trainee_id = 3;
delete from trainees where age = 28;
