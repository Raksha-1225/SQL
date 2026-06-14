create database emp;

use emp;

create table employee(
                     eid int,
                     name varchar(50),
                     did int
                     );
                     
 insert into employee values(1,'Alice',101),
 (2,'Bill',102),
 (3,'Jenny',103),
 (5,'Felix',105);
 
 create table department(
                         did int,
                         dname varchar(50)
                         );


insert into department values(101,'IT'),
(102,'HR'),
(103,'Finance'),
(104,'Management');

select e.name,d.dname
from employee e
inner join department d
on e.did=d.did;

select e.name,d.dname
from employee e
left join department d
on e.did=d.did;

select e.name,d.dname
from employee e
right join department d
on e.did=d.did;

select e.name,d.dname
from employee e
left join department d
on e.did=d.did
union
select e.name,d.dname
from employee e
right join department d
on e.did=d.did;

create table student( name varchar(50));

insert into student values('Jake'),('Harry'),('Trene');

create table course(cname varchar(50));

insert into course values('java'),('python'),('C++');

select * 
from student
cross join course;

create table company(
                   eid int,
                   name varchar(50),
                   mid int
                   );


insert into company values(1,'Alice',null),
(2,'Bob',1),
(3,'Charlie',1),
(4,'David',2);

select *  from company;

select e.name,m.name
from company e
left join company m
on e.mid=m.eid;

select e.name,m.name
from company e
right join company m
on e.mid=m.eid ;












 
 