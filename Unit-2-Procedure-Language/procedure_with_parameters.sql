CREATE OR REPLACE PROCEDURE
	update_salary(
		IN e_id INTEGER,
		IN new_salary NUMERIC
	)
LANGUAGE plpgsql
AS $$
BEGIN
	UPDATE employees 
	SET salary = new_salary
	WHERE emp_id = e_id;
END;
$$;