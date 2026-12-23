
-- =========================================
-- 1. DATABASE AND TABLE CREATION
-- =========================================

CREATE DATABASE IF NOT EXISTS sales_db;
USE sales_db;

SHOW DATABASES;
SELECT DATABASE();


-- =========================================
-- 2. CREATE SALES_DATA TABLE
-- =========================================

CREATE TABLE sales_data (
    transaction_id INT PRIMARY KEY,
    employee_id INT,
    `month` VARCHAR(7),
    sales_amount DECIMAL(10,2)
);


-- =========================================
-- 3. INSERT SAMPLE DATA
-- =========================================

INSERT INTO sales_data
(transaction_id, employee_id, `month`, sales_amount)
VALUES
(1, 101, '2024-01', 500.00),
(2, 102, '2024-01', 600.00),
(3, 101, '2024-02', 450.00),
(4, 103, '2024-02', 700.00),
(5, 102, '2024-02', 650.00),
(6, 101, '2024-03', 550.00),
(7, 103, '2024-03', 800.00),
(8, 102, '2024-03', 700.00),
(9, 104, '2024-03', 300.00);

SELECT * FROM sales_data;


-- =========================================
-- 4. WINDOW FUNCTIONS - RANKING FUNCTIONS
-- =========================================

-- ROW_NUMBER()

SELECT
    employee_id,
    `month`,
    sales_amount,
    ROW_NUMBER() OVER (
        ORDER BY sales_amount DESC
    ) AS row_num
FROM sales_data;


-- RANK()

SELECT
    employee_id,
    `month`,
    sales_amount,
    RANK() OVER (
        ORDER BY sales_amount DESC
    ) AS sales_rank
FROM sales_data;


-- DENSE_RANK()

SELECT
    employee_id,
    `month`,
    sales_amount,
    DENSE_RANK() OVER (
        ORDER BY sales_amount DESC
    ) AS dense_sales_rank
FROM sales_data;


-- =========================================
-- 5. WINDOW FUNCTIONS - AGGREGATE FUNCTIONS
-- =========================================

-- SUM() OVER()

SELECT
    employee_id,
    sales_amount,
    SUM(sales_amount) OVER () AS total_sales
FROM sales_data;


-- AVG() OVER()

SELECT
    employee_id,
    sales_amount,
    AVG(sales_amount) OVER () AS average_sales
FROM sales_data;


-- COUNT() OVER()

SELECT
    employee_id,
    sales_amount,
    COUNT(*) OVER () AS total_transactions
FROM sales_data;


-- SUM() with PARTITION BY

SELECT
    employee_id,
    `month`,
    sales_amount,
    SUM(sales_amount) OVER (
        PARTITION BY employee_id
    ) AS employee_total_sales
FROM sales_data;


-- AVG() with PARTITION BY

SELECT
    employee_id,
    `month`,
    sales_amount,
    AVG(sales_amount) OVER (
        PARTITION BY employee_id
    ) AS employee_average_sales
FROM sales_data;


-- Running Total

SELECT
    employee_id,
    `month`,
    sales_amount,
    SUM(sales_amount) OVER (
        PARTITION BY employee_id
        ORDER BY `month`, transaction_id
        ROWS BETWEEN UNBOUNDED PRECEDING
        AND CURRENT ROW
    ) AS running_total
FROM sales_data;


-- =========================================
-- 6. WINDOW FUNCTIONS - VALUE FUNCTIONS
-- =========================================

-- LAG()

SELECT
    employee_id,
    `month`,
    sales_amount,
    LAG(sales_amount) OVER (
        PARTITION BY employee_id
        ORDER BY `month`
    ) AS previous_sales
FROM sales_data;


-- LEAD()

SELECT
    employee_id,
    `month`,
    sales_amount,
    LEAD(sales_amount) OVER (
        PARTITION BY employee_id
        ORDER BY `month`
    ) AS next_sales
FROM sales_data;


-- FIRST_VALUE()

SELECT
    employee_id,
    `month`,
    sales_amount,
    FIRST_VALUE(sales_amount) OVER (
        PARTITION BY employee_id
        ORDER BY `month`
    ) AS first_sales
FROM sales_data;


-- LAST_VALUE()

SELECT
    employee_id,
    `month`,
    sales_amount,
    LAST_VALUE(sales_amount) OVER (
        PARTITION BY employee_id
        ORDER BY `month`
        ROWS BETWEEN UNBOUNDED PRECEDING
        AND UNBOUNDED FOLLOWING
    ) AS last_sales
FROM sales_data;


-- =========================================
-- 7. STORED PROCEDURES - IN PARAMETER
-- =========================================

DELIMITER //

CREATE PROCEDURE GetEmployeeSales(IN p_employee_id INT)
BEGIN
    SELECT *
    FROM sales_data
    WHERE employee_id = p_employee_id;
END //

DELIMITER ;

-- Execute the procedure
CALL GetEmployeeSales(101);


-- =========================================
-- 8. STORED PROCEDURES - OUT PARAMETER
-- =========================================

DELIMITER //

CREATE PROCEDURE GetTotalSales(OUT p_total_sales DECIMAL(10,2))
BEGIN
    SELECT SUM(sales_amount)
    INTO p_total_sales
    FROM sales_data;
END //

DELIMITER ;

-- Execute the procedure
CALL GetTotalSales(@total_sales);

SELECT @total_sales AS total_sales;


-- =========================================
-- 9. STORED PROCEDURES - INOUT PARAMETER
-- =========================================

DELIMITER //

CREATE PROCEDURE IncreaseSales(INOUT p_amount DECIMAL(10,2))
BEGIN
    SET p_amount = p_amount + 100.00;
END //

DELIMITER ;

-- Pass an initial value
SET @amount = 500.00;

-- Execute the procedure
CALL IncreaseSales(@amount);

-- Display the updated value
SELECT @amount AS updated_amount;


-- =========================================
-- 10. VIEW ALL STORED PROCEDURES
-- =========================================

SHOW PROCEDURE STATUS
WHERE Db = 'sales_db';