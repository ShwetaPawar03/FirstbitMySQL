use shweta

/*Q1. Insert all employee records into EMPLOYEES table. */

INSERT INTO EMPLOYEESS12
(EMPLOYEE_ID, FIRST_NAME, LAST_NAME, JOB_ID, SALARY, MANAGER_ID, DEPARTMENT_ID)
VALUES
(100, 'Steven', 'King', 1, 24000, 200, 10),
(101, 'Neena', 'Kochhar', 2, 17000, 200, 10),
(102, 'Lex', 'De Haan', 2, 17000, 200, 10),
(103, 'Alexander', 'Hunold', 3, 9000, 103, 60),
(104, 'Bruce', 'Ernst', 3, 6000, 103, 60),
(105, 'David', 'Austin', 3, 4800, 103, 60),
(106, 'Valli', 'Pataballa', 3, 4800, 103, 60),
(107, 'Diana', 'Lorentz', 3, 4200, 114, 30),
(108, 'Nancy', 'Greenberg', 4, 12000, 145, 80),
(109, 'Daniel', 'Faviet', 4, 9000, 145, 80);

/*Q2. Insert at least 3 department records using a single INSERT statement. */

INSERT INTO DEPARTMENTS
(DEPARTMENT_ID, DEPARTMENT_NAME, MANAGER_ID, LOCATION_ID)
VALUES
(90, 'Finance', 200, 1700),
(91, 'HR', 201, 1800),
(92, 'Testing', 103, 1400);

/*Q3. Insert a new job record ensuring duplicate JOB_ID is not allowed. */

INSERT INTO JOBS
(JOB_ID, JOB_TITLE, MIN_SALARY, MAX_SALARY)
SELECT 5, 'Software Developer', 5000, 15000
WHERE NOT EXISTS
(
    SELECT 1
    FROM JOBS
    WHERE JOB_ID = 5
);

/*Q4. Increase the salary of each employee by 10%. */
UPDATE EMPLOYEES
SET SALARY = SALARY + (SALARY * 10 / 100);

/*Q5. Set EMAIL = 'not available' where department_id is 80 and commission_pct is less than 0.20. */
UPDATE EMPLOYEES
SET EMAIL = 'not available'
WHERE DEPARTMENT_ID = 80
AND COMMISSION_PCT < 0.20;

/*Q6. Set EMAIL = 'not available' for employees belonging to the Purchasing department.*/

UPDATE EMPLOYEES
SET EMAIL = 'not available'
WHERE DEPARTMENT_ID =
(
    SELECT DEPARTMENT_ID
    FROM DEPARTMENTS
    WHERE DEPARTMENT_NAME = 'Purchasing'
);

/*Q7. Update EMAIL and COMMISSION_PCT for all employees. */
UPDATE EMPLOYEES
SET EMAIL = 'not available',
    COMMISSION_PCT = 0.10;

/*Q8. Increase salary by 2000 for employees working in department_id = 60. */
UPDATE EMPLOYEES
SET SALARY = SALARY + 2000
WHERE DEPARTMENT_ID = 60;

/*Q9. Delete employees whose salary is less than 5000. */
DELETE FROM EMPLOYEES
WHERE SALARY < 5000;

/*Q10. Insert one new employee record with your own suitable details. */
INSERT INTO EMPLOYEES
(EMPLOYEE_ID, FIRST_NAME, LAST_NAME, JOB_ID, SALARY, MANAGER_ID, DEPARTMENT_ID)
VALUES
(110, 'Shweta', 'Pawar', 3, 8000, 103, 60);

/*Q11. Change manager_id to 300 for all employees in department_id = 80. */

UPDATE EMPLOYEES
SET MANAGER_ID = 300
WHERE DEPARTMENT_ID = 80;

/*Q12. Delete the department record where department_id = 20 and observe the error if employees exist in that department. */

DELETE FROM DEPARTMENTS
WHERE DEPARTMENT_ID = 20;