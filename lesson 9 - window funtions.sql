/*
Learning about Window Functions in MySQL.
🧩 What are Window Functions?
A window function performs a calculation across a set of rows related to the current row without collapsing the results into a single row (like GROUP BY does).
Think of it as: “Do this calculation over a window of rows, but still keep all the original rows in the output.”
Como output produce una nueva columna

Tal vez tenga sentido hacer particiones de la tabla sobre alguna de las columnas que tenga sentido para organizar y obtener información interesante. Suelen ser columnas que tienen datos repetidos, e.g.1 department_id,
e.g.2 ordernar con algún criterio interesante la lista de pacientes de un mismo doctor

⚙️ Key points
Window functions do not reduce the number of rows — every row remains in the output.
You define the “window” using OVER(), which can include:
PARTITION BY → groups rows (like GROUP BY but keeps all rows)
Nota: No tiene mucho sentido omitir PARTITION BY. Si no se pone, la ventana es de hecho toda la tabla de entrada, no una partición de la misma
ORDER BY → defines order for ranking or running totals

🧩 Common examples of window functions - operación a realizar sobre las particiones
ROW_NUMBER() → gives a sequential number to rows within a partition.
RANK() → ranks rows; ties get the same rank, gaps are left.
DENSE_RANK() → ranks rows; ties get the same rank, no gaps.
SUM(col_name) OVER() → running total.
AVG() OVER() → moving or partitioned averages.

Estructura de la syntax:
SELECT col_list,
	<operación a realizar sobre las particiones> OVER(PARTITION BY <colX> ORDER BY <colY>) AS <function_name> <ASC or DESC>(optional)
    FROM table;

OBS! Reusing the same table as in lesson 8 - practice file
*/
/*
use learning_sql;
select * from employee;
*/
-- E.g.1 Rank employees by salary within each department
/*
RANK() → ranks rows (e.g. 1,2, ...); ties get the same rank, gaps are left.
PARTITION BY department_id means ranking restarts for each department.
ORDER BY salary DESC means the highest salary gets rank 1.

SELECT 
    employee_id,
    first_name,
    department_id,
    salary,
    RANK() OVER (PARTITION BY department_id ORDER BY salary DESC) AS salary_rank
FROM employee;

-- E.g.2 Running total of salaries in each department = Sumatorio de los salarios de cada dptmto.alter
select first_name, department_id, salary,
	sum(salary) over (partition by department_id order by salary) as running_salary
from employee;

-- E.g.3 Media de los salarios de cada departamento, con 2 decimales
select first_name, department_id, salary,
	round(avg(salary) over (partition by department_id order by salary),2) as average_salary
from employee;



-- E.g.4 Contar número de alumnos por clase
create table student (
	id int primary key,
    `name` varchar(30),
    classrum char
);
INSERT INTO student (id, name, classrum)
VALUES
(1, 'Alice', 'A'),
(2, 'Bob', 'B'),
(3, 'Charlie', 'C'),
(4, 'Diana', 'D'),
(5, 'Ethan', 'A'),
(6, 'Fiona', 'B'),
(7, 'George', 'C'),
(8, 'Hannah', 'D'),
(9, 'Ian', 'A'),
(10, 'Julia', 'B'),
(11, 'Kevin', 'C'),
(12, 'Laura', 'D'),
(13, 'Michael', 'A'),
(14, 'Nina', 'B'),
(15, 'Oscar', 'C'),
(16, 'Paula', 'D'),
(17, 'Quentin', 'A'),
(18, 'Rachel', 'B'),
(19, 'Sam', 'C'),
(20, 'Tina', 'D'),
(21, 'Ursula', 'A'),
(22, 'Victor', 'B'),
(23, 'Wendy', 'C'),
(24, 'Xavier', 'D'),
(25, 'Yvonne', 'A');

select classrum, 
count(*) over(partition by classrum order by classrum) as number_of_students
from student;
Output:
classrum number_of_students
A 		7
A 		7
...
B 		6
B 		6
...

-- Output más elegante con group by:
select classrum, count(*) as number_of_students
from student
group by classrum order by classrum;
Output:
classrum number_of_students
A 		7
B 		6
C 		6
D 		6
*/