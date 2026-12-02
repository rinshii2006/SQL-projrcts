create database school_db;
use school_db;
CREATE TABLE students (student_id INT PRIMARY KEY,name VARCHAR(50),
marks_math INT,marks_science INT,total_paid DECIMAL(8,2),
fee_due DECIMAL(8,2));
INSERT INTO students (student_id, name, marks_math, marks_science, 
total_paid, fee_due) VALUES 
(1, 'Alice', 80, 90, 500, 100),
(2, 'Bob', 45, 55, 600, 0),
(3, 'Charlie', 70, 75, 400, 200);
select  * from students;

-- operators

-- ARITHMETIC OPERATORS
 -- addition(+): calculate total
select name, marks_math + marks_science as total_marks from students;
-- subtraction(-):
select name,fee_due-50 as discounted_fee_due from students;
-- division(/):
select name, (marks_math+marks_science)/2 as average_marks from students;
-- multiplication(*):
select name, total_paid *1.10 as total_paid_with_tax from students;
-- modulus(%):
select student_id,name,student_id % 2 as group_id from students;

-- BITWISE OPERATORS:
-- & : bitwise AND
select 5 & 3;
-- | : bitwise OR
select 5|3;
-- ^ : biwise XOR
select 5^3;

-- COMPARISON OPERATORS
-- equal to(=): find something
select student_id from students where name="alice";
-- >
select * from students where marks_math>50;
-- <
select * from students where fee_due < 100;
-- >=
select * from students where marks_math >= 70;
-- <=
select * from students where marks_science <= 75;
-- (<>) not equalto:
select * from students where name <> "Bob";
select * from students where name <> "Alice";

-- logical operators
-- AND
select * from students where marks_math >50 and marks_science >50;
-- OR
select * from students where marks_math >70 or  marks_science >50;
-- NOT
select * from students where not (fee_due=0);
-- BETWEEN : value falls with in a inclusive range
select * from students where marks_math between 50 and 80;
-- IN : value matches any item in a given list
select * from students where name in ("Alice","charlie");
select * from students where marks_science in (90,75,45);
-- LIKE : value matches any pattern ("%" matches any charecter)
-- %: denotes 0,1 or many charecters
-- _: denotes 1 character
select * from students where name like 'A%';
select * from students where name like "%e";
select * from students where name like "A___e";
select * from students where name like "A_%";
select * from students where name not like "A___e";
-- EXISTS: cheks if a subquery return any record
select * from students 
where exists (
	select 1 from students where fee_due > 50);
-- ALL : value meets the condition for all subquery results
-- All checks whether a value satisfies a comparison condition against every value returned by the subquery
select * from students where marks_math > ALL(
	select marks_math from students where marks_science<60);
select name, marks_math from students where marks_science <60;
-- ANY / SOME : value meets the condition for atleast one subquery result
select * from students 
where marks_math>any(
	select marks_math from students where fee_due >0);
	