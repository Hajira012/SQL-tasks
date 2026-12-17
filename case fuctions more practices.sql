use world3;
select*from student_marks_case;
select student_name,sql_marks,if(sql_marks>=50,"Pass","Fail")as sql_marks_category from student_marks_case;
select student_name,attendance_percentage,if(attendance_percentage>=75,"Eligible","Not Eligible")as Student_Eligibility from student_marks_case;
select student_name,sql_marks,
case
when sql_marks<=50 then "Needs improvement"
when sql_marks<75 then "Good"
when sql_marks<90 then "Very Good"
else "Excellent" 
end as marks_ctry from student_marks_case;
select student_name,python_marks,
case
when python_marks<=50 then"F"
When python_marks<70 then"D"
when python_marks<80 then"C"
When python_marks<90 then"B"
else "A"
end as python_marks_performance
from student_marks_case;
select student_name,sql_marks,python_marks,case
when Sql_marks and python_marks<=75 then "Need Trainig"
when sql_marks or python_marks>75 then "Average"
else "Data Analytics Ready"
end as performance from student_marks_case;

Select student_name,sql_marks,python_marks,excel_marks,powerbi_marks,
case
when sql_marks>excel_marks and sql_marks>python_marks and sql_marks>powerbi_marks then "SQL"
When excel_marks>sql_marks and excel_marks>python_marks and excel_marks>powerbi_marks then "EXCEL"
When python_marks>sql_marks and python_marks>excel_marks and python_marks>powerbi_marks then "PYTHON"
ELSE "POWER BI" END AS CTG From  Student_marks_case;







