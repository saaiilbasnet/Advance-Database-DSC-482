DO $$
DECLARE
	marks INTEGER := 75;

BEGIN
	IF marks >= 80 THEN
		RAISE NOTICE 'Distinction';
	ELSIF marks >=60 THEN
		RAISE NOTICE 'First Division';
	ELSE
		RAISE NOTICE 'Other';
	END IF;
END;
$$;