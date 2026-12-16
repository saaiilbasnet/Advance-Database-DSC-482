CREATE OR REPLACE FUNCTION
	high_salary_employees()
RETURNS SETOF employees
LANGUAGE plpgsql
AS $$
BEGIN
	RETURN QUERY 
	SELECT * FROM employees
	WHERE salary >= 50000;
END;
$$;

SELECT * FROM high_salary_employees();