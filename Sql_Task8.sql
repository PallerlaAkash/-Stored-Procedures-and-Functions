CREATE DATABASE Company;
USE company;

CREATE TABLE employees (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(100),
    salary DECIMAL(10,2),
    department VARCHAR(50)
);

INSERT INTO employees (emp_id, emp_name, salary, department) VALUES
(1, 'Arjun', 60000, 'IT'),
(2, 'Bobby', 45000, 'HR'),
(3, 'Chandan', 72000, 'IT'),
(4, 'Dhanush', 52000, 'Finance');

DELIMITER $$

CREATE PROCEDURE GetEmployeesByDepartment(IN dept VARCHAR(50))
BEGIN
    SELECT emp_id, emp_name, salary
    FROM employees
    WHERE department = dept;
END $$

DELIMITER ;

CALL GetEmployeesByDepartment('IT');

DELIMITER $$

CREATE FUNCTION CalculateBonus(empSalary DECIMAL(10,2)) RETURNS DECIMAL(10,2)
DETERMINISTIC
BEGIN
    DECLARE bonus DECIMAL(10,2);

    IF empSalary >= 70000 THEN
        SET bonus = empSalary * 0.10;
    ELSEIF empSalary >= 50000 THEN
        SET bonus = empSalary * 0.07;
    ELSE
        SET bonus = empSalary * 0.05;
    END IF;

    RETURN bonus;
END $$

DELIMITER ;

SELECT emp_name, salary, CalculateBonus(salary) AS bonus
FROM employees;

