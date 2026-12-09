-- Upserts 
/*
ON CONFLICT DO NOTHING
ON CONFLICT DO UPDATE
*/

/*
INSERT INTO table_name(column1, column2)
VALUES (value1, value2)
ON CONFLICT (column1) DO UPDATE SET column2 = EXCLUDED.column2;
*/

INSERT INTO Employees(emp_id, emp_name, salary)
VALUES (1, 'Ram', 85000)
ON CONFLICT (emp_id) DO UPDATE SET salary = EXCLUDED.salary;