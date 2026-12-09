DO $$
DECLARE
	i INTEGER := 1;
BEGIN
	LOOP
		RAISE NOTICE 'i%', i;
		i := i + 1;
		EXIT WHEN i > 5;
	END LOOP;
END;
$$;