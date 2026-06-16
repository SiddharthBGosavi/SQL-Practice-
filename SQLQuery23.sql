--- Delete all customers with an ifd greater than 5 ---

USE MyDatabase

DELETE FROM customers
WHERE id > 5 

SELECT*
FROM customers 