-- Case statements

select first_name, last_name,
Case
	when age <= 30 then 'young'
End
from employee_demographics;

select first_name, last_name,
Case
	when age <= 30 then 'young'
	when age between 31 and 50 then 'middle age'
	when age >=50 then 'old'
End as age_brackets
from employee_demographics;


-- Pay Increase and Bonus
-- <50000 = 5%
-- >50000 = 7%
-- finance = 10% bonus

select first_name, last_name, salary,occupation,
Case
	when salary < 50000 then (salary * 0.05)+salary
	when salary > 50000 then (salary * 0.07)+salary
End As New_salary

from employee_salary;

--finding employee in finance
select * from parks_departments;

select first_name, last_name, salary,occupation,
Case
	when salary < 50000 then (salary * 0.05)+salary
	when salary > 50000 then (salary * 0.07)+salary
End As New_salary,
Case 
	when dept_id= 6 then salary * .10
End as Bonus
from employee_salary;
