create database placement;

use placement;

create table Students(
                     ID INT,
                     Name VARCHAR(50),
                     Marks int
                     );
                     
insert into Students values(1,'Harry',85);
insert into Students values(2,'Ron',80);
insert into Students values(3,'Hermione',100);

select * from Students;

select ID,Name from Students;

select * from Students
where marks>80;

set sql_safe_updates=0;

update Students
set Marks=90
where Name='Ron';

select * from Students;

alter table Students
add column age INT;

select * from Students;

update Students
set age=
    CASE
       WHEN ID=1 THEN 21
       WHEN ID=2 THEN 20
       WHEN ID=3 THEN 20
	END;
    
select * from Students;

ALTER TABLE Students
rename column Marks to Marks_scored;

select * from Students;

ALTER TABLE Students
modify Marks_scored bigint;

alter table Students
rename to Gryffindor;

select * from Gryffindor;

alter table Gryffindor
Drop column age;

select * from Gryffindor;

insert into Gryffindor values(4,'Draco',85);

select * from Gryffindor;

delete from Gryffindor
where id=4;

select * from Gryffindor;

delete from Gryffindor;

select * from Gryffindor;

drop table Gryffindor;

select * from Gryffindor;

    
    



