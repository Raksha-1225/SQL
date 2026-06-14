use employeedata;

create index idx_name on employees(name);

create index idx1_name on employees(dept,salary);

show indexes from employees;

create unique index idx_id on employees(id);

insert into employees values(13,'Kayal','IT',60000,29);

select * from employees;

insert into employees values(2,'Kavya','HR',70000,29);





