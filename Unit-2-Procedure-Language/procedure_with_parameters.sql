-- CREATE OR REPLACE PROCEDURE
-- 	update_salary(
-- 		IN e_id INTEGER,
-- 		IN new_salary NUMERIC
-- 	)
-- LANGUAGE plpgsql
-- AS $$
-- BEGIN
-- 	UPDATE employees 
-- 	SET salary = new_salary
-- 	WHERE emp_id = e_id;
-- END;
-- $$;

-- CREATE OR REPLACE PROCEDURE
-- 	count_employees(OUT total BIGINT)
-- LANGUAGE plpgsql
-- AS $$
-- BEGIN
-- 	SELECT COUNT(*) INTO total
-- 	FROM employees;
-- END;
-- $$;

CREATE OR REPLACE PROCEDURE
	double_value(INOUT num INTEGER)
LANGUAGE plpgsql
AS $$
BEGIN
	num := num * 2;
END;
$$;
