create database internship_analytics;
create table internship_analytics(
    intern_id int primary key,
    intern_name varchar(50),
    college varchar(50),
    city varchar(50),
    stipend decimal(10,2), 
    duration_months int
    );
    INSERT INTO internship_analytics (intern_id, intern_name, college, city, stipend, duration_months)
VALUES (100, 'Tony Stark', 'Stony Brook', 'New York', 5000, 6),
       (200, 'Steve Rogers', 'Columbia University', 'Brooklyn', 3000, 6),
       (300, 'Natasha Romanoff', 'Moscow State University', 'St. Petersburg', 3500, 6),
       (400, 'Bruce Banner', 'Cincinnati State University', 'Dayton', 2800, 6),
       (500, 'Thor Odinson', 'Asgard University', 'Asgard', 4500, 6),
       (600, 'Clint Barton', 'Iowa', 1006, 'USA', 2500, 24),
       (700, 'Wanda Maximoff', 'Sokovia', 1007, 'Eastern Europe', 3200, 22),
       (800, 'Peter Parker', 'Queens', 1008, 'USA', 2200, 20),
       (900, 'Stephen Strange', 'New York', 1009, 'USA', 4000, 28),
       (1000, 'Carol Danvers', 'Boston', 1010, 'USA', 3800, 25),
       (1001), ('Natasha Romanoff', 'Moscow State University', 'St. Petersburg', 3500, 6),
       (1002, 'Bruce Banner', 'Cincinnati State University', 'Dayton', 2800, 6),
       (1003, 'Thor Odinson', 'Asgard University', 'Asgard', 4500, 6),
       (1004, 'Clint Barton', 'Iowa', 1006, 'USA', 2500, 24),
       (1005, 'Wanda Maximoff', 'Sokovia', 1007, 'Eastern Europe', 3200, 22);
update internship_analytics set stipend = stipend + 1000 where duration_months > 6;
update internship_analytics set college = 'KTU University' where intern_id = 300;
delete from internship_analytics where stipend < 3000