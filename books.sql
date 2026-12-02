create database books;
use books;
create table books (book_id int primary key auto_increment,title varchar(100),author varchar(50),price int, copies int);
select * from books;
insert into books value (1,'book1','author1',500,2);
insert into books (title,author,price,copies) values('book2','author2',650,1),
('book3','author3',700,3),('book4','author4',200,2);
select title,price from books;
alter table books add column genre varchar(30); -- add column
alter table books modify price decimal(8,2); -- modify column
alter table books rename column copies to stock; -- rename column
select* from books;
alter table books drop column author; -- drop column
update books set price=450  where book_id=2; 
update books set stock=10  where book_id=3; 
delete from books where book_id=4;
select title from books where price between 200 and 500;
select title from books where title like "b%";
update  books set genre= 'science' where book_id=1;
update  books set genre='fiction' where book_id=3;
update  books set genre='fiction' where book_id=2;
select * from books where (genre="fiction" or genre="science") and price>200;
select * from books order by price desc limit 2;

create table members(member_id int primary key auto_increment, name varchar (50) not null,email varchar(100) unique);
desc members;
alter table members add age int;
alter table members modify age int check(age>10);
insert into members values(101,"sam","sam@gmail.com",19);
select * from members;
alter table members add city varchar(50);
alter table members add city varchar(100); 
alter table members modify age varchar(100) default'unknown';
insert into members(member_id,name,email,age)value (102,'allen','allen@gamil.com',25);

select count(*) as "Total books",sum(stock) as 'Total stock' from books;
select min(price),max(stock),avg(price)from books;
select genre,count(*) as "Total books in each genre"from books group by genre;
select * from books;
select genre,count(*) as "Total books in each genre"from books group by genre having count(*)>1;

select name, upper(name) as uppercase_name ,substring(name,1,3) as first3 from members;
alter table members add join_date date;
update members set join_date="2023-12-12" where member_id=101;
update members set join_date="2022-07-03" where member_id=102;
select * from members;
select name, upper(name) as uppercase_name ,substring(name,1,3) as first3,year(join_date) as join_year,datediff(curdate(),join_date) from members;
