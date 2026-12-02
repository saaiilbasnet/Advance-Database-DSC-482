-- Syntax for Common Table Expression

/*
WITH cte_name AS (
    SELECT column1, column2 FROM table_name WHERE condition
) SELECT * FROM cte_name;
*/

    -- Example for common table expression
    WITH high_salary_employees AS (
        SELECT * FROM employees WHERE salary > 50000
    )
    SELECT name, salary FROM high_salary_employees