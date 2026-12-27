-- ==========================================
-- SQL PRACTICE - DAY 1
-- Database: sql_practice
-- Topics: Database, Tables, Keys, INSERT
-- ==========================================


-- 1. CREATE DATABASE

CREATE DATABASE IF NOT EXISTS sql_practice;

USE sql_practice;


-- 2. CREATE STUDENTS TABLE

CREATE TABLE students (
    student_id INT,
    name VARCHAR(100),
    age INT,
    branch VARCHAR(50),
    marks DECIMAL(5,2)
);


-- 3. ADD PRIMARY KEY

ALTER TABLE students
ADD PRIMARY KEY (student_id);


-- 4. CREATE DEPARTMENT TABLE

CREATE TABLE department (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(50)
);


-- 5. ADD DEPARTMENT_ID COLUMN

ALTER TABLE students
ADD COLUMN department_id INT;


-- 6. ADD FOREIGN KEY

ALTER TABLE students
ADD CONSTRAINT fk_department
FOREIGN KEY (department_id)
REFERENCES department(department_id);


-- 7. INSERT DEPARTMENT RECORDS

INSERT INTO department
(department_id, department_name)
VALUES
(1, 'AI & DS'),
(2, 'COMPUTER'),
(3, 'IT');


-- 8. INSERT STUDENT RECORDS

INSERT INTO students
(student_id, name, age, branch, marks, department_id)
VALUES
(101, 'Aditi', 20, 'AI & DS', 85.50, 1),
(102, 'Rohan', 21, 'Computer', 88.50, 2),
(103, 'Priya', 20, 'AI & DS', 92.00, 1);


-- 9. DISPLAY STUDENT RECORDS

SELECT * FROM students;


-- 10. DISPLAY DEPARTMENT RECORDS

SELECT * FROM department;


-- 11. CREATE EMPLOYEES TABLE

CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    employee_name VARCHAR(100),
    salary DECIMAL(10,2),
    joining_date DATE
);


-- 12. INSERT EMPLOYEE RECORDS

INSERT INTO employees
(employee_id, employee_name, salary, joining_date)
VALUES
(101, 'Ananya', 45000.00, '2025-01-10'),
(102, 'Rahul', 52000.00, '2025-02-15'),
(103, 'Sneha', 48000.00, '2025-03-20');


-- 13. DISPLAY EMPLOYEE RECORDS

SELECT * FROM employees;


-- ==========================================
-- END OF DAY 1
-- ==========================================