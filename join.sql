-- SELECT e.emp_name, e.salary, s.grade FROM employees e JOIN salarygrades s ON e.salary BETWEEN s.min_salary AND s.max_salary;
-- SELECT e.emp_name, d.dept_name, l.city FROM Employees e LEFT JOIN Departments d ON e.dept_id = d.dept_id LEFT JOIN Locations l ON d.location_id = l.location_id;
SELECT e.emp_name, e.salary, d.dept_name FROM Employees e INNER JOIN (
SELECT dept_id, dept_name FROM Departments
)
d ON e.dept_id = d.dept_id WHERE e.salary > 50000;