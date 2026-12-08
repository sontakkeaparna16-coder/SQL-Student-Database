-- Student Database Demo
-- Recommended: MySQL 8.0.16+
-- Run this script in MySQL Workbench or a MySQL client.

CREATE DATABASE IF NOT EXISTS student_database;
USE student_database;

-- Remove existing demo tables so the script can be run again.
DROP TABLE IF EXISTS marks;
DROP TABLE IF EXISTS students;

-- Store basic student information.
CREATE TABLE students (
    student_id INT PRIMARY KEY,
    student_name VARCHAR(100) NOT NULL,
    department VARCHAR(60) NOT NULL,
    email VARCHAR(120) NOT NULL UNIQUE,
    admission_year INT NOT NULL,
    CHECK (admission_year BETWEEN 2000 AND 2100)
);

-- Each marks record belongs to one student.
CREATE TABLE marks (
    mark_id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT NOT NULL,
    subject_name VARCHAR(80) NOT NULL,
    marks_obtained DECIMAL(5,2) NOT NULL,
    CHECK (marks_obtained BETWEEN 0 AND 100),
    FOREIGN KEY (student_id) REFERENCES students(student_id)
);

-- Sample student records.
INSERT INTO students
    (student_id, student_name, department, email, admission_year)
VALUES
    (101, 'Aarav Patil', 'Electronics', 'aarav@example.com', 2024),
    (102, 'Neha Kulkarni', 'Computer', 'neha@example.com', 2024),
    (103, 'Rohan Shah', 'Electronics', 'rohan@example.com', 2023),
    (104, 'Isha Deshmukh', 'Mechanical', 'isha@example.com', 2023);

-- Sample subject marks.
INSERT INTO marks (student_id, subject_name, marks_obtained)
VALUES
    (101, 'Database Systems', 86),
    (101, 'Mathematics', 78),
    (102, 'Database Systems', 92),
    (102, 'Mathematics', 88),
    (103, 'Database Systems', 74),
    (103, 'Mathematics', 81),
    (104, 'Database Systems', 69),
    (104, 'Mathematics', 73);

-- 1. Display all students.
SELECT * FROM students;

-- 2. Find students from the Electronics department.
SELECT student_id, student_name, email
FROM students
WHERE department = 'Electronics';

-- 3. Display student names with their subject marks.
SELECT s.student_name, m.subject_name, m.marks_obtained
FROM students AS s
INNER JOIN marks AS m
    ON s.student_id = m.student_id
ORDER BY s.student_id, m.subject_name;

-- 4. Calculate each student's average marks.
SELECT s.student_id, s.student_name,
       ROUND(AVG(m.marks_obtained), 2) AS average_marks
FROM students AS s
INNER JOIN marks AS m
    ON s.student_id = m.student_id
GROUP BY s.student_id, s.student_name
ORDER BY average_marks DESC;

-- 5. Find students who scored at least 80 in any subject.
SELECT s.student_name, m.subject_name, m.marks_obtained
FROM students AS s
INNER JOIN marks AS m
    ON s.student_id = m.student_id
WHERE m.marks_obtained >= 80;

-- 6. Update a student's department.
UPDATE students
SET department = 'Electronics and Telecommunication'
WHERE student_id = 101;

-- 7. Verify the updated student record.
SELECT * FROM students
WHERE student_id = 101;
