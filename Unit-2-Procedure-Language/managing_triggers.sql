-- Disable a Trigger

ALTER TABLE employees DISABLE TRIGGER trg_salary_check;

-- Enable a Trigger

ALTER TABLE employees ENABLE TRIGGER trg_salary_check;

-- Delete a Trigger

DROP TRIGGER trg_salary_check ON employees;