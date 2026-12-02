create database company_db;
use company_db;
create table Emp_data(Emp_id INT PRIMARY KEY AUTO_INCREMENT,Emp_name VARCHAR(50) NOT NULL,email VARCHAR(50) UNIQUE NOT NULL, salary DECIMAL(10,2) DEFAULT 10000.00,
Joint_date DATE CHECK (Joint_date>'2000-01-01'));
SELECT * FROM Emp_data;
INSERT INTO Emp_data(Emp_id,Emp_name,email,Joint_date)values
(101,'Arun','arun@gmail.com','2020-10-01');
-- primary key: unique and not null
-- unique : no duplicate values
 INSERT INTO Emp_data(Emp_id,Emp_name,email,Joint_date)values
(102,'Anamika','anamika@gmail.com','2020-10-01');-- error , primary key unique
 INSERT INTO Emp_data(Emp_id,Emp_name,email,Joint_date)values
(102,'Anamika','anamika@gmail.com','2020-10-01');
 INSERT INTO Emp_data(Emp_name,email,salary,Joint_date)values
('Mayukha','mayukha@gmail.com',25000,'2021-12-14'),
('Alex','Alex@gmail.com',35000,'2022-10-03'),
('Betty','Betty@gmail.com',28000,'2023-07-07');
create table depts(dept_id int,dept_name varchar(30),emp_id int, foreign key(emp_id) references Emp_data(Emp_id));
select* from depts;
insert into depts values(1,"sales",101),(2,"management",102);
delete from Emp_data where Emp_id=105;