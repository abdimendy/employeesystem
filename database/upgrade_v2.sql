-- Optional: add gender column if missing (run once in phpMyAdmin)
USE employee_db;
ALTER TABLE employees ADD COLUMN gender VARCHAR(10) NOT NULL DEFAULT 'Male' AFTER phone;
