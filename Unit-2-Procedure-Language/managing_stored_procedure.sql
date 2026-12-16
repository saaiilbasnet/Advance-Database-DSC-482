CREATE OR REPLACE PROCEDURE update_salary(
INTEGER, NUMERIC
)
LANGUAGE plpgsql
AS $$
BEGIN
	UPDATE employees 
	SET salary = new_salary
	WHERE emp_id = e_id;
END;
$$;

-- DROP PROCEDURE 
-- 	update_salary(INTEGER, NUMERIC);
