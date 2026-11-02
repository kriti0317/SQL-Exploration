--Joins means combining two or more table that have same coumns

select * from employee_demographics;

select * from employee_salary;

--Inner join : it returns rows that are common on both table
-- it uses like object to point out from where id are extracting

select * 
from employee_demographics as d
Inner join employee_salary as s
	ON d.employee_id = s.employee_id;

select d.employee_id, occupation,age
from employee_demographics as d
Inner join employee_salary as s
	ON d.employee_id = s.employee_id;

-- LEFT OUTER join/ LEFT Join
--it returns  common + all the rows present on left table

select d.employee_id, occupation,age
from employee_demographics as d
left join employee_salary as s
	ON d.employee_id = s.employee_id;

-- Right OUTER join/ Right Join
--it returns  common + all the rows present on right table

select d.employee_id, occupation,age
from employee_demographics as d
right join employee_salary as s
	ON d.employee_id = s.employee_id;

-- self join : joins table to itself
-- use case : when the company wnat to assignn the santa for each employee 
-- they need self join to assign the santa .
-- when we add +1 in the id hen it will increase the id and it will 
-- assign the person to other

select *
from employee_salary as emp1
join employee_salary as emp2
	on  emp1.employee_id + 1 = emp2.employee_id ;

select emp1.employee_id as emp_santa,
emp1.first_name as first_name_santa, 
emp1. last_name as last_name_santa,

emp2.employee_id as emp_name,
emp2.first_name as first_name, 
emp2. last_name as last_name
from employee_salary as emp1
join employee_salary as emp2
	on  emp1.employee_id + 1 = emp2.employee_id ;

--joining multiple table together

select * from parks_departments;

-- joining demographics table and salary table with 
-- employee id and through the dept id we join all the 3 tables

select * 
from employee_demographics as d
Inner join employee_salary as s
	ON d.employee_id = s.employee_id
inner join parks_departments as pd
	on s.dept_id = pd.department_id
;

SELECT *
FROM employee_demographics dem
INNER JOIN employee_salary sal
	ON dem.employee_id = sal.employee_id
LEFT JOIN parks_departments dept
	ON dept.department_id = sal.dept_id;
