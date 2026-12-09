DO $$
DECLARE
	salary INTEGER := 50000;
	bonus CONSTANT INTEGER := 5000;
BEGIN
	RAISE NOTICE 'Total: %',salary + bonus;
END;
$$;