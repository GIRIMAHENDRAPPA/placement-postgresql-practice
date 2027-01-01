SELECT * FROM courses
WHERE course_name IN ('FastAPI', 'PostgreSQL');


SELECT * FROM courses
WHERE fee BETWEEN 2000 AND 3000;


SELECT * FROM courses
WHERE course_name LIKE 'P%';



SELECT * FROM courses
WHERE course_name ILIKE 'p%';

