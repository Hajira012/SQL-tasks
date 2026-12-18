CREATE DATABASE sql_exam_practice;
USE sql_exam_practice;
CREATE TABLE departments (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(50),
    location VARCHAR(50)
);
INSERT INTO departments VALUES
(101, 'HR', 'Kochi'),
(102, 'IT', 'Calicut'),
(103, 'Finance', 'Bangalore'),
(104, 'Marketing', 'Chennai'),
(105, 'Sales', 'Mumbai'),
(106, 'Research', 'Delhi');
CREATE TABLE employees (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(50),
    age INT,
    gender VARCHAR(10),
    salary DECIMAL(10,2),
    city VARCHAR(50),
    dept_id INT
);
INSERT INTO employees VALUES
(1, 'Arun', 25, 'Male', 30000, 'Kochi', 101),
(2, 'Anjali', 28, 'Female', 45000, 'Calicut', 102),
(3, 'Rahul', 30, 'Male', 50000, 'Bangalore', 103),
(4, 'Sneha', 24, 'Female', 28000, 'Chennai', 104),
(5, 'Amal', 27, 'Male', 35000, 'Mumbai', 105),
(6, 'Meera', 26, 'Female', 40000, 'Kochi', 102),
(7, 'Vishnu', 32, 'Male', 60000, 'Calicut', 103),
(8, 'Diya', 23, 'Female', 25000, 'Bangalore', 101),
(9, 'Nikhil', 29, 'Male', 55000, 'Chennai', 105),
(10, 'Fathima', 31, 'Female', 48000, 'Kochi', NULL),
(11, 'Kiran', 26, 'Male', 32000, 'Calicut', NULL),
(12, 'Akhil', 35, 'Male', 70000, 'Mumbai', 101);
select * from departments;
-- Questions
#Q1. Display all the information available about the employees.
select * from employess;
#Q2. Add a new column named email to the employees table. The column should store up to 100 characters.
alter table employees add column email varchar(100);
#Q3. Change the data type of the emp_name column so that it can store up to 100 characters.
alter table employees modify column emp_name varchar(100);
#Q4. Increase the salary of employee Arun to 40000.
update employees set salary=40000 where emp_name="Arun";
set sql_safe_updates=0;
#Q5. Display the names and salaries of employees who are from Calicut and whose age is above 25.
select emp_name,salary from employees where city="calicut" and age>25;
#Q6. Find the total salary, average salary, highest salary, lowest salary and total number of employees.
select sum(salary) from employees;
select avg(salary) from employees;
select max(salary)from employees;
select min(salary)from employees;
select count(emp_id)from employees;
#Q7. Display the average salary of employees in each department.
select dept_id,avg(salary) from employees group by dept_id;
#Q8. Display the department-wise number of employees, arranged from the highest number of employees to the lowest.
select dept_id,count(emp_id) from employees group by dept_id order by count(emp_id)desc;
#Q9. Display employees whose salary is greater than 30000 and arrange their salaries from highest to lowest.
select * from employees where salary>30000 order by salary desc;
#Q10.
#- Display employees who have not been assigned a department.
select * from employees where dept_id is null;
#- Display all employee names along with their department ID. Wherever the department ID is missing, display the text Not Assigned.
select emp_name,coalesce(dept_id,"not assigned") as dept_id from employees;
#Q11. Display the employee name along with their department name.
select employees.emp_name,departments.dept_name from employees inner join departments on employees.dept_id=departments.dept_id; 
#Q12. Display all employees along with their department names. Employees without a department should also appear in the result.
select employees.emp_name,departments.dept_name from employees left join departments on employees.dept_id=departments.dept_id;
#Q13. Display all departments along with the employees working in them. Departments without employees should also appear in the result.
select employees.emp_name,departments.dept_name from employees right join departments on employees.dept_id=departments.dept_id;
#Q14. Display all employees and all departments in one result. Include records even when an employee does not belong to any department or a department does not have any employees.
select employees.emp_name,departments.dept_name from employees LEFT JOIN departments on employees.dept_id=departments.dept_id UNION SELECT employees.emp_name,departments.dept_name from employees RIGHT JOIN departments on employees.dept_id=departments.dept_id;

#Q15. Display the names and salaries of employees who belong to the Finance department.
select employees.emp_name,salary from employees join departments on employees.dept_id=departments.dept_id where dept_name="finance";
#Q16. Create a temporary named result containing employees whose salary is greater than 40000. Display the employee names and salaries from that result.

#Q17. Display all employee names in uppercase and show the number of characters in each employee's name.
select upper(emp_name),length(emp_name) from employees;
#Q18. Display employee names and their salaries. Add another column that displays High Salary if the salary is greater than 40000; otherwise display Low Salary.
select emp_name,salary,case 
when salary>40000 then "high salary"
else "low salary"
end as salary_status
from employees;
#Q19. Display employee names and salaries along with a new column called Salary Category based on these conditions:
#- Salary greater than or equal to 50000 – Excellent
#- Salary between 30000 and 49999 – Average
#- Salary below 30000 – Low
select emp_name,salary,
case
when salary >=50000 then "excellent"
when salary between 30000 and 49999 then "average"
when salary <30000 then "low"
end as salary_category
from employees;
#Q20. Change the name of the departments table to dept_details.
rename table departments to dept_details;