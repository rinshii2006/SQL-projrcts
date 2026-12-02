create database companydb;
use companydb;
create table Emp_data(Emp_id INT PRIMARY KEY AUTO_INCREMENT,
Emp_name VARCHAR(50) NOT NULL,email VARCHAR(50) UNIQUE NOT NULL,
Salary DECIMAL(10,2) DEFAULT 10000.00,
Join_date DATE CHECK(Join_date>'2000-01-01'));
SELECT * FROM Emp_data;

INSERT INTO Emp_data(Emp_id,Emp_name,email,Join_date) values
(101,'Arun','arun@gmail.com','2020-10-01');
-- primary key: unique and not null
-- unique: no duplicate values
INSERT INTO Emp_data(Emp_id,Emp_name,email,Join_date) values
(102,'Anamika','arun@gmail.com','2020-10-01'); -- error , primary key unique
INSERT INTO Emp_data(Emp_id,Emp_name,email,Join_date) values
(102,'Anamika','anamika@gmail.com','2020-10-01');

INSERT INTO Emp_data(Emp_name,email,Salary,Join_date) values
('Mayukha','mayukha@gmail.com',25000,'2021-12-14'),
('Alex','alex@gmail.com',35000,'2022-10-03'),
('Betty','betty@gmail.com',28000,'2023-07-07');

create table depts(dept_id int,dept_name varchar(30),emp_id int, foreign key(Emp_id) references Emp_data(Emp_id));
select* from depts;
insert into depts values(1,"sales",101),(2,"management",102);
delete from Emp_data where Emp_id=105;

alter table Emp_data add phone varchar(15);
alter table Emp_data add city varchar(30) default"kochi";
alter table Emp_data modify Emp_name varchar(100); -- datatype changed
 -- rename a column
 alter table Emp_data rename column phone to contact_number;
 select * from Emp_data;
 alter table Emp_data drop column contact_number; -- drop column
 
 -- check table structure
 describe Emp_data;
 desc depts;
 
 -- update a specific data
 update Emp_data set Salary=30000 where Emp_id=101;
 
 -- update multiple columns
 update Emp_data set Salary=4000, email="mayukha123@gmail.com" where Emp_id=103;
 