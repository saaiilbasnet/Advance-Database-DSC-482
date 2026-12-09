-- Materialized views (CREATE)
-- CREATE MATERIALIZED VIEW high_salary_employees_mv AS SELECT emp_id, emp_name, salary FROM Employees WHERE salary >= 50000;

-- Refreshing data of a materialized view
REFRESH MATERIALIZED VIEW view_name;