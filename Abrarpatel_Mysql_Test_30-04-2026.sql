
-- 1.create database
create database syntova_company;
use syntova_company;
-- 2.creat table
-- employees table
create table employees (
emp_id int,
emp_name varchar(50),
department varchar(50),
salary int,
join_date date,
manager_id int
);

select*from employees;

-- department table
create table department(
dept_id int,
dept_nmae varchar(50)
);

select*from department;

-- order table
create table orders (
order_id int,
emp_id int,
order_amount int,
order_date date
);

select*from orders;
-- section B basic queries
-- Q3 insert records
 
insert into employees values
(1, 'ajay patil', 'IT', 65000, '2023-01-15', 101),
(2, 'neha patil', 'HR', 42000, '2022-02-10', 102),
(3, 'rahul kale', 'Finance', 72000, '2021-06-25', 103),
(4, 'abrar patel', 'IT', 35000, '2020-04-12', 101),
(5, 'alam golndaj', 'Sales', 28000, '2023-08-05', 104);

select*from employees;

insert into department values
(1, 'IT'),
(2, 'HR'),
(3, 'Finance'),
(4, 'Sales'),
(5, 'Admin');

select*from department;

insert into orders values
(1, 1, 8000, '2024-01-05'),
(2, 2, 3500, '2024-02-18'),
(3, 3, 9200, '2024-03-22'),
(4, 4, 2100, '2024-04-11'),
(5, 5, 5000, '2024-05-30');

select*from orders;

-- Q4 
select*from employees 
where salary>50000;

-- Q5
select*from employees
where department='IT';

-- Q6
select*from employees
where salary between 30000 and 70000;

-- Q7 
select*from employees
 where emp_name like'A%';
 
 -- Q8
 select*from employees
 where department in ('HR', 'Finance');
 
 -- Q9
 select*from employees
 where department != 'IT';
 
 -- Q10
 select*from employees
 order by salary desc;
 
 -- section C intermidiate queries
 -- Q 11
 select*from employees
 order by salary desc limit 3;
 
 -- Q 12
select min(salary) as min_salary, max(salary) as max_salary
from employees;

-- Q13
select count(*) as total_emp
from employees;

-- Q14
select avg(salary) as average_salary 
from employees;

-- Q15 
select avg(salary) as avg_salary
 from employees;
 
 -- Q16
 select*from employees 
 where salary>40000 and department='IT';
 
 -- Q17
 select*from employees 
 where department='HR' or salary<30000;
 
 -- Q18
 update employees 
set salary=salary * 10
where department = 'IT';

select*from employees;
 
 -- Q19
 delete from  employees
 where salary<20000;
 
 -- Q20
 select*from employees 
where emp_name like '%son%';
 
 
 -- section D joins & aggregations
 -- Q21
 select employees.emp_name, orders.order_id, 
 orders.order_amount
from employees
left join orders
on employees.emp_id = orders.emp_id;

-- Q22
select employees.emp_name, orders.order_id,
 orders.order_amount
from employees
right join orders
on employees.emp_id = orders.emp_id;
 
-- Q23
select employees.emp_name, orders.order_id, 
 orders.order_amount
from employees
left join orders
on employees.emp_id = orders.emp_id

union

select employees.emp_name, orders.order_id, 
orders.order_amount
from employees
right join orders
on employees.emp_id = orders.emp_id;

-- Q24
select emp_id, sum(order_amount) as total_orders
from orders
group by emp_id;

-- Q25
select department, count(*) 
from employees
group by department
having count(*) > 2;

-- Q26
select department, avg(salary) as dept_avg_salary
from employees
group by department;

