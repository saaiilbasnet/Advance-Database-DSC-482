-- CREATE OR REPLACE FUNCTION
-- 	calculate_bonus(salary NUMERIC)
-- RETURNS NUMERIC
-- LANGUAGE plpgsql
-- AS $$
-- BEGIN
-- 	RETURN salary * 0.10;
-- END;
-- $$;

SELECT calculate_bonus(5000);