-- FInd employees who are not Customers at the same time 

SELECT
FirstName,
LastName
FROM Sales.Employees 
EXCEPT 
SELECT
FirstName,
LastName
FROM Sales.Customers