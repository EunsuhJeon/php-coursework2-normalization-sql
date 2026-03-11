
-- Required queries

-- Average and Total Salary
SELECT 
    AVG(salary) AS average_salary,
    SUM(salary) AS total_salary
FROM employees;


-- Count Employees in a Department
SELECT COUNT(*) AS employee_count
FROM employees
WHERE Deptcode = '1C';


-- Name Pattern Search
SELECT *
FROM employees
WHERE Name LIKE 'B%'
AND LENGTH(Name) >= 4;


-- Employees by Job Title
SELECT *
FROM employees
WHERE Job = 'Executive Secretary';


-- Employees Hired Between Two Dates
SELECT *
FROM employees
WHERE hiredate BETWEEN '2018-01-01' AND '2022-12-31'
ORDER BY Name;


-- Min & Max Salary
SELECT 
    MIN(salary) AS min_salary,
    MAX(salary) AS max_salary
FROM employees;


-- Earliest & Latest Hire Date
SELECT 
    MIN(hiredate) AS earliest_hire_date,
    MAX(hiredate) AS latest_hire_date
FROM employees;


-- Employee Count per Department
SELECT 
    d.Deptlocation,
    COUNT(e.Empno) AS employee_count
FROM employees e
JOIN departments d
ON e.Deptcode = d.Deptcode
GROUP BY d.Deptlocation;


-- Average Salary per Department
SELECT 
    d.Deptlocation,
    AVG(e.salary) AS "Average Salary"
FROM employees e
JOIN departments d
ON e.Deptcode = d.Deptcode
GROUP BY d.Deptlocation;


-- High-Salary Departments
SELECT 
    d.Deptlocation,
    SUM(e.salary) AS total_salary
FROM employees e
JOIN departments d
ON e.Deptcode = d.Deptcode
GROUP BY d.Deptlocation
HAVING SUM(e.salary) > 100000;


-- Employees in a Location
SELECT 
    e.Empno,
    e.Name,
    e.Job,
    d.Deptlocation
FROM employees e
JOIN departments d
ON e.Deptcode = d.Deptcode
WHERE d.Deptlocation = 'Changhua';


-- Total Salary by Department & Job Title
SELECT 
    d.Deptlocation,
    e.Job,
    SUM(e.salary) AS total_salary
FROM employees e
JOIN departments d
ON e.Deptcode = d.Deptcode
GROUP BY d.Deptlocation, e.Job;