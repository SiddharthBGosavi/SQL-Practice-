--- Add new column called email to the persons table Using ALTER ---

USE MyDatabase

ALTER TABLE persons
ADD Email VARCHAR(50) NOT NULL 

SELECT*
FROM persons
