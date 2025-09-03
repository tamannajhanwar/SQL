--find customers who have placed at least one order
select concat(FirstName , LastName) as full_name,CustomerID from Customers
where CustomerID in (select CustomerID from Orders);