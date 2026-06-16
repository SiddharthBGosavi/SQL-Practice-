--- COMPARISON OPERATOR 
--- BETWEEN OPERTOR 
--- - Check if a value is within a range
--- for building the range we need two ranges: one is the Lower Boundary and the other is the Upper Boundary  ; all the thigns inbetween the two ranges is TRUE and outside the range is FALSE .
--- Boundaries are inclusive that mens if the value is exactly the value of boundary then it is conider as a TRUE .

--- SQL TASK : - Retireve all customers whose score falls in the range 100 and 500

SELECT*
FROM customers
WHERE score BETWEEN 100 AND 500