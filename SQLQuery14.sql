--- find countries who's sum of score is greater than the 800 ---

SELECT
country,
SUM(score) AS total_score
FROM customers
GROUP BY country
HAVING SUM(score)>800
