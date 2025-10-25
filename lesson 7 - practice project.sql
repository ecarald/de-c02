-- Lesson 7 - Practice Project: Patient Diagnosis Report
/*




*/
/*
use learning_sql;

-- 1- Write a query to create a patients table with the fields such as date, patient id, patient name, age, weight, gender, location, phone number, disease, doctor name, and doctor id.
create table patients (
	visit_date date,
    p_id int primary key,
    p_name varchar(50),
    age int,
    weight decimal(5,2), -- weight is made of 5 decimal digits in total. The last 2 are after the decimal point 
    gender enum('m', 'f', 'o'),
    location varchar(50),
    phone_number varchar(50),
    disease varchar(50),
    doctor_name varchar(50),
    doctor_id int
);

-- 2- Write a query to insert values into the patients table.
INSERT INTO patients (
    visit_date, p_id, p_name, age, weight, gender, location, phone_number, disease, doctor_name, doctor_id
) VALUES
('2025-10-01', 1, 'Alice Johnson', 34, 58.5, 'f', 'New York', '+12025550101', 'Flu', 'Dr. Smith', 101),
('2025-10-02', 2, 'Bob Miller', 45, 82.3, 'm', 'Chicago', '+12025550102', 'Diabetes', 'Dr. Brown', 102),
('2025-10-03', 3, 'Carlos Lopez', 29, 70.0, 'm', 'Miami', '+12025550103', 'Asthma', 'Dr. Davis', 103),
('2025-10-04', 4, 'Diana Prince', 38, 65.2, 'f', 'Seattle', '+12025550104', 'Migraine', 'Dr. Smith', 101),
('2025-10-05', 5, 'Ethan Clark', 50, 90.4, 'm', 'Boston', '+12025550105', 'Hypertension', 'Dr. Brown', 102),
('2025-10-06', 6, 'Fiona Green', 27, 54.8, 'f', 'Austin', '+12025550106', 'Allergy', 'Dr. White', 104),
('2025-10-07', 7, 'George King', 60, 76.1, 'm', 'Denver', '+12025550107', 'Arthritis', 'Dr. Davis', 103),
('2025-10-08', 8, 'Hannah Lee', 31, 62.0, 'f', 'San Diego', '+12025550108', 'Flu', 'Dr. Smith', 101),
('2025-10-09', 9, 'Ivan Petrov', 42, 79.9, 'm', 'New York', '+12025550109', 'Diabetes', 'Dr. Brown', 102),
('2025-10-10', 10, 'Julia Stone', 36, 68.7, 'f', 'Miami', '+12025550110', 'Asthma', 'Dr. Davis', 103);

-- 3- Write a query to display the total number of patients in the table
select * from patients;

-- 4- Write a query to display the patient id, patient name, gender, and disease of the patient whose age is maximum.
select p_id, p_name, age, gender, disease from patients
where age = (select max(age) from patients);
-- Alternative statement with the same outcome:
SELECT p_id, p_name, gender, disease, age FROM patients
ORDER BY age DESC
LIMIT 1;

-- 5- Write a query to display patient id and patient name with the current date.
SELECT p_id, p_name, CURDATE() AS today FROM patients;

-- 6- Write a query to display the old patient’s name and new patient's name in uppercase.
select p_name as old_name, upper(p_name) as new_name from patients;
Nota importante: select col1, col2, ..., coln (éstas ya están definidas en la tabla), <nuevas_cols según lo que se pida. E.g upper(p_name), curdate()>

-- 6-Bonus- Add the upper(p_name) to the existing table
-- Add new col to the table
alter table patients
add column p_name_upper varchar(50);

-- Add content to the new col
SET SQL_SAFE_UPDATES = 0; -- disable safe updates
update patients
set p_name_upper = upper(p_name)
where p_id is not null; -- necesario porque p_id es la key de la tabla
SET SQL_SAFE_UPDATES = 1; -- enable safe updates again

-- Show the result
select p_name_upper from patients;

-- 7- Write a query to display the patient’s name along with the length of their name.
select p_name, length(p_name) as name_length from patients;

-- 8- Write a query to display the patient’s name, and the gender of the patient must be mentioned as m or f.
select p_name, gender from patients;

-- 9- Write a query to combine the names of the patient and the doctor in a new column. 
select p_name, doctor_name from patients;

-- 11- Write a query to extract the year from the given date in a separate column.
select visit_date, year(visit_date) as visit_year from patients;

-- 12- Write a query to return NULL if the patient’s name and doctor’s name are similar else return the patient’s name.
select p_id, p_name, doctor_name, 
if(p_name = doctor_name, null, p_name) as result
from patients;

-- 13- Write a query to return Yes if the patient’s age is greater than 40 else return No.
select p_id, p_name, age, 
if(age > 40, 'Yes', 'No') as age_greater_than_40
from patients;

-- 14- Write a query to display the doctor’s duplicate name from the table.
select doctor_name, count(*) as Count from patients group by doctor_name having Count > 1;
*/
-- Bonus requirement: Query to get the name and the age of the oldest patient - Use of subquery
select p_name, age from patients where age = (select max(age) from patients);
