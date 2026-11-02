--LIMIT AND ALIASING

--limit means specific how many row you want to extract

select * 
from employee_demographics
limit 5;

select * 
from employee_demographics
order by age DESC
limit 5;

--limit 2,1 means 2 means position and 1 means next one row

-- select * 
-- from employee_demographics
-- order by age DESC
-- limit 2 , 1(this for mysql)

--limit 1 offeset 2  (Skip 2 rows → return 1 row).

SELECT *
FROM employee_demographics
ORDER BY age DESC
LIMIT 1 OFFSET 2;

--Aliasing means changing the name of column

select gender, avg(age) 
from employee_demographics
group by gender
having avg(age)>40;

-- select gender, avg(age) as  avg_age
-- from employee_demographics
-- group by gender
-- having avg_age>40;  (in my sql it can algin with having )

select gender, avg(age) as  avg_age
from employee_demographics
group by gender
having avg(age)>40;
