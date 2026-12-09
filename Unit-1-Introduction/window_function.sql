-- Window Function
-- SELECT emp_name, SUM(salary) OVER (PARTITION BY manager_id ORDER BY salary DESC) AS new_salary_column
-- FROM employees;

/*

AS stands for alias, which represent a new column_name for displaying output for window function
NOTE: if the alias is not set then the column will take the function's name as SUM() will create a sum column

*/

/* CREATE TABLE source_table(
id INT PRIMARY KEY,
name VARCHAR(50) NOT NULL,
age INT NOT NULL,
department VARCHAR(50) NOT NULL,
salary BIGINT NOT NULL
)
*/

/*
INSERT INTO source_table(id, name, age, department, salary) VALUES
(1, 'Andrew', 20, 'Finance', 50000),
(2, 'Brian', 22, 'Finance', 50000),
(3, 'Charles', 28, 'Finance', 20000),
(4, 'Daniel', 25, 'Sales', 30000),
(5, 'Ethan', 22, 'Sales', 20000)
*/

/*
SELECT name, age, department, salary, AVG(salary) OVER (
PARTITION BY department ORDER BY age DESC
)
AS avg_salary FROM source_table;
*/

SELECT name, department, salary, RANK() OVER(
PARTITION BY department ORDER BY salary DESC
) AS emp_rank
FROM source_table;
