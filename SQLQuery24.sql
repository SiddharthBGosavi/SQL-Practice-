--- Update all customers with NULL score/country by setting there score/country to 0 ---

UPDATE customers
SET country = 0 

WHERE country is NULL

SELECT*
FROM customers
    