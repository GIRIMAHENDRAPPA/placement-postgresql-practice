-- Day 1: PostgreSQL Practice
-- Database: placement_db
-- Topic: Import users from CSV file

SELECT * FROM departments;

SELECT COUNT(*) FROM users;

SELECT id, name, email, role, department_id FROM users LIMIT 5;

-- Import command used in psql:
-- \copy users (name, email, role, department_id, is_active) FROM 'C:/Users/Giri/Desktop/users.csv' WITH (FORMAT csv, HEADER true)
-- Result: COPY 100
-- Total users imported: 100