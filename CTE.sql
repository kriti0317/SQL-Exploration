-- CTE (Common Table Expression): It create the sub query block like a temporay tablee
-- We can filter cte immedately after there are create it cannot be used outside 
-- it improves the readability and credibility
-- it is created using with

With CTE as
(SELECT gender, SUM(salary), MIN(salary), MAX(salary), COUNT(salary), AVG(salary)
FROM employee_demographics dem
JOIN employee_salary sal
	ON dem.employee_id = sal.employee_id
GROUP BY gender 
)
select * 
from CTE; 


-- multiple CTE and use join

With CTE1 as
( select employee_id, age
from employee_demographics
where birth_date > '1985-01-01'

),
CTE2 as
( select employee_id, salary
from employee_salary
where salary > 50000

)

select *
from CTE1 as c
Join CTE2 as ct
	on c.employee_id = ct.employee_id
;


-- rename/aliasing
WITH CTE_Example (gender, sum_salary, min_salary, max_salary, count_salary) AS 
(
SELECT gender, SUM(salary), MIN(salary), MAX(salary), COUNT(salary)
FROM employee_demographics dem
JOIN employee_salary sal
	ON dem.employee_id = sal.employee_id
GROUP BY gender
)

SELECT gender, ROUND(AVG(sum_salary/count_salary),2)
FROM CTE_Example
GROUP BY gender;


WITH CTE_Example AS 
(
SELECT gender, SUM(salary), MIN(salary), MAX(salary), COUNT(salary)
FROM employee_demographics dem
JOIN employee_salary sal
	ON dem.employee_id = sal.employee_id
GROUP BY gender
)
SELECT gender, ROUND(AVG("sum"/"count"),2)
FROM CTE_Example
GROUP BY gender;