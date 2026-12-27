-- SQL DAY 2: SELECT, WHERE, ORDER BY, DISTINCT, LIMIT

USE sql_practice;


-- 1. SELECT
-- Display all columns from employees table
SELECT * FROM employees;

-- Display specific columns
SELECT employee_name, salary
FROM employees;


-- 2. WHERE
-- Display employees earning more than 45000
SELECT *
FROM employees
WHERE salary > 45000;

-- Display employees earning exactly 48000
SELECT *
FROM employees
WHERE salary = 48000;

-- Display employees earning less than 50000
SELECT *
FROM employees
WHERE salary < 50000;


-- 3. COMPARISON OPERATORS
-- Greater than or equal to
SELECT *
FROM employees
WHERE salary >= 48000;

-- Less than or equal to
SELECT *
FROM employees
WHERE salary <= 48000;

-- Not equal to
SELECT *
FROM employees
WHERE salary <> 45000;


-- 4. ORDER BY
-- Arrange employees by salary in ascending order
SELECT *
FROM employees
ORDER BY salary ASC;

-- Arrange employees by salary in descending order
SELECT *
FROM employees
ORDER BY salary DESC;

-- Arrange employees alphabetically by name
SELECT *
FROM employees
ORDER BY employee_name ASC;


-- 5. DISTINCT
-- Display unique branches from students table
SELECT DISTINCT branch
FROM students;

-- Display unique ages
SELECT DISTINCT age
FROM students;


-- 6. LIMIT
-- Display only the first two employees
SELECT *
FROM employees
LIMIT 2;

-- Display the employee with the highest salary
SELECT *
FROM employees
ORDER BY salary DESC
LIMIT 1;


-- 7. COMBINING SQL CLAUSES
-- Display employees earning more than 45000
-- and arrange them in descending order of salary
SELECT employee_name, salary
FROM employees
WHERE salary > 45000
ORDER BY salary DESC;

-- Display students scoring more than 85 marks
-- and arrange them from highest to lowest marks
SELECT name, marks
FROM students
WHERE marks > 85
ORDER BY marks DESC;

-- Display the first two students with the highest marks
SELECT *
FROM students
ORDER BY marks DESC
LIMIT 2;


-- 8. SELECTING SPECIFIC COLUMNS WITH CONDITIONS
SELECT employee_name, joining_date
FROM employees
WHERE salary >= 48000;

-- Display students belonging to AI & DS branch
SELECT *
FROM students
WHERE branch = 'AI & DS';