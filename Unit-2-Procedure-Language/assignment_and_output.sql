DO $$
DECLARE
	a INTEGER := 10;
	b INTEGER := 20;
	result INTEGER;
BEGIN
	result := a + b;
	RAISE NOTICE 'Sum: %', result;
END;
$$;