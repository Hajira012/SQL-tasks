use world3;
create table customer(customer_id int primary key,customer_name varchar(50),city varchar(30),email varchar(50));
create table orders(order_id int primary key,customer_id int,foreign key(customer_id) references customer(customer_id),orderdate date,product varchar(50),amount int,orderstatus varchar(50));
select*from customer;
select*from orders;
desc orders;
select product,amount,if(amount<3000,"low","high")from orders;
select product,amount,case when amount<1000 then "low"when amount<3000 then "medium"else "high" end as category from orders;
use world3;
create table employe10(emp_id int,emp_name varchar(50),department varchar(50),salary int,bonus int,performance varchar(20));
insert into employe10 values(1,"Anjali","HR",30000,5000,"Good"),(2,"Rahul","IT",45000,NULL,"Excellent"),(3,"Sneha",null,35000,3000,"Good"),(4,"Arjun","Sales",28000,null,null),(5,"Meera","IT",50000,8000,"Excellent"),(6,"Fasil",null,32000,null,"Average");
select*from employe10;
select emp_name,salary,
case
 when salary>=45000 then "High"
 when salary>30000 then "medium"
 else "low"
 end as salarycriteria from employe10;
 select emp_name,salary,
case
 when salary>45000 then Salary*1.3
 when salary>30000 then Salary*1.2
 else Salary*1.1
 end as bonuspercentage_amt from employe10;


