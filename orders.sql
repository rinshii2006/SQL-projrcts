/*
dcl commands:
1. grand: gives permission
2. revoke: removes permission
*/
CREATE DATABASE orders;
USE orders;
CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_name VARCHAR(50),
    product VARCHAR(50),
    amount DECIMAL(10,2)
);
INSERT INTO orders VALUES
(1, 'Anu', 'Laptop', 50000),
(2, 'Rahul', 'Mobile', 25000),
(3, 'Meera', 'Tablet', 30000);
select * from orders;

-- create user
create user "aleena"@"localhost" identified by "aleena123";
-- set permisions
grant select on orders to "aleena"@"localhost";
grant insert,update on orders to "aleena"@"localhost";
show grants for "aleena"@"localhost";
revoke select on orders from "aleena"@"localhost";