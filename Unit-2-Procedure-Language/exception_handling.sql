DO $$
DECLARE
	result INTEGER;
BEGIN
	result := 10 / 0;
	INSERT INTO Employees(emp_id, emp_name, dept_id, manager_id, salary) VALUES(NULL, NULL, NULL, NULL, NULL);
EXCEPTION
	WHEN division_by_zero THEN
		RAISE NOTICE 'Cannot divide by zero!';
	WHEN not_null_violation THEN
		RAISE NOTICE 'Cannot insert null values!';
	WHEN unique_violation THEN
		RAISE NOTICE 'Cannot insert duplicate values!';
	WHEN foreign_key_violation THEN
		RAISE NOTICE 'Foreign key reference violated!';
	WHEN check_violation THEN
		RAISE NOTICE 'Error in check validations!
END;
$$;