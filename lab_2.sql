use company_db;
SELECT * FROM countries;
SELECT email, phone_number FROM employees;
SELECT * FROM employees WHERE last_name = 'Fay';
SELECT first_name, last_name, hire_date
FROM employees WHERE last_name IN ('Grant', 'Whalen');
SELECT first_name, last_name FROM employees
WHERE job_id = (
    SELECT job_id 
    FROM jobs 
    WHERE job_title = 'Shipping Clerk'
);
SELECT * FROM employees WHERE department_id = 8;
SELECT * FROM dept
ORDER BY department_name DESC;
SELECT first_name, last_name FROM employees
WHERE last_name LIKE 'K%';
SELECT first_name, last_name, hire_date FROM employees
WHERE hire_date BETWEEN '1995-01-01' AND '1997-12-31';
SELECT * FROM jobs WHERE max_salary < 5000;
SELECT LOWER(email) AS lower_email FROM employees;
SELECT first_name, last_name, hire_date FROM employees WHERE YEAR(hire_date) = 1995;
INSERT INTO employees(employee_id, first_name, last_name, email, phone_number, hire_date, job_id, salary, manager_id, department_id)
VALUES(300, 'Paul', 'Newton', 'paul.newton@sqltutorial.org', '515.123.9999', CURDATE(), 6, 5000, 205, 11);
DELETE FROM employees
WHERE department_id = 5;
DELETE FROM dept
WHERE department_name = 'Shipping';
