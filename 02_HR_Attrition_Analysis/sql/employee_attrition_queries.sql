-- HR Attrition SQL Queries

-- Page 2: Employee Attrition Analysis
-- 1. Attrition Rate by Age Group
SELECT AgeBand, COUNT(EmployeeNumber) AS Number_of_Employees,
SUM(Attrition) AS Employees_Left,
ROUND(AVG(Attrition)*100, 2) AS Attrition_Rate_Pct
FROM hr_analysis.hr_cleaned
GROUP BY AgeBand
ORDER BY Attrition_Rate_Pct DESC;

-- 2. Attrition Rate by Job Roles
SELECT JobRole, COUNT(EmployeeNumber) AS Number_of_Employees,
SUM(Attrition) AS Employees_Left,
ROUND(AVG(Attrition)*100, 2) AS Attrition_Rate_Pct
FROM hr_analysis.hr_cleaned
GROUP BY JobRole
ORDER BY Attrition_Rate_Pct DESC;

-- 3. Attrition Rate by Overtime
SELECT OverTime, COUNT(EmployeeNumber) AS Number_of_Employees,
SUM(Attrition) AS Employee_Left,
ROUND(AVG(Attrition)*100, 2) AS Attrition_Rate_Pct
FROM hr_analysis.hr_cleaned
GROUP BY OverTime
ORDER BY Attrition_Rate_Pct DESC;

-- 4. Attrition Rate by Income Band
SELECT
    CASE
        WHEN MonthlyIncome < 2000  THEN '1. Under 2,000'
        WHEN MonthlyIncome < 4000  THEN '2. 2,000-3,999'
        WHEN MonthlyIncome < 6000  THEN '3. 4,000-5,999'
        WHEN MonthlyIncome < 8000  THEN '4. 6,000-7,999'
        WHEN MonthlyIncome < 10000 THEN '5. 8,000-9,999'
        ELSE '6. 10,000 and above'
    END AS Income_Band,
    COUNT(EmployeeNumber) AS Number_of_Employees,
    SUM(Attrition) AS Employees_Left,
    ROUND(AVG(Attrition) * 100, 2) AS Attrition_Rate_Pct
FROM hr_analysis.hr_cleaned
GROUP BY Income_Band
ORDER BY Income_Band;

-- 5. Attrition Rate by Tenure Band
SELECT 
CASE
    WHEN YearsAtCompany < 5  THEN '1. Under 5 years'
    WHEN YearsAtCompany < 10 THEN '2. 5-9 years'
    WHEN YearsAtCompany < 20 THEN '3. 10-19 years'
    WHEN YearsAtCompany < 30 THEN '4. 20-29 years'
    ELSE '5. 30+ years'
END AS Tenure_Band,
COUNT(EmployeeNumber) AS Number_of_Employees,
SUM(Attrition) AS Employees_Left,
ROUND(AVG(Attrition) *100, 2) AS Attrition_Rate_Pct
FROM hr_analysis.hr_cleaned
GROUP BY Tenure_Band
ORDER BY Tenure_Band;

