--- DATA EXPLORATION & CLEANING----

-- View the table structure
DESCRIBE healthcare_dataset;

-- Count total rows
SELECT count(*)
FROM healthcare_dataset;

-- Preview first 10 records of dataset
SELECT * 
FROM healthcare_dataset
LIMIT 10;

-- Preview the unique values in the categorical column for identifying spelling variations etc.
SELECT DISTINCT Employee_Type
FROM healthcare_dataset;

SELECT DISTINCT Department
FROM healthcare_dataset;

SELECT DISTINCT Workplace_Factor
FROM healthcare_dataset;

SELECT DISTINCT Turnover_Intention
FROM healthcare_dataset;

-- Retrieve the minimum, maximum values and average for numerical columns to identify outliers and invalid values.
SELECT 
    MIN(Stress_Level) AS Min_Stress,
    MAX(Stress_Level) AS Max_Stress,
    MIN(Job_Satisfaction) AS Min_Job_Satisfaction,
    MAX(Job_Satisfaction) AS Max_Job_Satisfaction,
    MIN(Mental_Health_Absences) AS Min_Absences,
    MAX(Mental_Health_Absences) AS Max_Absences
FROM healthcare_dataset;

SELECT
    AVG(Stress_Level) AS Avg_Stress,
    AVG(Job_Satisfaction) AS Avg_Job_Satisfaction,
    AVG(Mental_Health_Absences) AS Avg_Absences
FROM healthcare_dataset;

-- Identify Duplicates using a window function
WITH DuplicateCTE AS(
	 SELECT *, 
             ROW_NUMBER()OVER (
             PARTITION BY Employee_ID
             ORDER BY Employee_Type
             ) AS row_num
	 FROM healthcare_dataset)
SELECT * 
FROM DuplicateCTE
WHERE row_num > 1;

-- Identify missing values in text based columns.
SELECT *
FROM healthcare_dataset
WHERE Employee_ID is NULL OR Employee_ID = ''
   OR Employee_Type IS NULL OR Employee_Type = ''
   OR Department IS NULL OR Department = ''
   OR Workplace_Factor IS NULL OR Workplace_Factor = ''
   OR Burnout_Frequency IS NULL OR Burnout_Frequency = ''
   OR Access_to_EAPs IS NULL OR Access_to_EAPs = ''
   OR Turnover_Intention IS NULL OR Turnover_Intention = '';

-- Identify NULL values in numerical based columns.
SELECT *
FROM healthcare_dataset
WHERE Stress_Level IS NULL
   OR Job_Satisfaction IS NULL
   OR Mental_Health_Absences IS NULL;
   
--- The dataset was clean and required no preprocessing before analysis.
