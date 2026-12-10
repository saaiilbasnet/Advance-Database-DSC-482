DO $$
DECLARE
	salary INTEGER := -5000;
	num1 INTEGER := 100;
BEGIN
	IF salary < 0 THEN
		RAISE EXCEPTION 'Salary cannot be negative.';
	END IF;
	-- IF salary = -5000 THEN
	-- 	RAISE LOG 'Salary is -5000.';
	-- END IF;
END;
$$;