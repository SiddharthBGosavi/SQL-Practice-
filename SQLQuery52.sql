--- JOINING MULTIPLE TABLES 3+ tablescombine 

--- 1) Recombine Data 

/*SQL TASK :- Using SalesDB , Retrieve a list of all orders, along with the realated customers, product, and employee details. 
--- 1) - Order ID 
2) Customers name 
3) Product name 
4) Sales amount 
5) Product price 
6) Salesperson's name */
      
USE SalesDB

SELECT
o.OrderID,
o.Sales,
c.FirstName AS CustomersFirstName,
c.LastName AS CustomersLastName,
p.product AS ProductName,
p.Price,
e.FirstName AS Employees_FirstName,
e.LastName AS Employees_LastName
FROM Sales.Orders AS o --- we have to use here scehma Sales.table_name
LEFT JOIN Sales.Customers AS c
ON c.CustomerID = o.CustomerID
LEFT JOIN Sales.Products AS p 
ON o.ProductID = p.ProductID
LEFT JOIN Sales.Employees AS e 
ON o.SalesPersonID = e.EmployeeID





