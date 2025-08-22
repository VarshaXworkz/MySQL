create database shop;
use shop;
create table customer(
	Cust_Id int,
	Cust_name varchar(15),
	year int ,
	investment int ,
	withdrawl int
);

insert into customer
(cust_id ,cust_name,year,investment,withdrawl)
values
(001,'Varsha',2000,500,5900),
(002,'Dharan',2000,500,600),
(003,'Sharan',2012,500,700),
(001,'Nithin',2023,500,800),
(001,'Varsha',2011,500,900),
(002,'Harsha',2009,500,1000),
(002,'Neetu',2005,500,200),
(001,'Varsha',2012,5000,300);

desc customer;

select * from customer where cust_name='Varsha';

-- Aggregate function sum with where
select cust_id, sum(investment) from customer where cust_name = 'Varsha';

select cust_id,cust_name, sum(investment) as Total from customer where cust_name = 'Varsha' group by cust_id,cust_name;

select cust_id,cust_name, sum(investment) as Total from customer group by cust_id,cust_name;

select cust_id,cust_name, sum(investment) as Total from customer group by cust_id,cust_name having cust_name = 'Varsha';

-- Aggregate func sumwith order by
select cust_id,cust_name, sum(investment) as Total from customer group by cust_id,cust_name order by cust_name; -- sorting in ascending or decs order

select cust_id,cust_name, sum(investment) as Total from customer group by cust_id,cust_name order by (cust_name) desc; -- sorting in decsending order

-- Pagenation
-- keyword for pagenation is limit
select * from customer limit 5;
select * from customer limit 5,3;  -- to make visible from 5 to 3 values means 3 records from 5


