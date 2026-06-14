create database student_data;

use student_data;

create table student(
                     rollno int primary key,
                     name varchar(50),
                     dob date,
                     gender varchar(50),
                     city varchar(50),
                     marks int
                     );
                     
insert into student values(101,'Nandhini','1995-06-06','F','Agra',55),
(102,'Saurabh','1993-05-07','M','Mumbai',46),
(103,'Kavya','1994-05-06','F','Chennai',40),
(104,'Trisha','1995-08-08','F','Mumbai',45),
(105,'Surya','1995-10-08','M','Coimbatore',36),
(106,'Mathan','1994-12-12','M','Madurai',25),
(107,'Neha','1995-12-08','F','Mumbai',37);

select * from student;

select name,marks from student 
where marks > (select avg(marks) from student);

select rollno,name from student
where rollno % 2=0;

select * from student
where marks = 
(select max(marks) from student
where city='Mumbai') 
and city='Mumbai';

select * from student s1 
where marks = (
select max(marks) from student s2
where s1.city=s2.city);

select avg(marks) from student;

set sql_safe_updates=0;

update student
set marks=marks+5
where marks < (select avg(marks) from student);

 

 
 
 
 
 