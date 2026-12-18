use world;
create table employy(id int, NAME VARCHAR (50),DEPARTMENT VARCHAR(50),SALARY INT);
INSERT INTO employy VALUES
(1, "Anu", "HR", 25000),
(2, "Amal", "IT", 35000),
(3, "Sara","Sales", 30000),
(4,"Rahul", "IT", 45000),
(5, "Riya", "HR", NULL),
(6, "Arun", "Sales", 40000),
(7, "Amina", "IT", 28000);
select*from employy where salary between 25000 and 35000;
select *from employy where name like "R%";
Select * from employy where salary is null;
select * from employy where Department in ("sales","it");