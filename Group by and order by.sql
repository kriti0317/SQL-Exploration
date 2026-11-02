--GROUP BY 
-- Comes with agggregated function like sum,count,


-- if group by doesnot uses aggregated function then it should match the selected column and group by column
select gender
from employee_demographics
Group by gender; 

--using aggregate function

select gender,avg(age)
from employee_demographics
Group by gender; 

select occupation
from employee_salary
Group by occupation;

select occupation,salary
from employee_salary
Group by occupation,salary;

select gender,avg(age),max(age),min(age),count(age)
from employee_demographics
Group by gender;


--Order by(ASC/DESC), default asc

select *
from employee_demographics;

select *
from employee_demographics
order by first_name;

select *
from employee_demographics
order by gender,age DESC;

-- it won't use gender as age will be unique if the age are same then it uses gender to sort them
select *
from employee_demographics
order by age,gender ;

--it represent column index but not recommendable
select *
from employee_demographics
order by 5,4 ;