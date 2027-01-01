USE sql_practice;

-- SECTION A: INNER JOIN

-- Q1. Display student names along with department names.
SELECT students.name, department.department_name
FROM students
INNER JOIN department
ON students.department_id = department.department_id;


-- Q2. Display student names, branches and department names.
SELECT students.name, students.branch, department.department_name
FROM students
INNER JOIN department
ON students.department_id = department.department_id;


-- Q3. Display student IDs and department names.
SELECT students.student_id, department.department_name
FROM students
INNER JOIN department
ON students.department_id = department.department_id;


-- Q4. Display students belonging to AI & DS department.
SELECT students.name, department.department_name
FROM students
INNER JOIN department
ON students.department_id = department.department_id
WHERE department.department_name = 'AI & DS';


-- SECTION B: LEFT JOIN

-- Q5. Display all students along with department names.
SELECT students.name, department.department_name
FROM students
LEFT JOIN department
ON students.department_id = department.department_id;


-- Q6. Display all students, including those without a matching department.
SELECT students.name, department.department_name
FROM students
LEFT JOIN department
ON students.department_id = department.department_id;


-- Q7. Display student names and department names,
-- sorted alphabetically by student name.
SELECT students.name, department.department_name
FROM students
LEFT JOIN department
ON students.department_id = department.department_id
ORDER BY students.name ASC;


-- SECTION C: RIGHT JOIN

-- Q8. Display all departments along with student names.
SELECT department.department_name, students.name
FROM students
RIGHT JOIN department
ON students.department_id = department.department_id;


-- Q9. Display departments that currently have no students.
SELECT department.department_name
FROM department
LEFT JOIN students
ON department.department_id = students.department_id
WHERE students.student_id IS NULL;


-- Q10. Display department names and number of matching students.
SELECT department.department_name,
       COUNT(students.student_id) AS total_students
FROM department
LEFT JOIN students
ON department.department_id = students.department_id
GROUP BY department.department_id, department.department_name;


-- SECTION D: FULL OUTER JOIN

-- Q11. Retrieve all students and all departments,
-- including unmatched records.
SELECT students.name, department.department_name
FROM students
LEFT JOIN department
ON students.department_id = department.department_id

UNION

SELECT students.name, department.department_name
FROM students
RIGHT JOIN department
ON students.department_id = department.department_id;


-- SECTION E: COMBINED JOIN QUERIES

-- Q12. Display student names and department names
-- for students scoring more than 85.
SELECT students.name, department.department_name
FROM students
INNER JOIN department
ON students.department_id = department.department_id
WHERE students.marks > 85;


-- Q13. Display student names, branches and department names,
-- sorted by marks in descending order.
SELECT students.name, students.branch, department.department_name
FROM students
INNER JOIN department
ON students.department_id = department.department_id
ORDER BY students.marks DESC;


-- Q14. Count the number of students belonging to each department.
SELECT department.department_name,
       COUNT(students.student_id) AS total_students
FROM department
INNER JOIN students
ON department.department_id = students.department_id
GROUP BY department.department_id, department.department_name;


-- Q15. Display departments having more than one student.
SELECT department.department_name,
       COUNT(students.student_id) AS total_students
FROM students
INNER JOIN department
ON students.department_id = department.department_id
GROUP BY department.department_name, department.department_id
HAVING COUNT(students.student_id) > 1;


-- DAILY CHALLENGE
-- Display each department name, total students and average marks.
-- Include departments with no students.
-- Sort by student count in descending order.

SELECT department.department_name,
       COUNT(students.student_id) AS total_students,
       AVG(students.marks) AS average_marks
FROM department
LEFT JOIN students
ON department.department_id = students.department_id
GROUP BY department.department_id, department.department_name
ORDER BY total_students DESC;