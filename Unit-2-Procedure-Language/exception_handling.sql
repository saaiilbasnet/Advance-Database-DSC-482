DO $$
DECLARE
	result INTEGER;
BEGIN
	result := 10 / 0;
EXCEPTION
	WHEN division_by_zero THEN
		RAISE NOTICE 'Cannot divide by zero!';
END;
$$;