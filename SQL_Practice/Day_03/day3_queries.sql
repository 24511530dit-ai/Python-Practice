-- SQL DAY 3: SQL OPERATORS
-- Topics: AND, OR, NOT, IN, BETWEEN, LIKE

USE sql_practice;


-- SECTION 1: AND OPERATOR

-- Q1. Employees earning more than 45000 and less than 52000
SELECT *
FROM employees
WHERE salary > 45000 AND salary < 52000;

-- Q2. Students aged 20 with marks greater than 85
SELECT *
FROM students
WHERE age = 20 AND marks > 85;


-- SECTION 2: OR OPERATOR

-- Q3. Employees earning 45000 or 52000
SELECT *
FROM employees
WHERE salary = 45000 OR salary = 52000;

-- Q4. Students belonging to AI & DS or Computer branch
SELECT *
FROM students
WHERE branch = 'AI & DS' OR branch = 'Computer';


-- SECTION 3: NOT OPERATOR

-- Q5. Employees whose salary is not 45000
SELECT *
FROM employees
WHERE NOT salary = 45000;

-- Q6. Students who do not belong to AI & DS
SELECT *
FROM students
WHERE NOT branch = 'AI & DS';


-- SECTION 4: IN OPERATOR

-- Q7. Students belonging to AI & DS or Computer using IN
SELECT *
FROM students
WHERE branch IN ('AI & DS', 'Computer');

-- Q8. Employees whose salary is not between 45000 and 50000
SELECT *
FROM employees
WHERE salary NOT BETWEEN 45000 AND 50000;


-- SECTION 5: BETWEEN OPERATOR

-- Q9. Employees whose salary is between 45000 and 52000
SELECT *
FROM employees
WHERE salary BETWEEN 45000 AND 52000;

-- Q10. Students whose marks are between 85 and 95
SELECT *
FROM students
WHERE marks BETWEEN 85 AND 95;

-- Q11. Students whose age is between 20 and 21
SELECT *
FROM students
WHERE age BETWEEN 20 AND 21;


-- SECTION 6: LIKE OPERATOR

-- Q12. Employees whose names start with A
SELECT *
FROM employees
WHERE employee_name LIKE 'A%';

-- Q13. Employees whose names end with a
SELECT *
FROM employees
WHERE employee_name LIKE '%a';

-- Q14. Employees whose names contain the letter h
SELECT *
FROM employees
WHERE employee_name LIKE '%h%';

-- Q15. Students whose names start with P
SELECT *
FROM students
WHERE name LIKE 'P%';

-- Q16. Employees whose names contain exactly five characters
SELECT *
FROM employees
WHERE employee_name LIKE '_____';


-- SECTION 7: COMBINING CONDITIONS

-- Q17. Employees earning more than 45000 whose names start with S
SELECT *
FROM employees
WHERE salary > 45000 AND employee_name LIKE 'S%';

-- Q18. Students belonging to AI & DS or Computer with marks greater than 85
SELECT *
FROM students
WHERE branch IN ('AI & DS', 'Computer')
AND marks > 85;

-- Q19. Employees earning between 45000 and 50000 whose names contain a
SELECT *
FROM employees
WHERE salary BETWEEN 45000 AND 50000
AND employee_name LIKE '%a%';

-- Q20. Students whose marks are greater than 85 or age is 21
SELECT *
FROM students
WHERE marks > 85 OR age = 21;


-- DAILY CHALLENGE

-- Find employees earning more than 45000,
-- whose names do not start with A,
-- and arrange them in descending order of salary.

SELECT *
FROM employees
WHERE salary > 45000
AND NOT employee_name LIKE 'A%'
ORDER BY salary DESC;