CREATE DATABASE IF NOT EXISTS join_practice;
USE join_practice;
CREATE TABLE departments (
department_id INT PRIMARY KEY,
department_name VARCHAR(50),
location VARCHAR(50)
);
CREATE TABLE employees (
employee_id INT PRIMARY KEY,
employee_name VARCHAR(50),
department_id INT,
salary DECIMAL(10,2),
manager_id INT,
FOREIGN KEY (department_id)
REFERENCES departments(department_id),
FOREIGN KEY (manager_id)
REFERENCES employees(employee_id)
);
INSERT INTO departments (department_id, department_name, location) VALUES
(10, 'IT', 'Noida'),
(20, 'HR', 'Delhi'),
(30, 'Sales', 'Noida'),
(40, 'Finance', 'Delhi'),
(50, 'Marketing', 'Gurugram');

INSERT INTO employees (employee_id, employee_name, department_id, salary, manager_id) VALUES
(101, 'Amit', 10, 65000, NULL),
(102, 'Neha', 10, 50000, 101),
(103, 'Ravi', 20, 45000, NULL),
(104, 'Priya', 20, 55000, 103),
(105, 'Karan', 30, 40000, NULL),
(106, 'Simran', NULL, 35000, 101),
(107, 'Anjali', 10, 65000, 101),
(108, 'Vikram', NULL, 42000, NULL);

select * from departments;
select * from employees;

select employee_name, department_name
from departments
inner join employees 
on departments.department_id = employees.department_id;


select employee_name, department_name
from employees
left join departments 
on employees.department_id = departments.department_id;


select department_name, employee_name
from departments
left join employees
on departments.department_id = employees.department_id;

select employee_name
from employees
left join departments
on employees.department_id = departments.department_id
where employees.department_id is null;

select department_name
from departments
left join employees
on departments.department_id = employees.department_id 
where employees.employee_id is null;

select employee_name, department_name, location
from employees
inner join departments
on employees.department_id = departments.department_id
where location = 'Noida';

select employee_name, department_name, salary
from employees
inner join departments
on employees.department_id = departments.department_id
where department_name = 'IT' and salary > 55000;

select employee_name, department_name, salary
from employees
inner join departments
on employees.department_id = departments.department_id
order by salary desc;

select employee_name, department_name
from employees
cross join departments;

select employee_name, department_name
from employees
left join departments
on employees.department_id = departments.department_id
UNION ALL
select employee_name, department_name
from employees
right join departments
on employees.department_id = departments.department_id
where employees.employee_id is null;

select department_name, count(employee_id) as total_employees
from departments
left join employees
on departments.department_id = employees.department_id
group by departments.department_id, department_name;

select department_name, ifnull(sum(salary), 0) as total_salary
from departments
left join employees
on departments.department_id = employees.department_id
group by departments.department_id, department_name;

select department_name, count(employee_id) as total_employees
from departments
inner join employees
on departments.department_id = employees.department_id
group by departments.department_id, department_name
having count(employee_id) >= 2;

select department_name, avg(salary) as avg_salary
from departments
inner join employees
on departments.department_id = employees.department_id
group by departments.department_id, department_name;

select employee_name, department_name, salary
from employees
inner join departments
on employees.department_id = departments.department_id
where (employees.department_id, salary) in ( select department_id, max(salary)
                                           from employees
                                           group by department_id);
                                           

select employee_name, department_name, salary
from employees e
inner join departments d 
on e.department_id = d.department_id
where e.salary>
(
     select avg(salary)
     from employees
     where department_id = 
e.department_id
); 

select e.employee_name, m.employee_name as manager_name
from employees e
left join employees m 
on e.manager_id = m.employee_id; 

select e1.employee_name as employee1,
	   e2.employee_name as employee2
from employees e1
inner join employees e2
on e1.department_id = e2.department_id
and e1.employee_id < e2.employee_id; 

select department_name, employee_name, salary
from departments
left join employees
on departments.department_id = employees.department_id and salary > 50000;

select m.employee_name as manager_name, count(e.employee_id) as total_employees
from employees m 
inner join employees e
on m.employee_id = e.manager_id
group by m.employee_id, m.employee_name
having count(e.employee_id) >=2;