--- Retieve all customers excluding the countries USA and Germany using NOT IN operator ---

SELECT*
FROM customers
WHERE country NOT IN('Germany','USA')
