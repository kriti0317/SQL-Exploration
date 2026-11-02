select * from employee_demographics;
select * from employee_salary;
select * from parks_departments;

-- SELECT STATEMENET

-- the SELECT statement is used to work with columns and specify what columns you want to work see in your output. There are a few other things as well that


SELECT first_name, last_name
FROM employee_demographics;


SELECT last_name, 
first_name, 
gender, 
age
FROM employee_demographics;


-- SELECT first_name,
--  last_name,
--  total_money_spent,
--  total_money_spent + 100
-- FROM customers;


SELECT first_name, 
last_name,
salary,
salary + 100
FROM employee_salary;
--This is going to do 10* 100 which is 1000 and then adds the original 540

SELECT first_name, 
last_name,
salary,
(salary + 100) * 10
FROM employee_salary;


--Pemdas

SELECT dept_id
FROM employee_salary;

SELECT DISTINCT dept_id
FROM employee_salary;

