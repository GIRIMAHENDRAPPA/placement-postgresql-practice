-- PostgreSQL WHERE Clause Practice

-- Scenario 1: Single condition
SELECT * FROM users
WHERE role = 'student';

-- Scenario 2: Numeric logic
SELECT * FROM courses
WHERE fee >= 4000;

-- Scenario 3: AND operator
SELECT name, email, is_active, role
FROM users
WHERE is_active = true AND role = 'professor';

-- Scenario 4: OR operator
SELECT * FROM users
WHERE role = 'admin' OR role = 'professor';

-- Scenario 5: Exclusion
SELECT * FROM users
WHERE role = 'student' AND department_id != 1;

-- Scenario 6: Parentheses trap
SELECT * FROM users
WHERE is_active = false
AND role = 'student'
AND (department_id = 1 OR department_id = 2);