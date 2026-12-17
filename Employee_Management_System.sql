-- =====================================================
-- PROJECT: EMPLOYEE MANAGEMENT SYSTEM
-- DATABASE: EMPLOYEE_MANAGEMENT
-- TOOL: MYSQL WORKBENCH
-- =====================================================

-- 1. DATABASE CREATION

CREATE DATABASE EMPLOYEE_MANAGEMENT;
USE EMPLOYEE_MANAGEMENT;

-- 2. TABLE CREATION

-- Table 1: Job Department 
CREATE TABLE JobDepartment ( 
	Job_ID INT PRIMARY KEY, 
	jobdept VARCHAR(50), 
	name VARCHAR(100), 
	description TEXT, 
    salaryrange VARCHAR(50) 
); 
SELECT * FROM JobDepartment;

-- Table 2: Salary/Bonus 
CREATE TABLE SalaryBonus ( 
    salary_ID INT PRIMARY KEY, 
    Job_ID INT, 
    amount DECIMAL(10,2), 
    annual DECIMAL(10,2), 
    bonus DECIMAL(10,2), 
    CONSTRAINT fk_salary_job FOREIGN KEY (job_ID) REFERENCES JobDepartment(Job_ID) 
        ON DELETE CASCADE ON UPDATE CASCADE 
);
SELECT * FROM SalaryBonus;

-- Table 3: Employee 
CREATE TABLE Employee ( 
    emp_ID INT PRIMARY KEY, 
    firstname VARCHAR(50), 
    lastname VARCHAR(50), 
    gender VARCHAR(10), 
    age INT, 
    contact_add VARCHAR(100), 
    emp_email VARCHAR(100) UNIQUE, 
    emp_pass VARCHAR(50), 
    Job_ID INT, 
    CONSTRAINT fk_employee_job FOREIGN KEY (Job_ID) REFERENCES JobDepartment(Job_ID) 
        ON DELETE SET NULL ON UPDATE CASCADE 
);
SELECT * FROM Employee;

-- Table 4: Qualification 
CREATE TABLE Qualification ( 
    QualID INT PRIMARY KEY, 
    Emp_ID INT, 
    Position VARCHAR(50), 
    Requirements VARCHAR(255), 
    Date_In DATE, 
    CONSTRAINT fk_qualification_emp FOREIGN KEY (Emp_ID) REFERENCES Employee(emp_ID) 
        ON DELETE CASCADE ON UPDATE CASCADE 
);
SELECT * FROM Qualification;
 
 -- Table 5: Leaves 
CREATE TABLE Leaves ( 
    leave_ID INT PRIMARY KEY, 
    emp_ID INT, 
    date DATE, 
    reason TEXT, 
    CONSTRAINT fk_leave_emp FOREIGN KEY (emp_ID) REFERENCES Employee(emp_ID) 
        ON DELETE CASCADE ON UPDATE CASCADE 
); 
SELECT * FROM Leaves;

 -- Table 6: Payroll 
CREATE TABLE Payroll ( 
    payroll_ID INT PRIMARY KEY, 
    emp_ID INT, 
    job_ID INT, 
    salary_ID INT, 
    leave_ID INT, 
    date DATE, 
    report TEXT, 
    total_amount DECIMAL(10,2), 
	CONSTRAINT fk_payroll_emp FOREIGN KEY (emp_ID) REFERENCES Employee(emp_ID) 
		ON DELETE CASCADE ON UPDATE CASCADE, 
	CONSTRAINT fk_payroll_job FOREIGN KEY (job_ID) REFERENCES JobDepartment(job_ID) 
		ON DELETE CASCADE ON UPDATE CASCADE, 
	CONSTRAINT fk_payroll_salary FOREIGN KEY (salary_ID) REFERENCES SalaryBonus(salary_ID) 
		ON DELETE CASCADE ON UPDATE CASCADE, 
	CONSTRAINT fk_payroll_leave FOREIGN KEY (leave_ID) REFERENCES Leaves(leave_ID) 
		ON DELETE SET NULL ON UPDATE CASCADE 
); 
SELECT * FROM Payroll;

-- 3. DATA VALIDATION

