-- WHERE Clause:

-- The WHERE clause is used to filter records (rows of data)



SELECT *
FROM employee_salary
WHERE salary > 50000;

SELECT *
FROM employee_salary
WHERE salary >= 50000;

SELECT *
FROM employee_demographics
WHERE gender = 'Female';


-- We can also return rows that do have not "Scranton"
SELECT *
FROM employee_demographics
WHERE gender != 'Female';


SELECT *
FROM employee_demographics
WHERE birth_date > '1985-01-01';

-- Here '1990-01-01' is the default data formate in MySQL.
-- There are other date formats as well that we will talk about in a later lesson.

SELECT *
FROM employee_demographics
WHERE birth_date > '1985-01-01' 
OR gender='male';

SELECT *
FROM employee_demographics
WHERE birth_date > '1985-01-01' 
OR NOT gender='male';

-- LIKE STATEMENT

-- two special characters a % and a _

-- % means anything

-- start with a%
--%A% means middle
-- %a means at end a should come

SELECT *
FROM employee_demographics
WHERE first_name LIKE 'a%';

SELECT *
FROM employee_demographics
WHERE first_name LIKE '%a%';

-- _ means a specific value

-- a__ means after a only 2 character , it return only the name that have total 3 character
SELECT *
FROM employee_demographics
WHERE first_name LIKE 'a__';

-- a__ means after a 3 character should be there and after that anyother can come

SELECT *
FROM employee_demographics
WHERE first_name LIKE 'a___%';

--IN searches/ check whethher list is present on data or not

select  first_name from employee_demographics 
where first_name IN ('Leslie')











