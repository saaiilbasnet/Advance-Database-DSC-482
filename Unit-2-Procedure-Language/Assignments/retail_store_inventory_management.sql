/*
A retail store wants to automate inventory management and prevent products from being sold when insufficient stock is available.
Create the following tables:


Product: product_id, product_name, price, stock_quantity
Sales: sale_id, product_id, quantity, total_amount, sale_date
Create a stored function that accepts a product ID and quantity and returns the total purchase amount.
Create a stored procedure that accepts a product ID and quantity and registers a sale using the previously created function.
Create a BEFORE INSERT trigger on the sales table that prevents sales when the requested quantity exceeds available stock or is less than or equal to zero.
Create an AFTER INSERT trigger on the sales table that automatically reduces the corresponding product's stock quantity.
Create a view displaying products with fewer than 10 units remaining in stock.
*/

-- Create Product Table

-- CREATE TABLE product(
--   product_id INTEGER PRIMARY KEY,
--   product_name VARCHAR(200) NOT NULL,
--   price NUMERIC NOT NULL,
--   stock INTEGER NOT NULL
-- );

-- Create Sales Table

-- CREATE TABLE sales(
--   sales_id INTEGER PRIMARY KEY,
--   quantity INTEGER NOT NULL,
--   total_amount NUMERIC,
--   sale_date TIMESTAMP,
--   product_id INTEGER,
--   FOREIGN KEY (product_id) REFERENCES product(product_id)
-- )

-- Inserting some values 

-- INSERT INTO product (product_id, product_name, price, stock)
-- VALUES
-- (1, 'Laptop', 85000, 20),
-- (2, 'Wireless Mouse', 1200, 100),
-- (3, 'Mechanical Keyboard', 4500, 50),
-- (4, 'USB Flash Drive 32GB', 800, 150),
-- (5, 'Monitor 24 Inch', 18000, 30),
-- (6, 'Headphones', 2500, 75),
-- (7, 'Smartphone', 45000, 25),
-- (8, 'Power Bank 20000mAh', 3500, 40),
-- (9, 'Webcam HD', 2200, 60),
-- (10, 'USB-C Cable', 500, 200);

-- INSERT INTO sales
-- (sales_id, quantity, total_amount, sale_date, product_id)
-- VALUES
-- (1, 2, 170000, '2026-12-01 10:30:00', 1),
-- (2, 5, 6000, '2026-12-01 11:15:00', 2),
-- (3, 3, 13500, '2026-12-02 09:20:00', 3),
-- (4, 10, 8000, '2026-12-02 12:45:00', 4),
-- (5, 2, 36000, '2026-12-03 14:10:00', 5),
-- (6, 4, 10000, '2026-12-03 15:30:00', 6),
-- (7, 1, 45000, '2026-12-04 10:00:00', 7),
-- (8, 3, 10500, '2026-12-04 13:25:00', 8),
-- (9, 2, 4400, '2026-12-05 11:40:00', 9),
-- (10, 8, 4000, '2026-12-05 16:20:00', 10),
-- (11, 1, 85000, '2026-12-06 09:30:00', 1),
-- (12, 10, 12000, '2026-12-06 12:00:00', 2),
-- (13, 2, 5000, '2026-12-07 14:15:00', 6),
-- (14, 2, 90000, '2026-12-08 10:45:00', 7),
-- (15, 5, 2500, '2026-12-08 16:50:00', 10);

-- Create a function for total purchase

-- CREATE OR REPLACE FUNCTION 
-- 	total_purchase(IN p_product_id INTEGER, IN p_quantity INTEGER)
-- RETURNS NUMERIC
-- LANGUAGE plpgsql
-- AS $$
-- DECLARE
-- s_total NUMERIC;
-- BEGIN
-- 	SELECT SUM(s.total_amount) INTO s_total FROM sales s JOIN product p ON s.product_id = p.product_id
-- 	WHERE p.product_id = p_product_id
--     AND s.quantity = p_quantity;
-- 	RETURN s_total;
-- END;
-- $$;

