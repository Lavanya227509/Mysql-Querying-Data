CREATE DATABASE employee_database;
USE employee_database;
CREATE TABLE departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(100)
);
CREATE TABLE location (
    location_id INT PRIMARY KEY,
    location VARCHAR(30)
);
CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    employee_name VARCHAR(50),
    gender ENUM('M','F'),
    age INT,
    hire_date DATE,
    designation VARCHAR(100),
    department_id INT,
    location_id INT,
    salary DECIMAL(10,2),

    FOREIGN KEY (department_id)
    REFERENCES departments(department_id),

    FOREIGN KEY (location_id)
    REFERENCES location(location_id)
);
INSERT INTO departments VALUES
(1, 'HR'),
(2, 'IT'),
(3, 'Finance'),
(4, 'Sales'),
(5, 'Marketing'),
(6, 'Operations'),
(7, 'Data Analytics');
INSERT INTO location VALUES
(1, 'Chennai'),
(2, 'Bangalore'),
(3, 'Hyderabad'),
(4, 'Coimbatore'),
(5, 'Pune'),
(6, 'Mumbai');
INSERT INTO employees VALUES
(1,'Avanthi','M',28,'2015-06-10','Data Analyst',7,2,55000),
(2,'Priya','F',25,'2018-03-15','HR Executive',1,1,32000),
(3,'Karthik','M',32,'2014-08-20','Software Engineer',2,2,75000),
(4,'Divya','F',27,'2019-01-12','Financial Analyst',3,3,48000),
(5,'Ramesh','M',35,'2013-04-05','Sales Manager',4,4,65000),
(6,'Sneha','F',24,'2018-07-22','Data Analyst',7,2,60000),
(7,'Vijay','M',29,'2016-11-18','Marketing Executive',5,5,40000),
(8,'Anitha','F',30,'2017-02-14','HR Manager',1,1,52000),
(9,'Suresh','M',26,'2020-05-10','Software Developer',2,3,45000),
(10,'Meena','F',28,'2015-09-25','Accountant',3,4,58000),
(11,'Praveen','M',31,'2018-06-11','Sales Executive',4,2,35000),
(12,'Kavya','F',23,'2021-03-19','Data Analyst',7,1,62000),
(13,'Manoj','M',34,'2012-12-01','Operations Manager',6,5,70000),
(14,'Ramya','F',26,'2018-09-17','Business Analyst',2,2,57000),
(15,'Gokul','M',27,'2019-04-21','Marketing Analyst',5,3,46000),
(16,'Nithya','F',29,'2016-07-13','Financial Analyst',3,1,63000),
(17,'Sanjay','M',33,'2014-02-08','Software Engineer',2,5,80000),
(18,'Lavi','F',22,'2018-12-05','Sales Executive',4,4,30000),
(19,'Dinesh','M',28,'2020-08-16','Operations Executive',6,3,38000),
(20,'Harini','F',27,'2015-05-30','Data Analyst',7,2,68000),
(21,'Bala','M',36,'2013-10-19','Finance Manager',3,5,90000),
(22,'Monisha','F',24,'2018-02-26','HR Executive',1,3,33000),
(23,'Surya','M',30,'2017-08-09','Sales Analyst',4,1,49000),
(24,'Keerthana','F',28,'2019-11-14','Marketing Executive',5,4,42000),
(25,'Ashwin','M',25,'2021-06-18','Software Developer',2,2,52000),
(26,'Pavithra','F',26,'2018-04-12','Operations Executive',6,6,39000),
(27,'Rahul','M',29,'2016-03-22','Data Scientist',7,3,85000),
(28,'Swathi','F',23,'2020-01-15',NULL,1,2,31000),
(29,'Mohan','M',32,'2015-12-20','Financial Analyst',3,6,61000),
(30,'Deepa','F',25,'2018-10-08','Business Analyst',2,1,56000);
SHOW TABLES;
SELECT * FROM departments;
SELECT * FROM location;
SELECT * FROM employees;
SELECT COUNT(*) AS Total_Employees
FROM employees;
INSERT INTO departments
VALUES (8, 'Legal');
SELECT DISTINCT salary
FROM employees;
SELECT
    age AS Employee_Age,
    salary AS Employee_Salary
FROM employees;
SELECT *
FROM employees
WHERE salary > 50000
AND hire_date < '2016-01-01';
SELECT *
FROM employees
WHERE designation IS NULL;
SELECT * FROM employees
WHERE employee_id = 28;
SELECT *
FROM employees
ORDER BY department_id ASC, salary DESC;
SELECT *
FROM employees
WHERE YEAR(hire_date) = 2018
ORDER BY hire_date ASC
LIMIT 5;
SELECT SUM(e.salary) AS Total_Salary
FROM employees e
JOIN departments d
ON e.department_id = d.department_id
WHERE d.department_name = 'Finance';
SELECT MIN(age) AS Minimum_Age
FROM employees;SELECT
    l.location,
    MAX(e.salary) AS Maximum_Salary
FROM employees e
JOIN location l
ON e.location_id = l.location_id
GROUP BY l.location;
SELECT
    designation,
    AVG(salary) AS Average_Salary
FROM employees
WHERE designation LIKE '%Analyst%'
GROUP BY designation;
SELECT
    d.department_name,
    COUNT(e.employee_id) AS Total_Employees
FROM departments d
LEFT JOIN employees e
ON d.department_id = e.department_id
GROUP BY d.department_id, d.department_name
HAVING COUNT(e.employee_id) < 3;
SELECT
    l.location,
    AVG(e.age) AS Average_Age
FROM location l
JOIN employees e
ON l.location_id = e.location_id
WHERE e.gender = 'F'
GROUP BY l.location
HAVING AVG(e.age) < 30;
SELECT
    e.employee_name,
    e.designation,
    d.department_name
FROM employees e
INNER JOIN departments d
ON e.department_id = d.department_id;
SELECT
    d.department_name,
    COUNT(e.employee_id) AS Total_Employees
FROM departments d
LEFT JOIN employees e
ON d.department_id = e.department_id
GROUP BY d.department_id, d.department_name;
SELECT
    l.location,
    e.employee_name
FROM employees e
RIGHT JOIN location l
ON e.location_id = l.location_id;
SELECT
    d.department_name,
    l.location
FROM departments d
CROSS JOIN location l;
SELECT
    e1.employee_name AS Employee_1,
    e2.employee_name AS Employee_2,
    e1.department_id
FROM employees e1
INNER JOIN employees e2
ON e1.department_id = e2.department_id
AND e1.employee_id < e2.employee_id;
SELECT
    employee_name,
    salary,
    RANK() OVER (
        ORDER BY salary DESC
    ) AS Salary_Rank
FROM employees;
SELECT
    employee_name,
    department_id,
    salary,
    DENSE_RANK() OVER (
        PARTITION BY department_id
        ORDER BY salary DESC
    ) AS Department_Rank
FROM employees;
SELECT COUNT(*) FROM employees;

SELECT COUNT(*) FROM departments;

SELECT COUNT(*) FROM location;

SELECT * FROM employees
ORDER BY employee_id;

