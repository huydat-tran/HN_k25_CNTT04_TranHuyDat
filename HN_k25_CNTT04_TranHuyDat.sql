CREATE DATABASE KIEMTRA;

USE KIEMTRA;

CREATE TABLE Department (
	dept_id INT AUTO_INCREMENT PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100)
);

CREATE TABLE Employee (
	emp_id INT AUTO_INCREMENT PRIMARY KEY,
    emp_name VARCHAR(100) NOT NULL,
    gender TINYINT(1) DEFAULT 1,
    birth_date DATE,
    salary DECIMAL(10,2) check(salary > 0),
    dept_id INT,
    
    FOREIGN KEY(dept_id) REFERENCES Department(dept_id) ON UPDATE CASCADE
);

CREATE TABLE Project (
	project_id INT AUTO_INCREMENT PRIMARY KEY,
    project_name VARCHAR(150) NOT NULL,
    emp_id INT,
    start_date DATE DEFAULT(CURRENT_DATE),
    end_date DATE,
    
    FOREIGN KEY(emp_id) REFERENCES Employee(emp_id)
);

ALTER TABLE EMPLOYEE
ADD COLUMN email VARCHAR(100) Unique;

ALTER TABLE PROJECT
MODIFY COLUMN project_name VARCHAR(200);

ALTER TABLE Project 
ADD CONSTRAINT chk_valid_date CHECK (end_date >= start_date);

INSERT INTO Department (dept_id, dept_name, location) VALUES
(1, 'IT', 'Ha Noi'),
(2, 'HR', 'HCM'),
(3, 'Marketing', 'Da Nang');

INSERT INTO Employee (emp_id, emp_name, gender, birth_date, salary, dept_id, email) VALUES
(1, 'Nguyen Van A', 1, '1990-01-15', 1500, 1, 'a@gmail.com'),
(2, 'Tran Thi B', 0, '1995-05-20', 1200, 1, 'b@gmail.com'),
(3, 'Le Minh C', 1, '1988-10-10', 2000, 2, 'c@gmail.com'),
(4, 'Pham Thi D', 0, '1992-12-05', 1800, 3, 'd@gmail.com');

INSERT INTO Project (project_id, project_name, emp_id, start_date, end_date) VALUES
(101, 'Website Redesign', 1, '2024-01-01', '2024-06-01'),
(102, 'Recruitment System', 3, '2024-02-01', '2024-08-01'),
(103, 'Marketing Campaign', 4, '2024-03-01', NULL);

UPDATE Employee 
SET salary = salary + 200
WHERE dept_id = 1;

UPDATE Project
SET end_date =  '2024-12-31'
WHERE end_date IS NULL;

DELETE FROM Project 
WHERE start_date < '2024-02-01';

SELECT emp_name, email,
	CASE 
		WHEN gender ='1' THEN 'Nam'
        ELSE 'Nữ'
	END 
FROM Employee;

SELECT 
	UPPER(emp_name) AS employee_name_caps,
    YEAR(NOW()) - YEAR(birth_date) 'age'
FROM Employee;

SELECT d.dept_name, e.emp_name, e.salary
FROM Department d
JOIN Employee e ON d.dept_id = e.dept_id;

SELECT * 
FROM Employee 
Order by salary DESC
LIMIT 2;

SELECT d.dept_id, d.dept_name, COUNT(e.emp_name) AS total_employee
FROM Department d
JOIN Employee e ON d.dept_id = e.dept_id
GROUP BY d.dept_id, d.dept_name
HAVING COUNT(e.emp_name) >= 2;

SELECT * 
FROM Employee 
WHERE salary > (SELECT AVG(salary) FROM Employee);

SELECT * 
FROM Employee e
WHERE EXISTS(
	SELECT 1
    FROM Project p
    WHERE e.emp_id = p.emp_id
);

SELECT *
FROM Employee e1
WHERE salary = (
	SELECT MAX(e2.salary)
    FROM Employee e2
    WHERE e2.dept_id = e1.dept_id
);
