-- SQL FUNCTIONS 
-- STRING FUNCTIONS 
-- MANIPUATION :- CONCAT 

-- Show list of Customers with their first name and country name together in one column --


SELECT 
 first_name,
 country,
 CONCAT(first_name, ' ',country) AS Name_Country
FROM customers


-- MANIPULATION :- UPPER & LOWER 
-- LOWER :- 
-- Convert the first name of Customer to lowercase 
SELECT
first_name,
country,
LOWER(first_name) AS LOW_Name
FROM customers

-- UPPER:-
-- Convert the first name to the uppercase 
SELECT
first_name,
country,
UPPER(first_name) AS UPPER_NAME
FROM customers 

-- MANIPULTION :- TRIM 
-- Find Customers whose first name contains leading or trailing spaces 

SELECT
first_name
FROM Customers 
WHERE first_name != TRIM(first_name)


-- Alternate method to solve this above query 
SELECT
first_name,
LEN(first_name) AS len_name,
LEN(TRIM(first_name)) AS len_trim_name,
LEN(first_name)-LEN(TRIM(first_name)) AS flag 
FROM customers
WHERE LEN(first_name) != LEN(TRIM(first_name)) 

-- MANIPULATION :- REPLACE 
SELECT
'123-456-7890' AS phone_no,
REPLACE('123-456-7890','-','_') AS new_phone_no

-- Replace file Extence from txt to csv 
SELECT
'report.txt'old_extence,
REPLACE('report.txt','.txt','.csv')


-- SQL FUNCTIONS 
-- STRING FUNCTIONS 
-- CALCULATION :- LEN

-- SQL TASK :- Calcualte the length of each customer's first name 

SELECT
first_name,
LEN(first_name) AS Len_name 
FROM customers


-- SQL FUNCTIONS 
-- STRING EXTRACTION :- LEFT & RIGHT  

-- SQL TASK :- Retrieve the first two character of each first name 
SELECT
first_name,
LEFT(TRIM(first_name),2) first_2_char 
FROM customers

-- SQL TASK :- Reteieve the last two character of each first name 
SELECT
first_name,
UPPER(RIGHT(first_name,2)) last_2_char
FROM customers 


-- SQL FUNCTIONS 
-- STRING EXTRACTION :- SUBSTRING 

-- SQL TASK :- Retieve a list of customers first name removing the first name 
SELECT
first_name,
SUBSTRING(TRIM(first_name), 2, LEN(first_name)) AS Substring_name
FROM customers