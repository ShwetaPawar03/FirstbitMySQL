/*Q1. Display employee first_name and last_name with suitable column aliases.*/

SELECT first_name AS FirstName,
       last_name AS LastName
FROM EMPLOYEES;

/* Q2. Display all different department IDs available in the EMPLOYEES table.*/
SELECT DISTINCT department_id
FROM EMPLOYEES;

/*Q3. Display all employee details sorted by first_name in descending order. */
SELECT *
FROM EMPLOYEES
ORDER BY first_name DESC;

/* Q4. Display first_name, last_name, salary and PF for all employees. (PF = 15% of salary)*/

SELECT first_name,
       last_name,
       salary,
       salary * 0.15 AS PF
FROM EMPLOYEES;

/*Q5. Display employee_id, employee names and salary sorted in increasing order of salary. */
SELECT employee_id,
       first_name,
       last_name,
       salary
FROM EMPLOYEES
ORDER BY salary ASC;

/*Q6. Display the total salary payable to all employees. */
SELECT SUM(salary) AS Total_Salary
FROM EMPLOYEES;

/* Q7. Display the highest salary and lowest salary from the EMPLOYEES table.*/
SELECT MAX(salary) AS Highest_Salary,
       MIN(salary) AS Lowest_Salary
FROM EMPLOYEES;

/* Q8. Display the average salary and total number of employees.*/
SELECT AVG(salary) AS Average_Salary,
       COUNT(*) AS Total_Employees
FROM EMPLOYEES;

/* Q9. Display the total number of employees working in the company.*/
SELECT COUNT(*) AS Total_Employees
FROM EMPLOYEES;

/* Q10. Display the number of different job roles available in the EMPLOYEES table.*/
SELECT COUNT(DISTINCT job_id) AS Total_Job_Roles
FROM EMPLOYEES;

/* Q11. Display the first 10 employee records from the EMPLOYEES table. */
SELECT *
FROM EMPLOYEES
LIMIT 10;

/* Q12. Display employee names and salary for employees whose salary is less than 10000 or greater than 15000. */
SELECT first_name,
       last_name,
       salary
FROM EMPLOYEES
WHERE salary < 10000
   OR salary > 15000;

   /* Q13. Display employee names and department_id for employees working in department 30 and department 100. Sort the result by department_id. */
   SELECT first_name,
       last_name,
       department_id
FROM EMPLOYEES
WHERE department_id IN (30, 100)
ORDER BY department_id ASC;

/* Q14. Display employee names and salary for employees working in department 30 or 100, whose salary is outside the range 10000 to 15000. */
SELECT first_name,
       last_name,
       salary
FROM EMPLOYEES
WHERE department_id IN (30, 100)
AND (salary < 10000 OR salary > 15000);

/* Q15. Display employee names and hire_date for employees who were hired in the year 1987. */
SELECT first_name,
       last_name,
       hire_date
FROM EMPLOYEES
WHERE YEAR(hire_date) = 1987;

/* Q16. Display first_name of employees whose first_name contains both letters 'b' and 'c'.*/
SELECT first_name
FROM EMPLOYEES
WHERE first_name LIKE '%b%'
AND first_name LIKE '%c%';

/* Q17. Display last_name, job role and salary for employees who work as Programmer or Shipping Clerk, and whose salary is not equal to 4500, 10000 or 15000 */
SELECT last_name,
       job_id,
       salary
FROM EMPLOYEES
WHERE job_id IN ('IT_PROG', 'SH_CLERK')
AND salary NOT IN (4500, 10000, 15000);

/* Q18. Display last_name of employees whose last_name contains exactly 6 characters. */
SELECT last_name
FROM EMPLOYEES
WHERE LENGTH(last_name) = 6;

/* Q19. Display last_name of employees having 'e' as the third character in their last_name.*/
SELECT last_name
FROM EMPLOYEES
WHERE SUBSTRING(last_name, 3, 1) = 'e';

/* Q20. Display all different job roles/designations available in the EMPLOYEES table. */
SELECT DISTINCT job_id
FROM EMPLOYEES;

/* Q21. Display employee details for employees whose last_name is BLAKE, SCOTT, KING or FORD.*/
SELECT *
FROM EMPLOYEES
WHERE last_name IN ('BLAKE', 'SCOTT', 'KING', 'FORD');