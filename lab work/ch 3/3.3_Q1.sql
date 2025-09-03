--retrive a list of employees who earn more than avg salary
select concat(FirstName , LastName) as full_name,Salary from Employees
where Salary>(select avg(salary) from Employees);