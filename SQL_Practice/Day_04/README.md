# SQL Practice – Day 04

## Topics Covered

Day 04 focused on aggregate functions and grouping operations in SQL.

The following concepts were covered:

### 1. Aggregate Functions

- **COUNT()** – Counts the number of records.
- **SUM()** – Calculates the total of numeric values.
- **AVG()** – Calculates the average of numeric values.
- **MAX()** – Finds the maximum value.
- **MIN()** – Finds the minimum value.

### 2. GROUP BY

The GROUP BY clause groups records having the same values in a specified column.

It is commonly used with aggregate functions to perform calculations on individual groups.

### 3. HAVING

The HAVING clause filters groups based on specified conditions.

It is commonly used with GROUP BY and aggregate functions.

### 4. WHERE vs HAVING

- WHERE filters individual records before grouping.
- HAVING filters groups after grouping.

## Tables Used

- employees
- students

## Practice Work

Completed 20 SQL practice questions covering:

- Counting employees and students.
- Calculating total and average salaries.
- Finding minimum and maximum values.
- Calculating average marks branch-wise.
- Counting students in each branch.
- Grouping employees according to salary.
- Filtering grouped results using HAVING.
- Combining WHERE, GROUP BY, HAVING and ORDER BY.

## Daily Challenge

Created a query to display each student branch with:

- Total number of students.
- Average marks.

The query displays only branches having at least two students and sorts them by average marks in descending order.

## Tools Used

- MySQL Server
- MySQL Workbench
- Visual Studio Code
- GitHub

## Learning Outcome

Learned how to summarize database records, perform calculations on grouped data and filter aggregated results using SQL.