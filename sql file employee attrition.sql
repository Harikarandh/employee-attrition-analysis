
SET GLOBAL local_infile = 1;

CREATE DATABASE IF NOT EXISTS project_emp_attrition;

USE project_emp_attrition;

drop database project_emp_attrition;


CREATE TABLE employee_attrition (
    EmployeeNumber INT,
    Age FLOAT,
    Gender VARCHAR(20),
    Department VARCHAR(100),
    JobRole VARCHAR(100),
    Education INT,
    EducationField VARCHAR(100),
    MaritalStatus VARCHAR(30),
    BusinessTravel VARCHAR(50),
    DistanceFromHome INT,
    JobLevel INT,
    MonthlyIncome DECIMAL(12,2),
    OverTime VARCHAR(10),
    JobSatisfaction FLOAT,
    EnvironmentSatisfaction INT,
    WorkLifeBalance INT,
    PerformanceRating INT,
    TrainingTimesLastYear INT,
    PercentSalaryHike INT,
    StockOptionLevel INT,
    NumCompaniesWorked INT,
    TotalWorkingYears INT,
    YearsAtCompany FLOAT,
    YearsInCurrentRole INT,
    YearsSinceLastPromotion INT,
    Attrition VARCHAR(10)
);cleaned_cus_analysiscleaned_cus_analysis


LOAD DATA LOCAL INFILE
'C:/Users/ADMIN/OneDrive/Desktop/project/EMPLOYEE_ATTRITON.csv'
INTO TABLE employee_attrition
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS;

select * from employee_attrition limit 120900;

-- (1). Basic SQL queries – SELECT, WHERE, ORDER BY

-- 1. employees whose age is greater than 40.

select * from employee_attrition where Age > 40;

-- 2.employees who left the company.

select * from employee_attrition where Attrition = "yes";

-- 3.employees working in the Sales department.

select * from  employee_attrition where Department = "sales";

-- 4.employees whose monthly income is greater than 10,000.

select * from employee_attrition where MonthlyIncome > 10000; 

 -- 5.employees in descending order of salary.
 
 select EmployeeNumber,Age,MonthlyIncome from employee_attrition order by MonthlyIncome desc;
 
-- 6. employees who have more than 20 years of experience.

select * from employee_attrition where TotalWorkingYears > 20;

-- 7.employees who work overtime and have left the company.

select * from employee_attrition where OverTime ="yes" and Attrition = "yes";

-- (2). Aggregate functions – COUNT, SUM, AVG, MIN, MAX 

--  Q9. Find the total number of employees.

select count(*) as total_employees from  employee_attrition;

-- Q10. Find the total salary expenditure.

select sum(MonthlyIncome) as total_monthlysalary from employee_attrition limit 0,120110;

-- Q11. Find the average monthly salary.

select avg( MonthlyIncome) as average_salary from employee_attrition limit 0, 120110;

-- Q12. Find the minimum and maximum salary.

select max(MonthlyIncome) as maximum_salary,min(MonthlyIncome) as minimum_salary from employee_attrition;

-- Q13. Count employees who left and stayed.

select Attrition,count(*) as employee_count from employee_attrition group by Attrition;

-- 3. GROUP BY and HAVING:

-- Q14. Find department-wise employee count. 

select Department,count(*) as employee_count from employee_attrition group by Department;

-- Q15. Calculate department-wise average salary.

select Department, avg(MonthlyIncome) as average_salary from employee_attrition group by Department;  

-- Q16. Find attrition count by department.

select Department,count(*) as attrition_count from employee_attrition  where Attrition = "yes" group by Department;

-- Q17. Find job roles having more than 100 employees.

select JobRole,count(*) as total_emp from employee_attrition group by JobRole having count(*) > 100;

-- 4. Filtering – IN, BETWEEN, LIKE, CASE:

-- Q19. Find employees in Research & Development and Sales departments.

select *from employee_attrition where Department in('Research & Development', 'Sales');

-- Q20. Find employees whose salary is between 1000 and 1500.

select * from employee_attrition where MonthlyIncome between 1000 and 1500; 

-- Q23. Find employees who have not received any promotion in the last 5 years or more.

select * from employee_attrition where YearsSinceLastPromotion > 5;

-- 5. Important Employee Attrition Analysis :

-- Find gender-wise employee distribution.

select Gender ,count(*) as total_employees from employee_attrition group by Gender;

-- Find the top 5 job roles with the highest attrition count.

select JobRole,count(*) as attrition_count from employee_attrition where Attrition = "yes" group by JobRole order by 
attrition_count desc limit 5;

-- 6. SQL JOINS – INNER JOIN, LEFT JOIN, RIGHT JOIN:

-- . Create a department summary table.

create table department_summary as select Department,count(*) as total_employees, round(avg(MonthlyIncome) ,2)
 as average_salary from employee_attrition group by Department;

-- INNER JOIN – Display department details with employee count.

SELECT e.Department,d.Total_Employees,d.Average_Salary FROM employee_attrition e INNER JOIN department_summary d 
ON e.Department = d.Department; 

-- LEFT JOIN – Display all employees with their department summary.

select e.EmployeeNumber,e.Department,e.JobRole,d.Total_Employees,d.Average_Salary
FROM employee_attrition e LEFT JOIN department_summary d ON e.Department = d.Department; 

-- RIGHT JOIN – Display all departments from the summary table and matching employee records

SELECT e.EmployeeNumber,d.Department,d.Total_Employees,e.JobRole
FROM employee_attrition e RIGHT JOIN department_summary d ON e.Department = d.Department;

-- 7. Window Functions-- 

-- . Rank employees based on monthly salary top 10.

select EmployeeNumber,Department,MonthlyIncome,
rank() over ( order by MonthlyIncome desc)
as salary_rank from employee_attrition limit 10;

-- Calculate department-wise average salary for every employee.

select EmployeeNumber,Department,MonthlyIncome, 
round( avg(MonthlyIncome) over ( partition by Department) ,2) 
as employee_avg_salary from employee_attrition;




 







































