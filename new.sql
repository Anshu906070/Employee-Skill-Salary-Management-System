
CREATE DATABASE EmployeeManagement;
USE EmployeeManagement;

CREATE TABLE Department (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(50)
);

CREATE TABLE Employee (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(50),
    age INT,
    dept_id INT,
    salary DECIMAL(10,2),
    FOREIGN KEY (dept_id) REFERENCES Department(dept_id)
);

CREATE TABLE Skills (
    skill_id INT PRIMARY KEY,
    skill_name VARCHAR(50)
);

CREATE TABLE EmployeeSkills (
    emp_id INT,
    skill_id INT,
    PRIMARY KEY (emp_id, skill_id),
    FOREIGN KEY (emp_id) REFERENCES Employee(emp_id),
    FOREIGN KEY (skill_id) REFERENCES Skills(skill_id)
);

INSERT INTO Department VALUES
(1, 'Engineering'), (2, 'HR'), (3, 'Finance');

INSERT INTO Employee VALUES
(101, 'Anshu Kumar', 22, 1, 60000),
(102, 'Riya Sharma', 24, 2, 45000),
(103, 'Arjun Patel', 28, 1, 75000),
(104, 'Simran Gupta', 30, 3, 90000);

INSERT INTO Skills VALUES
(1, 'Java'), (2, 'SQL'), (3, 'HTML'), (4, 'JavaScript');

INSERT INTO EmployeeSkills VALUES
(101, 1), (101, 2),
(102, 3),
(103, 1), (103, 4),
(104, 2);

SELECT emp_name, dept_name, salary 
FROM Employee
JOIN Department USING(dept_id);


SELECT e.emp_name
FROM Employee e
JOIN EmployeeSkills es ON e.emp_id = es.emp_id
JOIN Skills s ON es.skill_id = s.skill_id
WHERE s.skill_name = 'SQL';


SELECT emp_name, salary
FROM Employee
ORDER BY salary DESC
LIMIT 1;


SELECT d.dept_name, AVG(e.salary) AS avg_salary
FROM Employee e
JOIN Department d ON e.dept_id = d.dept_id
GROUP BY d.dept_name;


CREATE VIEW EmployeeSkillView AS
SELECT e.emp_name, s.skill_name
FROM Employee e
JOIN EmployeeSkills es ON e.emp_id = es.emp_id
JOIN Skills s ON es.skill_id = s.skill_id;
