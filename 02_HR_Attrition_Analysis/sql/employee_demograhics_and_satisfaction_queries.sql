-- HR Attrition SQL Queries

-- Page 3: Employee Demographics and Satisfaction
-- 1. Employees by Gender
SELECT Gender, COUNT(*) AS Number_of_Employees,
ROUND(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM hr_analysis.hr_cleaned), 1) AS Pct_of_Total
FROM hr_analysis.hr_cleaned
GROUP BY Gender;

-- 2. Employees by Marital Status
SELECT MaritalStatus, COUNT(*) AS Number_of_Employees,
ROUND(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM hr_analysis.hr_cleaned), 1)  AS Pct_of_Total
FROM hr_analysis.hr_cleaned
GROUP BY MaritalStatus;

-- 3. Employees by Education
SELECT Education, COUNT(*) AS Number_of_Employees,
ROUND(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM hr_analysis.hr_cleaned), 1) AS Pct_of_Total
FROM hr_analysis.hr_cleaned
GROUP BY Education;

-- 4. Employees by Education Field
SELECT EducationField, COUNT(*) AS Number_of_Employees,
ROUND(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM hr_analysis.hr_cleaned), 1) AS Pct_of_Total
FROM hr_analysis.hr_cleaned
GROUP BY EducationField;

-- 5. Job Satisfaction Distribution and Attrition Rate by Level
SELECT JobSatisfaction, COUNT(*) AS Number_of_Employees,
ROUND(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM hr_analysis.hr_cleaned), 1) AS Pct_of_Total,
SUM(Attrition) AS Employees_Left,
ROUND(AVG(Attrition) * 100, 2) AS Attrition_Rate_Pct
FROM hr_analysis.hr_cleaned
GROUP BY JobSatisfaction
ORDER BY CASE JobSatisfaction
         WHEN 'Low' THEN 1
         WHEN 'Medium' THEN 2
         WHEN 'High' THEN 3
         WHEN 'Very High' THEN 4
 END;

-- 6. Job Involvement Distribution and Attrition Rate by Level
SELECT JobInvolvement, COUNT(*) AS Number_of_Employees,
ROUND(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM hr_analysis.hr_cleaned), 1) AS Pct_of_Total,
SUM(Attrition) AS Employees_Left,
ROUND(AVG(Attrition) * 100, 2) AS Attrition_Rate_Pct
FROM hr_analysis.hr_cleaned
GROUP BY JobInvolvement
ORDER BY CASE JobInvolvement
         WHEN 'Low' THEN 1
         WHEN 'Medium' THEN 2
         WHEN 'High' THEN 3
         WHEN 'Very High' THEN 4
 END;

-- 7. Employees by Status (Leavers vs Stayers)
 SELECT 
    CASE
      WHEN Attrition = '1' THEN 'Leavers'
      WHEN Attrition = '0' THEN 'Stayers'
 END AS Employee_Status,
 COUNT(*) AS Number_of_Employees,
 ROUND(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM hr_analysis.hr_cleaned), 1) AS Pct_of_Total,
 JobSatisfaction, COUNT(*) AS Number_Job_Satisfaction,
 FROM hr_analysis.hr_cleaned
 GROUP BY Employee_Status, JobSatisfaction;

SELECT 
    CASE WHEN Attrition = 1 THEN 'Leavers' ELSE 'Stayers' END AS Employee_Status,
    JobSatisfaction,
    COUNT(*) AS Number_of_Employees
FROM hr_analysis.hr_cleaned
GROUP BY Employee_Status, JobSatisfaction;

-- 8. Job Satisfaction Distribution: Leavers vs Stayers
SELECT 
    CASE WHEN Attrition = 1 THEN 'Leavers' ELSE 'Stayers' END AS Employee_Status,
    JobSatisfaction,
    COUNT(*) AS Number_of_Employees,
    ROUND(COUNT(*) * 100.0 / SUM(COUNT(*)) OVER (PARTITION BY 
        CASE WHEN Attrition = 1 THEN 'Leavers' ELSE 'Stayers' END), 1) AS Pct_within_Status
FROM hr_analysis.hr_cleaned
GROUP BY Employee_Status, JobSatisfaction
ORDER BY Employee_Status, 
    CASE JobSatisfaction WHEN 'Low' THEN 1 WHEN 'Medium' THEN 2 WHEN 'High' THEN 3 WHEN 'Very High' THEN 4 END;
