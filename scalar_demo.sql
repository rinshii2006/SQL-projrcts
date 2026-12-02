create database scalar_demo;
use scalar_demo;

create table students (
    id int primary key,
    name varchar(50),
    email varchar(100),
    marks decimal(5,2),
    course varchar(50),
    admission_date date
);
insert into students
(id, name, email, marks, course, admission_date)
values
(1, 'Anu', 'anu@gmail.com', 85.75, 'Python', '2026-01-10'),
(2, 'Rahul', 'rahul@gmail.com', 72.50, 'Django', '2026-02-15'),
(3, 'Meera', 'meera@gmail.com', 91.25, 'React', '2026-03-20'),
(4, 'Arun', 'arun@gmail.com', 68.80, 'Python', '2026-04-05');
select * from students;

-- ------------------string functions--------------------
-- UPPER(): text to uppercase
select upper(name) as upper_case_name from students;
-- LOWER(): text to lowercase
select lower(name) as lowercase_name from students;
-- LENGTH(): find the length
select name, length(name) as name_length from students;
-- CONCAT(): combines two or more strings
select name,course, concat(name,"-",course) as student_course from students;
-- SUBSTRING(): extract a part of a string
-- SUBSRING(string,starting_position,length)
-- MYSQL position starst from 1
select name, substring(name,1,2) as first_2_characters from students;
-- REPLACE(): replaces one part of a string with another value
-- REPLACE(string,old_valu, new_value)
select course, replace(course,"Python","Java") as new_course from students;

-- ------------------NUMERIC FUNCTIONS--------------------
-- ROUND(): ROUNDS A DECIMAL NUMBER
select * from students;
select name,marks,round(marks,1) as rounded_marks from students;
-- ceil():rounds number up to the nearest integer
-- floor(): rounds number down to nearest integer
select name,marks,ceil(marks) as ceilling_marks,floor(marks) as floor_marks from students;
-- ABS(): returns the absolute/positive value of a number
select abs(-100) as absolute_value;
-- MODE(): returns the reminder after division
select mod(10,3) as reminder;
-- POWER(): returns a number raised to a power
select power(2,3) as result;

-- -----------------DATE-TIME FUNCTIONS-------------------------
-- CURDATE(): returns the current date
select curdate() as today;
-- CURTIME(): current time
select curtime();
-- NOW(): current date and time
select now() as current_datetime;
-- YEAR(): extracts the year from a date
select name,admission_date, year(admission_date),month(admission_date),day(admission_date) from students;

create table loginsystem(emp_id int,login_time time default (curtime()),login_date date default (curdate()),login_date_time datetime default(now()));
insert into loginsystem(emp_id) values(42);
insert into loginsystem(emp_id) values(43);
insert into loginsystem(emp_id) values(44);
select * from loginsystem;