CREATE OR REPLACE FUNCTION
	get_salary(e_id INTEGER)
RETURNS NUMERIC
LANGUAGE plpgsql
AS $$
DECLARE
	e_salary NUMERIC;
BEGIN
	SELECT salary INTO e_salary FROM employees
	WHERE emp_id = e_id;
	RETURN e_salary;
END;
$$;

SELECT get_salary(1);