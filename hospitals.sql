
CREATE DATABASE Hospital;

DROP TABLE IF EXISTS hospitals;
CREATE TABLE hospitals (
Hospital_Name VARCHAR(150),
Location	VARCHAR(50),
Department	VARCHAR(100),
Doctors_Count	INT,
Patients_Count	INT,
Admission_Date	TEXT,
Discharge_Date	TEXT,
Medical_Expenses NUMERIC(10,2)
);
ALTER TABLE hospitals
ALTER COLUMN admission_date TYPE DATE
USING TO_DATE(admission_date, 'DD-MM-YYYY');


ALTER TABLE hospitals
ALTER COLUMN Discharge_Date TYPE DATE
USING TO_DATE(Discharge_Date, 'DD-MM-YYYY');


---Total Number of Patients 
SELECT SUM(patients_count) AS Total_Numbers_of_patients
FROM hospitals;

---Retrieve the average count of doctors available in each hospital. 
SELECT hospital_name,AVG(doctors_count) AS  Average_Number_of_Doctors_per_Hospital
FROM hospitals
GROUP BY hospital_name ;

---Find the top 3 hospital departments that have the highest number of patients. 
SELECT department, SUM(patients_count) AS  Highest_Number_of_Patients 
FROM hospitals
GROUP BY department
ORDER BY Highest_Number_of_Patients  DESC
LIMIT 3;

---Identify the hospital that recorded the highest medical expenses. 
SELECT hospital_name,MAX(medical_expenses) AS highest_expenses
FROM hospitals
GROUP BY hospital_name 
ORDER BY  highest_expenses DESC
LIMIT 1;

SELECT hospital_name,MAX(medical_expenses) AS highest_expenses
FROM hospitals
GROUP BY hospital_name 
HAVING MAX(medical_expenses) = (SELECT MAX(medical_expenses) FROM hospitals);

---Calculate the average medical expenses per day for each hospital. 
SELECT hospital_name, admission_date,AVG(medical_expenses) AS  avg_daily_expense
FROM hospitals
GROUP BY hospital_name,admission_date
ORDER BY  hospital_name,admission_date;

--- Find the patient with the longest stay by calculating the difference between Discharge Date and Admission Date. 
SELECT patients_count ,hospital_name,admission_date,discharge_date,(discharge_date - admission_date) AS Longest_Hospital_Stay 
FROM hospitals 
ORDER BY Longest_Hospital_Stay DESC
LIMIT 1;

---- Count the total number of patients treated in each city.
SELECT location,SUM(COALESCE(patients_count,0)) AS total_patient
FROM hospitals
GROUP BY location ;

---- Calculate the average number of days patients spend in each department.
SELECT department, 
       AVG(discharge_date - admission_date) AS avg_patient_days
FROM hospitals
GROUP BY department
ORDER BY avg_patient_days DESC;

----Find the department with the least number of patients. 
SELECT department,
		MIN(patients_count) AS lowest_patient
FROM hospitals
GROUP BY department
ORDER BY lowest_patient ASC
LIMIT 1;

SELECT department,
		MIN(patients_count) AS lowest_patient
FROM hospitals
GROUP BY department
HAVING MIN(patients_count) = (SELECT MIN(patients_count) FROM hospitals);

---Group the data by month and calculate the total medical expenses for each month.
SELECT 
    EXTRACT(MONTH FROM admission_date) AS month,
    SUM(medical_expenses) AS total_expenses
FROM hospitals
GROUP BY month
ORDER BY month;

SELECT 
    TO_CHAR(admission_date, 'Month') AS month_name,
    SUM(medical_expenses) AS total_expenses
FROM hospitals
GROUP BY month_name
ORDER BY MIN(admission_date);
		
SELECT *FROM hospitals;