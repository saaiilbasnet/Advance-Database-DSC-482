DO $$
DECLARE
	e_name TEXT;
	e_salary NUMERIC;
BEGIN
	SELECT emp_name, salary INTO e_name, e_salary FROM employees WHERE emp_id = 1;
	RAISE NOTICE '%, %',e_name, e_salary;
END;
$$;