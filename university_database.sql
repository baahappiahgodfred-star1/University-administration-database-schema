-- ==========================================
-- UNIVERSITY RELATIONAL DATABASE CHECKPOINT
-- ==========================================

-- STEP 1 & 2: TABLE CREATION

CREATE TABLE Students (
student_id INT PRIMARY KEY,
name VARCHAR(100) NOT NULL,
email VARCHAR(100) UNIQUE NOT NULL,
age INT CHECK (age > 17)
);

CREATE TABLE Instructors (
instructor_id INT PRIMARY KEY,
name VARCHAR(100) NOT NULL,
department VARCHAR(100) NOT NULL
);

CREATE TABLE Courses (
course_id INT PRIMARY KEY,
title VARCHAR(100) NOT NULL,
credits INT CHECK (credits > 0),
instructor_id INT,
FOREIGN KEY (instructor_id)
REFERENCES Instructors(instructor_id)
);

CREATE TABLE Enrollments (
student_id INT,
course_id INT,
grade VARCHAR(2),
PRIMARY KEY (student_id, course_id),
FOREIGN KEY (student_id)
REFERENCES Students(student_id),
FOREIGN KEY (course_id)
REFERENCES Courses(course_id)
);

-- STEP 3: SAMPLE DATA

INSERT INTO Students VALUES
(1, 'Ahmed Benali', '[ahmed@gmail.com](mailto:ahmed@gmail.com)', 21),
(2, 'Sara Amrani', '[sara@gmail.com](mailto:sara@gmail.com)', 22),
(3, 'Yacine Haddad', '[yacine@gmail.com](mailto:yacine@gmail.com)', 20);

INSERT INTO Instructors VALUES
(1, 'Dr. Karim', 'Computer Science'),
(2, 'Dr. Nadia', 'Mathematics'),
(3, 'Dr. Samir', 'Information Systems');

INSERT INTO Courses VALUES
(101, 'Database Systems', 4, 1),
(102, 'Web Development', 3, 3),
(103, 'Discrete Mathematics', 3, 2);

INSERT INTO Enrollments VALUES
(1, 101, 'A'),
(1, 102, 'B'),
(2, 101, 'A'),
(3, 103, 'B');

-- STEP 4: REQUIRED QUERIES

-- 1. Retrieve all students enrolled in Database Systems

SELECT s.*
FROM Students s
JOIN Enrollments e
ON s.student_id = e.student_id
JOIN Courses c
ON e.course_id = c.course_id
WHERE c.title = 'Database Systems';

-- 2. List all courses with instructors

SELECT c.title AS Course,
i.name AS Instructor
FROM Courses c
JOIN Instructors i
ON c.instructor_id = i.instructor_id;

-- 3. Find students not enrolled in any course

SELECT *
FROM Students
WHERE student_id NOT IN (
SELECT student_id
FROM Enrollments
);

-- 4. Update student email

UPDATE Students
SET email = '[ahmed.updated@gmail.com](mailto:ahmed.updated@gmail.com)'
WHERE student_id = 1;

-- 5. Delete course by ID

DELETE FROM Courses
WHERE course_id = 103;
