--Having Clause

-- so when we use where at the middle of the group by then th it won't work
--beacuse the group by function hasnot been performed.
-- as aggreate functiion works only when the group by is performed
--so when we use where before group by it won't work



-- selectgender , avg(age)
-- from employee_demographics
-- where avg(age)>20
-- group by gender

--that's why having clause came

select gender , avg(age)
from employee_demographics
group by gender
having avg(age)>20;

select occupation, avg(salary)
from employee_salary
group by occupation
having avg(salary)>75000;

--where + having

select occupation, avg(salary)
from employee_salary
where occupation like '%Manager%'
group by occupation
having avg(salary)>75000

-- having clause is used when we filtered from the aggregate function and group by