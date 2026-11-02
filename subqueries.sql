-- Subqueries : used when we don't want to use join

select * from employee_demographics;
select * from employee_salary;

-- Inside IN operator it can return only one column 
select * 
from employee_demographics
where employee_id IN
					(select employee_id
					from employee_salary
					where dept_id = 1)
;

select first_name,salary, avg(salary) 
from employee_salary
group by first_name, salary;

--so instead of using group by when we group by the name use subqueries
select first_name,salary, 
(select avg(salary) from employee_salary)
from employee_salary;

select gender, avg(age), min(age),max(age)
from employee_demographics
group by gender;

-- we cannot calaculate avg age of young avg age of old, or min max through above query
select *
from (select gender, avg(age) as avg_age,
min(age) as min_age,max(age) as max_age
from employee_demographics
group by gender) as aggregate_table ;


select gender, max(max_age)
from (select gender, avg(age) as avg_age, 
min(age) as min_age,max(age) as max_age
from employee_demographics
group by gender) as aggregate_table
group by gender;



select gender, avg("max")
from (select gender, avg(age) , 
min(age),max(age)
from employee_demographics
group by gender) as aggregate_table
group by gender;