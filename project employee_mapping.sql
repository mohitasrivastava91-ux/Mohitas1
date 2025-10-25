create database employee_mapping;

select * from emp_record_table;

alter table emp_record_table
modify column emp_id varchar(30); 

alter table emp_record_table
add primary key(emp_id);

select * from proj_table;

alter table proj_table
modify column project_id varchar(30);

alter table proj_table
add primary key(project_id);

select * from data_science_team;

alter table data_science_team
modify column emp_id varchar(30);

alter table data_science_team
add foreign key(emp_id) references emp_record_table(emp_id); 

select emp_id,first_name, last_name, gender, dept
from emp_record_table;

select emp_id,first_name, last_name, gender, dept , emp_rating 

from emp_record_table where emp_rating <2 








select emp_id,first_name, last_name, gender, dept , emp_rating 

from emp_record_table where emp_rating between 2 and 4; 

 
 
 select concat(e.first_name, ' ',e.last_name) as Fullname, m.cnt from emp_record_table e
inner join 
	(select MANAGER_ID, count(MANAGER_ID) as cnt FROM emp_record_table
	where manager_id is not null
	GROUP BY MANAGER_ID)  as m
on e.emp_id=m.manager_id



Select * 
FROM emp_record_table
WHERE DEPT = 'FINANCE'
UNION
SELECT * 
FROM emp_record_table
WHERE DEPT = 'HEALTHCARE';   





select EMP_ID, FIRST_NAME, LAST_NAME, ROLE, e.DEPT, EMP_RATING,dept_max from emp_record_table e
inner join 
			(
			select dept, max(emp_rating) as dept_max from emp_record_table
			group by dept) as m
on e.dept=m.dept  


select role, min(salary), max(salary) from
emp_record_table
group by role 

select *, rank() over (order by exp desc) from emp_record_table;

create view vw_project
as 
select * from emp_record_table
where salary>6000 

select * from vw_project

select * from (
select * from emp_record_table
where exp>10 
) as t 

delimiter //
create procedure emp_data()
begin
select * from emp_record_table
where exp>3;
end //
delimiter ;
call emp_data() 

select * , case
				when exp<=2 then 'JUNIOR DATA SCIENTIST'
                when exp<=5 then 'ASSOCIATE DATA SCIENTIST'
                when exp<=10 then 'SENIOR DATA SCIENTIST'
                when exp<=12 then 'LEAD DATA SCIENTIST'
                 when exp<=16 then 'MANAGER' else 'President'end as designation
from emp_record_table

select * from emp_record_table
alter table emp_record_table
modify column first_name varchar(30)

create index ix_firstname on emp_record_table(first_name)


select * , salary*emp_rating*0.05 as bonus from emp_record_table

select continent, country, avg(salary) from emp_record_table
group by  continent, country;