use companies;

-- creating stored procedures
use company;  -- for below program company but for all others use companies
delimiter //

create procedure GetJob_Details()
begin
	 select * from employee_details;
end //
drop procedure GetJob_Details;
-- Invoking stored procedure
call GetJob_Details; 
drop procedure dynamicprocedure;
delimiter //      -- till here use company database

create procedure dynamicprocedure(in emp_salary int)
begin 
	 select * from employees where salary  > emp_salary;
end //

call dynamicprocedure(20000); 

----------------------
delimiter //

create procedure totalsalary(out total int)

begin
		select avg(salary) into total from employees;   -- in the place of avg if we use sum it gives the same result
end //
 
call totalsalary(@total);

select(@total);