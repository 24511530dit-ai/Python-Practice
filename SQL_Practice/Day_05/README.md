# SQL Practice – Day 5

## Topic: SQL Joins

### Objective
To understand and implement different types of SQL Joins to retrieve data from multiple related tables.

### Topics Covered

1. INNER JOIN
2. LEFT JOIN
3. RIGHT JOIN
4. FULL OUTER JOIN (using UNION in MySQL)
5. SELF JOIN (concept)
6. Joining multiple tables
7. GROUP BY with JOIN
8. HAVING with JOIN
9. COUNT() with JOIN
10. ORDER BY with JOIN

### Tables Used

**1. Students**
- student_id
- name
- age
- branch
- marks
- department_id

**2. Department**
- department_id
- department_name

### Practice Completed

- Displayed student details along with department names.
- Retrieved students belonging to a particular department.
- Used LEFT JOIN to display all students.
- Used RIGHT JOIN to display all departments.
- Identified departments without students.
- Counted students department-wise.
- Implemented FULL OUTER JOIN functionality using UNION.
- Combined JOIN with WHERE and ORDER BY.
- Used GROUP BY and HAVING to filter departments based on student count.
- Calculated average marks department-wise.

### Important Concepts Learned

**INNER JOIN:** Returns only matching records from both tables.

**LEFT JOIN:** Returns all records from the left table and matching records from the right table.

**RIGHT JOIN:** Returns all records from the right table and matching records from the left table.

**FULL OUTER JOIN:** Returns matching and unmatched records from both tables. MySQL does not directly support FULL OUTER JOIN, so UNION can be used with LEFT JOIN and RIGHT JOIN.

**GROUP BY:** Groups rows having the same values.

**HAVING:** Filters grouped results based on a condition.

**COUNT():** Counts the number of records.

### Key Learning

Understood how to retrieve and combine related information from multiple tables using SQL Joins and aggregate functions.

### Status
Day 5 – Completed