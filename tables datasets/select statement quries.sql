select * from employee_demographics;


select *  from employee_salary;

select * from parks_departments;

select first_name , age , birth_date from employee_demographics;

select distinct(gender) from employee_demographics;

select first_name, age, (age+10) as after_ten_years from employee_demographics;

select first_name , age , birth_date from employee_demographics where age > 50;

select first_name , age , birth_date from employee_demographics where first_name = 'jerry';

select first_name , age , birth_date from employee_demographics where first_name like '%y';

-- aggeragations -- 

select gender , round(avg(age),2) as average_age , min(age) as minimum_age , max(age) as maximum_age ,count(age) as number_of from employee_demographics group by gender;


-- order by --
 select * from employee_demographics  order by first_name asc;
 
 select * from employee_demographics where birth_date > '1980-01-01 ' order by first_name desc;  
 
 -- having and where diifrence and some quires  --
 
 select gender , first_name ,avg(age) from employee_demographics where avg(age) > 39 group by gender ; 
 
 -- it gives error because of first it do the grouping then appling the aggeragtions for that we have having  --
 
 select gender , avg(age) from employee_demographics  group by gender having avg(age) > 39 ;
 
 -- only where condition when group by having -- 
select * from employee_salary;
select occupation from employee_salary group by occupation ;

select occupation,salary from employee_salary where occupation like '%manager' group by occupation,salary having avg(salary)>50000;

-- limit , offset and alies  --
 
select *  from employee_demographics limit 5 ;

select *  from employee_demographics limit 5 offset 2 ;

select sum(age) as sumofage from employee_demographics;

-- joins -- 

select *  from employee_demographics join employee_salary on employee_demographics.employee_id = employee_salary.employee_id;

select *  from employee_demographics inner join employee_salary on employee_demographics.employee_id = employee_salary.employee_id;

select *  from employee_demographics left join employee_salary on employee_demographics.employee_id = employee_salary.employee_id;

select *  from employee_demographics right join employee_salary on employee_demographics.employee_id = employee_salary.employee_id;

 -- multiple joins  -- 
 
 select *  from employee_demographics inner join employee_salary on employee_demographics.employee_id = employee_salary.employee_id
 inner join parks_departments pd on employee_salary.dept_id = pd.department_id
 ;
 
 
 -- union -- 
  select  (first_name)  from employee_demographics union  select first_name from employee_salary;
 select  (first_name)  from employee_demographics union all select first_name from employee_salary;
 
 
 
 -- string functions -- 
 
 # length 
 
 select first_name , length(first_name) from employee_demographics;
 
 # upper and lower 
 
 select first_name , upper(first_name) as cap_first , lower(first_name) as low_first from employee_demographics;
 
 #trim  rtrim ltrim 
 
 select trim(" uday kumar " ) as name ;
 
 select ltrim(" uday kumar " ) as name ;
 
 select rtrim(" uday kumar " ) as name ;
 
 # left  right substring 
 
 select left(first_name,2) as first_name from employee_demographics;
 
 select right(first_name,2) as first_name from employee_demographics;
 
 select substring(first_name,2,1) as first_name from employee_demographics;
 
 -- replace  -- 
 
 select replace("uday",'a','h') as name;
 
 -- locate -- 
 
 select locate('a',"udaykumar") as indexplace ;
 
 -- concat -- 
 select concat(first_name," ",last_name) as fullname from employee_demographics;
 
 
 -- case statement  -- 
 select first_name , last_name , age ,
 case 
      when age < 30 then "young"
      when age >30 and age <50 then "old"
      else "very old"
       end as agedefine
 from employee_demographics;
 
 -- sub quires -- 
 select *  from employee_salary;
 
 
 select *  from employee_demographics
 where employee_id in (select employee_id from employee_salary where dept_id = 1);
 
 select first_name , last_name ,age  from employee_demographics ;
 
 -- window functions  -- 
  -- 1 ( over (paritition) )  2 ( row_number() over()) 3 rank() over() 4 dense_rank() over() -- 
  
  select 
  ed.first_name , ed.last_name ,es.salary, ed.gender, es.salary , sum(es.salary) over (partition by gender order by salary) as new_col ,
  row_number() over (partition by gender order by salary) as new_col_1 
  from employee_demographics as ed  join employee_salary as es on ed.employee_id = es.employee_id ;
  
  select 
  ed.first_name , ed.last_name ,es.salary, ed.gender, es.salary , sum(es.salary) over (partition by gender order by salary) as new_col ,
  row_number() over (partition by gender order by salary) as new_col_1 , 
  rank() over (partition by gender order by salary) as new_col_2
  from employee_demographics as ed  join employee_salary as es on ed.employee_id = es.employee_id ;
  
select 
  ed.first_name , ed.last_name ,es.salary, ed.gender, es.salary , sum(es.salary) over (partition by gender order by salary) as new_col ,
  row_number() over (partition by gender order by salary) as new_col_1 , 
  rank() over (partition by gender order by salary) as new_col_2,
  dense_rank() over (partition by gender order by salary) as new_col_3
  from employee_demographics as ed  join employee_salary as es on ed.employee_id = es.employee_id ;
  
  -- cte [ common table expressions ] -- 
  
  with cte_example as 
  (
  select first_name , last_name, gender  , employee_id from  employee_demographics 
  ), cte_example2 as (
  select  salary , employee_id from employee_salary where salary > 50000
  )
  select *  from cte_example join cte_example2 on cte_example.employee_id = cte_example2.employee_id;
  
  
  -- temp tables --
  create temporary table disco select * from employee_salary where salary >= 50000;
  
  select * from disco;
  
  -- stored procedures -- 
  -- first method -- 
  create procedure salary1()
  select * from employee_salary ;
  
  call salary1();
  
  -- second method  -- 
  
  Delimiter $$ 
  create procedure salary2()
  begin
  select * from employee_salary where salary >= 50000 ;
  select * from employee_salary where salary = 25000;
  end $$ 
  delimiter ;
  
  call salary2();
  
  -- tiggers -- 
  
  delimiter $$ 
  create trigger salary_insert
  after insert on employee_salary
  for each row
  begin 
  insert into employee_demographics(employee_id,first_name,last_name) values (new.employee_id,new.first_name,new.last_name);
  end $$
  delimiter ;
  
  insert into employee_salary(employee_id,first_name,last_name,occupation,salary,dept_id)values (18,"uday","kumar","software engineer",1000000,9);
  
  select *  from employee_salary;
  
  select *  from employee_demographics;
  
  -- events --
  
  delimiter $$
  create event auto_delete 
  on schedule every 30 second
  do
  begin 
  delete from employee_demographics where age > 60 ;
  end $$
  delimiter ;
  
  select *  from employee_demographics;