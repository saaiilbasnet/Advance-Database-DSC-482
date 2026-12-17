-- Explicit Cursor Example

DO $$
DECLARE
	c CURSOR FOR SELECT emp_name FROM employees ORDER BY emp_id;
	r RECORD;
BEGIN
	OPEN c;
	LOOP
		FETCH c INTO r;
		EXIT WHEN NOT FOUND;
		RAISE NOTICE '%', r.emp_name;
	END LOOP;
END;
$$;