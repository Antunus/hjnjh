--Create the student Table if it does not exist
--Not null is used to every student record must have a value for that column
 CREATE TABLE IF NOT EXISTS student (
    ROLL_NO INT PRIMARY KEY,
    NAME TEXT,
    ADDRESS TEXT,
    PHONE TEXT,
    AGE INTEGER
 );
  --Insert somple data into the student table
    INSERT INTO student (ROLL_NO, NAME, ADDRESS, PHONE, AGE) VALUES
    (1, 'John Doe', '123 Main St', '555-1234', 20),
    (2, 'Jane Smith', '456 Oak Ave', '555-5678', 22),
    (3, 'Alice Johnson', '789 Pine Rd', '555-8765', 19),
    (4, 'Bob Brown', '321 Maple St', '555-4321', 21),
    (5, 'Charlie Davis', '654 Elm St', '555-6789', 23),
    (6, 'Diana Evans', '987 Cedar Ave', '555-9876', 20),
    (7, 'Frank Green', '147 Spruce Rd', '555-2468', 22),
    (8, 'Grace Harris', '258 Birch St', '555-1357', 19),
    (9, 'Henry Jackson', '369 Walnut Ave', '555-8642', 21),
    (10, 'Ivy King', '159 Chestnut Rd', '555-9753', 23);

--Select all records from the student table
    SELECT * FROM student;

--Query to find students older than 18 years and live in 'Main St'
    SELECT * FROM student
    WHERE AGE > 18 AND ADDRESS LIKE '%Main St%';

--Query students who are 18 years old and named RAM
    SELECT * FROM student
    WHERE AGE = 18 AND NAME = 'RAM';

--Query students named RAM or Suita
    SELECT * FROM student
    WHERE NAME = 'RAM' OR NAME = 'Suita';

--Query students named RAM or aged above 18
    SELECT * FROM student
    WHERE NAME = 'RAM' OR AGE > 18;

--Query students aged 18 and named Ram or Ramesh
    SELECT * FROM student
    WHERE AGE = 18 AND (NAME = 'Ram' OR NAME = 'Ramesh');
