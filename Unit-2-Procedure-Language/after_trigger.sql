-- Create a Salary Audit Table

-- CREATE TABLE salary_audit (
-- emp_id INTEGER,
-- old_salary NUMERIC,
-- new_salary NUMERIC,
-- changed_at TIMESTAMP
-- 	DEFAULT CURRENT_TIMESTAMP
-- )

-- Create the trigger function

CREATE OR REPLACE FUNCTION log_salary_change()
RETURNS TRIGGER
LANGUAGE plpgsql
AS $$
BEGIN
	INSERT INTO salary_audit
		(emp_id, old_salary, new_salary)
	VALUES
		(NEW.emp_id, OLD.salary, NEW.salary);
	RETURN NULL;
END;
$$;

-- Create the trigger

CREATE TRIGGER trg_salary_audit
AFTER UPDATE OF salary ON employees
FOR EACH ROW
WHEN (OLD.salary IS DISTINCT FROM NEW.salary)
EXECUTE FUNCTION log_salary_change();

-- Test the trigger
UPDATE employees SET salary = 85000
WHERE emp_id = 1;
SELECT * FROM salary_audit;