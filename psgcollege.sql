use schools;

select stu.Student_RegNo , stu.Student_Name,uni.Marks
from 
student_details as stu
left join
university_marks as uni
on
stu.Student_RegNo = uni.Student_RegNo;

alter table student_details rename column Student_Reg_No to Student_RegNo;







