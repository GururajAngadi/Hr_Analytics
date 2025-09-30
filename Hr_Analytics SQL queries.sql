use hr_analytics;

-- no. of employess
select
	count(distinct(EmpID))
from hr_analytics;

-- attrition count
select
count(attrition)
from hr_analytics where attrition="Yes";

-- attrition rate
SELECT 
    concat(round((SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) / COUNT(*)) * 100,2),'%') AS Attrition_Rate
FROM HR_Analytics;

-- average age og employees
select 
	round(avg(age),2) As Avg_age
from hr_analytics;

-- average salary of employees
select 
	concat('$',round(avg(monthlyincome),1)) As Avg_salary
from hr_analytics;

-- average  years of employees
select 
	round(avg(yearsatcompany),2) As Avg_years
from hr_analytics;

-- attrition by age
select 
	agegroup,count(attrition) as Attrition
    from hr_analytics where Attrition='yes' group by agegroup;

-- attrition by gender
SELECT 
    Gender,
    COUNT(*) AS Attrition_Count
FROM HR_Analytics
WHERE Attrition = 'Yes'
GROUP BY Gender
ORDER BY Attrition_Count DESC;

    
-- attrition by education
SELECT 
    EducationField,
    concat(ROUND(
        (SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) * 100.0) / 
        (SELECT COUNT(*) FROM HR_Analytics WHERE Attrition = 'Yes'),
        2),'%'
    ) AS Attrition_Percentage
FROM HR_Analytics
GROUP BY EducationField
ORDER BY Attrition_Percentage;

-- attritioncount, attrition %, total emp by salary 
SELECT 
    SalarySlab,
    COUNT(CASE WHEN Attrition = 'Yes' THEN 1 END) AS Attrition_Count,
    COUNT(*) AS Total_Employees,
    ROUND(
        (COUNT(CASE WHEN Attrition = 'Yes' THEN 1 END) * 100.0) / COUNT(*),
        2
    ) AS Attrition_Percentage
FROM HR_Analytics
GROUP BY SalarySlab
ORDER BY SalarySlab;

-- attrition by salary
SELECT 
    SalarySlab,
    COUNT(*) AS Attrition_Count
FROM HR_Analytics
WHERE Attrition = 'Yes'
GROUP BY SalarySlab
ORDER BY SalarySlab;


-- Attrition by job role
SELECT 
    JobRole,
    COUNT(*) AS Attrition_Count
FROM HR_Analytics
WHERE Attrition = 'Yes'
GROUP BY JobRole
ORDER BY Attrition_Count DESC;

-- Attrition by the years at company
SELECT 
    YearsAtCompany,
    COUNT(*) AS Attrition_Count
FROM HR_Analytics
WHERE Attrition = 'Yes'
GROUP BY YearsAtCompany
ORDER BY YearsAtCompany;








