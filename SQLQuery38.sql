--- LOGICAL OPERATOR ---
--- AND Operator : -  All conditions must be ture  
--- SQL TASK :-  Retrieve all customers who are from the USA AND a score greater than 500

SELECT*
FROM customers
WHERE country = 'USA' AND score > 500 