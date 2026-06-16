--- Retieve all customers who are not from Germany using WHERE Condtions (!= ) and ( <> )  ---

SELECT* 
FROM customers
WHERE country != 'Germany'

/* != and <> have the same fucntion that is ., they are use to show the " not equal to condition */