create database if not exists mydb;
use mydb; -- select database
create table students(ID int,NAME varchar(30),AGE int);
select * from students;
select name,age from students;
insert into students values (1,"Rinshii",20),(2,"Lulu",21),(3,"Zannu",4);
insert into students (NAME) values("Binu");
DESCRIBE students;
create TABLE courses(course_id int,course CHAR(10));
insert into courses values(1,'DA'),(2,'DS'),(3,'genAI');
SELECT * FROM courses;
-- to show all databases
SHOW DATABASES;
-- To show all tables in current database
SHOW TABLES;
TRUNCATE courses;
select * from courses;
DROP TABLE students;