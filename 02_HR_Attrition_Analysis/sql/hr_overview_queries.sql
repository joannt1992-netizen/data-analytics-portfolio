-- HR Attrition SQL Queries

-- Page 1: HR Overview
-- 1. Total Number of Employees
SELECT COUNT(*) AS total_rows,
COUNT(DISTINCT EmployeeNumber) AS total_employees
FROM hr_analysis.hr_cleaned;

-- 2. Overall Attrition Rate
SELECT SUM(Attrition) AS Employee_Left,
ROUND(AVG(Attrition) *100, 2) AS Attrition_rate_percentage
FROM hr_analysis.hr_cleaned;

-- 3. Average Age, Monthly Income and Tenure(Years)
SELECT ROUND(AVG(Age), 1) AS Average_Age,
ROUND(AVG(MonthlyIncome), 0) AS Average_Income,
ROUND(AVG(YearsAtCompany), 1) AS Average_Tenure_Years
FROM hr_analysis.hr_cleaned;

-- 4. Number of Employees by Department
SELECT Department, COUNT(Department) AS Total_Number
FROM hr_analysis.hr_cleaned
GROUP BY Department;

-- 5. Percentage of Employees by Department
SELECT Department, COUNT(*) AS Number_of_Employees,
ROUND(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM hr_analysis.hr_cleaned), 1) AS pct_of_total
FROM hr_analysis.hr_cleaned
GROUP BY Department
ORDER BY Number_of_Employees DESC;

-- 6. Attrition Rate by Department
SELECT Department, COUNT(*) AS Number_of_Employees,
SUM(Attrition) AS Employee_Left, 
ROUND(AVG(Attrition)*100, 2) AS Attrition_Rate
FROM hr_analysis.hr_cleaned
GROUP BY Department
ORDER BY Attrition_Rate DESC;

