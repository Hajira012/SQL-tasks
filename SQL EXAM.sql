create database Exam;
use Exam;
create table Employee(Employee_id int primary key,Employee_name varchar(50) not null,Age int,Email varchar(100) unique,Department varchar(60) default "Data_analytics",Salary decimal(10,2));
insert into Employee(Employee_id,Employee_name,Age,Email,Salary)values(101,"Hajira",22,"hajira@gmail.com",35000.00),(102,"Labeeb",22,"labeeb@gmail.com",70000.00),(103,"Shibila",21,"shibila@gmail.com",60000.00),(104,"Ardra",21,"ardra@gmail.com",40000.00);
select * from Employee;
create database Electronicsales;
use Electronicsales;
select * from Electronicsales;
select * from Electronicsales order by TotalAmount desc;
select product,sum(Totalamount) from electronicsales group by product;
 select product,sum(Totalamount) from electronicsales group by product order by sum(Totalamount)desc;
 select city,avg(TotalAmount) from electronicsales group by city;
 select customer,sum(totalamount)from electronicsales group by customer order by sum(totalamount)desc;
 





