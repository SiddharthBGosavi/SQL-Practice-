--- 2) INNER JOIN 

--- SQL TASK :- Get all customers along with theirs orders, but only for customers who have placed an order 

SELECT*
FROM customers
INNER JOIN orders
ON id = customer_id


--- if we want only some selective columns then we can specify them 

SELECT
id,
first_name,
order_id,
sales
FROM customers 
INNER JOIN orders
ON id = customer_id;

