use Assignment

/*Q2)create countries table */
CREATE TABLE countries (
    country_id INT,
    country_name VARCHAR(50),
    region_id INT
);

DESC countries;

/*Q3)create job table with contraint */
CREATE TABLE jobs (
    job_id INT PRIMARY KEY,
    job_title VARCHAR(50) NOT NULL,
    min_salary DECIMAL(10,2),
    max_salary DECIMAL(10,2),
    CHECK (max_salary <= 25000)
);

/*Q4)create job history table */

CREATE TABLE job_history (
    employee_id INT,
    start_date DATE,
    end_date DATE,
    job_id INT,
    department_id INT
);

/*Q5)Add Unique constraint */
ALTER TABLE countries
ADD CONSTRAINT unique_country_id UNIQUE (country_id);

/*Q6)Create jobs_default Table with DEFAULT Values */

CREATE TABLE jobs_default (
    job_id INT,
    job_title VARCHAR(50) DEFAULT '',
    min_salary DECIMAL(10,2) DEFAULT 8000,
    max_salary DECIMAL(10,2) DEFAULT NULL
);

/*Q7) Create departments Table with Primary Key */
CREATE TABLE departments (
    department_id INT NOT NULL PRIMARY KEY,
    department_name VARCHAR(30) NOT NULL,
    location_id DECIMAL(4,0) NULL
);

/*Q8) Create employees Table with Foreign Key */
CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100),
    phone_number VARCHAR(20),
    hire_date DATE,
    job_id INT,
    salary DECIMAL(10,2),
    commission DECIMAL(10,2),
    department_id INT,
    FOREIGN KEY (department_id)
    REFERENCES departments(department_id)
);

/*Q9) Add CHECK Constraint Using ALTER TABLE */
ALTER TABLE employees
ADD CONSTRAINT chk_salary CHECK (salary > 0);



