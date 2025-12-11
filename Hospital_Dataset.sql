CREATE TABLE Hospital (
		Hospital_name varchar(200),
		Location varchar(200),
		Department varchar(200),
		Doctors_count int ,
		Patients_count int ,
		Admission_Date date ,
		Discharge_Date date ,
		Medical_expenses numeric(10,2)
);

--Import data to Hospital 
COPY Hospital (Hospital_name, Location, Department, Doctors_count, Patients_count, Admission_Date, Discharge_Date, Medical_Expenses)
FROM 'E:/Documents/Pradip/My_Data_Analyst_projects/SQL_Project/Hospital_Data.csv'
DELIMITER ','
CSV HEADER;

SELECT * FROM Hospital ;

--1)Total Number of Patients

SELECT SUM(patients_count) AS Total_Patients 
FROM Hospital ;

--2)Average Number of Doctors per Hospital

SELECT Hospital_name , ROUND(AVG(Doctors_count),2) AS Avg_number_of_Doctor 
FROM Hospital 
GROUP BY Hospital_name ;

--3)Top 3 Departments with the Highest Number of Patients

SELECT Department,Patients_count 
FROM Hospital 
ORDER BY Patients_count DESC Limit 3 ;

--4)Hospital with the Maximum Medical Expenses

SELECT Hospital_name,Medical_expenses 
FROM Hospital 
ORDER BY Medical_expenses DESC ;

--5)Daily Average Medical Expenses

SELECT Hospital_name,Admission_Date, ROUND(AVG(Medical_expenses),2) AS Daily_Avg_Medical_expenses 
FROM Hospital 
GROUP BY Hospital_name,Admission_Date 
ORDER BY Admission_Date ;

--6)Longest Hospital Stay

SELECT Hospital_name, Discharge_Date - Admission_Date AS Hospital_stay_Time
FROM Hospital  
ORDER BY Hospital_stay_Time DESC ;

--7)Total Patients Treated Per City 

SELECT Location, SUM(Patients_Count) AS Total_Patients
FROM Hospital 
GROUP BY Location ;

--8)Average Length of Stay Per Department 

SELECT Department , ROUND(AVG(Discharge_Date - Admission_Date),2) AS Depratment_Avg_Stay_Length
FROM Hospital 
GROUP BY Department ;

--9)Identify the Department with the Lowest Number of Patients

SELECT Department , SUM(Patients_count) AS Total_Paitents
FROM Hospital
GROUP BY Department 
ORDER BY Total_Paitents ;

--10)Monthly Medical Expenses Report

SELECT DATE_TRUNC('Month',Admission_Date) AS Month ,
		SUM(Medical_expenses) AS Total_Monthly_expenses 
FROM Hospital 
GROUP BY DATE_TRUNC('Month',Admission_Date)
ORDER BY Month;

