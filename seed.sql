INSERT INTO courses (code, title, department, units)
VALUES
    ('MATH 109', 'Mathematical Reasoning', 'MATH', 4),
    ('MATH 180A', 'Introduction to Probability', 'MATH', 4),
    ('MATH 180B', 'Introduction to Stochastic Processes I', 'MATH', 4),
    ('MATH 20D', 'Introduction to Differential Equations', 'MATH', 4),
    ('COGS 108', 'Data Science in Practice', 'COGS', 4),
    ('COGS 118A', 'Supervised Machine Learning', 'COGS', 4),
    ('CSE 11', 'Introduction to Programming', 'CSE', 4),
    ('CSE 12', 'Basic Data Structures', 'CSE', 4),
    ('DOC 2', 'Justice', 'DOC', 6),
    ('DOC 3', 'Imagination', 'DOC', 6),
    ('DOC 1', 'Diversity', 'DOC', 4);

INSERT INTO students (name, year)
VALUES
    ('Arjun', 1),
    ('Alex', 2),
    ('Sam', 1),
    ('Jordan', 3),
    ('Taylor', 4);

INSERT INTO enrollments (student_id, course_id)
VALUES
    ((SELECT id FROM students WHERE name = 'Arjun'), (SELECT id FROM courses WHERE code = 'MATH 109')),
    ((SELECT id FROM students WHERE name = 'Arjun'), (SELECT id FROM courses WHERE code = 'MATH 180A')),
    ((SELECT id FROM students WHERE name = 'Arjun'), (SELECT id FROM courses WHERE code = 'COGS 108')),
    ((SELECT id FROM students WHERE name = 'Alex'), (SELECT id FROM courses WHERE code = 'MATH 180A')),
    ((SELECT id FROM students WHERE name = 'Alex'), (SELECT id FROM courses WHERE code = 'COGS 118A')),
    ((SELECT id FROM students WHERE name = 'Sam'), (SELECT id FROM courses WHERE code = 'MATH 109')),
    ((SELECT id FROM students WHERE name = 'Sam'), (SELECT id FROM courses WHERE code = 'DOC 2')),
    ((SELECT id FROM students WHERE name = 'Jordan'), (SELECT id FROM courses WHERE code = 'CSE 12'));