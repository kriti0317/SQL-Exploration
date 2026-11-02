--String Functions like upper,lower,length..

select length('kriti');

select first_name, length(first_name)
from employee_demographics;

select first_name, length(first_name)
from employee_demographics
order by 2
;

--UPPER
--order by 2 means second column in select result not from table
select first_name, Upper(first_name)
from employee_demographics
order by 2;

--lower
select first_name, lower(first_name)
from employee_demographics;

-- TRIM
select trim('   hello   ');

-- left Trim : removing space from left side only
SELECT LTRIM('   Hello     ');

--Right trim : removing space from right side only
SELECT RTRIM('   Hello     ');

select first_name, trim(first_name)
from employee_demographics;


--SUB String Function : 
-- left and right
-- 4 means 4 character from left and right
select first_name, left(first_name,4),
right(first_name,4)

from employee_demographics;

-- Syntax : substring(string that you want, position, no of character from the position)
select first_name, 
substring(first_name,3,3),
birth_date
from employee_demographics;

-- useful when we want to extract the string from the middle or anywhere rather 
-- than using right and left function

-- example: when you want to find of the month of the employee rather 
-- that whole date substring is used

-- works in mysql
-- select first_name, 
-- substring(first_name,3,3),
-- birth_date,
-- substring(birth_date,6,2) as birth_month
-- from employee_demographics;

SELECT 
    first_name, 
    SUBSTRING(first_name, 3, 3),
    birth_date,
    SUBSTRING(birth_date::TEXT, 6, 2) AS birth_month
FROM employee_demographics;

--for real analysis use extract function
SELECT 
    first_name,
    SUBSTRING(first_name, 3, 3),
    birth_date,
    EXTRACT(MONTH FROM birth_date) AS birth_month
FROM employee_demographics;

--Replace

select first_name, replace(first_name,'a','z')
from employee_demographics;

-- In mysql uses ,locate : means finding out the position of the string/character we want to replace
--locate('An' ,first_name)
-- for pgadmin use position('An' IN first_name)/strpos()

select first_name, strpos(first_name,'Án')
from employee_demographics;

--Concatination
select first_name, last_name,
concat(first_name, ' ',last_name) as full_name
from employee_demographics
