--- Remove the column "phone" from the persons table using ALTER & DROP COLUMN ---

USE MyDatabase

ALTER TABLE persons
DROP COLUMN phone 

SELECT*
FROM persons