-- -- Calling the function

-- SELECT total_purchase(2, 5);

-- Creating a stored procedure

-- CREATE OR REPLACE PROCEDURE register_sale(
-- IN p_product_id INTEGER,
-- IN p_quantity INTEGER
-- )
-- LANGUAGE plpgsql
-- AS $$
-- DECLARE
-- 	purchase NUMERIC;
-- 	new_sale_id INTEGER;
-- BEGIN
-- 	purchase := total_purchase(p_product_id, p_quantity);
-- 	SELECT MAX(sales_id) + 1
--     INTO new_sale_id
--     FROM sales;
-- 	  INSERT INTO sales(
--         sales_id,
--         quantity,
--         total_amount,
--         sale_date,
--         product_id
--     )
--     VALUES (
--         new_sale_id,
--         p_quantity,
--         purchase,
--         CURRENT_TIMESTAMP,
--         p_product_id
--     );
-- 	RAISE NOTICE 'Sale registered successfully!';

-- END;
-- $$;


-- Calling the stored procedure

-- CALL register_sale(1, 2);

-- Verifying output

-- SELECT * FROM sales
-- ORDER BY sales_id DESC;

-- Creating a BEFORE INSERT FOR validations

-- DROP TRIGGER IF EXISTS tgr_check_quantity ON sales;

-- CREATE OR REPLACE FUNCTION validate_quantity()
-- RETURNS TRIGGER
-- LANGUAGE plpgsql
-- AS $$
-- DECLARE
-- s_stock INTEGER;
-- BEGIN
--     IF NEW.quantity <= 0 THEN
--         RAISE EXCEPTION 'Quantity must be greater than zero!';
--     END IF;
-- 	SELECT SUM(stock) INTO s_stock FROM product WHERE product_id = NEW.product_id;
-- 	  IF NEW.quantity > s_stock THEN
--         RAISE EXCEPTION
--         'Insufficient stock!';
--     END IF;
-- RETURN NEW;
-- END;
-- $$;


-- -- CREATE A TRIGGER

-- CREATE TRIGGER tgr_check_quantity
-- BEFORE INSERT ON sales FOR EACH ROW
-- EXECUTE FUNCTION validate_quantity();

-- -- Testing the trigger

-- INSERT INTO sales
-- (sales_id, quantity, total_amount, sale_date, product_id)
-- VALUES
-- (20, 5, 425000, CURRENT_TIMESTAMP, 1);



-- Create an AFTER INSERT trigger on the sales table that automatically reduces the corresponding product's stock quantity.

-- CREATE OR REPLACE FUNCTION reduce_stock_quantity()
-- RETURNS TRIGGER
-- LANGUAGE plpgsql
-- AS $$
-- BEGIN
-- 	UPDATE product SET stock = stock - NEW.quantity WHERE product_id = NEW.product_id;
-- RETURN NEW;
-- END;
-- $$;

-- -- -- CREATE A TRIGGER

-- CREATE TRIGGER tgr_reduce_stock
-- AFTER INSERT ON sales FOR EACH ROW
-- EXECUTE FUNCTION reduce_stock_quantity();

-- -- Tetsing triggers

-- INSERT INTO sales (
--     sales_id,
--     quantity,
--     total_amount,
--     sale_date,
--     product_id
-- )
-- VALUES (
--     201,
--     5,
--     425000,
--     CURRENT_TIMESTAMP,
--     1
-- );

-- Displaying reduced stock

-- SELECT product_id, product_name, stock
-- FROM product
-- WHERE product_id = 1;


-- Create a view displaying products with fewer than 10 units remaining in stock.

-- CREATE VIEW low_stock_product AS SELECT product_id, product_name, stock FROM product WHERE stock<=10;

-- Selecting the view 

SELECT * FROM low_stock_product;
