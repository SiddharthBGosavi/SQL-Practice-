 --- 1. OR Operator : - At least one conditon must be true .  

--- IF both conditions are false then sql will remove it from the output
--- SQL TASK :  Retrieve all customers who are either from the USA OR have a score greater than 500

SELECT*
FROM customers
WHERE country ='USA' OR score > 500