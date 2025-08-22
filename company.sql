create database if not exists company;
use company;
-- parent 1
create table if not exists employee_details(
Employee_Id int,
Employee_Name varchar(30),
Department varchar(30) default 'IT',
State varchar(40),
primary key(Employee_Id),
unique (Employee_Name)
);

drop table employee_details;
drop database company;
-- parent 2
create table if not exists workers_details(
Employee_Id int,
Employee_Name varchar(30),
Department varchar(30) default 'IT',
State varchar(40),
primary key(Employee_Id),
unique (Employee_Name)
);

drop table employee_details;
insert into employee_details
(Employee_Id,Employee_Name,State)
values
(1,'Varsha','Karnataka'),
(2,'Saanvi','Uttar Pradesh'),
(3,'Manuja','Andhra Pradesh'),
(4,'Jagadish','Uttar Pradesh'),
(5,'Shantha','Tamil Nadu'),
(6,'Timmegowda','Kerala');

create table Job_details(
Employee_Id int ,
Employee_Name varchar(30),
Salary int not null check(Salary > 10000) ,
primary key(Employee_Id),
foreign key(Employee_Id) references employee_details(Employee_Id) on update cascade on delete cascade
);

insert into Job_details
(Employee_Id,Employee_Name,Salary)
values
(1,'Varsha',12000),
(2,'Saanvi',13000),
(3,'Manuja',14000),
(4,'Jagadish',15000),
(5,'Shantha',16000),
(6,'Timmegowda',18000);

drop table if exists Employee_details;

set sql_safe_updates = 0;

update employee_details set Employee_Id = 7 where Employee_Id = 1 ;

desc Job_details;
select * from Job_details where Employee_Name= 'Varsha';

-- Aggregation function

select Employee_Id,sum(Salary) from Job_details where Employee_Name = 'Varsha';

select Employee_Id,Employee_Name, sum(Salary) as Total from Job_details where Employee_Name = 'Varsha' group by Employee_Id,Employee_Name;

select Employee_Id,Employee_Name, sum(Salary) as Total from Job_details group by Employee_Id,Employee_Name;

select Employee_Id,Employee_Name, sum(Salary) as Total from Job_details group by Employee_Id,Employee_Name order by (Employee_Name) desc;

select Employee_Id,Employee_Name, sum(Salary) as Total from Job_details group by Employee_Id,Employee_Name order by (Employee_Name) ;

-- Pagenation

select * from Job_details limit 5;
select * from Job_details limit 2,3;

