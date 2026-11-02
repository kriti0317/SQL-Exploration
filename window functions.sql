-- windows functions

select gender, avg(age), avg(salary) as avg_sal
from employee_demographics as dem
join employee_salary as sal
	on dem.employee_id = sal.employee_id

group by gender;

-- Over() : calcuate over ever column not as group by that roll up in one row

select gender, avg(age) Over(), avg(salary) Over()
from employee_demographics as dem
join employee_salary as sal
	on dem.employee_id = sal.employee_id
;


--window functions are independent with other coloumns 
-- partition by : separate it like group by works 
select dem.first_name,gender, avg(age) Over(partition by gender), 
avg(salary) Over(partition by gender)
from employee_demographics as dem
join employee_salary as sal
	on dem.employee_id = sal.employee_id
;

-- when we need additional infomation and we used group by then it will change whole calucation
-- but when we use window functionit won't cahnge it

select dem.first_name,gender, avg(age), avg(salary) as avg_sal
from employee_demographics as dem
join employee_salary as sal
	on dem.employee_id = sal.employee_id

group by dem.first_name,gender;

-- this will represnt a unique value 
-- so even we calculate avg the value won't be same

select gender, ceil(avg(age) Over()), Round(avg(salary) Over() ,3)
from employee_demographics as dem
join employee_salary as sal
	on dem.employee_id = sal.employee_id
;

select dem.first_name,gender, avg(age) Over(partition by gender), 
sum(salary) Over(partition by gender)
from employee_demographics as dem
join employee_salary as sal
	on dem.employee_id = sal.employee_id
;

--rolling total : start at specific value in add on subsequent 
-- row based on the partition

select dem.first_name,gender, avg(age) Over(partition by gender), 
salary,sum(salary) Over(partition by gender order by dem.employee_id )
from employee_demographics as dem
join employee_salary as sal
	on dem.employee_id = sal.employee_id
;


--Ranking : own unique id ,if duplicate occurs it will give same number and next works rank 
-- will be provided postionally. eg: same row as per order is 5 5 the next row will have 7 not 6

select dem.employee_id,dem.first_name,gender,salary,
Rank() over(partition by gender order by salary desc) as rank_num
from employee_demographics as dem
join employee_salary as sal
	on dem.employee_id = sal.employee_id
;

--row number : if duplicate occurs it will give next number

select dem.employee_id,dem.first_name,gender,salary,
row_number() over(partition by gender order by salary desc) as row_num
from employee_demographics as dem
join employee_salary as sal
	on dem.employee_id = sal.employee_id
;
--dense rank : if duplicate occurs it will give same number and next works rank 
-- will be provided numerically. eg: same row as per order is 5 5 the next row will have 6 not 7
select dem.employee_id,dem.first_name,gender,salary,
dense_Rank() over(partition by gender order by salary desc) as dense_rank_num

from employee_demographics as dem
join employee_salary as sal
	on dem.employee_id = sal.employee_id
;
