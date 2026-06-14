create database transaction;

use transaction;

-- if id --start from 1--do t mention auto_increment after bracket
create table payment(
					id int primary key auto_increment,
                    name varchar(50),
                    balance int
                    )auto_increment 50;
                    
drop table payment;
                    
insert into payment(name,balance) values('Alice',500),
('Bob',400),
('Charlie',600),
('David',500),
('Evam',650);

select * from payment;

start transaction;

set autocommit=0;

update payment
set balance=balance-100 
where id=50;

savepoint A;

update payment
set balance=balance+100 
where id=51;

savepoint B;

update payment
set balance=balance-100 
where id=51;

savepoint C;

update payment
set balance=balance+100 
where id=52;

select * from payment;

rollback to C;

rollback to A;

rollback;

commit; 
select * from payment; 
 

