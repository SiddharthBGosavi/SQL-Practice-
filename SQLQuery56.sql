-- Commbine the data from Employees and Customers intn one table, including duplicates 

SELECT
CustomerID AS ID,
FirstName,
LastName
FROM Sales.Customers

UNION ALL

SELECT EmployeeID, FirstName,LastName FROM Sales.Employees
ORDER BY ID ASC