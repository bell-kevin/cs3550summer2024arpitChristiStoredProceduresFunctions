-- While Loop
SELECT SUM(budget) FROM project;

WHILE ((SELECT SUM(budget) FROM project) < 500000)
BEGIN
    PRINT 'here';
    UPDATE project
    SET budget = budget * 1.1;
    IF((SELECT MAX(budget) FROM project) > 240000)
        BREAK;
    ELSE
        CONTINUE;
END;

SELECT sum(budget) FROM project;

--Try-catch
use sample;
begin try
begin transaction
insert into employee values (1111,'Ann', 'Smith', 'd2');
insert into employee values (2222,'Matt', 'Jones', 'd2'); -- exception,
department
-- d4 does not exist. referential integrity violation.
insert into employee values (3333,'Alex', 'Barrimore', 'd2');
commit transaction
end try
begin catch
rollback
print 'The transaction is rollbacked. None of the employees are added.'
end catch
select * from employee

--Temp. Tables
use sample;
/* Create a  local temporary table that stored project_no and project_name only */
create table #project_temp 
(
	project_no varchar(5) not null,
	project_name varchar(50) not null
)


insert into #project_temp
(project_no,project_name)
(
	select project_no, project_name
	from project
)

select * from #project_temp

use sample;

/* create a global temporary table that stored project_no and project name only */

create table ##project_temp
(project_no varchar(5) not null, project_name varchar(25) not null);

insert into ##project_temp (project_no,project_name)
select project_no, project_name
from project


select * from ##project_temp
where project_name = 'Apollo'
