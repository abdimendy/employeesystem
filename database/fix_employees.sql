-- Run this in phpMyAdmin if employee list is EMPTY
USE employee_db;

-- Add gender column if missing
ALTER TABLE employees ADD COLUMN gender VARCHAR(10) NOT NULL DEFAULT 'Male' AFTER phone;

-- Clear and add sample employees (run once)
DELETE FROM employees;

INSERT INTO employees (fullname, email, phone, gender, position, salary, address, date_joined) VALUES
('Ahmed Hassan', 'ahmed.hassan@company.com', '+252-61-1234567', 'Male', 'Software Engineer', 2500.00, 'Mogadishu, Somalia', '2024-01-15'),
('Fatima Ali', 'fatima.ali@company.com', '+252-61-2345678', 'Female', 'HR Manager', 3200.00, 'Hargeisa, Somalia', '2023-06-20'),
('Omar Yusuf', 'omar.yusuf@company.com', '+252-61-3456789', 'Male', 'Project Manager', 3800.00, 'Bosaso, Somalia', '2022-11-10'),
('Amina Mohamed', 'amina.mohamed@company.com', '+252-61-4567890', 'Female', 'UI/UX Designer', 2200.00, 'Kismayo, Somalia', '2024-03-05'),
('Hassan Ibrahim', 'hassan.ibrahim@company.com', '+252-61-5678901', 'Male', 'Database Administrator', 2900.00, 'Garowe, Somalia', '2023-09-18');
