-- Run once in phpMyAdmin (or mysql CLI) to add departments support
USE employee_db;

CREATE TABLE IF NOT EXISTS departments (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL UNIQUE,
    description TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO departments (name, description) VALUES
('IT', 'Software, infrastructure, and technical support'),
('HR', 'Human resources and recruitment'),
('Finance', 'Accounting, payroll, and budgeting'),
('Operations', 'Day-to-day business operations')
ON DUPLICATE KEY UPDATE name = name;

ALTER TABLE employees
    ADD COLUMN IF NOT EXISTS department_id INT NULL AFTER gender;

-- MySQL 8.0.12+ supports IF NOT EXISTS on ADD COLUMN; if your server errors, run once without IF NOT EXISTS:
-- ALTER TABLE employees ADD COLUMN department_id INT NULL AFTER gender;

ALTER TABLE employees
    ADD CONSTRAINT fk_emp_department FOREIGN KEY (department_id) REFERENCES departments(id) ON DELETE SET NULL;

UPDATE employees SET department_id = 1 WHERE id = 1 AND department_id IS NULL;
UPDATE employees SET department_id = 2 WHERE id = 2 AND department_id IS NULL;
UPDATE employees SET department_id = 4 WHERE id = 3 AND department_id IS NULL;
UPDATE employees SET department_id = 1 WHERE id = 4 AND department_id IS NULL;
UPDATE employees SET department_id = 3 WHERE id = 5 AND department_id IS NULL;
