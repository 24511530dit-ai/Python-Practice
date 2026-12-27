-- SQL DAY 4: AGGREGATE FUNCTIONS, GROUP BY AND HAVING

USE sql_practice;


-- SECTION 1: AGGREGATE FUNCTIONS

-- Q1. Count total employees
SELECT COUNT(*) AS total_employees
FROM employees;

-- Q2. Calculate total salary of all employees
SELECT SUM(salary) AS total_salary
FROM employees;

-- Q3. Calculate average employee salary
SELECT AVG(salary) AS average_salary
FROM employees;

-- Q4. Find the highest employee salary
SELECT MAX(salary) AS highest_salary
FROM employees;

-- Q5. Find the lowest employee salary
SELECT MIN(salary) AS lowest_salary
FROM employees;

-- Q6. Count total students
SELECT COUNT(*) AS total_students
FROM students;

-- Q7. Find the highest marks obtained by students
SELECT MAX(marks) AS highest_marks
FROM students;

-- Q8. Calculate average marks of all students
SELECT AVG(marks) AS average_marks
FROM students;


-- SECTION 2: GROUP BY

-- Q9. Count students in each branch
SELECT branch, COUNT(*) AS total_students
FROM students
GROUP BY branch;

-- Q10. Calculate average marks of each branch
SELECT branch, AVG(marks) AS average_marks
FROM students
GROUP BY branch;

-- Q11. Find highest marks in each branch
SELECT branch, MAX(marks) AS highest_marks
FROM students
GROUP BY branch;

-- Q12. Find lowest marks in each branch
SELECT branch, MIN(marks) AS lowest_marks
FROM students
GROUP BY branch;

-- Q13. Count employees earning each distinct salary
SELECT salary, COUNT(*) AS employee_count
FROM employees
GROUP BY salary;


-- SECTION 3: HAVING

-- Q14. Display branches having more than one student
SELECT branch, COUNT(*) AS total_students
FROM students
GROUP BY branch
HAVING COUNT(*) > 1;

-- Q15. Display branches whose average marks are greater than 88
SELECT branch, AVG(marks) AS average_marks
FROM students
GROUP BY branch
HAVING AVG(marks) > 88;

-- Q16. Display branches whose maximum marks are greater than 90
SELECT branch, MAX(marks) AS highest_marks
FROM students
GROUP BY branch
HAVING MAX(marks) > 90;

-- Q17. Display salary groups having more than one employee
SELECT salary, COUNT(*) AS employee_count
FROM employees
GROUP BY salary
HAVING COUNT(*) > 1;


-- SECTION 4: COMBINED QUERIES

-- Q18. Calculate average marks of AI & DS students
SELECT AVG(marks) AS average_marks
FROM students
WHERE branch = 'AI & DS';

-- Q19. Count employees earning more than 45000
SELECT COUNT(*) AS employee_count
FROM employees
WHERE salary > 45000;

-- Q20. Display branches with average marks greater than 85,
-- arranged in descending order of average marks
SELECT branch, AVG(marks) AS average_marks
FROM students
GROUP BY branch
HAVING AVG(marks) > 85
ORDER BY average_marks DESC;


-- DAILY CHALLENGE

-- Display each branch with its total number of students
-- and average marks.
-- Show only branches having at least two students.
-- Arrange results by average marks in descending order.

SELECT branch,
       COUNT(*) AS total_students,
       AVG(marks) AS average_marks
FROM students
GROUP BY branch
HAVING COUNT(*) >= 2
ORDER BY average_marks DESC;