-- To check the number of records
SELECT 'JobDepartment' AS table_name, COUNT(*) AS total_records FROM JobDepartment
UNION ALL
SELECT 'SalaryBonus', COUNT(*) FROM SalaryBonus
UNION ALL
SELECT 'Employee', COUNT(*) FROM Employee
UNION ALL
SELECT 'Qualification', COUNT(*) FROM Qualification
UNION ALL
SELECT 'Leaves', COUNT(*) FROM Leaves
UNION ALL
SELECT 'Payroll', COUNT(*) FROM Payroll;

-- To check whether the columns and records look correct
SELECT * FROM JobDepartment LIMIT 5;
SELECT * FROM SalaryBonus LIMIT 5;
SELECT * FROM Employee LIMIT 5;
SELECT * FROM Qualification LIMIT 5;
SELECT * FROM Leaves LIMIT 5;
SELECT * FROM Payroll LIMIT 5;

-- table structures
DESC JobDepartment;
DESC SalaryBonus;
DESC Employee;
DESC Qualification;
DESC Leaves;
DESC Payroll;

SELECT * FROM JobDepartment;
SELECT * FROM SalaryBonus;
SELECT * FROM Employee;
SELECT * FROM Qualification;
SELECT * FROM Leaves;
SELECT * FROM Payroll;

-- 4. EMPLOYEE INSIGHTS

-- Q1. How many unique employees are currently in the system?
SELECT 
	COUNT(DISTINCT emp_ID) AS unique_employees
FROM Employee;

-- Q2. Which departments have the highest number of employees? 
SELECT 
	jd.Job_ID,
    jd.jobdept,
    jd.name AS Department_Name,
    COUNT(e.emp_ID) AS Total_emp
FROM JobDepartment jd
JOIN Employee e
	ON jd.Job_ID = e.Job_ID
GROUP BY jd.Job_ID, jd.jobdept, jd.name
ORDER BY Total_emp DESC;

-- Q3. What is the average salary per department? 
SELECT 
	jd.Job_ID,
    jd.jobdept,
    jd.name AS Department_Name,
    ROUND(AVG(sb.amount),2) AS average_salary
FROM JobDepartment jd
LEFT JOIN SalaryBonus sb
	ON sb.Job_ID = jd.Job_ID
GROUP BY 
	jd.Job_ID, 
    jd.jobdept, 
    jd.name;

-- Q4. Who are the top 5 highest-paid employees? 
SELECT
    e.emp_ID,
    e.firstname,
    e.lastname,
    p.total_amount
FROM Employee e
JOIN Payroll p
    ON e.emp_ID = p.emp_ID
ORDER BY p.total_amount DESC
LIMIT 5;

-- Q5. What is the total salary expenditure across the company? 
SELECT 
	SUM(total_amount) AS total_company_expenditure
FROM Payroll;

-- 5.JOB ROLE AND DEPARTMENT ANALYSIS 

-- Q1. How many different job roles exist in each department?
SELECT 
    jobdept,
    COUNT(Job_ID) AS Total_Job_Roles
FROM JobDepartment
GROUP BY jobdept;

-- Q2. What is the average salary range per department?
SELECT
    jobdept,
    ROUND(AVG(REPLACE(REPLACE(TRIM(SUBSTRING_INDEX(salaryrange, '-', 1)), '$', ''), ',', '')), 2) AS Avg_Min_Salary,
    ROUND(AVG(REPLACE(REPLACE(TRIM(SUBSTRING_INDEX(salaryrange, '-', -1)), '$', ''), ',', '')), 2) AS Avg_Max_Salary
FROM JobDepartment
GROUP BY jobdept;

-- Q3. Which job roles offer the highest salary? 
SELECT
    Job_ID,
    jobdept,
    name AS Job_Role,
    salaryrange,
    REPLACE(
        REPLACE(
            TRIM(SUBSTRING_INDEX(salaryrange, '-', -1)),
            '$', ''
        ),
        ',', ''
    ) + 0 AS Max_Salary
FROM JobDepartment
ORDER BY Max_Salary DESC;

-- Q4. Which departments have the highest total salary allocation? 
SELECT
    jd.jobdept,
    SUM(sb.amount) AS Total_Salary_Allocation
FROM JobDepartment jd
JOIN SalaryBonus sb
    ON jd.Job_ID = sb.Job_ID
