-- VALIDATE salary

-- CREATE OR REPLACE FUNCTION
-- 	validate_salary()
-- RETURNS TRIGGER
-- LANGUAGE plpgsql
-- AS $$
-- BEGIN
-- 	IF NEW.salary < 0 THEN
-- 		RAISE EXCEPTION
-- 			'Invalid salary!';
-- 	END IF;
-- 	RETURN NEW;
-- END;
-- $$;

-- CREATE A TRIGEGR

-- CREATE TRIGGER trg_salary_check
-- BEFORE INSERT OR UPDATE
-- ON employees
-- FOR EACH ROW
-- EXECUTE FUNCTION validate_salary();

-- Test the trigger
UPDATE employees
SET salary = -5000
WHERE emp_id = 1;