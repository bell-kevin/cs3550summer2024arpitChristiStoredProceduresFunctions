use sample;
GO
/* this is an example of stored procedure without any parameters */
create procedure sp_GetAllEmployeeList
as
begin
select * from employee
end

/* this is how you declare a stored procedure 
sp_EmployeeByLocation is the name of stored procedure.
parameters to stored procedure can be mentioned as:
	@parameter_name parameter_type
	example: 
		@location varchar(50)
		@empno int

*/
create procedure sp_EmployeeByLocation
	@location varchar(50)
as
begin
	select emp_fname,emp_lname from employee
	inner join department on employee.dept_no = department.dept_no
	where location = @location
end

/* Execute the stored procedure */
/* Look at the sample database tab, Under Programmability, under stored procedure */
/* You can see sp_EmployeeByLocation stored procedure created */
	
use sample;
GO
create procedure sp_EmployeeByLocationAndJob
	@location  varchar(50),
	@jobtitle varchar(50)
as
begin
select * from employee
inner join works_on on employee.emp_no = works_on.emp_no
inner join department on department.dept_no = employee.dept_no
where location = @location and job = @jobtitle
end

use sample;
GO
/* Executing Stored Procedure */

execute sp_EmployeeByLocation 'Dallas'

/* 
emp_fname	           emp_lname
Ann                 	Jones               
John                	Barrimore           
Matthew             	Smith               
Sybill              	Moser               
*/

execute sp_EmployeeByLocation @location='Dallas'

/* 
emp_fname	           emp_lname
Ann                 	Jones               
John                	Barrimore           
Matthew             	Smith               
Sybill              	Moser               
*/

execute sp_GetAllEmployeeList

/*
emp_no	emp_fname				emp_lname			dept_no
2581	Elsa                	Bertoni             	d2  
9031	Elke                	Hansel              	d2  
10102	Ann                 	Jones               	d3  
18316	John                	Barrimore           	d1  
25348	Matthew             	Smith               	d3  
28559	Sybill              	Moser               	d1  
29346	James               	James               	d2             
*/

execute sp_EmployeeByLocationAndJob 'Seattle', 'Analyst'
/*
emp_no	emp_fname	emp_lname	dept_no	emp_no	project_no	job	enter_date	dept_no	dept_name	location
2581	Elsa                	Bertoni             	d2  	2581	p3  	Analyst        	2007-10-15	d2  	Accounting               	Seattle                       
*/

/*  WARNING!!!!!!!! Remember to Execute all the statements together from 
declare @location1 to execute sp_EmployeeByLocationAndJob
*/

declare @location1 varchar(50)
set @location1 = 'Seattle'
declare @jobtitle1 varchar(50)
set @jobtitle1 = 'Analyst'
execute sp_EmployeeByLocationAndJob @location = @location1, @jobtitle = @jobtitle1

/*
2581	Elsa                	Bertoni             	d2  	2581	p3  	Analyst        	2007-10-15	d2  	Accounting               	Seattle                       
*/


/* stored procedure execution after we alter or modify the procedure */
/* as default parameter is now available to sp_EmployeeByLocation procedure 
	we can call it without parameter and it will use default parameter Seattle
*/

execute sp_EmployeeByLocation
/*
emp_fname	emp_lname
Elsa                	Bertoni             
Elke                	Hansel              
James               	James               
*/

execute sp_EmployeeByLocation 'Dallas'
/*
emp_fname	emp_lname
Ann                 	Jones               
John                	Barrimore           
Matthew             	Smith               
Sybill              	Moser               
*/

/*
stored procedure execution after we added output parameter and return value
Please carefully look at the order of @totalemp and @totalemp1
I always find the syntax difficult to remember. 

*/
declare @totalemp1 int;
execute sp_EmployeeByLocation 'Dallas', @totalemp = @totalemp1 output
print 'Total Employee: '  + STR(@totalemp1,3)

/* This example demonstrates 2 things */
/* 1. alter procedure 2. adding default value to parameter
	we add default value of Seattle as location when we alter the procedure. 
*/
alter procedure sp_EmployeeByLocation
@location varchar(50) = 'Seattle'
as
begin
	select emp_fname,emp_lname from employee
	inner join department on employee.dept_no = department.dept_no
	where location = @location
end


Use sample;
GO

alter procedure sp_EmployeeByLocation

@location varchar(50) = 'Seattle',
@totalemp int OUTPUT
as
begin
	select emp_fname,emp_lname from employee
	inner join department on employee.dept_no = department.dept_no
	where location = @location
	
	select @totalemp = count(*) from employee
	inner join department on employee.dept_no = department.dept_no
	where location = @location

	--print @totalemp

	
end

--stored procedure with an input parameter percent with default value.
-- example 8.7
create procedure sp_IncreaseBudget
(@percent int = 5)
as
begin
	update project
	set budget = budget + budget * @percent / 100;
end

execute sp_IncreaseBudget 10



-- updating multiple tables using stored procedure
-- change employee number from old_num to new_num
-- example 8.8

create procedure sp_ModifyEmpNo
(@old_no int, @new_no int)
as
begin
	update employee
	set emp_no = @new_no
	where emp_no = @old_no

	update works_on
	set emp_no = @new_no
	where emp_no = @old_no
end

--select * from employee

--select * from works_on


execute sp_ModifyEmpNo @old_no = 9031, @new_no = 8888


-- updating multiple tables using stored procedure
-- change employee number from old_num to new_num
-- example 8.8

create procedure sp_ModifyEmpNo
(@old_no int, @new_no int)
as
begin
	update employee
	set emp_no = @new_no
	where emp_no = @old_no

	update works_on
	set emp_no = @new_no
	where emp_no = @old_no
end

--select * from employee

--select * from works_on


execute sp_ModifyEmpNo @old_no = 9031, @new_no = 8888

-- deleting rows from multiple tables
-- and using an output parameter to return values. 

-- If an employee is removed, we want to remove
-- corrosponding entries from works_on table
-- Also the manager wants to know that
-- How many projects will be needing a replacement. 

create procedure sp_DeleteEmp
(@emp_no int, @no_projects int output)
as
begin
	select @no_projects = count(*)
	from works_on where emp_no = @emp_no

	delete from works_on
	where emp_no = @emp_no

	delete from employee
	where emp_no = @emp_no

end

select * from works_on

declare @totalProjects int;
set @totalProjects = 0;
execute sp_DeleteEmp @emp_no = 9999, @no_projects = @totalProjects OUTPUT
print @totalProjects
