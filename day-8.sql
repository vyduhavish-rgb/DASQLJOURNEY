use da9;
CREATE TABLE Employees (
   id INT,
   name VARCHAR(100),
   department VARCHAR(100),
   salary INT,
   isactive BOOLEAN
);
Insert Into employees values
(1, 'Rahul Sharma', 'IT', 50000, TRUE),
(2, 'Priya Reddy', 'HR', 30000, TRUE),
(3, 'Amit Kumar', 'Finance', 45000, FALSE),
(4, 'Sneha Patel', 'IT', 35000, TRUE),
(5, 'Vikram Singh', 'Finance', 28000, TRUE),
(6, 'Anjali Mehta', 'HR', 32000, FALSE),
(7, 'Kiran Rao', 'IT', 60000, TRUE),
(8, 'Pooja Verma', 'Marketing', 27000, TRUE);
select*from employees;

select*from employees where department='it' and salary>40000;
select*from employees where department='hr' or salary<35000;
select*from employees where not department='hr';

-- update
set sql_safe_updates=0;
update employees set salary=salary+2000 where department='it' and salary<60000 and isactive=true;
update employees set salary=salary-(salary*0.10) where department='finance' or  isactive=false;
update employees set isactive=false where not department='it';

-- delete
delete from employeees where  department='hr' and isactive=false;
delete from employees where department='finance' or salary<35000;
delete from employees where not department='it';


CREATE TABLE Projects (
 id INT,
 name VARCHAR(100),
 assignedto VARCHAR(100),
 start DATE,
 end DATE
 );

INSERT INTO Projects VALUES
 (1, 'Website Revamp', 'Alice', '2024-01-15', '2024-03-01'),
 (2, 'Mobile App', 'Bob', '2024-02-01', NULL),
 (3, 'Data Migration', NULL, NULL, NULL),
 (4, 'SEO Optimization', 'Eve', '2024-03-10', '2024-04-20'),
 (5, 'Cloud Migration', NULL, '2024-03-15', NULL),
 (6, 'ERP Development', 'John', '2024-04-01', NULL),
 (7, 'CRM Upgrade', NULL, NULL, NULL),
 (8, 'Inventory System', 'David', '2024-05-10', '2024-06-25'),
 (9, 'Online Portal', 'Sophia', '2024-06-15', NULL),
 (10, 'Security Audit', NULL, '2024-07-01', NULL),
 (11, 'AI Chatbot', 'James', NULL, NULL),
 (12, 'Payroll System', 'Emma', '2024-08-01', '2024-09-10'),
 (13, 'Hospital Management', NULL, NULL, NULL),
 (14, 'Student Portal', 'Michael', '2024-09-05', NULL),
 (15, 'Banking Application', NULL, '2024-10-01', NULL);
 select*from projects;

select*from projects where assignedto is null; 
select*from projects where  start is null;
select*from projects where end is not null;
select*from projects where assignedto is not null; 

update projects set assignedto='frank' where assignedto is null;
update projects set start='2026-11-27' where st=null;
update projects set end='completed' where end=null;



CREATE TABLE Orders (
 id INT,
 customer_name VARCHAR(100),
 order_date DATE,
 total_amount DECIMAL(10,2)
 );

INSERT INTO Orders VALUES
 (1, 'Alice', '2024-03-01', 1500.00),
 (2, 'Bob', '2024-03-05', 450.00),
 (3, 'Charlie', '2024-03-10', 2500.00),
 (4, 'Diana', '2024-03-15', 800.00),
 (5, 'Eve', '2024-03-20', 1200.00),
 (6, 'Frank', '2024-03-25', 3000.00),
 (7, 'Grace', '2024-04-02', 1800.00),
 (8, 'Henry', '2024-04-08', 950.00),
 (9, 'Ivy', '2024-04-12', 2750.00),
 (10, 'Jack', '2024-04-18', 650.00),
 (11, 'Kevin', '2024-04-22', 4200.00),
 (12, 'Lily', '2024-05-01', 1350.00),
 (13, 'Michael', '2024-05-08', 5000.00),
 (14, 'Nancy', '2024-05-15', 2250.00),
 (15, 'Oliver', '2024-05-25', 900.00);

SELECT*FROM ORDERS;

select*from orders where order_date between '2024-03-03' and  '2024-03-10';
select*from orders where order_date between '2024-04-01' and  '2024-04-30';
select*from orders where total_amount between '500' and  '1500';
update orders set total_amount=total_amount+1000 where order_date between '2024-03-04' and '2024-03-10';
update  orders set total_amount=total_amount-200 where total_amount between 1000 and 2000;
update orders set total_amount=total_amount*1.10 where total_amount between 2500 and 5000; 
delete from orders where order_date between '2024-03-10' and '2024-03-20';
delete from orders where total_amount between 2500 and 5000;




CREATE TABLE Emp (
 id INT,
 name VARCHAR(100),
 dept VARCHAR(20),
 salary INT
 );


INSERT INTO Emp VALUES
 (1, 'Rahul', 'IT', 50000),
 (2, 'Ramesh', 'HR', 35000),
 (3, 'Karan', 'Finance', 45000),
 (4, 'Mahesh', 'Marketing', 40000),
 (5, 'Suresh', 'IT', 55000),
 (6, 'Arjun', 'Sales', 38000),
 (7, 'Manish', 'Admin', 42000),
 (8, 'Ganesh', 'Finance', 47000),
 (9, 'Naresh', 'HR', 39000),
 (10, 'Rohan', 'IT', 52000),
 (11, 'Mohan', 'Sales', 41000),
 (12, 'Kishan', 'Marketing', 43000),
 (13, 'Dinesh', 'Admin', 46000),
 (14, 'Rajesh', 'Finance', 51000),
 (15, 'Kiran', 'IT', 48000);

select*from emp;

select*from emp where dept in ('it','finance');
select*from emp where dept in ('hr','sales');
select*from emp where salary in (35000,42000,60000);
update emp set salary=salary+2000 where dept in('hr','marketing');
update emp set salary=salary+5000 where salary in (35000,39000,43000);
update emp set salary=salary=1500 where dept in ('sales','admin departments');
delete from emp where dept in ('finance','marketing department');
delete from emp where dept in ('hr');
delete from emp where salary in (35000,39000,43000);