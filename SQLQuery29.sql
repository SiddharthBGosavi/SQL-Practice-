--- Columns not included in INSERT becomes NULL ---

INSERT INTO customers(id,first_name)
VALUES
     (10,'Sahara')

SELECT*
FROM customers