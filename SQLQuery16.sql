USE MyDatabase

--- Combine code for the all SQL Queries --- 

SELECT DISTINCT TOP 2
country,
SUM(score) AS TOTAL_SCORE
FROM customers
WHERE score > 400 
GROUP BY country
HAVING SUM(score)>500
ORDER BY country