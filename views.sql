show databases;

use employeedata;

create view name_salary as
select name,salary from employees;

select * from name_salary;

set sql_safe_updates=0;

update name_salary
set salary=46000
where name='Ajay';

select * from name_salary;

select * from employees;

insert into name_salary values('Irene',57000),
('Sana',34000);

select * from name_salary;

select * from employees;

delete from name_salary where name='Ajay';

select * from employees;

 drop view name_salary;
 
create view name_salary as
select name,salary from employees
where salary<50000;

select * from name_salary;

update name_salary
set salary=55000
where name="Anu";

select * from name_salary;

select sum(salary) from name_salary;

select max(salary) from name_salary;

select avg(salary) from name_salary;

select count(*) from name_salary;

create view max_salary as
select max(salary) from employees;

select * from max_salary;

create view min_salary as
select min(salary) from employees;

select * from min_salary;

select * from employees;

create view dept_wise_detail as
select dept,count(*) from employees
group by dept;

select * from dept_wise_detail;

drop view dept_wise_detail;

create view dept_wise_detail as
select dept,count(*) as total_employee,sum(salary) as total_salary,avg(salary) as avg_salary from employees
group by dept;

select * from dept_wise_detail;




