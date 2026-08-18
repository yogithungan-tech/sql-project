create database employee;
use employee;
select emp_id,first_name,last_name,gender,dept,emp_rating 
from emp_record_table
where emp_rating <2 ;
select emp_id,first_name,last_name,gender,dept,emp_rating
from emp_record_table
where emp_rating >4 ;
select emp_id,first_name,last_name,gender,dept,emp_rating
from emp_record_table
where emp_rating between 2 and 4 ;


select first_name,last_name, concat(first_name," ",last_name) as NAME
from emp_record_table where dept ="Finance";


select * from emp_record_table;


select manager_id,count(emp_id) from emp_record_table
group by manager_id;


-- 7 
select * from emp_record_table where dept="healthcare"
union
select * from emp_record_table where dept="finance";

-- 8
select EMP_ID,FIRST_NAME,LAST_NAME,ROLE,DEPT,EMP_RATING,
max(emp_rating)over(partition by dept) as max_emp_rating
from emp_record_table;

-- 9
select role,max(salary),min(salary) from emp_record_table
group by role ;

-- 10
select * , dense_rank()over(order by exp desc) as RNK
from emp_record_table;

-- 11
create view emp_country as
(select * from emp_record_table
where salary >6000);
select * from emp_country;


-- 12 
select * from emp_record_table where emp_id in
(select emp_id from emp_record_table
where exp>10);

-- 14
select * from data_science_team;



-- 15 
alter table emp_record_table
modify first_name varchar(50);
create index id_first_name on emp_record_table(first_name);

select * from emp_record_table 
where first_name ="Eric";

-- 16
select * , (0.05*salary*emp_rating) as bonus
from emp_record_table;


-- 17
select continent, country, avg(salary)
from emp_record_table
group by continent, country;