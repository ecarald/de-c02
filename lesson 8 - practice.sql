/*
Employee Data Analysis.
Description
An HR of the company wants to extract, update, and delete employee details to maintain their records.
Objective:
The database design helps to calculate the monthly payroll of each employee efficiently.
*/
/*
use learning_sql;
-- Write a query to create an employee table with the fields employee id, first name, last name, job id, salary, manager id, and department id.
create table employee (
    employee_id INT PRIMARY KEY,
	first_name VARCHAR(50),
    last_name VARCHAR(50),
    job_id VARCHAR(20),
    salary DECIMAL(10,2),
    manager_id INT,
    department_id INT
);

-- Write a query to insert values into the employee table.
INSERT INTO employee (employee_id, first_name, last_name, job_id, salary, manager_id, department_id)
VALUES
(1, 'Alice', 'Johnson', 'HR_REP', 42000.00, NULL, 10),
(2, 'Bob', 'Smith', 'ENG', 55000.00, 10, 20),
(3, 'Charlie', 'Brown', 'ENG', 60000.00, 10, 20),
(4, 'Diana', 'Lopez', 'MKT', 48000.00, 11, 30),
(5, 'Ethan', 'Martinez', 'MKT', 45000.00, 11, 30),
(6, 'Fiona', 'Clark', 'IT_ADMIN', 50000.00, 12, 40),
(7, 'George', 'White', 'IT_ADMIN', 52000.00, 12, 40),
(8, 'Hannah', 'Davis', 'FIN_ANALYST', 61000.00, 13, 50),
(9, 'Ian', 'Garcia', 'FIN_ANALYST', 59000.00, 13, 50),
(10, 'Jack', 'Wilson', 'ENG_MANAGER', 72000.00, NULL, 20),
(11, 'Karen', 'Taylor', 'MKT_MANAGER', 68000.00, NULL, 30),
(12, 'Leo', 'Anderson', 'IT_MANAGER', 70000.00, NULL, 40),
(13, 'Maria', 'Thomas', 'FIN_MANAGER', 75000.00, NULL, 50),
(14, 'Nina', 'Hernandez', 'HR_MANAGER', 65000.00, NULL, 10),
(15, 'Oscar', 'Roberts', 'ENG', 58000.00, 10, 20),
(16, 'Paula', 'Lewis', 'MKT', 46000.00, 11, 30),
(17, 'Quentin', 'Hall', 'ENG', 57000.00, 10, 20),
(18, 'Rita', 'Allen', 'IT_ADMIN', 51000.00, 12, 40),
(19, 'Sam', 'King', 'FIN_ANALYST', 62000.00, 13, 50),
(20, 'Tina', 'Scott', 'HR_REP', 43000.00, 14, 10);

-- Write a query to find the first name and salary of all the employees whose salary is higher than the employee with the last name Scott from the employee table.
select first_name, salary from employee where salary > (select salary from employee where last_name = 'Scott');

-- Write a query to display the employee id and last name of the employee whose salary is greater than the average salary from the employee table.
select employee_id, last_name from employee where salary > (select avg(salary) from employee);

-- Write a query to display the employee id, first name, and salary of the employees who earn a salary that is higher than the average salary of all job_id = MKT. Sort the results of the salary in ascending order.
select employee_id, first_name, salary from employee where salary > (select avg(salary) from employee where job_id = 'MKT') order by salary ASC;
*/
-- Write a query to display the first name, employee id, and salary of the first three employees with highest salaries.
select first_name, employee_id, salary from employee order by salary DESC limit 3;