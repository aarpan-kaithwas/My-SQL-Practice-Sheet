CREATE DATABASE company;
USE company;

CREATE TABLE employees (
emp_id INT PRIMARY KEY,
emp_name VARCHAR(50),
department VARCHAR(20),
salary INT NOT NULL,
age INT NOT NULL,
city VARCHAR(20)
);

INSERT INTO employees
(emp_id, emp_name, department, salary, age, city)
VALUES
(1, 'Arjun', 'IT', 45000, 24, 'Pune'),
(2, 'Rahul', 'HR', 35000, 27, 'Mumbai'),
(3, 'Priya', 'IT', 55000, 26, 'Pune'),
(4, 'Sneha', 'Finance', 40000, 25, 'Nagpur'),
(5, 'Amit', 'HR', 30000, 23, 'Mumbai'),
(6, 'Neha', 'Finance', 60000, 29, 'Pune'),
(7, 'Karan', 'IT', 50000, 28, 'Delhi'),
(8, 'Pooja', 'HR', 38000, 24, 'Nagpur');


-- Level 1: Basic SQL Queries

-- 1. Display all records from the Employees table.
SELECT * FROM employees;

-- 2. Display only employee names and their salaries.
SELECT emp_name, salary FROM employees;

-- 3. Find employees whose salary is greater than 40,000.
SELECT emp_name, salary FROM employees WHERE salary > 40000;

-- 4. Find employees who belong to the IT department.
SELECT * FROM employees WHERE department = "IT";

-- 5. Display employees whose age is greater than 25.
SELECT * FROM employees WHERE age > 25;

-- 6. Find employees who live in Pune.
SELECT * FROM employees WHERE city = "Pune";

-- 7. Display employees in descending order of salary.
SELECT emp_name, salary FROM employees ORDER BY salary DESC;

-- 8. Find the top 3 highest-paid employees.
SELECT emp_name, salary FROM employees ORDER BY salary DESC LIMIT 3;

-- 9. Find employees whose salary is between 30,000 and 50,000.
SELECT emp_name, salary FROM employees WHERE salary BETWEEN 30000 AND 50000 ORDER BY salary ASC;

-- 10. Display unique department names.
SELECT DISTINCT department FROM employees;


-- Level 2: Intermediate SQL Queries

-- 11. Find the total number of employees.
SELECT COUNT(emp_id) AS total_emp FROM employees;

-- 12. Calculate the average salary of employees.
SELECT ROUND(AVG(salary), 2) AS avg_salary_emp FROM employees;

-- 13. Find the maximum and minimum salary.
SELECT MAX(salary) AS max_salary, MIN(salary) AS min_salary FROM employees;
SELECT emp_name, salary FROM employees
WHERE salary = (SELECT MAX(salary) FROM employees)
OR salary = (SELECT MIN(salary) FROM employees);

-- 14. Count the number of employees in each department.
SELECT department, COUNT(emp_id) FROM employees GROUP BY department;

-- 15. Calculate the average salary for each department.
SELECT department, ROUND(AVG(salary), 2) AS avg_salary FROM employees GROUP BY department;

-- 16. Find departments having more than 2 employees.
SELECT department, COUNT(emp_id) AS total_emp  FROM employees GROUP BY department HAVING COUNT(emp_id) > 2;

-- 17. Calculate the total salary paid by each department.
SELECT department, SUM(salary) AS total_salary FROM employees GROUP BY department;

-- 18. Find the number of employees in each city.
SELECT city, COUNT(emp_id) AS "total_emp" FROM employees GROUP BY city;

-- 19. Categorise employees into High Salary and Low Salary using CASE WHEN.
SELECT emp_name, salary,
CASE
WHEN salary >= 45000 THEN "High salary"
ELSE "Low salary"
END AS salary_category
FROM employees;

SELECT emp_name,
       CASE
           WHEN salary >= 45000 THEN salary
           ELSE NULL
       END AS High_Salary,
       CASE
           WHEN salary < 45000 THEN salary
           ELSE NULL
       END AS Low_Salary
FROM employees;

-- 20. Find departments whose average salary is greater than 40,000
SELECT department, ROUND(AVG(salary), 2) AS avg_salary FROM employees GROUP BY department HAVING AVG(salary) > 40000;

-- Level 4: Advanced SQL Queries

-- 29. Find the second-highest salary.
SELECT emp_name, salary
FROM employees
WHERE salary < (
SELECT MAX(salary)
FROM employees) ORDER BY salary DESC LIMIT 1;

-- 30. Find employees earning more than the average salary.
SELECT emp_name, salary, (SELECT ROUND(AVG(salary), 2) FROM employees) AS avg_salary
FROM employees
WHERE salary > (SELECT AVG(salary) FROM employees);

-- 31. Find the highest-paid employee in each department.
WITH ranked AS (
SELECT department, emp_name, salary,
RANK() OVER (PARTITION BY department ORDER BY salary DESC) AS rnk
FROM employees
)
SELECT department, emp_name, salary FROM ranked WHERE rnk = 1;

-- 32. Rank employees based on their salaries.
WITH ranked AS (
SELECT emp_name, salary,
DENSE_RANK() OVER (ORDER BY salary DESC) AS rnk
FROM employees
)
SELECT * FROM ranked;

-- 33. Find the top 2 highest-paid employees in each department.
WITH ranked AS (
SELECT department, emp_name, salary,
RANK() OVER (PARTITION BY department ORDER BY salary DESC ) AS rnk
FROM employees
)
SELECT * FROM ranked WHERE rnk <= 2;

-- 34. Find employees who earn more than their department's average salary.
WITH dept_avg AS (
SELECT emp_name, department, salary,
ROUND(AVG(salary) OVER (PARTITION BY department), 2) AS avg_salary
FROM employees
)
SELECT * FROM dept_avg WHERE salary > avg_salary;

-- 35. Calculate the running total of employee salaries.
SELECT emp_name, salary, 
SUM(salary) OVER (ORDER BY emp_id) AS running_total
FROM employees;

-- 36. Find duplicate records in a table.
SELECT emp_name, department, COUNT(*) AS total
FROM employees
GROUP BY emp_name, department
HAVING COUNT(*) > 1;

-- 37. Find the Nth highest salary.
WITH salary_ranked AS (
SELECT emp_name, salary, department,
DENSE_RANK() OVER (ORDER BY salary DESC) AS rnk
FROM employees
)
SELECT * FROM salary_ranked WHERE rnk = 6;

-- 38. Use a CTE to calculate department-wise average salaries.
WITH dept_avg AS (
SELECT department, salary,
ROUND(AVG(salary) OVER (PARTITION BY department), 2) AS avg_salary
FROM employees
)
SELECT DISTINCT department, avg_salary FROM dept_avg;
