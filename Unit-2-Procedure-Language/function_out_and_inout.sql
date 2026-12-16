-- OUT 

-- CREATE OR REPLACE FUNCTION
-- 	employee_count(OUT total BIGINT)
-- LANGUAGE plpgsql
-- AS $$
-- BEGIN
-- 	SELECT COUNT(*) INTO total
-- 	FROM employees;
-- END;
-- $$;

-- SELECT employee_count();

-- INOUT

CREATE OR REPLACE FUNCTION
	double_number(INOUT num INTEGER)
LANGUAGE plpgsql
AS $$
BEGIN
	num := num * 2;
END;
$$;

SELECT double_number(5);
