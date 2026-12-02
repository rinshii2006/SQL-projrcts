-- SQL clauses are keywords used to specify conditions, filter records, 
-- group data, sort results, and control how a SQL query works.
-- | Clause     | Purpose                           | Example                |
-- | ---------- | --------------------------------- | ---------------------- |
-- | `WHERE`    | Filters individual rows           | `WHERE age > 25`       |
-- | `ORDER BY` | Sorts the result                  | `ORDER BY salary DESC` |
-- | `GROUP BY` | Groups rows with the same values  | `GROUP BY department`  |
-- | `HAVING`   | Filters grouped results           | `HAVING COUNT(*) > 5`  |
-- | `LIMIT`    | Restricts number of rows returned | `LIMIT 5`              |
-- | `DISTINCT` | Removes duplicate values          | `SELECT DISTINCT city` |

CREATE DATABASE library_db;
USE library_db;
CREATE TABLE books (book_id INT PRIMARY KEY, title VARCHAR(100),
author VARCHAR(50),
category VARCHAR(30), price INT, year_published INT,copies INT);
INSERT INTO books VALUES
(101, 'Python Basics', 'Mark Lutz', 'Programming', 550, 2020, 5),
(102, 'Learning SQL', 'Alan Beaulieu', 'Database', 600, 2019, 3),
(103, 'Django Web Development', 'William Vincent', 'Programming', 750, 2021, 4),
(104, 'Java Programming', 'Herbert Schildt', 'Programming', 650, 2018, 2),
(105, 'Database System Concepts', 'Abraham Silberschatz', 'Database', 850, 2017, 3),
(106, 'The Alchemist', 'Paulo Coelho', 'Fiction', 300, 2015, 6),
(107, 'Atomic Habits', 'James Clear', 'Self Help', 450, 2018, 5),
(108, 'Clean Code', 'Robert Martin', 'Programming', 700, 2008, 2),
(109, 'Wings of Fire', 'A.P.J. Abdul Kalam', 'Biography', 350, 1999, 4),
(110, 'Ikigai', 'Hector Garcia', 'Self Help', 400, 2016, 3);
SELECT * FROM books;
-- where clause
select title from books where category="programming";
select * from books where category="programming" and price>600;
-- order by clause
-- all books with ascending order of price
select * from books order by price asc;
select * from books order by price desc;
-- sort table based on author name
select * from books order by author asc;
select * from books where category="programming" order by  price desc;
-- distinct clause
select distinct category from books;
select distinct author from books;
-- group by
select category from books group by category;
-- find no.of books in each category count
select category,count(*) as total_books from books group by category;
-- 4. find the avarage price  of books in each catagory.
select category ,avg (price) as 'Average price' from books group by category;
-- 5. find the maximum priced book in each category.
select category ,max(price) as 'Maximum price' from books group by category;
-- 6. fid the minimum priced book in each category.
select category ,min(price) as Minimum_price from books group by category;
-- . fid the total number of copies available in each category .
select category ,sum(copies) as Total_copies from books group by category;

-- E. Having clause
-- Having is genarally  used with GROUP BY to filter group.
-- 1. Dislpay category having more than 2 books
select category ,count(*) as c 
from  books group by category having count(*)>2; 
-- 2. Disply  categories  whose  avarage price is greater than 500.alter
select category ,avg(price) from  books
 group by category having avg(price)>500; 
-- 3. Display categories having more than 8 total copies.
select category,sum(copies) as  total_copies
from books group by category having sum(copies)>8; 
-- F. LIMIT clause
-- 5. Display the  5 books
select * from books limit 5;
-- 6. Display the  3 most expensive books.
select * from books order by price desc limit 3;
-- show books with  2nd highest  price
select * from books order by price desc limit 1 offset 2;
-- 7.Display the 3 books with the highest number of copies
select * from books order by copies desc limit 3 ;
-- 8. Display the  2 oldest books
select * from books order by year_published asc limit 2;