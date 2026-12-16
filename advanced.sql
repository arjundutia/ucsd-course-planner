-- Query 1: Return the code and units of all courses worth more units than the average course.

SELECT c.code, c.units
FROM courses AS c
WHERE c.units > (
    SELECT AVG(c2.units)
    FROM courses AS c2
);

-- Query 2: Return the codes of all courses that have at least one enrollment. Use IN with a subquery instead of a join.

SELECT c.code
FROM courses AS c
WHERE c.id IN (
    SELECT e.course_id
    FROM enrollments AS e
);

-- Query 3: Return the names of students who aren't enrolled in any courses. Use NOT EXISTS.

SELECT s.name
FROM students AS s
WHERE NOT EXISTS (
    SELECT 1
    FROM enrollments AS e
    WHERE s.id = e.student_id
);

-- Query 4: Return the code, department and units of courses worth more units than the average course within their own department. Use a correlated subquery.

SELECT c.code, c.department, c.units
FROM courses AS c
WHERE c.units > (
    SELECT AVG(c2.units)
    FROM courses AS c2
    WHERE c2.department = c.department
);

-- Query 5: Return each course's code, units and workload category: Light for fewer than 4 units, Standard for exactly 4 units, and Heavy for more than 4 units.

SELECT c.code, c.units, 
    CASE
        WHEN c.units > 4 THEN 'Heavy'
        WHEN c.units = 4 THEN 'Standard'
        ELSE 'Light'
    END AS workload
FROM courses as c;

-- Query 6: For each department, return the number of courses worth exactly 4 units and the number worth more than 4 units in separate columns. Use conditional aggregation.

SELECT c.department, 
    SUM(CASE WHEN c.units = 4 THEN 1 ELSE 0 END) AS standard_workload,
    SUM(CASE WHEN c.units > 4 THEN 1 ELSE 0 END) AS heavy_workload
FROM courses AS c
GROUP BY department;

-- Query 7: Using a CTE, calculate each student's total enrolled units, including students with zero units. Return their name, total units and status: Full-time for at least 12 units, Part-time for 1-11 units, and Not enrolled for zero units.

WITH student_stats AS (
    SELECT s.name, COALESCE(SUM(c.units), 0) AS total_units
    FROM students AS s
    LEFT JOIN enrollments e
        ON s.id = e.student_id
    LEFT JOIN courses AS c
        ON c.id = e.course_id
    GROUP BY s.id, s.name
)
SELECT name, total_units,
    CASE
        WHEN total_units >= 12 THEN 'Full-time'
        WHEN total_units >= 1 THEN 'Part-time'
        ELSE 'Not enrolled'
    END AS status
FROM student_stats;

-- Query 8: Return the names and course counts of students taking more courses than the average student. Include students taking zero courses when calculating the average. Use a CTE and a subquery.

WITH student_stats AS (
    SELECT s.name, COUNT(e.course_id) AS course_count
    FROM students AS s
    LEFT JOIN enrollments AS e
        ON s.id = e.student_id
    GROUP BY s.id, s.name
)
SELECT name, course_count
FROM student_stats
WHERE course_count > (SELECT AVG(course_count) FROM student_stats);

-- Query 9: Using two CTEs, return the departments whose total enrollment count exceeds the average total enrollment count across all departments. Include departments with zero enrollments in the average.

WITH department_stats AS (
    SELECT c.department, COUNT(e.student_id) AS department_enrollment
    FROM courses AS c
    LEFT JOIN enrollments AS e
        ON c.id = e.course_id
    GROUP BY c.department
),
overall_stats AS (
    SELECT AVG(department_enrollment) AS overall_avg
    FROM department_stats
)
SELECT department, department_enrollment
FROM department_stats
WHERE department_enrollment > (SELECT overall_avg FROM overall_stats);