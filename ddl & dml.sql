
-- 1. Create employee_details table
CREATE TABLE employee_details (
    emp_id INT,
    emp_name VARCHAR(50),
    department VARCHAR(50),
    salary DECIMAL(10,2),
    city VARCHAR(50),
    joining_date DATE
);

-- 2. Insert one employee record
INSERT INTO employee_details
VALUES (101, 'Rahul', 'IT', 60000, 'Bangalore', '2023-05-10');

-- 3. Insert five more employee records
INSERT INTO employee_details VALUES
(102, 'Priya', 'HR', 45000, 'Chennai', '2023-06-15'),
(103, 'Amit', 'Finance', 50000, 'Mumbai', '2023-07-20'),
(104, 'Sneha', 'Marketing', 48000, 'Pune', '2023-08-12'),
(105, 'Kiran', 'IT', 55000, 'Hyderabad', '2023-09-18'),
(106, 'Anjali', 'HR', 47000, 'Delhi', '2023-10-25');

-- 4. Display all records
SELECT * FROM employee_details;

-- 5. Display only emp_name, department, and salary
SELECT emp_name, department, salary
FROM employee_details;

-- 6. Update salary of employee whose emp_id = 101
UPDATE employee_details
SET salary = 65000
WHERE emp_id = 101;

-- 7. Increase salary of all employees by 5000
UPDATE employee_details
SET salary = salary + 5000;

-- 8. Change department of employee Rahul
UPDATE employee_details
SET department = 'Software Development'
WHERE emp_name = 'Rahul';

-- 9. Change city of employee Priya to Hyderabad
UPDATE employee_details
SET city = 'Hyderabad'
WHERE emp_name = 'Priya';

-- 10. Update joining date of employee whose emp_id = 105
UPDATE employee_details
SET joining_date = '2024-02-15'
WHERE emp_id = 105;

-- 11. Delete employee whose emp_id = 103
DELETE FROM employee_details
WHERE emp_id = 103;

-- 12. Delete all employees working in HR department
DELETE FROM employee_details
WHERE department = 'HR';

-- 13. Add a new column named email
ALTER TABLE employee_details
ADD email VARCHAR(100);

-- 14. Add mobile_number column
ALTER TABLE employee_details
ADD mobile_number VARCHAR(15);

-- Rename mobile_number to phone_number
ALTER TABLE employee_details
RENAME COLUMN mobile_number TO phone_number;

-- 15. Modify datatype of salary column
ALTER TABLE employee_details
MODIFY salary DECIMAL(12,2);

-- Remove email column
ALTER TABLE employee_details
DROP COLUMN email;

-- Display final table structure
DESC employee_details;

-- Display final data
SELECT * FROM employee_details;