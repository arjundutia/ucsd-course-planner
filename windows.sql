-- Query 1: Return every course's code, units and the overall average number of units across all courses. Preserve every course row.

SELECT c.code, c.units, ROUND(AVG(c.units) OVER (), 2) AS avg_units
FROM courses AS c;

-- Query 2: Return every course's code, department, units and its department's average units.

SELECT c.code, c.department, c.units, ROUND(AVG(c.units) OVER (PARTITION BY c.department), 2) AS dept_avg_units
FROM courses AS c;

-- Query 3: Return every course's code and units, alongside its RANK and DENSE_RANK based on units descending.

SELECT c.code, c.units, 
    RANK() OVER (
        ORDER BY c.units DESC
    ) AS units_rank,
    DENSE_RANK() OVER (
        ORDER BY c.units DESC
    ) AS units_dense_rank
FROM courses AS c;

-- Query 4: Assign every course a sequential row number within its department, ordered by units descending and then course code alphabetically.

SELECT c.code, c.units, 
    ROW_NUMBER() OVER (
        PARTITION BY c.department        
        ORDER BY c.units DESC, c.code ASC
    ) AS row_number
FROM courses AS c;

-- Query 5: Calculate the cumulative total units within each department, processing courses in alphabetical order by course code.

SELECT c.department, c.code, 
    SUM(c.units) OVER (
        PARTITION BY c.department
        ORDER BY c.code ASC
        ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
    ) AS total_units
FROM courses AS c;

-- Query 6: Return each course's code, units, and the units of the preceding course when ordered alphabetically by course code. Return NULL when no preceding course exists.

SELECT c.code, c.units, 
    LAG(c.units) OVER (ORDER BY c.code ASC) AS previous_units
FROM courses AS c;

-- Query 7: Return the two highest-unit courses from each department, breaking ties alphabetically by course code. Use a CTE and a window function.

WITH department_stats AS (
    SELECT c.department, c.code, 
        ROW_NUMBER() OVER (
            PARTITION BY c.department
            ORDER BY c.units DESC, c.code ASC
        ) AS units_row
    FROM courses AS c
)
SELECT department, code, units_row
FROM department_stats
WHERE units_row <= 2;

-- Query 8: Calculate each student's enrollment count, including students with zero enrollments. Then rank all students by enrollment count descending, with tied counts receiving the same rank and no gaps between ranks. Use a CTE and a window function.

WITH student_stats AS (
    SELECT s.name, COUNT(e.course_id) AS enrollment_count
    FROM students AS s
    LEFT JOIN enrollments AS e
        ON s.id = e.student_id
    GROUP BY s.id, s.name
)
SELECT name, enrollment_count,
    DENSE_RANK() OVER (
        ORDER BY enrollment_count DESC
    ) AS enrollment_rank
FROM student_stats;