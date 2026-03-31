SQL Assignment – Employee Table Operations
📌 Overview

This assignment demonstrates basic SQL operations performed on an employees table, including table creation, data manipulation, and schema modification.

🧱 Table Schema
CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    department VARCHAR(50),
    salary DECIMAL(10, 2) CHECK (salary > 0),
    joining_date DATE NOT NULL,
    age INT CHECK (age >= 18)
);
📥 Sample Data
INSERT INTO employees (first_name, last_name, department, salary, joining_date, age)
VALUES
('Amit', 'Sharma', 'IT', 60000.00, '2022-05-01', 29),
('Neha', 'Patel', 'HR', 55000.00, '2021-08-15', 32),
('Ravi', 'Kumar', 'Finance', 70000.00, '2020-03-10', 35),
('Anjali', 'Verma', 'IT', 65000.00, '2019-11-22', 28),
('Suresh', 'Reddy', 'Operations', 50000.00, '2023-01-10', 26);
⚙️ Tasks Performed
Retrieved specific columns (first_name, department)
Updated salary of IT employees by 10%
Deleted employees older than 34
Added a new column email
Renamed column employee_email to email
Updated email values using:
Individual updates
CASE statement
Concatenation method
Retrieved employees who joined after January 1, 2021
Changed salary data type from DECIMAL to INTEGER
Sorted employees by salary (descending)
Inserted a new employee record
Incremented age of all employees by 1
🧠 Key Learnings
Difference between INSERT and UPDATE
Use of WHERE for filtering data
Table modification using ALTER TABLE
Using CASE for conditional updates
Importance of constraints (NOT NULL, CHECK)
Basic data manipulation and querying
