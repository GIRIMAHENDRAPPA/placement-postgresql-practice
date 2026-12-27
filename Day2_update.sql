-- Day 2: PostgreSQL UPDATE
-- Database: placement_db

-- 1. Create courses table for practice
CREATE TABLE courses (
    id SERIAL PRIMARY KEY,
    course_name VARCHAR(100),
    fee NUMERIC
);

INSERT INTO courses (course_name, fee) VALUES
('Python Basics', 2500),
('FastAPI', 2800),
('Java Full Stack', 5000),
('PostgreSQL', 2000);

SELECT * FROM courses;

-- 2. Update one user with WHERE and RETURNING
SELECT id, name, email, role FROM users
WHERE name = 'Prof. Sunita Sharma';

UPDATE users
SET email = 'sunita.sharma@college.com', role = 'admin'
WHERE name = 'Prof. Sunita Sharma'
RETURNING id, name, email, role;

-- 3. Dynamic math update: fee increase 10% where fee < 3000
SELECT * FROM courses WHERE fee < 3000;

UPDATE courses
SET fee = fee * 1.10
WHERE fee < 3000
RETURNING id, course_name, fee;

-- Final check
SELECT * FROM courses ORDER BY id;

-- Golden rule: SELECT first, then UPDATE with same WHERE
-- Never forget WHERE, otherwise all rows will update