/* SQL NULL FUNCTION 

Q. What is NULL :-  NULL means nothing,unknown , NULL is not euqal to anything 
- NULL is not zero 
- NULL is not empty string 
- NULL is not blank space 

 NULL FUNCTION :- 
1) ISNULL() :- Replaces null with a specific value 
SYNTAX :- ISNULL(value,repalcement_value) 

EXAMPLE :- 1) ISNULL(Shipping_Address,'unknown')
           2) ISNULL(Shipping_Address,Billing_Address)
           3) ISNULL(Shipping_Address,'N/A')

2) COALESCE :- Returns the first non null value from a list 
SYNTAX :- COALESCE(value1,value2,value3,....)

EXAMPLE :- 1) COALESCE(Shipping_Address,'Unknown')
           2) COALESCE(Shipping_Address,Billing_Address)
           3) COALESCE(Shipping_Address,Billing_Address,'Unknown')

So i prefer to use COALESCE() instead of ISNULL() beacause it can be migrate to any database*/

-- SQL TASK :- Find the average scores of the customers 
SELECT
CustomerID,
Score,
COALESCE(Score,0) Score2,
AVG(Score) OVER() AvgScores,
AVG(COALESCE(Score,0)) OVER() AvgSocres2
FROM Sales.Customers

--- SQL TASK :- Display the full name of customers in a single field by merging their first and last names,and add 10 bouns points to each Cusotomer's score
SELECT
FirstName,
LastName,
FirstName +' '+ LastName AS FullName,
Score,
COALESCE(Score,0) + 10 AS Bouns_Score 
FROM Sales.Customers

/* USE CASES OF ISNULL() & COALESCE() Function :- 
1) DATA AGGREGATION :- Handle the NULL before doing data aggreagations 
2) MATHEMATICAL OPRATIONS :- We can use them to handle the NULL before doing mathematical operationss
3) HANDLING NULLS :- We can use them to handle the NULL before JOINING tables 
4) SORTING DATA :- We can use them in order to Handle the NULL before sorting data 

SQL TASK :- Sort the Custoemrs from lowest to highest scores with NULLS appearing last */ 

SELECT
CustomerID,
Score
FROM Sales.Customers
ORDER BY CASE WHEN Score IS NULL THEN 1 ELSE 0 END ,Score

/* 3) NULLIF() :- Compares two expressions returns 
- NULL, if they are equal 
- First Value, if they are not equal 
SYNTAX :- NULLIF(value1,value2) 

EXAMPLE :- I) NULLIF(Shipping_Address,'Unknown')
          II) NULLIF(Shipping_Address,Billing_Address)

NULLIF USE CASES :- 1) Preventing the error of dividing by zero 

SQL TASK :- Find the sales price for each order by divding sales by quantity */

SELECT
OrderID,
Sales,
Quantity,
Sales/NULLIF(Quantity,0) AS Price
FROM Sales.Orders

/*IS NULL() & IS NOT NULL() 
4) IS NULL() :-  Retruns TRUE if the value is NULL otherwise it returns FALSE 
SYTNAX :- Value IS NULL 
EXAMPLE :- Shipping_Address IS NULL 

5) IS NOT NUL() :- Returns TRUE if the value is NOT NULL otherwise it will returns FALSE 
SYTNAX :- Value IS NOT NULL
EXAMPLE :- Shipping_Address IS NOT NULL

USE CASES :- 
1) Filtering data : - Searching for missing data 

SQL TASK :- Identify the customer who have no scores */

SELECT*
FROM Sales.Customers
WHERE SCORE IS NULL 

--- SQL TASK :- List all customers who have scores 
SELECT*
FROM Sales.Customers
WHERE Score IS NOT NULL 

/* 2) ANTI JOINS ( LEFT AND RIGHT ANTI JOIN ) : - 
Finding the unmatched rows between two tables 

SQL TASK :- List all details for customers who have not placed any orders */

SELECT
c.*,
o.OrderID
FROM Sales.Customers c
LEFT JOIN Sales.Orders o
ON c.CustomerID = o.CustomerID
WHERE o.CustomerID IS NULL






