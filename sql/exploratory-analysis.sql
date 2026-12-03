----- EXPLORATORY DATA ANALYSIS----

select *
from healthcare_dataset;

## Workforce Overview - To understand the composition of the workforce

-- Total Employees:

SELECT COUNT(DISTINCT Employee_ID) AS Total_Employees
FROM healthcare_dataset;

-- Employee types existing in each department:

SELECT Department, Employee_Type
FROM healthcare_dataset
GROUP BY Department, Employee_Type
ORDER BY Department ASC;
## The result showed that departments and employee types are the same(1:1 relationship).Thus, all further analysis would use Department to avoid redundancy.

-- Distribution of employees by departments:

SELECT Department,
    COUNT(*) AS Employee_Count
FROM healthcare_dataset
GROUP BY Department
ORDER BY Employee_Count ASC;

## Overview of Organizational Support(EAPs) available to the Employees:

-- Percentage of employees having access to EAPs:

SELECT Access_to_EAPs,
    COUNT(*) AS Employee_Count,
    ROUND(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM healthcare_dataset), 2) AS Percentage
FROM healthcare_dataset
GROUP BY Access_to_EAPs
ORDER BY Percentage DESC;

-- Departments having highest and lowest EAP coverage:

SELECT Department, Access_to_EAPs,
       COUNT(*) AS Employee_Count
FROM healthcare_dataset
GROUP BY Department, Access_to_EAPs
HAVING ACCESS_to_EAPs = 'Yes'
ORDER by Employee_Count DESC;

## Overview of Work Environment

-- Most frequently reported workplace factors:

SELECT Workplace_Factor,
    COUNT(*) AS Employee_Count,
    ROUND(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM healthcare_dataset), 2) AS Percentage
FROM healthcare_dataset
GROUP BY Workplace_Factor
ORDER BY Percentage DESC;

## Stress level analysis of the workforce:

-- Average stress level of the workforce:

SELECT ROUND(AVG(Stress_Level), 2) AS Avg_Stress_Level
FROM healthcare_dataset;

-- Departments having the highest average stress:

SELECT Department,
    ROUND(AVG(Stress_Level),2) AS Avg_Stress_Level,
    RANK() OVER(
        ORDER BY AVG(Stress_Level) DESC
    ) AS Stress_Rank
FROM healthcare_dataset
GROUP BY Department;

-- Workplace factors associated with the highest average stress:

SELECT Workplace_Factor, 
       ROUND(AVG(Stress_Level), 2) AS Avg_Stress_Level
FROM healthcare_dataset
GROUP BY Workplace_Factor
ORDER BY Avg_Stress_Level DESC;

-- Average stress level of employees with access to EAPs 

Select Access_to_EAPs, 
	ROUND(Avg(Stress_Level), 2) AS Avg_Stress_Level 
FROM healthcare_dataset
GROUP BY Access_to_EAPs
ORDER BY Avg_Stress_Level DESC;

## Burnout Analysis of the workforce:

-- Burnout frequency distribtion across the workforce:

SELECT Burnout_Frequency,
    COUNT(*) AS Employee_Count,
    ROUND(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM healthcare_dataset), 2) AS Percentage
FROM healthcare_dataset
GROUP BY Burnout_Frequency
ORDER BY Percentage DESC;

-- Departments experiencing the higher burnout frequency:

SELECT Department, Burnout_Frequency,
    COUNT(*) AS Employee_Count,
    ROUND(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM healthcare_dataset), 2) AS Percentage
FROM healthcare_dataset
GROUP BY Department, Burnout_Frequency
HAVING Burnout_Frequency = 'Often'
ORDER BY Employee_Count DESC;

-- Workplace factors associated with higher burnout frequency:

SELECT Workplace_Factor, Burnout_Frequency,
    COUNT(*) AS Employee_Count
FROM healthcare_dataset
GROUP BY Workplace_Factor, Burnout_Frequency
HAVING Burnout_Frequency = 'Often'
ORDER BY Employee_Count DESC;

-- Relationship bwtween stress level and burnout?

SELECT Burnout_Frequency,
       ROUND(AVG(Stress_Level), 2) AS Avg_Stress_Level
FROM healthcare_dataset
GROUP BY Burnout_Frequency
ORDER BY Avg_Stress_Level DESC;

## Analysis of job satifaction in the employees:

-- Average job satisfaction of the employees:

SELECT ROUND(AVG(Job_Satisfaction), 2) AS Avg_Job_Satisfaction
FROM healthcare_dataset;

-- Departments having the lowest average job satisfaction:

SELECT Department,
	   ROUND(AVG(Job_Satisfaction), 2) AS Avg_Job_Satisfaction
FROM healthcare_dataset
GROUP BY Department 
ORDER BY Avg_Job_Satisfaction ASC;

-- Workplace factors associated with the lower job satisfaction:

SELECT Workplace_Factor, 
       ROUND(AVG(Job_Satisfaction), 2) AS Avg_Job_Satisfaction
FROM healthcare_dataset
GROUP BY Workplace_Factor
ORDER BY Avg_Job_Satisfaction DESC;

-- Relationship between stress level and job satisfaction:

SELECT Job_Satisfaction,
	   ROUND(Avg(Stress_Level), 2) AS Avg_Stress_Level 
FROM healthcare_dataset
GROUP BY Job_Satisfaction
ORDER BY Avg_Stress_Level DESC;

## Examination of mental health-related absences across the workforce:

-- Average mental health absenses accross the workforce

