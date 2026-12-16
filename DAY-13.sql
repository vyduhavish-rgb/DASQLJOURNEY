use da9;
show tables;
drop table departments;
CREATE TABLE Employees (
    emp_id INT PRIMARY KEY,
    name VARCHAR(100),
    department_id INT,
    salary DECIMAL(10,2)
);
CREATE TABLE Departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(100)
);
 
CREATE TABLE Projects (
    project_id INT PRIMARY KEY,
    project_name VARCHAR(100),
    emp_id INT
);
 
INSERT INTO Departments (department_id, department_name) VALUES
(1, 'Human Resources'), (2, 'Engineering'), (3, 'Marketing'), (4, 'Finance'), (5, 'Operations'),(6,'HR');
 
INSERT INTO Employees (emp_id, name, department_id, salary) VALUES
(101, 'Arjun', 1, 50000), (102, 'Bhavana', 2, 65000), (103, 'Charan', 2, 72000),
(104, 'Divya', 3, 45000), (105, 'Eswar', NULL, 40000), (106, 'Farhan', 4, 55000),
(107, 'Gowri', 2, 62000), (108, 'Harish', 5, 48000), (109, 'Ishita', NULL, 53000),
(110, 'Jagan', 3, 60000);
 
INSERT INTO Projects (project_id, project_name, emp_id) VALUES
(201, 'Website Redesign', 102), (202, 'Mobile Banking App', 103), (203, 'Marketing Campaign', 104),
(204, 'Payroll System', 106), (205, 'Backend Optimization', 107), (206, 'Cloud Migration', 102),
(207, 'Customer Analytics', 110), (208, 'Inventory System', NULL);

select*from employees;
select*from departments;
select*from projects;


-- get all employees with their departments even(if No Department).
select e.emp_id,e.name,d.department_name
from employees e
left join departments d
on e.department_id=d.department_id;
-- get all projects with employees --
select emp_id,project_id,project.name
from project_id p
left join projects p
on project_id=p.project_id;


-- get the employees doesn't haveno department --
select e.emp_id,e.name,d.department_name 
from employees e
left join departments d
on e.department_id=d.department_id
where d.department_name is null;

-- get the department with no employees --
select e
from department
left join departments 
 

-- get the projects with no employees project name --
select
from project p
left join employees e











select d.department_name,count(s.salary)as total_salary
from department d
left join employees e 
on department_id=d.department_id
group by department_name


-- select from employees with no projects -- 
select e.emp_id,e.name,p.project_name
from employees e
left join projects p
on e.emp_id=p.emp_id
where project_name is null;
