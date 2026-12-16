DROP DATABASE DA9;
CREATE DATABASE DA9;
USE DA9;
CREATE TABLE EMPLOYEES(
EMP_ID INT PRIMARY KEY,
EMP_NAME VARCHAR(50),
SALARY DECIMAL(10,2));
START TRANSACTION;
INSERT INTO EMPLOYEES VALUES (101,'RAHUL',45000),(102,'PRIYA',50000);
COMMIT;
SELECT*FROM EMPLOYEES;
-- rollback--
START TRANSACTION;
DELETE FROM EMPLOYEES WHERE EMP_ID=102;
SELECT*FROM EMPLOYEES;
ROLLBACK;
INSERT INTO EMPLOYEES VALUES(103,'MANI',4000);
SELECT*FROM EMPLOYEES;
SET SQL_SAFE_UPDATES=0;
UPDATE EMPLOYEES SET SALARY=80000 WHERE EMP_ID=101;
SAVEPOINT SP1;
DELETE FROM EMPLOYEES WHERE EMP_ID=102;
SELECT*FROM EMPLOYEES;
ROLLBACK TO SP1;


SELECT*FROM EMPLOYEES; 






DROP TABLE EMPLOYEES;
CREATE TABLE departments (
	dept_id INT PRIMARY KEY AUTO_INCREMENT,
	dept_name VARCHAR(50),
	location VARCHAR(50)
);
 
CREATE TABLE employees (
	emp_id INT PRIMARY KEY AUTO_INCREMENT,
	emp_name VARCHAR(100),
	dept_id INT,
	designation VARCHAR(50),
	salary DECIMAL(10,2),
	join_date DATE,
	FOREIGN KEY (dept_id) REFERENCES departments(dept_id)
);

INSERT INTO departments (dept_name, location) VALUES
('IT','Hyderabad'), ('HR','Bangalore'), ('Finance','Chennai'), ('Sales','Mumbai');
 
INSERT INTO employees (emp_name, dept_id, designation, salary, join_date) VALUES
('Rahul',1,'Software Engineer',55000,'2021-06-15'),
('Anita',2,'HR Executive',38000,'2020-03-21'),
('Suresh',4,'Sales Manager',52000,'2019-08-10'),
('Priya',1,'Team Lead',65000,'2022-01-05'),
('Kiran',3,'Finance Analyst',48000,'2018-12-11'),
('Deepika',2,'HR Manager',60000,'2019-10-19');
select*from departments;
select*from employees;
create view vw_employee_department 

Select*e.emp_id,emp_name,e.designation,d.dept_name,d.location
from employees e
join departments d
on e.dept_id=d.dept_id;

select*from view vw_employee_department
create view vw_department_salary_summary as 
select.dept_name,
count(e.emp_id)as total_employees,
avg(e.salary)as average_salary,
from employees e
join departments d on e.dept_id=d.dept_id
group by d.dept_name;


select*from vw_department_salary_summary;

create view vw_employee_annual_salary as
select emp_name , salary as monthly_salary,salary*12 as annual_salary from employees;
select*from vw_employee_annual_salary;

create view vw_high_paying_departments as
select dept_name,average_salary from vw_department_salary_summary
where average_salary>50000;

select*from high_paying_departments;
select*from employees;

create view vw_it_employees as select emp_id,emp_name,designation,salary,dept_id
from employees where dept_id=1;


select*from it_employees;

alter view vw_employee_department as
select e.emp_id,emp_name,dept_name
from employees e
join departments d on e.dept_id=d.dept_id;

select*from vw_employee_department;


select*from employees where emp_id=eid;
DELIMETER //

create procrdure getup (departbydepartmentid(IN DEPT INT)
begin
select*fromemployees where dept_id
get*employee_id



