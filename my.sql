CREATE DATABASE IF NOT EXISTS school;
USE school;

CREATE TABLE students (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    age INT NOT NULL,
    grade VARCHAR(10) NOT NULL,
    email VARCHAR(100) NOT NULL,
    gwa FLOAT NOT NULL
);

INSERT INTO students (name, age, grade, email, gwa) VALUES
('John Smith', 18, '12th', 'john.smith@email.com', 1.5),
('Emily Johnson', 17, '11th', 'emily.j@email.com', 1.12),
('Michael Brown', 16, '10th', 'michael.b@email.com', 1.34),
('Sarah Davis', 18, '12th', 'sarah.d@email.com', 1.31),
('David Wilson', 15, '9th', 'david.w@email.com', 1.41),
('Jessica Miller', 17, '11th', 'jessica.m@email.com', 1.12),
('Christopher Lee', 16, '10th', 'chris.lee@email.com', 1.41),
('Amanda Taylor', 18, '12th', 'amanda.t@email.com', 1.24),
('Daniel Anderson', 15, '9th', 'daniel.a@email.com', 1.31),
('Rachel Thomas', 17, '11th', 'rachel.t@email.com', 1.14),
('Kevin Martinez', 16, '10th', 'kevin.m@email.com', 1.12),
('Stephanie Garcia', 18, '12th', 'stephanie.g@email.com', 1.71);

SELECT * FROM students

UPDATE students 
SET grade = 'Graduated' 
WHERE name = 'John Smith';

UPDATE students 
SET email = 'm.brown@email.com' 
WHERE name = 'Michael Brown';

DELETE FROM students 
WHERE name = 'Kevin Martinez';

SELECT * FROM students ORDER BY name ASC;

SELECT * FROM students WHERE grade = '12th';

SELECT * FROM students WHERE age > 16;

SELECT name, email, gwa 

FROM students 
WHERE gwa >= 1.3
ORDER BY gwa DESC;

SELECT name, grade 
FROM students 
WHERE grade IN ('10th', '11th');

SELECT grade, COUNT(*) AS total_students 
FROM students 
GROUP BY grade;

SELECT * FROM students ORDER BY age ASC LIMIT 1;

SELECT * FROM students WHERE name LIKE 'S%';

SELECT AVG(gwa)
	FROM students

SELECT MAX(age)
	FROM students