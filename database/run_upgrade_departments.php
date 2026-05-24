<?php
// One-time helper: open in browser http://localhost/run_upgrade_departments.php
// Or: php run_upgrade_departments.php (from this folder)
$host = '127.0.0.1';
$user = 'root';
$pass = '';
$db = 'employee_db';

$mysqli = @new mysqli($host, $user, $pass, $db);
if ($mysqli->connect_error) {
    die('Connect failed: ' . $mysqli->connect_error);
}

$statements = [
    "CREATE TABLE IF NOT EXISTS departments (
        id INT AUTO_INCREMENT PRIMARY KEY,
        name VARCHAR(100) NOT NULL UNIQUE,
        description TEXT,
        created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
    )",
    "INSERT INTO departments (name, description) VALUES
        ('IT', 'Software, infrastructure, and technical support'),
        ('HR', 'Human resources and recruitment'),
        ('Finance', 'Accounting, payroll, and budgeting'),
        ('Operations', 'Day-to-day business operations')
     ON DUPLICATE KEY UPDATE name = name",
];

$col = $mysqli->query("SHOW COLUMNS FROM employees LIKE 'department_id'");
if ($col && $col->num_rows === 0) {
    $statements[] = "ALTER TABLE employees ADD COLUMN department_id INT NULL AFTER gender";
}

foreach ($statements as $sql) {
    if (!$mysqli->query($sql)) {
        echo "Error: " . $mysqli->error . "\nSQL: $sql\n";
        exit(1);
    }
}

$fk = $mysqli->query("SELECT CONSTRAINT_NAME FROM information_schema.TABLE_CONSTRAINTS
    WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'employees' AND CONSTRAINT_NAME = 'fk_emp_department'");
if ($fk && $fk->num_rows === 0) {
    $mysqli->query("ALTER TABLE employees ADD CONSTRAINT fk_emp_department
        FOREIGN KEY (department_id) REFERENCES departments(id) ON DELETE SET NULL");
}

$mysqli->query("UPDATE employees SET department_id = 1 WHERE id = 1 AND department_id IS NULL");
$mysqli->query("UPDATE employees SET department_id = 2 WHERE id = 2 AND department_id IS NULL");
$mysqli->query("UPDATE employees SET department_id = 4 WHERE id = 3 AND department_id IS NULL");
$mysqli->query("UPDATE employees SET department_id = 1 WHERE id = 4 AND department_id IS NULL");
$mysqli->query("UPDATE employees SET department_id = 3 WHERE id = 5 AND department_id IS NULL");

echo "Departments upgrade OK.\n";
$mysqli->close();
