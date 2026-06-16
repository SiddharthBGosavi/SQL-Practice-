/*Create a new table called persons with columns : id ,person_name, birth_date
 and phone */
 USE MyDatabase
 CREATE TABLE persons(
 ID INT NOT NULL,
 Person_name VARCHAR(50) NOT NULL,
 birth_date DATE, 
 phone VARCHAR(15) NOT NULL,
 CONSTRAINT Primary_key_persons PRIMARY KEY(ID) ) --- using primary key  this we will connect this with our others table in our database ---

 SELECT*
 FROM persons

