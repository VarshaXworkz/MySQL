create database if not exists schools;
use schools;
create table if not exists student_details(
Student_Reg_No int,
Aadhaar_No int,
Student_Name varchar(30) Not null,
Branch varchar(30) default 'IT',
State varchar(40),
primary key(Student_Reg_No),
unique (Aadhaar_No)
);
create table if not exists University_marks(
Student_RegNo int ,
Student_Name varchar(30) not null,
Marks int not null check(Marks > 10),
primary key(Student_RegNo)
);
drop table student_details,University_marks;
select * from student_details,University_marks;
desc student_details; -- to describe the table description
INSERT into student_details
(Student_Reg_No,Aadhaar_No,Student_Name,State)
values
(1,001,'Varsha','Karnataka'),
(2,002,'Jagadish','Andhra'),
(3,003,'Saanvi','Tamil Nadu'),
(4,004,'Manuja','Kerala'); 

insert into University_marks
(Student_RegNo,Student_Name,Marks)
values
(1,'Varsha',98),
(2,'Jagadish',97),
(3,'Saanvi',98),
(4,'Manuja',99);

select * from student_details;
select * from University_marks;
INSERT into student_details
(Student_Reg_No,Aadhaar_No,Student_Name,State)
values
(5,005,'Krithi','Gujarat');

create table if not exists ECE_Student
(
	Reg_No int auto_increment,
    Aadhaar_No int,
    Student_Name varchar(30),
    branch varchar(27) default 'ECE',
    State varchar(30),
    primary key(Reg_No),
    unique (Aadhaar_No)
);

insert into ECE_Student
(Aadhaar_No,Student_Name,State) 
values
(005,'Vanaja','Andhra'),
(006,'Hrutu','Karnataka');   
    
select * from  ECE_Student;   

drop table university_marks;

create table if not exists University_marks(
Student_RegNo int ,
Student_Name varchar(30) not null,
Marks int not null check(Marks > 10),
primary key(Student_RegNo),
foreign key(Student_RegNo) references student_details(Student_Reg_No) on update cascade on delete cascade
);

insert into University_marks
(Student_RegNo,Student_Name,Marks)
values
(1,'Varsha',98),
(2,'Jagadish',97),
(3,'Saanvi',98),
(4,'Manuja',99);

set sql_safe_updates = 0;

update student_details set Student_Reg_No = 6 where Student_Reg_No = 4 ;