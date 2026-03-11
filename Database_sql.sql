create database employee_details;
use employee_details;
create table employees (id int, Name varchar(30), age int, department varchar(30), salary int, joining_date date);
insert into employees values(1,"lingesh",21,"IT",20000,'2025-10-22'),(2,"MK",22,"CSE",30000,'2025-01-26'),(3,"Sabarish",20,"EEE",18000,'2026-01-26'),(4,"Pugazh",15,"IT",40000,'2026-02-26'),(5,"Madhan",15,"BA",50000,'2026-02-24');
select*from employees;
-- basics 
select name,salary from employees;
select*from employees where department="IT";
select*from employees where salary>=30000;
select*from employees where age<21;
-- where condition tasks

select *from employees where salary between 18000 and 30000;
select *from employees where department="IT" or department="CSE";
select*from employees where Name like"P%";
select*from employees where Name like"%h";
select *from employees where age !=20;
-- sorting
select*from employees order by salary asc;
select*from employees order by salary desc;
select*from employees order by age asc,salary desc;
select*from employees order by  Name asc;
-- aggeregate tasks
select max(salary) as max_salary from employees;
select min(salary) as min_salary from employees;
select avg(salary) as avg_salary from employees;
select sum(salary) as sum_salary from employees;
select count(salary) as count_salary from employees;

-- group by tasks 

select department,max(salary) from employees group by department;
select department,min(salary) from employees group by department;
select department,avg(salary) from employees group by department;
select department,sum(salary) from employees group by department;
select department,count(salary) from employees group by department;

-- Having tasks
select department,sum(salary) from employees group by department having sum(salary)<20000;
select department,avg(salary) from employees group by department having avg(salary)>20000;
select department,count(*) from employees group by department having count(*)>=2;

-- string function
select upper(Name)from employees;
select lower(department)from employees;
select length(Name)from employees;
select left(Name,4)from employees;
select name, concat("Rs.",salary)from employees;