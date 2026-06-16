--- Copy data from "customers" table into a "persons" table ---

INSERT INTO persons(ID,Person_name,birth_date,phone)
SELECT 
id,
first_name,
NULL,
'UNKNOWN'
FROM customers

SELECT*
FROM persons
