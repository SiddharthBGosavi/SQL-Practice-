--- 3) LEFT JOIN 

--- SQL TASK :- Get all customers along with their orders including those without orders 

SELECT
c.id,
c.first_name,
o.order_id,
o.sales
FROM customers AS c
LEFT JOIN orders AS o
ON c.id = o.customer_id


--- 4) RIGHT JOIN :- 

--- SQL TASK :- Get all customers along with their orders, including orders without matching customers 

SELECT
c.id,
c.first_name,
o.order_id,
o.sales
FROM customers AS c
RIGHT JOIN orders AS o
ON c.id = o.customer_id


--- Same task using the LEFT JOIN 

SELECT
c.id,
c.first_name,
o.order_id,
o.sales
FROM orders AS o
LEFT JOIN customers AS c 
ON o.customer_id = c.id      --- successfully done got same ouput 


--- 5) FULL JOIN 

--- SQL TASK :- Get all customers and all orders even if there is no match 

SELECT
c.id,
c.first_name,
o.order_id,
o.sales
FROM customers AS c
FULL JOIN orders AS o
ON id = customer_id 






