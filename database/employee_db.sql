-- Employee Management System - Database (simplified)
CREATE DATABASE IF NOT EXISTS employee_db;
USE employee_db;

CREATE TABLE IF NOT EXISTS admin (
    id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL,
    fullname VARCHAR(100) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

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

CREATE TABLE IF NOT EXISTS employees (
    id INT AUTO_INCREMENT PRIMARY KEY,
    fullname VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    phone VARCHAR(20) NOT NULL,
    gender VARCHAR(10) NOT NULL DEFAULT 'Male',
    department_id INT NULL,
    position VARCHAR(100) NOT NULL,
    salary DECIMAL(12, 2) NOT NULL,
    address TEXT NOT NULL,
    date_joined DATE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    CONSTRAINT fk_emp_department FOREIGN KEY (department_id) REFERENCES departments(id) ON DELETE SET NULL
);

INSERT INTO admin (username, password, fullname)
VALUES ('admin', 'admin123', 'System Administrator')
ON DUPLICATE KEY UPDATE username = username;

INSERT INTO employees (fullname, email, phone, gender, department_id, position, salary, address, date_joined) VALUES
('Ahmed Hassan', 'ahmed.hassan@company.com', '+252-61-1234567', 'Male', 1, 'Software Engineer', 2500.00, 'Mogadishu, Somalia', '2024-01-15'),
('Fatima Ali', 'fatima.ali@company.com', '+252-61-2345678', 'Female', 2, 'HR Manager', 3200.00, 'Hargeisa, Somalia', '2023-06-20'),
('Omar Yusuf', 'omar.yusuf@company.com', '+252-61-3456789', 'Male', 4, 'Project Manager', 3800.00, 'Bosaso, Somalia', '2022-11-10'),
('Amina Mohamed', 'amina.mohamed@company.com', '+252-61-4567890', 'Female', 1, 'UI/UX Designer', 2200.00, 'Kismayo, Somalia', '2024-03-05'),
('Hassan Ibrahim', 'hassan.ibrahim@company.com', '+252-61-5678901', 'Male', 3, 'Database Administrator', 2900.00, 'Garowe, Somalia', '2023-09-18')
ON DUPLICATE KEY UPDATE email = email;
