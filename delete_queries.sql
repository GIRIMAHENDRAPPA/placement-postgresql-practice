-- PostgreSQL DELETE Practice
-- Database: placement_db

-- 1. Hard Delete: permanently remove one row
DELETE FROM users
WHERE id = 101
RETURNING id, name, email;

-- 2. Soft Delete: row remains, only mark inactive
UPDATE users
SET is_active = false
WHERE id = 102
RETURNING id, name, email, is_active;

-- 3. Safe deletion: first SELECT with same WHERE
SELECT id, name, email, is_active
FROM users
WHERE email LIKE 'delete%@test.com'
  AND is_active = false
ORDER BY id;

-- 4. Batch Deletion: delete many rows in one query
DELETE FROM users
WHERE email LIKE 'delete%@test.com'
  AND is_active = false
RETURNING id, name, email;

-- 5. DELETE vs TRUNCATE practice table
CREATE TABLE delete_practice (
    id SERIAL PRIMARY KEY,
    name VARCHAR(50)
);

INSERT INTO delete_practice (name) VALUES ('A'), ('B'), ('C');

-- DELETE without WHERE: removes all rows, id does not reset
DELETE FROM delete_practice;

INSERT INTO delete_practice (name) VALUES ('D'), ('E'), ('F');
-- ids continue 4, 5, 6

-- TRUNCATE: removes all rows fast, RESTART IDENTITY resets id
TRUNCATE TABLE delete_practice RESTART IDENTITY;

INSERT INTO delete_practice (name) VALUES ('G'), ('H'), ('I');
-- ids restart 1, 2, 3

DROP TABLE delete_practice;

-- Verify real users are safe
SELECT COUNT(*) AS total_users FROM users;