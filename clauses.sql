create database employeedata;

use employeedata;
  
create table employees(
					id INT,
                    name varchar(50),
                    dept varchar(50),
                    salary INT,
                    age int
                    );

insert into employees values
(1,'Alice','IT',35000,23),
(2,'Anu','Finance',40000,27),
(3,'Ajay','IT',50000,33),
(4,'Bob','HR',57000,32),
(5,'Jennie','Management',45000,28),
(6,'Kumar','Finance',50000,30),
(7,'Jake','IT',50000,23),
(8,'James','HR',60000,26),
(9,'Zaara','IT',50000,22),
(10,'Vimal','Management',55000,24),
(11,'Hema','HR',65000,28);

select * from employees;

set sql_safe_updates=0;

update employees
set dept='Management'
where id=10;

select * from employees;

select * from employees order by age asc;

select * from employees order by salary desc;

select * from employees order by name;

-- group by clause

select dept,count(*) from employees group by dept;

select dept,sum(salary) from employees group by dept;

select dept,avg(salary) from employees group by dept;

select dept,min(salary),max(salary) from employees group by dept;

select dept,sum(salary) from employees group by dept having sum(salary)>100000;

select dept,max(salary) from employees group by dept having max(salary)>50000;

select dept,min(salary) from employees group by dept having min(salary)<50000;

select distinct dept from employees;

select distinct age from employees;

select * from employees limit 2;

select * from employees limit 2 offset 1;

select * from employees limit 1 offset 2;

select * from employees order by salary desc;

select distinct salary from employees order by salary desc limit 1 offset 1;

select * from employees where salary between 30000 and 70000 order by salary desc;

select dept,count(*) from employees group by dept;

select dept,avg(salary) from employees where salary>30000 group by dept;

select * from employees where name like '%a%' limit 5;


