-- create employee database
 create database employee;
 
 -- drop employee database
 drop database employee;
 
 -- create employee database
 create database employee;
 
 -- for showing all database and any database
 show databases;
 
 -- how to select any database
 use employee;
 
 -- how to create a table or create employee_details table
 create table employee_details
 (emp_id varchar(10) primary key ,
 emp_name varchar(20) not null ,
 emp_job varchar(30) not null ,
 emp_salary int ,
 join_date date ,
 emp_age int check(emp_age>20));
 
 -- for describing tables
 desc employee_details;
 
 -- showing employee _tables or tables
 select * from employee_details;
 
 -- how to put/insert new values in tables
 insert into employee_details values
 ("E4001", "john", "HR", 30000, "2022-4-12" , 24),
 ("E4002", "yax", "data scientist", 70000, "2023-12-18" , 25),
 ("E4003", "dixit", "data analyst", 60000, "2022-7-22" , 25),
 ("E4004", "gujari", "data engineer", 60000, "2023-1-2" , 24),
 ("E4005", "sakshi", "manager", 80000, "2018-5-25" , 28);
 
 select * from employee_details;
 
 -- to update any value of table
 update employee_details set emp_name = "mili" where emp_id = "E4005";
 
 select * from employee_details;
 
 update employee_details set emp_job = "MD" where emp_name = "john";
 
 select * from employee_details;
 
 -- to update employee value of table
 update employee_details set emp_job = "corporate trainer" , emp_age = 30 where emp_id = "E4004";
 
 -- to get back previous data or rollback
 rollback;
 select * from employee_details;
 
 -- to rollback changes first set autocommit = off
 set autocommit = off;
 update employee_details set emp_salary = 100000 where emp_job in ("data analyst", "data scientist");
 rollback;
 select * from employee_details;
 
 -- for deleting a any records from tables
 delete from employee_details where emp_job in ("manager", "corporate trainer");
 select * from employee_details;
 rollback;
 select * from employee_details;
  
-- WE USE TRUNCATE FOR DELETING THE ALL RECORDS WE DON'T HAVE TO USE THIS BECAUSE WE CAN'T ROLLBACK
 truncate table employee_details;


-- ALTER is use for adding new column
alter table employee_details add emp_no int(10);

-- using ALTER create multiple column in a tables
alter table employee_details add emp_experience int, add emp_location varchar(20);

-- deleting multiple column using alter
alter table employee_details drop column emp_experience , drop column emp_location;

alter table employee_details drop column emp_no;

desc employee_details;

-- using alter modify we can change 
alter table employee_details modify emp_salary decimal;
select * from employee_details;
alter table employee_details modify emp_job varchar(100);
desc employee_details;

-- using alter rename we can rename column name
alter table employee_details rename column emp_job to job_of_emp;

-- Using ALTER RENAME multiple column name 
alter table employee_details rename column emp_id to id , rename column emp_salary to salary;

alter table employee_details add emp_experience int, add emp_location varchar(20);


select * from employee_details;

alter table employee_details drop emp_experience , drop emp_location;

select*from employee_details;


-- DML - Data manipulation language

-- select 					in				isnull or is not null
-- select distinct			between			like
-- alias					limit
-- where and having cluause
-- comparison and logical operators
-- orderby and gruopby
-- this all command we have to learn in DML 