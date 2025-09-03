insert into employees
values(1,'chinki','Sales',20000),
(2,'minki','purchase',25000),
(3,'pinki','marketing',55000),
(4,'rinku','sales',25000),
(5,'tinku','marketing',50000);

-- selecting columns from the table
select * from employees;

--selecting emp_name and salary columns
select emp_name,salary from employees;

--selecting employees whose salary is greater than 50000
select * from employees where salary>50000;
