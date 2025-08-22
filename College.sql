-- DDL COMMANDS
# CREATE COMMAND

create database if not exists College;
use College;

create table Students(
	Student_ID int,
	Student_Name varchar(15),
    City varchar(10)
    );
    
-- ALTER COMMAND

alter table Students add column State varchar(10);    

alter table students modify column State varchar(30);

alter table students rename column Student_ID to Student_RollNo;

alter table students rename to IT_Students;

alter table it_Students drop column City;

-- RENAME COMMAND

rename table it_Students to ECE_Students;

-- now to change the name of the database

create database if not exists PSG_College;

use PSG_College;

rename table college.ece_students to psg_college.ece_students;

-- TRUNCATE COMMANDS

truncate table ece_students;

drop table if exists students;

drop database if exists college;

-- DML COMMANDS  -- FOR DELEAING WITH THE VALUES

insert into ECE_Students
	(Student_RollNo , Student_Name , State)
    values
    (1, 'Varsha' , 'Karnataka'),
    (2, 'Indrani' , 'Andhra Pradesh'),
    (3, 'Sandhya' , 'Tamil Nadu'),
    (4, 'Hruthiksha' , 'Karnataka');
    
insert into ECE_Students 
(Student_RollNo , Student_Name , State)  
values
('Saanvi J' , 'Karnataka');  -- if given like this it gives error since there is input mismatch from int to String 

-- UPDATE QUERY  --COMES WITH SET AND WHERE CONDITIONS

Set sql_Safe_updates = 0;

UPDATE ECE_Students set Student_name = 'Saanvi' where Student_RollNo = 5 ;

update ECE_Students set  state = 'Karnataka' where student_name = 'Varsha';

-- DELETE QUERY

delete from ECE_Students where student_name = 'Sandhya';

truncate table ece_students;

-- TCL COMMAND

-- COMMIT , SAVEPOINT , ROLLBACK

begin;

insert into ECE_Students
	(Student_RollNo , Student_Name , State)
    values
    (6, 'Harsha' , 'Karnataka'),
    (7, 'Gowthami' , 'Andhra Pradesh'),
    (8, 'Bhoomika' , 'Delhi');   -- this is given when the values were deleted after using above truncate commands
    
SAVEPOINT sp1;
    
insert into ECE_Students values 
(9, 'Anushree' , 'Kerala');

SAVEPOINT sp2;

insert into ECE_Students values 
(10, 'Kalpana' , 'Mumbai'); 

SAVEPOINT sp3; 

rollback to sp1;  -- rollback is an undo operation which deletes the previous value

commit;   
 ---------------------------------------------------------------------------------------
 create table MECH_Students(
	Student_ID int,
	Student_Name varchar(15),
    City varchar(30)
    );

Drop table MECH_Students;    
    
insert into MECH_Students
	(Student_ID , Student_Name , City)
    values
    (1, 'Vanitha' , 'Pune'),
    (2, 'Sunitha' , 'Kochi'),
    (3, 'Anitha' , 'Assam'),
    (4, 'Rakshitha' , 'Manipur');
    
insert into MECH_Students 
(Student_ID , Student_Name , City)  
values
(5,'Lalitha' , 'Hassan');  -- if given like this it gives error since there is input mismatch from int to String 

insert into MECH_Students 
(Student_ID , Student_Name , City)  
values
(6,'Vani' , 'Hassan'); 

-- UPDATE QUERY  --COMES WITH SET AND WHERE CONDITIONS

Set sql_Safe_updates = 0;

UPDATE MECH_Students set Student_name = 'Vaani' where Student_ID = 5 ;

update MECH_Students set City = 'Nagaland' where student_name = 'Rakshitha';

-- DELETE QUERY

delete from MECH_Students where student_name = 'Vani';

truncate table MECH_Students;

-- TCL COMMAND

-- COMMIT , SAVEPOINT , ROLLBACK  -- (CSR)

begin;

insert into MECH_Students
	(Student_ID , Student_Name , City)
    values
    (6, 'Sparsha' , 'Karnataka'),
    (7, 'Harisha' , 'Andhra'),
    (8, 'Suresha' , 'Delhi');   -- this is given when the values were deleted after using above truncate commands
    
SAVEPOINT sp1;
    
insert into MECH_Students values 
(9, 'Anushree' , 'Kerala');

SAVEPOINT sp2;

insert into MECH_Students values 
(10, 'Kalpana' , 'Mumbai'); 

SAVEPOINT sp3; 

rollback to sp2;  -- rollback is an undo operation which deletes the previous value

commit;    

-----------------------------------------------------------------------------
create table staff_info(
	Staff_ID int,
	Staff_Name varchar(15),
    Department varchar(10)
    );
    
insert into staff_info
	(Staff_ID , Staff_Name , Department)
    values
    (1, 'Spandana' , 'MECH'),
    (2, 'Amrita' , 'ECE'),
    (3, 'Monisha' , 'CSE');   
    
insert into staff_info 
(Staff_ID , Staff_Name , Department)  
values
(4,'Leela' , 'ISE'),
(5, 'Virat' , 'EEE');    

insert into staff_info
	(Staff_ID , Staff_Name , Department)
    values
    (6, 'Saanvi' , 'CSE'),
    (7, 'Monisha' , 'ECE'),
    (8, 'Varsha' , 'ECE'),
    (9, 'Tulasi' , 'ISE'),
    (10, 'Usha' , 'MECH');   

Set sql_safe_updates = 0;

update staff_info set Staff_Name = 'Surendhar' where Staff_ID = 4;  -- update-- USW rule
 -------------------------------------------------------------------------------------------
use PSG_College;
 
 select * from ece_students;
 
 select Student_RollNo,Student_Name from ece_students;
 
 select Student_RollNo,Student_Name from ece_students where state = 'Tamil Nadu';
 
 -------------------------------------------------------------------------------------
 -- DCL COMMANDS
 
 CREATE USER
 'Varsha'@'hostname'
 IDENTIFIED BY
 '12345';
 
 grant select, insert, delete on ece_students to 'Varsha'@'hostname';
 
 revoke delete on ece_students from 'Varsha'@'hostname';
