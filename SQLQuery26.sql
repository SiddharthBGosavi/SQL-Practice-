--- Chnage the score of customer with Id 6 to 0 ---

UPDATE customers
SET score = 0
WHERE id = 6   --- to use WHERE condtion is necessary so other values will not get affected ---

/*SELECT*
FROM customers
WHERE id = 6 */   --- using this we will get the output 

