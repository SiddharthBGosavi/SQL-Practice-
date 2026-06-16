--- * Advanced SQL JOINS

--- 1) LEFT ANTI JOIN 

--- SQL TASK :- Get all customer who haven't placed any order 


SELECT*
FROM customers
LEFT JOIN orders 
ON id = customer_id 
WHERE customer_id is NULL


--- 2) RIGHT ANTI JOIN 

--- SQL TASK :- Get all orders without matching customers 

SELECT*
FROM customers AS c 
RIGHT JOIN orders AS o 
ON c.id = o.customer_id
WHERE id is NULL

--- Solve same task using LEFT JOIN 

SELECT*
FROM orders AS o
LEFT JOIN customers AS c
ON c.id = o.customer_id
WHERE id is NULL 


--- 3) FULL ANTI JOIN 

--- SQL TASK :- Find customers without orders and orders without customers 

SELECT*
FROM orders AS o
FULL JOIN customers AS c
ON c.id = o.customer_id
WHERE c.id IS NULL OR o.customer_id IS NULL 


-- EXTRA SQK TASK :- Get all customers along with their orders but only for customers who have placed an order ( without using INNER JOIN ) 

SELECT*
FROM customers AS c 
LEFT JOIN orders AS o 
ON c.id = o.customer_id
WHERE  o.customer_id is NOT NULL 


4) CROSS JOIN 

--- SQL TASK :- Generate all possible combinations of customers and orders 

SELECT*
FROM customers 
CROSS JOIN orders 






