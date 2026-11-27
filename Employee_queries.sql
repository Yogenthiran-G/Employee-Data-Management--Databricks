


---Q1.display  all records in employees table
select * from project_4.project_4_shema.employees;

---Q2.display employee name, city, salary more than 40000
SELECT employee_name, city, salary
FROM project_4.project_4_shema.employees
WHERE salary > 40000;

---Q3.find employees having more than 3 years of experience
SELECT employee_name, city, salary, experience
FROM project_4.project_4_shema.employees
WHERE experience > 3;

---Q4 display employees belonging to 'IT' department
SELECT e.employee_name, e.city, e.salary,d.department_name
FROM project_4.project_4_shema.employees AS e
JOIN project_4.project_4_shema.departments AS d
  ON e.department_id = d.department_id
WHERE d.department_name = 'IT'

---Q5 total number of employees in each epartment
SELECT d.department_name, COUNT(e.employee_id) AS total_employees
FROM project_4.project_4_shema.departments AS d
LEFT JOIN project_4.project_4_shema.employees AS e
  ON e.department_id = d.department_id
GROUP BY d.department_name
ORDER BY total_employees DESC;

---Q6 display employees names along with their department names
SELECT e.employee_name, d.department_name
FROM project_4.project_4_shema.employees AS e
JOIN project_4.project_4_shema.departments AS d
  ON e.department_id = d.department_id;

---Q7 calcluate the average salary fro each department
SELECT d.department_name, AVG(e.salary) AS average_salary
FROM project_4.project_4_shema.departments AS d
LEFT JOIN project_4.project_4_shema.employees AS e
  ON e.department_id = d.department_id
GROUP BY d.department_name
ORDER BY average_salary DESC;

---Q8 identify the highest paid employee in each department using window function
WITH ranked AS (
  SELECT e.employee_name, d.department_name, e.salary,
         DENSE_RANK() OVER (PARTITION BY d.department_name ORDER BY e.salary DESC) AS salary_rank
  FROM project_4.project_4_shema.employees AS e
  JOIN project_4.project_4_shema.departments AS d
    ON e.department_id = d.department_id
)
SELECT employee_name, department_name, salary
FROM ranked
WHERE salary_rank = 1;

---Q9 calculate the attendance percentage for every employee using the attendance table
SELECT e.employee_name,
       a.present_days AS days_present,
       a.working_days AS total_days,
       ROUND((a.present_days * 100.0 / a.working_days), 2) AS attendance_percentage
FROM project_4.project_4_shema.employees AS e
JOIN project_4.project_4_shema.attendance_1 AS a
  ON e.employee_id = a.employee_id
ORDER BY attendance_percentage DESC;

---Q10  create a temporary view containing employees whose salary  is greater than 40000 and display the view
CREATE OR REPLACE TEMPORARY VIEW high_salary_employees AS
SELECT *
FROM project_4.project_4_shema.employees
WHERE salary > 40000;

SELECT * FROM high_salary_employees;

---Q11 rank employees by salary from highest to lowest using rank()
SELECT employee_name, city, salary,
       RANK() OVER (ORDER BY salary DESC) AS salary_rank
FROM project_4.project_4_shema.employees
ORDER BY salary_rank;


---Q12 find employees whose salary is greater than the overall average salary
SELECT employee_name, city, salary
FROM project_4.project_4_shema.employees
WHERE salary > (SELECT AVG(salary)
                FROM project_4.project_4_shema.employees)
ORDER BY salary DESC;


---Q13 idendify employees whose attendance percentage is below 90%
SELECT e.employee_name,
       a.present_days AS days_present,
       a.working_days AS total_days,
       ROUND((a.present_days * 100.0 / a.working_days), 2) AS attendance_percentage
FROM project_4.project_4_shema.employees AS e
JOIN project_4.project_4_shema.attendance_1 AS a
  ON e.employee_id = a.employee_id
WHERE (a.present_days * 100.0 / a.working_days) < 90
ORDER BY attendance_percentage ASC;

---Q14 display the top 3 highest paid employees
SELECT employee_name, city, salary
FROM project_4.project_4_shema.employees
ORDER BY salary DESC
LIMIT 3;

---Q15. calculate the total salary expenditure for each department

SELECT d.department_name, SUM(e.salary) AS total_salary_expenditure
FROM project_4.project_4_shema.departments AS d
LEFT JOIN project_4.project_4_shema.employees AS e
  ON e.department_id = d.department_id
GROUP BY d.department_name
ORDER BY total_salary_expenditure DESC;

---Q16. find the department with the highest average salary
WITH dept_avg AS (
  SELECT d.department_name, AVG(e.salary) AS average_salary
  FROM project_4.project_4_shema.departments AS d
  JOIN project_4.project_4_shema.employees AS e
    ON e.department_id = d.department_id
  GROUP BY d.department_name
)
SELECT department_name, average_salary
FROM dept_avg
ORDER BY average_salary DESC
LIMIT 1;

---Q17. display employees who are from Chennai or Coimbatore
SELECT employee_name, city, salary
FROM project_4.project_4_shema.employees
WHERE city IN ('Chennai', 'Coimbatore');

---Q18.combine employee and attendance data to display employee name, working days and present days
SELECT e.employee_name,
       a.working_days,
       a.present_days
FROM project_4.project_4_shema.employees AS e
JOIN project_4.project_4_shema.attendance_1 AS a
  ON e.employee_id = a.employee_id;

---Q19. create a permanent delta table named employee_analysis containing employee, department, salary and attendance details
CREATE OR REPLACE TABLE project_4.project_4_shema.employee_analysis AS
SELECT e.employee_id,
       e.employee_name,
       e.city,
       e.salary,
       d.department_name,
       a.working_days,
       a.present_days,
       ROUND((a.present_days * 100.0 / a.working_days), 2) AS attendance_percentage
FROM project_4.project_4_shema.employees AS e
JOIN project_4.project_4_shema.departments AS d
  ON e.department_id = d.department_id
JOIN project_4.project_4_shema.attendance_1 AS a
  ON e.employee_id = a.employee_id;

SELECT * FROM project_4.project_4_shema.employee_analysis;





---Q20.quey the employee_analysis table
SELECT * FROM project_4.project_4_shema.employee_analysis;