create database bank;
use bank;
create table accounts (
	account_id int primary key,
    name varchar(50),
    balance decimal(10,2)
);
insert into accounts values (101,"Anu",10000),
(102,"Rahul",8000);
select * from accounts;

start transaction;
update accounts set balance=balance-2000 where account_id=101;
select * from accounts;
rollback;
commit;

start transaction;
update accounts set balance=balance-1000 where account_id=101;
select * from accounts;
savepoint sp1;
update accounts set balance=balance+1000 where account_id=102;
select * from accounts;
-- now suppose we wants to undo only the second operation:
rollback to sp1;
-- the operation after sp1 is undone, but the operation before sp1 is remains


