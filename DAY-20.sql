USE DA9;
CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    employee_name VARCHAR(100),
    email VARCHAR(100),
    department VARCHAR(50),
    city VARCHAR(50),
    salary DECIMAL(10,2)
);
INSERT INTO employees VALUES
(101, 'Rahul', 'rahul@gmail.com', 'Java', 'Hyderabad', 50000),
(102, 'Priya', 'priya@gmail.com', 'Python', 'Vizag', 60000),
(103, 'Kiran', 'kiran@gmail.com', 'Java', 'Hyderabad', 45000),
(104, 'Sneha', 'sneha@gmail.com', 'Testing', 'Bangalore', 55000),
(105, 'Arjun', 'arjun@gmail.com', 'Java', 'Chennai', 70000),
(106, 'Divya', 'divya@gmail.com', 'Python', 'Hyderabad', 65000),
(107, 'Manoj', 'manoj@gmail.com', 'Testing', 'Vizag', 40000),
(108, 'Anjali', 'anjali@gmail.com', 'Java', 'Bangalore', 75000),
(109, 'Ravi', 'ravi@gmail.com', 'Python', 'Chennai', 52000),
(110, 'Suresh', 'suresh@gmail.com', 'Testing', 'Hyderabad', 48000);

DROP TABLE EMPLOYEES

SELECT*FROM EMPLOYEES;

CREATE INDEX IDX_DEPARTMENNT
ON EMPLOYEES(DEPARTMENT);






SHOW INDEX FROM EMPLOYEES;
SELECT*FROM EMPLOYEES WHERE DEPARTMENT='JAVA';

CREATE UNIQUE INDEX IDX_EMAIL
ON EMPLOYEES(EMAIL);
SELECT*FROM EMPLOYEES WHERE EMAIAL='RAHUL@GMAIL.COM;

CREATE INDEX IDX_DEPT_CITY
ON EMPLOYYEES (DEPARTMENT,CITY);

SELECT*FROM EMPLOYEES 
WHERE DEPARTMENT
select*from employees 
where department='java' and city='hyderabad';

create index idx_salary
on employees (salary);

drop index idx_department on employees;








SELECT*FROM EMPLOYEES WHERE EMAIL='rahul@gmail.com;