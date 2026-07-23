create database student_analytics;
create table students(
    student_id int primary key,
    full_name varchar(100),
    gender enum('Male   ', 'Female'),
    birth_date date,
    is_active boolean
);
create table courses(
    course_id int primary key,
    course_name varchar(100),
    fee decimal(10,2),
    duration_months int
);
create table enrollments (
    student_id INT,
    course_id INT,
    enrollment_date DATE,
    PRIMARY KEY (student_id, course_id),
    FOREIGN KEY (student_id) REFERENCES students(student_id),
    FOREIGN KEY (course_id) REFERENCES courses(course_id)
);
alter table students add email varchar(100);
truncate table enrollments;
drop table courses; 

