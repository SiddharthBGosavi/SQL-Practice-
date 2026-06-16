--- SQL & TIME function :- FOMRAT(), CONVERT(), CAST() 
--- Format & Casting :- Format,Convert,Cast 

/* Que.:- What is DATE FORMAT() :- 
? FORMATTING & CASTING :- 
1) FORMATTING() :- Changing the format of a value from one to another or Changing how data look like 
we can use formatting for numbers and date 
2) CASTING() :- By using CAST() or CONVERT() function we can change the data type of function in SQL 

fucntions :- 

1) FORMAT() :- Formats a date or time value 
Syntax :- FORMAT(value,format[,culture])*/

SELECT
OrderID,
CreationTime,
FORMAT(CreationTime,'dd') dd,
FORMAT(CreationTime,'ddd') ddd,
FORMAT(CreationTime,'dddd') dddd,
FORMAT(CreationTime,'MM') MM,
FORMAT(CreationTime,'MMM') MMM,
FORMAT(CreationTime,'MMMM') MMMM,
FORMAT(CreationTime,'MM-dd-yyyy') USA_FORMAT,
FORMAT(CreationTime,'dd-MM-yyyy') EUROPE_FORMAT
FROM Sales.Orders

--- SQL TASK :- Show CreationTime using the following format 
--- Day Wed Jan Q1 2025 12:34:56 PM 

SELECT
OrderID,
CreationTime,
'Day '+FORMAT(CreationTime,'ddd MMM ') +'Q'+DATENAME(quarter,CreationTime)+' '+FORMAT(Creationtime,'yyyy hh:mm:ss:tt') AS CustomFormat 
FROM Sales.Orders

/* FORMAT() USE CASES :- 
1) Date Aggreagations :- 
we can use it for editing the date or foramtting the date or part extraction */

SELECT
FORMAT(OrderDate,'MMM yy') AS Orderdatepart,
COUNT(*)
FROM Sales.Orders
GROUP BY FORMAT(OrderDate,'MMM yy')


--- 2) CONVERT() :- Converts a date or time value to different data type and formats the value 
--- Syntax :- CONVERT(data_type, value[,style]  style is optional 

SELECT 
CreationTime,
CONVERT(DATE, CreationTime) AS [DateTime to Date CONVERT],
CONVERT(VARCHAR, CreationTime,32) AS [USA std. Style:32],
CONVERT(VARCHAR, CreationTime,34) AS [EUROPE std. Style:34]
FROM Sales.Orders

--- CONVERT() function can be used for both Casting and Formatting 

--- 3) CAST() :- Converts a value to a specified data type 
--- syntax :- CAST(value, AS data_type)

SELECT
CAST('123' AS INT) AS [String to INT],
CAST(123 AS VARCHAR) AS [INT to String],
CAST('2025-08-20' AS DATE) AS [String to Date],
CAST('2025-08-20' AS DATETIME2) AS [String to Datetime],
CreationTime,
CAST(CreationTime AS DATE) AS [Datetime to Date]
FROM Sales.Orders


/* L-17 
Date 
Calculations :- 
1) DATEADD() :- Add or Subtract a specific time interval to/from a date 
SYNTAX :- DATEADD(part,interval,date)*/

SELECT 
OrderID,
OrderDate,
DATEADD(year,2,OrderDate) AS Twoyearslater,
DATEADD(month,3,OrderDate) AS Threemonthlater,
DATEADD(day,-10,OrderDate) AS TenDaysBefore
FROM Sales.Orders

--- 2) DATEDIFF() :- It is use to find the difference between two dates 
--- SYNTAX :- DATEDIFF(part, Start_date, End_date)

--- SQL TASK :- Calculate the age of employees ( from sales,employee) 

SELECT
EmployeeID,
BirthDate,
DATEDIFF(year,BirthDate,GETDATE()) AS AGE 
FROM Sales.Employees

--- SQL TASK :- Find the average shipping in days for each month 

SELECT
MONTH(OrderDate) AS OrderDate_Month,
AVG(DATEDIFF(day,OrderDate,ShipDate)) AS AVG_SHIPPING_DURATION
FROM Sales.Orders
GROUP BY MONTH(OrderDate)


--- SQL TASK :- Find the number of days between each order and previous order 

SELECT
OrderID,
OrderDate CurrentOrderDate,
LAG (OrderDate) OVER (ORDER BY OrderDate) PreviousOrderDate,
DATEDIFF(day,LAG (OrderDate) OVER (ORDER BY OrderDate),OrderDate) NoofDays
FROM Sales.Orders


/*? Date Validation() :-
1) ISDATE():- Check if a value is a date 
SYNTAX :- ISDATE(value)
 Return 1 if valid
 Return 0 if invalid 
*/

SELECT 
ISDATE('123') DATECHECK1,
ISDATE('2025-08-20') DATECHECK2,
ISDATE('20-08-2025') DATECHECK3,
ISDATE(2025) DATECHECK4,
ISDATE('08') DATECHECK 

--- Example : - 

SELECT
  -- CAST(OrderDate AS DATE) OrderDate,
  OrderDate,
  ISDATE(OrderDate) ValdiationChecking ,
  CASE WHEN ISDATE(OrderDate) = 1 THEN CAST(OrderDate AS DATE) 
       ELSE '9999-01-01' --- Default value instead of NULL 
  END NewOrderDate
FROM
(
   SELECT '2025-08-20' AS OrderDate UNION 
   SELECT '2025-08-21' UNION
   SELECT '2025-08-23' UNION
   SELECT '2025-08'
)t































