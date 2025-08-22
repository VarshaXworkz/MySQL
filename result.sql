select * from schools.university_marks;

use schools;
-- to add the grades to  the university_marks table
select Student_RegNo,Student_Name,
case 
when marks > 98 then 'Excellent'
when marks >= 95 then 'good'
else 'average'
end as feedback from university_marks; 

-- make the team lead associate -- hw

