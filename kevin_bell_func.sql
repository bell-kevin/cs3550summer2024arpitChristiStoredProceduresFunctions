-- this function computes the additional cost incurred to company
-- if the budgets of projects increase by x% (10% is the default value)
-- The management is interested in knowing if we can afford
-- a uniform increase in the budget of all the projects.
-- example 8.18
create function compute_cost 
	(@percent int = 10)
	returns decimal
as
begin
	declare @additional_cost decimal;
	declare @sum_budget decimal;
	select @sum_budget = sum(budget)
	from project;
	set @additional_cost = @sum_budget * @percent / 100;
	return @additional_cost;
end

GO

declare @additional_cost decimal
set @additional_cost = dbo.compute_cost(20)
print @additional_cost


-- we want to return all the employees 
-- that work on a particular project
-- the user will provide project no
-- we will return a table.

create function employee_in_project
(@prno varchar(5))
returns @tab1 table (fname varchar(50), lname varchar(50))
as
begin
	insert into @tab1
	select emp_fname,emp_lname from employee
	inner join works_on on employee.emp_no = works_on.emp_no
	where project_no = @prno

	return;
end

--execute the function. 
select * from dbo.employee_in_project('p3')
-- another function: this function gets job of an employee
-- this is one more way to return a function.
-- Notice that we don't use begin and end in the function below. 
Go
create function get_job
	(@empid as int)
	returns table
as 
	return (select job
			from works_on
			where emp_no = @empid and job is not null)

GO

select * from get_job(10102)


