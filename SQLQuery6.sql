--- Retrieve all customers and sort the result by the highest score first ---

USE MyDatabase

SELECT
first_name,
score
FROM customers
ORDER BY score DESC

