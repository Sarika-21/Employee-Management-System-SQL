# Employee Management System – SQL Data Analysis

## 📌 Project Overview

The Employee Management System project focuses on designing and analysing a relational database using MySQL.

The project manages employee information, department details, job roles, salary structures, qualifications, leave records and payroll transactions.

The main objective is to analyse employee-related data and extract meaningful business insights related to employee distribution, salary allocation, qualifications, leave patterns and payroll management using SQL queries.

## 🎯 Project Objectives

- Design and implement a relational database for employee management.
- Establish relationships between multiple tables using primary and foreign keys.
- Retrieve and manipulate data using SQL queries.
- Analyse employee distribution across departments and job roles.
- Evaluate salary structures and bonus allocation.
- Analyse employee qualifications and leave patterns.
- Generate meaningful business insights through SQL-based analysis.

## 🛠️ Tools & Technologies

- MySQL
- MySQL Workbench
- SQL

## 🗂️ Database Description

The database consists of six interrelated tables:

| Table Name | Description |
|---|---|
| `JobDepartment` | Stores department names, job roles, descriptions and salary ranges. |
| `Employee` | Contains employee details such as name, gender, age, contact information and job ID. |
| `SalaryBonus` | Stores salary amounts, annual salary details and bonus information. |
| `Qualification` | Contains employee qualifications, positions, requirements and qualification dates. |
| `Leaves` | Records employee leave details, dates and reasons. |
| `Payroll` | Stores employee payroll transactions, salary details, leave references and total payroll amounts. |

## Entity Relationship Diagram

The ER diagram represents the relationships between the seven database tables, including their primary keys and foreign keys.

![Employee Management System ER Diagram](ER_DIAGRAM.png)


## 🔄 Project Workflow

### 1. Database Creation

- Created the Employee Management database.
- Designed six relational tables.
- Defined primary keys and foreign key constraints.
- Established relationships between the tables.

### 2. Data Importation

- Imported the provided datasets into MySQL.
- Verified table structures and imported records.
- Performed initial data inspections.

### 3. Data Preparation

- Inspected table structures and column data types.
- Verified relationships between employee, department, salary, qualification, leave and payroll tables.
- Examined salary range values for analysis.

### 4. Data Analysis

Performed SQL-based analysis across five major business areas using 21 business questions.

## 📊 Business Analysis Areas

### 1. Employee Insights

- Total number of unique employees.
- Departments with the highest number of employees.
- Average salary per department.
- Top 5 highest-paid employees.
- Total salary expenditure across the company.

### 2. Job Role and Department Analysis

- Number of job roles in each department.
- Average salary range per department.
- Job roles offering the highest salaries.
- Departments with the highest total salary allocation.

### 3. Qualification and Skills Analysis

- Number of employees with at least one qualification.
- Positions requiring the most qualifications.
- Employees with the highest number of qualifications.

### 4. Leave and Absence Patterns

- Year-wise employee leave analysis.
- Average leave days taken by employees per department.
- Employees with the highest number of leaves.
- Total company-wide leave records.
- Relationship between leave records and payroll amounts.

### 5. Payroll and Compensation

- Total monthly payroll processed.
- Average bonus given per department.
- Department receiving the highest total bonuses.
- Average payroll amount after considering leave deductions.

## 🚀 How to Run the Project

1. Install MySQL Server and MySQL Workbench.
2. Clone or download this repository.
3. Create the Employee Management database.
4. Create the six tables using the SQL script.
5. Import the datasets into their respective tables.
6. Execute the business analysis queries.
7. Review the query results.

## 📸 Query Results & Screenshots

The project includes 21 SQL analysis questions across five business areas. The corresponding MySQL Workbench output screenshots are organised into separate folders for easy navigation.

### Analysis Results

1. [Employee Insights](Results/01_Employee_insights/)
2. [Job Role and Department Analysis](Results/02_JobRole_Dept_Analsis/)
3. [Qualification and Skills Analysis](Results/03_Qualification_and_Skill_Analysis/)
4. [Leave and Absence Patterns](Results/04_Leave_and_Absence_Patterns/)
5. [Payroll and Compensation](Results/05_Payroll_Compensation_Analysis/)

Each folder contains screenshots of the executed SQL queries and their corresponding output results.

## 👩‍💻 Author

Sarika Kamala

B.Tech – Computer Science and Engineering

Interests: Data Analysis | SQL | Python | Power BI

- GitHub: [Sarika-21](https://github.com/Sarika-21)
