--*  BUSIT 103          FINAL EXAM             DUE DATE :  Consult course calendar
--Total points - Consult course calendar

-- Prepared by Pratima Suneel

/*	
Submit your .sql file named with your last name, first name and assignment # (e.g., SuneelPratima_FinalExam.sql). 
Submit your file to the instructor through the course site.  
Class standard: All KEYWORDS such as SELECT, FROM, WHERE, INNER JOIN and so on must be in all capital letters and on separate lines.
You are to develop SQL statements for each task listed. You should type your SQL statements under each task. 
Do not delete the questions.
For this exam, you will be working with HealthCareEHR_V1 and HealthCareEHR_DW_V1 databases
Make sure you point to the right database while writing your SQL query
For each query, ORDER BY as approriate
Use GROUP BY , INNER JOIN, LEFT OUTER JOIN, RIGHT OUTER JOIN as needed
Apply all the concepts you have learned in this course as best as you can.
Note that not all queries you write will return a result set/rows. There may be some that return 0 rows.

*/

USE HealthCareEHR_V1;

-- 1. CONVERT: Convert date of birth to a string format with style 101 (mm/dd/yyyy) from Patients
-- Show PatientID, PatientLN, PatientFN, Patient_DOB 
-- 3 points
SELECT p.PatientID, p.LastName, p.FirstName, CONVERT(varchar(10),p.DOB, 101) AS Patient_DOB
FROM dbo.Patients p;


-- 2. Get a list of patient and doctor names for each of their appointments
-- Using the CAST or CONVERT functions, separate the AppointmentDateTime column into two separate columns - Date column and Time column
-- Example: AppointmentDataTime: 2024-04-01 08:16:25.000 should look like- see below
-- AppointmnetDate = 2024-04-01 and AppointmentTime = 08:16:25
-- Show Patient FN and LN, Doctor FN and LN, Appointment Date and Appointment Time.
-- 5 points
SELECT p.FirstName, p.LastName, d.FirstName, d.LastName, CAST(a.AppointmentDateTime AS date) AS Appointment_Date, CAST(a.AppointmentDateTime AS time(0))Appointment_Time
FROM dbo.Patients p
INNER JOIN dbo.Appointments a
ON p.PatientID = a.PatientID
INNER JOIN dbo.Doctors d
ON a.DoctorID = d.DoctorID;


-- 3. Get a list of patients who do not have addresses
-- 4 points
SELECT p.PatientID, a.AddressLine1
FROM dbo.Patients p
FULL OUTER JOIN dbo.Addresses a
ON p.PatientID = a.PatientID
WHERE a.AddressID IS NULL;


-- 4. Get a list of doctors who do not have a speciality
-- 4 points
SELECT d.FirstName, d.LastName, d.SpecialtyID
FROM dbo.Doctors d
WHERE d.SpecialtyID IS NULL;


-- 5A. Write a uncorrelated subquery: Get a list of patients whose income is above the average income
-- of patients of the same gender
-- Show patient's LN and FN, gender and their income. Format the Income. For example: $64,012.90
-- 5 points
SELECT DISTINCT p.FirstName, p.LastName, p.Income
FROM dbo.Patients p
WHERE p.Income > 
	(SELECT AVG(p.Income)
	FROM dbo.Patients p);


-- 5B (BONUS). Write a correlated subquery: Get a list of patients whose income is above the average income
-- of patients of the same gender
-- Show patient's LN and FN, gender and their income. Format the Income. For example: $64,012.90
-- 5 bonus points
SELECT p.LastName, p.FirstName, p.Income
FROM dbo.Patients p
WHERE p.Income > 
	(SELECT AVG(p.Income)
	FROM dbo.Patients p
	WHERE p.Gender = 'Male') AND p.Gender = 'Male';
	
SELECT p.LastName, p.FirstName, p.Income
FROM dbo.Patients p
WHERE p.Income > 
	(SELECT AVG(p.Income)
	FROM dbo.Patients p
	WHERE p.Gender = 'Female') AND p.Gender = 'Female';
   	 
