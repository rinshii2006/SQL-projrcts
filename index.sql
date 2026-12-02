CREATE DATABASE if not EXISTS my_database;
USE my_database;
CREATE TABLE employees (
    id INT PRIMARY KEY,
    name VARCHAR(50),
    age INT ,
    salary DECIMAL(10,2),
    department VARCHAR(50)
);
INSERT INTO employees VALUES
(1, 'Anu', 25, 30000, 'IT'),
(2, 'Rahul', 30, 40000, 'HR'),
(3, 'Meera', 22, 35000, 'IT');
select * from employees;
select * from employees where department="IT";

explain analyze select * from employees where department="IT";

create index idx_dept on employees(department);

drop index idx_dept on employees;