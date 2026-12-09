DO $$
DECLARE
	a INTEGER := 10;
	b INTEGER := 20;
	sum INTEGER;
	diff INTEGER;
	prod INTEGER;
	div INTEGER;
BEGIN
	sum := a + b;
	RAISE NOTICE 'Sum: %', sum;
	diff := a - b;
	RAISE NOTICE 'Difference: %',diff;
	prod := a * b;
	RAISE NOTICE 'Difference: %',prod;
	div := a / b;
	RAISE NOTICE 'Difference: %',div;
END;
$$;