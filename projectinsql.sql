create database medical
use medical;

create table patients(
patient_id int,
patient_name varchar(50),
age int,
gender varchar(50),
diseas varchar(50),
doector_id int
);

INSERT INTO patients VALUES  


(101, 'bharath', 19, 'male', 'fever', 1),
(102, 'giri', 19, 'male', 'leginjury', 2),
(103, 'bala', 19, 'male', 'stomachpain', 2),
(104, 'hari', 19, 'male', 'fever', 1);

select*from patients;

create table doctors( 
doector_id int,
doctor_name varchar(50)
);

insert into doctors values
(1, 'dinesh'),
(2, 'hems');


select*from doctors;

select count(*) as tottalpatients
from patients;

alter table doctors
add salary int;

select*from doctors


insert into doctors values
(1, 'dinesh', 50000),
(2, 'hems', 50000);

select*from doctors

UPDATE doctors
SET salary = 70000
WHERE doector_id = 1;  

select*from doctors;

SELECT COUNT(*) AS total_doctors
FROM doctors;

SELECT SUM(salary) AS total_salary 
FROM doctors; 


select avg(salary) as average_salary
from doctors;

select max(salary) as maximum_salary
from doctors;

select min(salary) as minimum_salary
from doctors;

SELECT * 
FROM patients 
WHERE doector_id > 1 ;



SELECT * 
FROM patients 
WHERE doector_id < 2 ;

SELECT * 
FROM doctors 
ORDER BY salary ASC; 

select*
from doctors
order by salary desc;

SELECT diseas, COUNT(*) 
FROM patients 
GROUP BY diseas;

SELECT diseas, COUNT(*) 
FROM patients 
GROUP BY diseas 
HAVING COUNT(*) > 2; 

SELECT diseas, COUNT(*) 
FROM patients 
GROUP BY diseas 
HAVING COUNT(*) < 2; 

SELECT * 
FROM patients 
LIMIT 3; 

select*
from patients
limit 5;

SELECT DISTINCT diseas 
FROM patients;

SELECT * 
FROM patients 
WHERE age = 19 
AND diseas = 'fever'; 

SELECT * 
FROM patients 
WHERE diseas = 'fever' 
OR diseas = 'leginjury';

SELECT * FROM patients WHERE diseas NOT IN ('leginjury', 'fever');


SELECT * 
FROM patients 
WHERE age <= 19;


SELECT COUNT(*) AS total_patients 
FROM patients; 

SELECT SUM(age) AS total_patients 
FROM patients;

select avg(age) as average_age
from patients;

SELECT diseas, COUNT(*) AS total_patients 
FROM patients 
GROUP BY diseas 
HAVING COUNT(*) > 1; 


SELECT patient_name, diseas 
FROM patients 
WHERE diseas > ( 
SELECT AVG(diseas) 
FROM patients 
); 


DESC patients;

DESC doctors;


ALTER TABLE patients
ADD COLUMN doctor_id INT;

UPDATE patients
SET doctor_id = 1
WHERE patient_id IN (101, 103);


UPDATE patients
SET doctor_id = 2
WHERE patient_id IN (102, 104);


SELECT * FROM patients;


SELECT 
    patients.patient_id,
    patients.patient_name,
    doctors.doector_id,
    doctors.doctor_name
FROM patients
INNER JOIN doctors
ON patients.doector_id= doctors.doector_id;


SELECT patients.patient_id,
       patients.patient_name,
       patients.doector_id,
       doctors.doctor_name
FROM patients
INNER JOIN doctors
ON patients.doector_id = doctors.doector_id;


SELECT patients.patient_id,
       patients.patient_name,
       patients.doector_id,
       doctors.doctor_name
FROM patients
right JOIN doctors
ON patients.doector_id = doctors.doector_id;

SELECT patients.patient_id, doctors.doctor_name
FROM patients
CROSS JOIN doctors;

select
 patients.patient_id,
 patients.diseas,
 patients.patient_name,
 doctors.doctor_name
 from patients
 right join doctors
 ON patients.doector_id = doctors.doector_id;