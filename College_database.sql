CREATE DATABASE college; -- Creating the database

USE college; -- It is the essencial statement required to run.

CREATE TABLE student ( -- Creating the table,i.e. student.
  roll_no INT PRIMARY KEY,
  name VARCHAR(50),
  marks INT NOT NULL,
  grade VARCHAR(1),
  city VARCHAR(20)
);

INSERT INTO student -- Insrting the data of the students to the table.
(roll_no, name, marks, grade, city)
VALUES
(101,"Abhinav", 72, "A", "Modinagar"),
(102, "Amiksha", 76, "A", "Meerut"),
(103, "Azfeereen", 69, "B", "Meerut"),
(104, "Khushi", 60, "C", "Muzzafarnagar");

SELECT * FROM student WHERE marks > 70 LIMIT 2;
SELECT * FROM student ORDER BY marks ASC;
SELECT * FROM student ORDER BY marks DESC LIMIT 3;
SELECT * FROM student ORDER BY city ASC;
SELECT * FROM student ORDER BY marks DESC;

SELECT marks FROM student;
SELECT MAX(marks) FROM student;

SELECT SUM(marks) FROM student;

SELECT city,name, COUNT(roll_no) FROM student GROUP BY city,name;

SELECT city, AVG(marks) FROM student GROUP BY city ORDER BY AVG(marks);

SELECT city, avg(marks)
FROM student
GROUP BY city
ORDER BY AVG(marks);

SELECT grade, COUNT(roll_no)
FROM student
GROUP BY grade;

SELECT city, COUNT(name)
FROM student
GROUP BY city
HAVING MAX(marks) > 60;

SELECT city
FROM student
WHERE grade = "A"
GROUP BY city
HAVING MAX(marks) > 70
ORDER BY city;

SET SQL_SAFE_UPDATES = 0;

UPDATE student
SET grade = "O"
WHERE grade = "A";

SELECT * FROM student;

UPDATE student
SET marks = 90
WHERE marks > 70;

SELECT name, marks
FROM student
WHERE marks > 85;

UPDATE student
SET marks = marks +1;

INSERT INTO student VALUES (107, "Aman", 30, "F", "Sonipat");

DELETE FROM student
WHERE marks < 33;

CREATE TABLE cources (
  id INT PRIMARY KEY,
  name VARCHAR(50)
);

INSERT INTO cources
VALUES
(101, "B. Tech"),
(102, "M. Tech");

UPDATE cources
SET id = 103
WHERE id = 102;

SELECT * FROM cources;

CREATE TABLE teachers (
  id INT PRIMARY KEY,
  name VARCHAR(50),
  dept_id INT,
  FOREIGN KEY (dept_id) REFERENCES cources(id)
  ON UPDATE CASCADE
  ON DELETE CASCADE
);

INSERT INTO teachers
VALUES
(111, "Swati Sharma", 101),
(112, "Ajay Kumar", 102); 

SELECT * FROM teachers;

ALTER TABLE student
ADD COLUMN branch VARCHAR(50) NOT NULL DEFAULT "Computer Science";

ALTER TABLE student
DROP COLUMN branch;

ALTER TABLE student
CHANGE COLUMN name first_name VARCHAR(50);

CREATE TABLE hod (
  name VARCHAR(50),
  dept_name VARCHAR(50)
);

INSERT INTO hod
(name, dept_name)
VALUES
("Swati", "Information Technology"),
("Punit", "AIML");

SELECT * FROM hod;

TRUNCATE TABLE hod;

UPDATE student
SET branch = "Electrical"
WHERE roll_no = 104;

CREATE TABLE programs (
  roll_no INT NOT NULL PRIMARY KEY,
  alloted_cource VARCHAR(50)
);

SELECT * FROM programs;

INSERT INTO programs
(roll_no, alloted_cource)
VALUES
(101, "B.Tech (AIML)"),
(102, "B.Tech (CSIT)"),
(103, "B.Tech (CSIT)"),
(104, "B.Tech (EE)"),
(105, "B.Tech (DS)"),
(106, "B.Tech (IoT)");

SELECT *
FROM student as s -- Here s is alias
INNER JOIN programs as p -- Here p is alias 
ON s.roll_no = p.roll_no;

SELECT *  -- Implementation of left joint
FROM student as s
LEFT JOIN programs as p
ON s.roll_no = p.roll_no;

SELECT *  -- Implementation of right joint
FROM student as s
RIGHT JOIN programs as p
ON s.roll_no = p.roll_no;

SELECT * -- Implementation of full join
FROM student as s
LEFT JOIN programs as p
ON s.roll_no = p.roll_no
UNION
SELECT * FROM student as s
RIGHT JOIN programs as p
ON s.roll_no = p.roll_no;

SELECT *  -- Implementation of left exclusive joint
FROM student as s
LEFT JOIN programs as p
ON s.roll_no = p.roll_no
WHERE p.roll_no IS NULL;

SELECT *  -- Implementation of right exclusive joint
FROM student as s
RIGHT JOIN programs as p
ON s.roll_no = p.roll_no
WHERE s.roll_no IS NULL;

SELECT * 
FROM student as s
LEFT JOIN programs as p
ON s.roll_no = p.roll_no
WHERE p.roll_no IS NULL
UNION
SELECT *  
FROM student as s
RIGHT JOIN programs as p
ON s.roll_no = p.roll_no
WHERE s.roll_no IS NULL;

 -- Implementation of self join

CREATE TABLE employee (
  id INT PRIMARY KEY,
  name VARCHAR(50),
  manager_id INT
);

INSERT INTO employee
(id, name, manager_id)
VALUES
(101, "Adam", 103),
(102, "Bob", 104),
(103, "Chasey", NULL),
(104, "Donald", 103);

SELECT * FROM employee;

SELECT a.name as manager_name, b.name
FROM employee as a
JOIN employee as b
ON a.id = b.manager_id;

-- Implementation of UNION 
SELECT first_name FROM student
UNION
SELECT name FROM teachers
UNION
SELECT name FROM employee;

-- Calculating averages marks of students.
SELECT AVG(marks)
FROM student;

SELECT first_name, marks -- Students who scored greater than average marks
FROM student
WHERE marks > 78.25;

-- Calculating averages marks of students using sub queries concept.
SELECT first_name, marks
FROM student
WHERE marks > (SELECT AVG(marks) FROM student);

-- Find the names of students having even roll numbers.
SELECT first_name, roll_no 
FROM student
WHERE roll_no IN (
   SELECT roll_no
   FROM student
   WHERE roll_no % 2 <> 0);
   
-- Find the maximum marks from the students of meerut.
SELECT max(marks)
FROM (SELECT * FROM student WHERE city = "Meerut") as temp;  

-- MySQL views.
CREATE VIEW temp AS
SELECT roll_no, first_name FROM student;

SELECT * FROM temp; 

-- THANK YOU !!

SELECT first_name, MAX(marks)
FROM student
GROUP BY first_name;
   









