-- Query 1: Count the total number of courses

SELECT COUNT(*) AS total_courses
FROM courses;

-- Query 2: Calculate the total units across all courses

SELECT SUM(units) AS total_units
FROM courses;

-- Query 3: Calculate the average course units, rounded to two decimal places

SELECT ROUND(AVG(units), 2) AS avg_units
FROM courses;

-- Query 4: Return the minimum and maximum course units in one query

SELECT MIN(units) AS min_units, MAX(units) AS max_units
FROM courses;

-- Query 5: Count the number of unique departments

SELECT COUNT(DISTINCT department) AS total_unique_departments
FROM courses;

-- Query 6: Return each department and its number of courses

SELECT department, COUNT(DISTINCT code) AS total_unique_codes
FROM courses
GROUP BY department;

-- Query 7: Return each department, toal units and average units

SELECT department, SUM(units) AS total_units, ROUND(AVG(units), 2) AS avg_units
FROM courses
GROUP BY department;

-- Query 8: Retrieve departments containing at least three courses

SELECT department
FROM courses
GROUP BY department
HAVING COUNT(*) >= 3;

-- Query 9: Retrieve the department with the most courses, breaking ties alphabetically

SELECT department
FROM courses
GROUP BY department
ORDER BY COUNT(*) DESC, department ASC
LIMIT 1;

-- Query 10: Count the four-unit courses in each department, returning only departments with at least two such courses

SELECT department, COUNT(*) AS total_four_unit_courses
FROM courses
WHERE units = 4
GROUP BY department
HAVING COUNT(*) >= 2;

-- Query 11: Retrieve departments whose average course units exceed 4

SELECT department
FROM courses
GROUP BY department
HAVING AVG(units) > 4;

-- Query 12: Return each department's course count and total units, sorted by total units descending, breaking ties alphabetically

SELECT department, COUNT(*) AS total_courses, SUM(units) AS total_units
FROM courses
GROUP BY department
ORDER BY total_units DESC, department ASC;

-- Query 13: Find the percentage of courses belonging to each department, rounded to two decimal places

SELECT department, ROUND(
    100.0 * COUNT(*) / (SELECT COUNT(*) FROM courses), 
    2) AS percent_of_courses
FROM courses
GROUP BY department;