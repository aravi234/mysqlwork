create database student_analytics;
create table student_analytics (
    student_id INT,
    student_name VARCHAR(50),
    marks INT,
    stipends INT
);
insert into student_analytics (student_id, student_name, marks, stipends) values
(1, 'Rahul', 78, 3000),
(2, 'Anita', 85, 3500),
(3, 'Karan', 65, 2500),
(4, 'Neha', 92, 4000),
(5, 'Amit', 70, 2800),
(6, 'Pooja', 88, 3700),
(7, 'Ravi', 60, 2000),
(8, 'Sneha', 90, 4200);
select * from student_analytics where marks > (select avg(marks) from student_analytics);
select * from student_analytics where stipends = (select max(stipends) from student_analytics);
select student_id,student_name,marks,stipends,(select avg(marks) from student_analytics) as average_marks from student_analytics;