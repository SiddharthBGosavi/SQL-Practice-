--- l-15 Date and Time Function ---
SELECT
OrderID,
OrderDate,
ShipDate,
Creationtime
From Sales.Orders

--- We have three different sources to query the date and time 
/* 1) Date Column from the database 
2) Hardcoded constant string value 
3) GETDATE() Function */

SELECT
OrderID,
Creationtime,
'2025-08-20' AS HardCoded,
GETDATE() AS Today 
From Sales.Orders

--- DAte and Time functon :- Part Extraction, Format & Casting, Calculations, Validation 

--- Part Extraction 
--- DAY | MONTH | YEAR 
/* I) DAY() :- return the day from a date 
II) MONTH() :- Return the month from a date 
III) YEAR() :- Return the year from a date */

SELECT
OrderID,
CreationTime,
DAY(CreationTime) Day,
MONTH(CreationTime) Month,
YEAR(CreationTime) Year
FROM Sales.Orders

--- IV) DATEPART() :- Returns a sepcific part of a date as a number 
--- Syntax: - DATEPART(part,date)
SELECT
OrderID,
CreationTime,
DATEPART(year,CreationTime) Year ,
DATEPART(month,CreationTime) Month,
DATEPART(day,CreationTime) Day,
DATEPART(hour,CreationTime) Hours,
DATEPART(minute,CreationTime) Minutes,
DATEPART(second,CreationTime) Seconds
FROM Sales.Orders

--- V) DATENAME() :- Returns the name of the specific part of a date 
--- syntax :- DATENAME(part, date) , note :- to year it will not be applicable only for the day(as a weekday) and month 

SELECT
OrderID,
CreationTime,
DATENAME(month,CreationTime) Month,
DATENAME(weekday,CreationTime) Day
FROM Sales.Orders


--- VI) DATETRUNC() :- Truncates the date to the specific part 
--- syntax :- DATETRUNC(part,date) 

SELECT
OrderID,
CreationTime,
DATETRUNC(year,CreationTime) Year_dt ,
DATETRUNC(month,CreationTime) Month_dt,
DATETRUNC(day,CreationTime) Day_dt,
DATETRUNC(hour,CreationTime) Hours_dt,
DATETRUNC(minute,CreationTime) Minutes_dt, --- hour,minute,second reset to zero and day,month reset to one 
DATETRUNC(second,CreationTime) Seconds_dt
FROM Sales.Orders

--- QUESTION :- Why DATETRUNC() function is amazing function for data analysis? 
SELECT
CreationTime,
COUNT(*) as NrofOrders   --- count no of orders based on their creationtime
FROM Sales.Orders
GROUP BY CreationTime

--- for month level 
SELECT 
DATETRUNC(month,CreationTime) Creation_month,
COUNT(*)
FROM Sales.Orders
GROUP BY DATETRUNC(month,CreationTime)

--- for year level 
SELECT 
DATETRUNC(year,CreationTime) Creation_month,
COUNT(*)
FROM Sales.Orders
GROUP BY DATETRUNC(year,CreationTime)


--- VII) EOMONTH() :- Returns the last day of a month
--- It only changes the day in the month
--- Syntax :- EOMONTH(date) 
SELECT
OrderID,
CreationTime,
EOMONTH(CreationTime) EndofMonth
FROM Sales.Orders

--- SQL TASK :- How many orders were placed in each year 
SELECT
OrderDate,
COUNT(*) NoofOrders
FROM Sales.Orders
GROUP BY OrderDate

--- SQL TASK :- How many orders were placed each month 
SELECT 
MONTH(Orderdate) Month,
COUNT(*) NoodOrdes
FROM Sales.Orders
GROUP BY MONTH(OrderDate) 

--- Months with the name using DATENAME() Function 
SELECT
DATENAME(month,OrderDate) AS OrderMonth,
COUNT(*) NoofOrders
FROM Sales.Orders
GROUP BY DATENAME(month,OrderDate)

--- SQL TASK :- Show all orders that were placed during the month of february 
SELECT*FROM Sales.orders 
WHERE MONTH(OrderDate) = 2   -- Data Filtering -- 

-- Note :- Filtering data using an integer is faster than the using a string 
-- Avoid using DATENAME() for filtering data, instead use DATEPART() beacause it is faster 


-- LECTURE 16 :- 


