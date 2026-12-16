-- Query 1: Return each enrolled student's name and course ID

SELECT s.name, e.course_id AS course_id
FROM students AS s
JOIN enrollments AS e
    ON s.id = e.student_id;

-- Query 2: Return each enrolled student's name and course code

SELECT s.name, c.code
FROM students AS s
JOIN enrollments AS e
    ON s.id = e.student_id
JOIN courses AS c
    ON c.id = e.course_id;

-- Query 3: Return the names of students taking MATH 109

SELECT s.name
FROM students AS s
JOIN enrollments AS e
    ON s.id = e.student_id
JOIN courses AS c
    ON c.id = e.course_id
WHERE c.code = 'MATH 109';

-- Query 4: Return every student, including those with no enrollments, alongside their course codes

SELECT s.name, c.code
FROM students AS s
LEFT JOIN enrollments AS e
    ON s.id = e.student_id
LEFT JOIN courses AS c
    ON c.id = e.course_id;

-- Query 5: Count the number of courses each student is taking, including students taking zero

SELECT s.name, COUNT(e.course_id) AS course_count
FROM students AS s
LEFT JOIN enrollments AS e
    ON s.id = e.student_id
GROUP BY s.id, s.name;

-- Query 6: Calculate the total enrolled units for each student

SELECT s.name, COALESCE(SUM(c.units), 0) AS total_credits
FROM students AS s
LEFT JOIN enrollments AS e
    ON s.id = e.student_id
LEFT JOIN courses AS c
    ON c.id = e.course_id
GROUP BY s.id, s.name;

-- Query 7: Retrieve students taking at least two courses

SELECT s.name, COUNT(e.course_id) AS course_count
FROM students AS s
JOIN enrollments AS e
    ON s.id = e.student_id
GROUP BY s.id, s.name
HAVING COUNT(e.course_id) >= 2;

-- Query 8: Return every course and its enrollment count, including courses with zero students

SELECT c.code, COUNT(e.student_id) AS enrollment_count
FROM courses AS c
LEFT JOIN enrollments AS e
    ON c.id = e.course_id
GROUP BY c.code;

-- Query 9: Retrieve the most popular course, breaking ties alphabetically by course code

SELECT c.code
FROM courses AS c
LEFT JOIN enrollments AS e
    ON c.id = e.course_id
GROUP BY c.code
ORDER BY COUNT(e.student_id) DESC, c.code ASC
LIMIT 1;

-- Query 10: Retrieve students who aren't enrolled in any courses

SELECT s.name
FROM students AS s
LEFT JOIN enrollments AS e
    ON s.id = e.student_id
GROUP BY s.id, s.name
HAVING COUNT(e.course_id) = 0;