SELECT ROUND(AVG(Mental_Health_Absences), 2) AS Avg_Absences
FROM healthcare_dataset;

--  Departments recording the highest average mental health absences:

SELECT Department,
    ROUND(AVG(Mental_Health_Absences),2) AS Avg_Absences,
    RANK()OVER(
        ORDER BY AVG(Mental_Health_Absences) DESC
        ) AS Absence_Rank
FROM healthcare_dataset
GROUP BY Department;

-- Workplace factors associated with the highest average number of mental health-related absences:

SELECT Workplace_Factor,
	ROUND(Avg(Mental_Health_Absences), 2) AS Avg_Absences
FROM healthcare_dataset
GROUP BY Workplace_Factor
ORDER BY Avg_Absences DESC;

-- Relationship between stress level and mental health-realted absences:

SELECT Mental_Health_Absences, Stress_Level
FROM healthcare_dataset
GROUP BY Mental_Health_Absences, Stress_Level
ORDER BY Mental_Health_Absences DESC;

## Analysis of Turnover Intention in the worforce

-- Average turnover intention across the workforce:

SELECT Turnover_Intention,
    COUNT(*) AS Employee_Count,
    ROUND(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM healthcare_dataset), 2) AS Percentage
FROM healthcare_dataset
GROUP BY Turnover_Intention
ORDER BY Percentage DESC;

-- Departments having the highest percentage of employees intending to leave:

SELECT Department,
    COUNT(CASE WHEN Turnover_Intention = 'Yes' THEN 1 END) AS Employees_Leaving,
    COUNT(*) AS Total_Employees,
    ROUND(
        COUNT(CASE WHEN Turnover_Intention = 'Yes' THEN 1 END) * 100.0 / COUNT(*),
        2
    ) AS Turnover_Percentage
FROM healthcare_dataset
GROUP BY Department
ORDER BY Turnover_Percentage DESC;

-- Workplace Factors of Employees intending to leave:

SELECT Workplace_Factor, Turnover_Intention,
    COUNT(*) AS Employee_Count
FROM healthcare_dataset
GROUP BY Workplace_Factor, Turnover_Intention
HAVING Turnover_Intention = 'Yes'
ORDER BY Employee_Count DESC;

-- Characteristics employees intending to leave have in terms of:
-Average stress level
-Burnout frequency
-Job satisfaction
-Mental health absences

SELECT Turnover_Intention,
	ROUND(AVG(Stress_Level), 2) AS Avg_Stress_Level,
    ROUND(AVG(Job_Satisfaction), 2) AS Avg_Job_Satisfaction,
    ROUND(AVG(Mental_Health_Absences), 2) AS Avg_Mental_Health_Absences,
    COUNT(CASE WHEN Burnout_Frequency = 'Often' THEN 1 END) AS Often_Burnout,
    COUNT(CASE WHEN Burnout_Frequency = 'Occasionally' THEN 1 END) AS Occasionally_Burnout,
    COUNT(CASE WHEN Burnout_Frequency = 'Never' THEN 1 END) AS Never_Burnout
FROM healthcare_dataset
GROUP BY Turnover_Intention;

## Risk Analysis of Employees

-- Distribution of Employees by Risk Level (High, Medium and Low):

WITH EmployeeRisk AS (
    SELECT Employee_ID, Department,
        CASE
            WHEN Stress_Level >= 8
             AND Burnout_Frequency = 'Often'
             AND Job_Satisfaction <= 2
             AND Turnover_Intention = 'Yes'
                THEN 'High Risk'
            WHEN Stress_Level BETWEEN 5 AND 7
              OR Burnout_Frequency = 'Occasionally'
              OR Job_Satisfaction = 3
                THEN 'Medium Risk'
            ELSE 'Low Risk'
        END AS HR_Risk_Level
    FROM healthcare_dataset
)
SELECT
    HR_Risk_Level,
    COUNT(*) AS Employee_Count
FROM EmployeeRisk
GROUP BY HR_Risk_Level
ORDER BY
    CASE HR_Risk_Level
        WHEN 'High Risk' THEN 1
        WHEN 'Medium Risk' THEN 2
        WHEN 'Low Risk' THEN 3
    END;

-- Departments having the highest number of High-Risk employees:
WITH EmployeeRisk AS (
    SELECT Employee_ID, Department,
        CASE
            WHEN Stress_Level >= 8
             AND Burnout_Frequency = 'Often'
             AND Job_Satisfaction <= 2
             AND Turnover_Intention = 'Yes'
                THEN 'High Risk'
            WHEN Stress_Level BETWEEN 5 AND 7
              OR Burnout_Frequency = 'Occasionally'
              OR Job_Satisfaction = 3
                THEN 'Medium Risk'
            ELSE 'Low Risk'
        END AS HR_Risk_Level
    FROM healthcare_dataset
)
SELECT
    Department,
    COUNT(*) AS High_Risk_Employees
FROM EmployeeRisk
WHERE HR_Risk_Level = 'High Risk'
GROUP BY Department
ORDER BY High_Risk_Employees DESC
END;

-- Identification of High - Risk Employees (Employee-ID)

SELECT
    Employee_ID,
    Department,
    Stress_Level,
    Burnout_Frequency,
    Job_Satisfaction,
    Mental_Health_Absences, 
    Turnover_Intention
FROM healthcare_dataset
WHERE Stress_Level >= 8
  AND Burnout_Frequency IN ('Often')
  AND Job_Satisfaction <= 3
  AND Turnover_Intention = 'Yes'
ORDER BY Mental_Health_Absences DESC, Stress_Level DESC;
