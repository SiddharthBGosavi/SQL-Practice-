-- Combine the data from Employees and Customers into one table 

SELECT
CustomerID AS ID,
FirstName,
LastName
FROM Sales.Customers

UNION

SELECT EmployeeID, FirstName,LastName FROM Sales.Employees
ORDER BY ID ASC