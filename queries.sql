-- Query 1: Retrieve all MATH courses

SELECT *
FROM courses
WHERE department LIKE 'MATH';

-- Query 2: Retrieve the codes and titles of all courses worth more than 4 units

SELECT code, title
FROM courses
WHERE units > 4;

-- Query 3: Retieve all courses in either MATH or COGS

SELECT *
FROM courses
WHERE department IN ('MATH', 'COGS');

-- Query 4: Retrieve all MATH courses with exactly 4 units

SELECT *
FROM courses
WHERE department = 'MATH' AND units = 4;

-- Query 5: Retrieve all unique departments

SELECT DISTINCT department
FROM courses;

-- Query 6: Retrieve all courses whose titles contain the word "Introduction"

SELECT *
FROM courses
WHERE title LIKE '%Introduction%';

-- Query 7: Retrieve all courses except DOC courses

SELECT *
FROM courses
WHERE department != 'DOC';

-- Query 8: Retrieve all courses sorted by units descending, then code ascending

SELECT *
FROM courses
ORDER BY units DESC, code ASC;

-- Query 9: Retrieve the three highest-unit courses, breaking ties alphabetically by code

SELECT *
FROM courses
ORDER BY units DESC, code ASC
LIMIT 3;

-- Query 10: Retrieve all courses containing "Data" or "Machine" in their titles that are worth exactly 4 units

SELECT *
FROM courses
WHERE units = 4 AND (title LIKE '%Data%' OR title LIKE '%Machine%');

-- Query 11: Retrieve all courses whose course codes contain exactly three characters after MATH .

SELECT *
FROM courses
WHERE code LIKE 'MATH ___';