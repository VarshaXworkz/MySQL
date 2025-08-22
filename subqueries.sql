create database companies;
use companies;
drop table employees;
create table employees(emp_id int,emp_name varchar(30),dept_name varchar(40),salary int);
insert into employees(emp_id,emp_name,dept_name,salary) values 
(1,'Varsha','HR',50000),
(2,'Harsha','ADMIN',60000),
(3,'Sparsha','TECHNICAL',70000),
(4,'Narsha','NON TECHNICAL',80000),
(5,'Karsha','EMPLOYEE',30000),
(6,'Marsha','HEAD',20000),
(7,'Barsha','LEAD',90000);
create table  department(dept_id int,dept_name varchar(30));
insert into department(dept_id,dept_name) values 
(1,'IT'),
(2,'HR'),
(3,'ADMIN'),
(4,'TECHNICAL'),
(5,'NON TECHNICAL'),
(6,' NON IT'),
(7,'EMPLOYEE');


select emp_name , salary from employees where dept_name = (select dept_name from department where dept_id = 1);

select emp_name from employees where salary >= (select avg(salary) from employees);

select emp_name from employees where salary > (select min(salary) from employees) order by emp_name desc limit 3;

select * from employees where salary > 30000;

-- to select name that end with ha
select * from employees where emp_name like '%sha';
select * from employees where emp_name like 'V%';
select * from employees where emp_name like '%a%'; -- before a and after a it should have some characters
select * from employees where emp_name like 'va_sha'; 
select * from employees where emp_name like 'H_____'; 
select * from employees where emp_name like 'S_____%a'; 

select * from employees where dept_name = 'HR' or dept_name = 'LEAD';

select * from employees where dept_name in ('HR','LEAD');

select * from employees where dept_name not in ('HR','LEAD');

select * from employees where salary between 20000 and 50000;

-- Assignment

select * from companies.employees;
use companies; 

select emp_name,
case
when salary >= 90000 then 'Belongs to HR Department'
when salary >= 80000 then 'Belongs to ADMIN Department'
when salary >= 50000 then 'Belongs to TECHNICAL Department'
when salary >= 30000 then 'Belongs to NON TECHNICAL Department'
ELSE
'Belongs to EMPLOYEE'
end as Descriptions from employees;

-- Assignment 2 explore more on subqueries