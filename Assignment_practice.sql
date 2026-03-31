-- Drop the table if it already exists
DROP TABLE IF EXISTS employees;
--Create the employees table
CREATE TABLE employees (
		employee_id SERIAL PRIMARY KEY,
		FIRST_NAME VARCHAR(50) NOT NULL,
		LAST_NAME VARCHAR(50) NOT NULL,
		DEPARTMENT VARCHAR(50),
		SALARY DECIMAL(10, 2) CHECK (SALARY > 0),
		JOINING_DATE DATE NOT NULL,
		AGE INT CHECK (AGE >= 18)
);

--Insert data into employees table
INSERT INTO employees (first_name, last_name, department, salary, joining_date, age)
VALUES('Amit', 'Sharma', 'IT', 60000.00, '2022-05-01', 29),
	('Neha', 'Patel', 'HR', 55000.00, '2021-08-15', 32),
	('Ravi', 'Kumar', 'Finance', 70000.00, '2020-03-10', 35),
	('Anjali', 'Verma', 'IT', 65000.00, '2019-11-22', 28),
	('Suresh', 'Reddy', 'Operations', 50000.00, '2023-01-10', 26);

SELECT *FROM employees ORDER BY EMPLOYEE_ID 

--1) Retriving the first_name and Department column
SELECT first_name,department FROM employees

--2)update salary of employee in it increse by 10%
UPDATE employees
SET salary=salary+(salary/10)
WHERE department='IT'

--3) Delete emplyee older thn 34
DELETE FROM employees
WHERE age>=34;

--4) add new column email in employees table
ALTER TABLE employees
ADD COLUMN employee_email VARCHAR(100)

--5) Change the column name employee_email to email
ALTER TABLE employees
RENAME COLUMN employee_email TO email

TRUNCATE TABLE employees RESTART IDENTITY

ALTER TABLE EMPLOYEES
DROP COLUMN employee_email

-- 6) Add values to the newly added column email

--Method 1(begginer)
UPDATE employees
SET email='Amit123@gmail.com'
WHERE first_name='Amit';

UPDATE employees
SET email='Nehapatel34@gmail.com'
WHERE first_name='Neha';

UPDATE employees
SET email='ravikumar57@gmail.com'
WHERE first_name='Ravi';

UPDATE employees
SET email='Anjaliverma87@gmail.com'
WHERE first_name='Anjali';

UPDATE employees
SET email='Sureshreddy987@gmail.com'
WHERE first_name='Suresh';

--Method 2 (intermediate)
UPDATE employees
SET email = CASE
    WHEN first_name = 'Amit' THEN 'Amit123@gmail.com'
    WHEN first_name = 'Neha' THEN 'Nehapatel34@gmail.com'
    WHEN first_name = 'Ravi' THEN 'ravikumar57@gmail.com'
    WHEN first_name = 'Anjali' THEN 'Anjaliverma87@gmail.com'
    WHEN first_name = 'Suresh' THEN 'Sureshreddy987@gmail.com'
END;

--Method 3 (ADVANCE)
UPDATE employees
SET email=first_name || last_name ||'@gmail.com';

--7) retrive the name of the employee who join after january 1,2021
SELECT first_name 
FROM employees 
WHERE joining_date > '2021-01-01';

--8)Change the datatype of the salary column to integer
ALTER TABLE employees 
ALTER COLUMN salary TYPE INTEGER;

--9) List all employees with their age and salary in decending orderof the salary
SELECT age,salary FROM employees ORDER BY salary DESC

--10) Insert new employee with details: 'Raj','Singh','Marketing',60000,'2023-09-13',30,'Rajsingh57@gmail.com'
INSERT INTO employees(first_name,last_name,department,salary,joining_date,age,email)
VALUES('Raj','Singh','Marketing',60000,'2023-09-13',30,'Rajsingh57@gmail.com');

--11) Update the age of each emplyee by 1 year
UPDATE employees
SET age=age+1
 