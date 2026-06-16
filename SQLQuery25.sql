--- Change the score of customer with ID 10 to 0 and update the country TO 'UK'---

UPDATE customers 
SET score = 0,
    country = 'UK' 

WHERE ID = 10

SELECT*
FROM customers
WHERE id = 10 