-- 6. Write a uncorrelated subquery: Get a list of patients who have completed appointments
-- Show only Patients FN and LN
-- 5 points
SELECT DISTINCT p.FirstName, p.LastName
FROM dbo.Patients p
INNER JOIN dbo.Appointments a
ON p.PatientID = a.PatientID
WHERE a.Status = 'Completed';

  
-- 7. Find the minimum experience of doctors in years for each specialty
-- Show SpecialtyName and Minexperience for each SpecialtyName
-- 4 points
SELECT s.SpecialtyName, MIN(d.ExperienceInYears) AS Minexperience
FROM dbo.Doctors d
INNER JOIN dbo.Specializations s
ON d.SpecialtyID = s.SpecialtyID
GROUP BY s.SpecialtyName;


-- 8. Get a count of doctors and calculate their average experience for each specialty
-- Show SpecialtyName, DoctorCount, AvgExperience
-- 4 points
SELECT s.SpecialtyName, COUNT(*) AS DoctorCount, AVG(d.ExperienceInYears) AS AvgExperience
FROM dbo.Doctors d
INNER JOIN dbo.Specializations s
ON d.SpecialtyID = s.SpecialtyID
GROUP BY s.SpecialtyName;
 

--------------------------------------------------------------------------------------------
------------------------------------------------------------------------------------------

-- Data Warehouse questions

USE HealthCareEHR_DW_V1

-- Questions for deriving Insights from a DW

-- 1. Show total appointments and visits by year
-- Show Year, TotalAppointments, TotalVisits
-- 3 points
SELECT dt.Year, SUM(f.AppointmentCount) AS TotalAppointments, SUM(f.VisitCount) AS TotalVisits
FROM dbo.FactHealthCare f
INNER JOIN dbo.DimDate dt
ON f.DateID = dt.DateID
GROUP BY dt.Year;


-- 2. Get the average Billing Amount by Doctor Specialty.
-- Format the AvgBillingAmount. For example: $399.91
-- Show SpecialtyName, AvgBillingAmount. 
-- 3 points
SELECT s.SpecialtyName, '$' + CONVERT(varchar, CAST(AVG(f.BillingAmount) AS decimal(18,2))) AS AvgBillingAmount
FROM dbo.DimDoctor d
INNER JOIN dbo.FactHealthCare f
ON d.DoctorID = f.DoctorID
INNER JOIN dbo.DimSpecialty s
ON f.SpecialtyID = s.SpecialtyID
GROUP BY s.SpecialtyName;


-- 3. Get the total Prescriptions (count of prescriptions) by Medication
-- Show MedicationName, TotalPrescriptions
-- 3 points
SELECT m.MedicationName, SUM(f.PrescriptionCount) AS TotalPrescriptions
FROM dbo.FactHealthCare f
INNER JOIN dbo.DimMedication m
ON f.MedicationID = m.MedicationID
GROUP BY m.MedicationName;


-- 4. Get the total Billing Amount by Insurance Provider
-- Show ProviderName, TotalBillingAmount
-- Format the TotalBillingAmount. For example: $300,999.88
-- 3 points
SELECT i.ProviderName, '$' + CONVERT(varchar, CAST(SUM(f.BillingAmount) AS decimal(18,2))) AS TotalBillingAmount
FROM dbo.FactHealthCare f
INNER JOIN dbo.DimInsuranceProvider i
ON f.ProviderID = i.ProviderID
GROUP BY i.ProviderName;


-- 5. Get the procedure count by Procedure Description and Year
-- Show ProcedureDescription, Year, TotalProcedure
-- 4 points
SELECT p.ProcedureDescription, dt.Year, SUM(f.ProcedureCount) AS TotalProcedure
FROM dbo.DimProcedure p
INNER JOIN dbo.FactHealthCare f
ON f.ProcedureID = p.ProcedureID
INNER JOIN dbo.DimDate dt
ON f.DateID = dt.DateID
GROUP BY p.ProcedureDescription, dt.Year;
