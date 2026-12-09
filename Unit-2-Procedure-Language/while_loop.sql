DO $$
DECLARE
	i INTEGER := 1;
BEGIN
	WHILE i<= 5 
	LOOP
		RAISE NOTICE '%', i;
		i := i + 1; 
	END LOOP;
END;
$$;