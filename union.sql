--Union : combine the row from same or different table
-- same data type and no of columns should be same in the 
-- different table if we use union

Select first_name,last_name
from employee_demographics
Union
Select first_name,last_name 
from employee_salary;

SELECT first_name, last_name
FROM employee_demographics
UNION
SELECT occupation, salary
FROM employee_salary;

--union all : keep the duplicates
Select first_name,last_name
from employee_demographics
Union all
Select first_name,last_name 
from employee_salary;


Select first_name,last_name, 'Old Man' as label
from employee_demographics
where age>40 and gender='Male'
union
Select first_name,last_name, 'Old lady' as label
from employee_demographics
where age>40 and gender='Female'
Union
Select first_name,last_name, 'Highly paid employee' as label
from employee_salary
where salary>70000
order by first_name,last_name
;


-- Union is actually shorthand for Union Distinct
SELECT first_name, last_name
FROM employee_demographics
UNION DISTINCT
SELECT first_name, last_name
FROM employee_salary;