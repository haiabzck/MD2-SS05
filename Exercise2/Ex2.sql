CREATE DATABASE md_ss05_ex2;
USE md_ss05_ex2;

CREATE TABLE employees (
	emp_id VARCHAR(15) PRIMARY KEY NOT NULL,
    full_name VARCHAR(150) NOT NULL,
	department VARCHAR(15) NOT NULL,
	salary DECIMAL(10, 2) NOT NULL
);

SELECT department, COUNT(emp_id) AS so_luong_nhan_vien
FROM employees
GROUP BY department;

SELECT department, AVG(salary) AS luong_trung_binh
FROM employees
GROUP BY department;

SELECT department, COUNT(emp_id) AS so_luong_nhan_vien
FROM employees
GROUP BY department
HAVING COUNT(emp_id) > 3;

SELECT department, AVG(salary) AS luong_trung_binh
FROM employees
GROUP BY department
HAVING AVG(salary) > 12000000;