use world;
CREATE TABLE employees (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(50),
    age INT,
    city VARCHAR(50),
    salary INT,
    dept_id INT);
    CREATE TABLE departments (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(50));
    INSERT INTO employees VALUES
(1, 'Anu', 24, 'Calicut', 25000, 10),
(2, 'Rahul', 28, 'Kochi', 45000, 20),
(3, 'Meera', 30, 'Calicut', 55000, 30),
(4, 'Arjun', 26, 'Bangalore', 35000, 20),
(5, 'Sara', 23, 'Kochi', 22000, 10),
(6, 'Nikhil', 32, 'Chennai', 60000, 30),
(7, 'Amina', 27, 'Calicut', 40000, 40),
(8, 'Vishnu', 29, 'Bangalore', 48000, 20),
(9, 'Diya', 25, 'Chennai', 18000, NULL),
(10, 'Farhan', 35, 'Kochi', 70000, 30),
(11, 'Riya', 22, 'Calicut', 28000, 10),
(12, 'Kiran', 31, 'Bangalore', 32000, 60);
INSERT INTO departments VALUES
(10, 'HR'),
(20, 'Finance'),
(30, 'IT'),
(40, 'Sales'),
(50, 'Marketing');
#1. Display the names of employees whose names start with the letter 'A'.
select emp_name from employees where emp_name like "A%";
#2. Find the second highest salary from the employees table.
select max(salary) from employees where salary <(select max(salary) from employees);
#3. Display the names of employees who are working in the IT or HR department.
select employees.emp_name,departments.dept_name from employees inner join departments on employees.dept_id=departments.dept_id where dept_name in("it","hr");
#4. Display the unique cities available in the employees table.
select distinct city from employees;
#5. Find the total number of employees in each city.
select city, count(emp_id)from employees group by city;
#6. Display the department names that have no employees.
select departments.dept_name from departments left join employees on departments.dept_id=employees.dept_id where emp_id is null;
#7. Display employees whose salary is greater than the average salary of all employees.
select * from employees where salary>(select avg(salary) from employees);
#8. Increase the salary of all employees working in the Finance department by 10%.

#9. Display employee names and their department names, but only for employees earning more than 35,000.

#10. Find the highest salary in each department.
select dept_id,max(salary) from employees group by dept_id;
#11. Display employee names and salaries in descending order of salary and ascending order of age
select emp_name,salary from employees order by salary desc, age asc;
#12. Display employees whose age is between 25 and 30.
select * from employees where age between 25 and 30;
#13. Create a new column named bonus in the employees table with a data type that can store decimal values.
alter table employees add column bonus decimal(10,2);
#14. Display the employee names in lowercase.
select lower(emp_name) from employees;
#15. Display the department name and total salary paid to employees in each department.
select departments.dept_name,sum(employees.salary) as total_salary from departments join employees on departments.dept_id=employees.dept_id group by dept_name;
#16. Find employees who earn more than the salary of Rahul.
select emp_name from employees where salary>(select salary from employees where emp_name="rahul");
#17. Display employee names and classify them as 'Young' if their age is below 25, 'Middle' if their age is between 25 and 30, and 'Senior' if their age is above 30.
select emp_name,age,
case
when age<25 then "young"
when age between 25 and 30 then "middile"
when age>30 then "senior" end as age_category
from employees;
#18. Display the number of employees whose salary is greater than 40,000.
select count(emp_id) from employees where salary >40000;
#19. Display the employee name and city by combining both into a single column.

#20. Display departments where the total number of employees is greater than 2.

select dept_id, count(emp_id) from employees group by dept_id;
