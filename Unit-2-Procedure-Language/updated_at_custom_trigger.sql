-- VALIDATE salary

CREATE OR REPLACE FUNCTION
	entry_updated_time()
RETURNS TRIGGER
LANGUAGE plpgsql
AS $$
BEGIN
    NEW."updatedat" = CURRENT_TIMESTAMP;
    RETURN NEW;
END;
$$;

-- CREATE A TRIGEGR

CREATE TRIGGER trg_entry_updatedat
BEFORE UPDATE
ON employees
FOR EACH ROW
EXECUTE FUNCTION entry_updated_time();

-- Test the trigger
UPDATE employees
SET salary = 5000
WHERE emp_id = 1;