GROUP BY jd.jobdept
ORDER BY Total_Salary_Allocation DESC;

-- 6. QUALIFICATION AND SKILLS ANALYSIS 

-- Q1. How many employees have at least one qualification listed?
SELECT
    COUNT(DISTINCT Emp_ID) AS Qualified_Employees
FROM Qualification;

-- Q2. Which positions require the most qualifications? 
SELECT
    Position,
    COUNT(QualID) AS total_quals
FROM Qualification
GROUP BY Position
ORDER BY total_quals DESC;

-- Q3. Which employees have the highest number of qualifications?
SELECT
    e.Emp_ID,
    e.firstname,
    e.lastname,
    COUNT(q.QualID) AS Total_quals
FROM Employee e
JOIN Qualification q
    ON e.Emp_ID = q.Emp_ID
GROUP BY e.Emp_ID, e.firstname, e.lastname
ORDER BY Total_quals DESC;

-- 7. LEAVE AND ABSENCE PATTERNS 

-- Q1. Which year had the most employees taking leaves?
SELECT
    YEAR(l.date) AS Year,
    COUNT(DISTINCT l.Emp_ID) AS Total_Employees
FROM Leaves l
JOIN Employee e
    ON e.Emp_ID = l.Emp_ID
GROUP BY Year
ORDER BY Total_Employees DESC;

-- Q2. What is the average number of leave days taken by its employees per department?
SELECT
    jd.jobdept,
    ROUND(AVG(leave_count.Total_Leaves),2) AS Avg_Leave_Days
FROM JobDepartment jd
JOIN Employee e
    ON jd.Job_ID = e.Job_ID
JOIN (
    SELECT
        Emp_ID,
        COUNT(leave_ID) AS Total_Leaves
    FROM Leaves
    GROUP BY Emp_ID
) AS leave_count
    ON e.Emp_ID = leave_count.Emp_ID
GROUP BY jd.jobdept
ORDER BY Avg_Leave_Days DESC;
	
-- Q3. Which employees have taken the most leaves?
SELECT
	e.Emp_ID,
    e.firstname,
    e.lastname,
    COUNT(l.Emp_ID) AS Total_leaves
FROM Employee e
JOIN Leaves l
	ON e.Emp_ID = l.Emp_ID
GROUP BY e.Emp_ID, e.firstname, e.lastname
ORDER BY Total_leaves DESC;

-- Q4. What is the total number of leave days taken company-wide? 
SELECT
    COUNT(leave_ID) AS Total_Leave_Days
FROM Leaves;

-- Q5. How do leave days correlate with payroll amounts?
SELECT
    e.Emp_ID,
    e.firstname,
    e.lastname,
    COUNT(DISTINCT l.leave_ID) AS Total_Leaves,
    AVG(p.total_amount) AS Avg_Payroll_Amount
FROM Employee e
LEFT JOIN Leaves l
    ON e.Emp_ID = l.Emp_ID
LEFT JOIN Payroll p
    ON e.Emp_ID = p.Emp_ID
GROUP BY
    e.Emp_ID,
    e.firstname,
    e.lastname
ORDER BY Total_Leaves DESC;

-- 8. PAYROLL AND COMPENSATION ANALYSIS

-- Q1. What is the total monthly payroll processed?
SELECT
    SUM(total_amount) AS Total_Monthly_Payroll
FROM Payroll;

-- Q2. What is the average bonus given per department?
SELECT
    jd.jobdept,
    ROUND(AVG(sb.bonus),2) AS Avg_Bonus
FROM JobDepartment jd
JOIN SalaryBonus sb
    ON jd.Job_ID = sb.Job_ID
GROUP BY jd.jobdept
ORDER BY Avg_Bonus DESC;

-- Q3. Which department receives the highest total bonuses?
SELECT
    jd.jobdept,
    SUM(sb.bonus) AS Total_Bonus
FROM JobDepartment jd
JOIN SalaryBonus sb
    ON jd.Job_ID = sb.Job_ID
GROUP BY jd.jobdept
ORDER BY Total_Bonus DESC;

-- Q4. What is the average value of total_amount after considering leave deductions?
SELECT
    ROUND(AVG(total_amount),2) AS Avg_Payroll_After_Leave_Deductions
FROM Payroll;