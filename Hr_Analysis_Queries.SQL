USE hr_analysis_raw_employee_dataset;

-- A. BASIC SQL

-- 1. Display all employee records
SELECT * FROM employees;

-- 2. Total number of employees
SELECT COUNT(*) AS Total_Employees
FROM employees;

-- 3. Average salary
SELECT AVG(Salary) AS Average_Salary
FROM employees;

-- 4. Highest salary
SELECT MAX(Salary) AS Highest_Salary
FROM employees;

-- 5. Lowest salary
SELECT MIN(Salary) AS Lowest_Salary
FROM employees;

-- 6. Number of employees in each department
SELECT Department, COUNT(*) AS Employee_Count
FROM employees
GROUP BY Department;


-- B. INTERMEDIATE SQL

-- 7. Department-wise average salary
SELECT Department, AVG(Salary) AS Average_Salary
FROM employees
GROUP BY Department;

-- 8. Employees earning more than company average salary
SELECT *
FROM employees
WHERE Salary > (SELECT AVG(Salary) FROM employees);

-- 9. Top 10 highest-paid employees
SELECT *
FROM employees
ORDER BY Salary DESC
LIMIT 10;

-- 10. Employees with performance ratings above 4
SELECT *
FROM employees
WHERE Performance_Rating > 4;

-- 11. Department-wise average performance
SELECT Department, AVG(Performance_Rating) AS Average_Performance
FROM employees
GROUP BY Department;

-- 12. Attrition rate by department
SELECT
    Department,
    COUNT(CASE WHEN Attrition_Status = 'Yes' THEN 1 END) * 100.0
    / COUNT(*) AS Attrition_Rate
FROM employees
GROUP BY Department;

-- 13. Employees with more than 5 years of experience
SELECT *
FROM employees
WHERE Experience_Years > 5;

-- 14. Average attendance percentage by department
SELECT Department, AVG(Attendance_Percentage) AS Average_Attendance
FROM employees
GROUP BY Department;


-- C. ADVANCED SQL

-- 15. Rank employees by salary within each department
SELECT
    Employee_Name,
    Department,
    Salary,
    DENSE_RANK() OVER (
        PARTITION BY Department
        ORDER BY Salary DESC
    ) AS Salary_Rank
FROM employees;

-- 16. Second-highest distinct salary in each department
WITH RankedSalaries AS (
    SELECT
        Department,
        Salary,
        DENSE_RANK() OVER (
            PARTITION BY Department
            ORDER BY Salary DESC
        ) AS Salary_Rank
    FROM employees
)
SELECT DISTINCT Department, Salary
FROM RankedSalaries
WHERE Salary_Rank = 2;

-- 17. Department with the highest attrition rate
WITH DepartmentAttrition AS (
    SELECT
        Department,
        COUNT(CASE WHEN Attrition_Status = 'Yes' THEN 1 END)
        * 100.0 / COUNT(*) AS Attrition_Rate
    FROM employees
    GROUP BY Department
)
SELECT *
FROM DepartmentAttrition
WHERE Attrition_Rate = (
    SELECT MAX(Attrition_Rate)
    FROM DepartmentAttrition
);

-- 18. Relationship between experience and salary using grouped salary bands
SELECT
    CASE
        WHEN Experience_Years <= 2 THEN '0-2 Years'
        WHEN Experience_Years <= 5 THEN '3-5 Years'
        WHEN Experience_Years <= 10 THEN '6-10 Years'
        ELSE 'Above 10 Years'
    END AS Experience_Group,
    CASE
        WHEN Salary < 30000 THEN 'Below 30000'
        WHEN Salary < 60000 THEN '30000-59999'
        WHEN Salary < 90000 THEN '60000-89999'
        ELSE '90000+'
    END AS Salary_Band,
    COUNT(*) AS Employee_Count,
    AVG(Salary) AS Average_Salary
FROM employees
GROUP BY Experience_Group, Salary_Band
ORDER BY Experience_Group, Salary_Band;

-- 19. High performance but low salary
SELECT *
FROM employees
WHERE Performance_Rating >= 4
AND Salary < (SELECT AVG(Salary) FROM employees);

-- 20. Percentage of employees promoted in each department
SELECT
    Department,
    COUNT(CASE WHEN Promotion_Count > 0 THEN 1 END)
    * 100.0 / COUNT(*) AS Promoted_Percentage
FROM employees
GROUP BY Department;