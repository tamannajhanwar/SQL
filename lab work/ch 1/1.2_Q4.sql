--inserting a new record
insert into employees
values(6,'akshvi','purchase',30000);

--updating a salary of an employee based on emp_id
update employees
set salary=55000 where emp_id=5;

--delete an employee record based on emp_id
delete from employees where emp_id=6;