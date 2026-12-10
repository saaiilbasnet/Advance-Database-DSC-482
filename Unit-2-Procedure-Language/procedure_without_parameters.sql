--General example for creating procedure
CREATE OR REPLACE PROCEDURE
	display_message()
LANGUAGE plpgsql
AS $$
BEGIN
	RAISE NOTICE 'Welcome to PostgreSQL';
END;
$$;
