-- Task 2: DDL, DQL

create database sales_management;

use sales_management;

show databases;
select database();

CREATE TABLE offices (
    officeCode VARCHAR(10) PRIMARY KEY,
    city VARCHAR(50),
    phone VARCHAR(50),
    addressLine1 VARCHAR(50),
    addressLine2 VARCHAR(50),
    state VARCHAR(50),
    country VARCHAR(50),
    postalCode VARCHAR(15),
    territory VARCHAR(10)
);

CREATE TABLE productlines (
    productLine VARCHAR(50) PRIMARY KEY,
    textDescription TEXT,
    htmlDescription MEDIUMTEXT,
    image MEDIUMBLOB
);

CREATE TABLE employees (
    employeeNumber INT PRIMARY KEY,
    lastName VARCHAR(50),
    firstName VARCHAR(50),
    extension VARCHAR(10),
    email VARCHAR(100),
    officeCode VARCHAR(10),
    reportsTo INT,
    jobTitle VARCHAR(50),

    FOREIGN KEY (officeCode)
        REFERENCES offices(officeCode),

    FOREIGN KEY (reportsTo)
        REFERENCES employees(employeeNumber)
);

CREATE TABLE customers (
    customerNumber INT PRIMARY KEY,
    customerName VARCHAR(50),
    contactLastName VARCHAR(50),
    contactFirstName VARCHAR(50),
    phone VARCHAR(50),
    addressLine1 VARCHAR(50),
    addressLine2 VARCHAR(50),
    city VARCHAR(50),
    state VARCHAR(50),
    postalCode VARCHAR(15),
    country VARCHAR(50),
    salesRepEmployeeNumber INT,
    creditLimit DECIMAL(10,2),

    FOREIGN KEY (salesRepEmployeeNumber)
        REFERENCES employees(employeeNumber)
);

CREATE TABLE products (
    productCode VARCHAR(15) PRIMARY KEY,
    productName VARCHAR(70),
    productLine VARCHAR(50),
    productScale VARCHAR(10),
    productVendor VARCHAR(50),
    productDescription TEXT,
    quantityInStock SMALLINT,
    buyPrice DECIMAL(10,2),
    MSRP DECIMAL(10,2),

    FOREIGN KEY (productLine)
        REFERENCES productlines(productLine)
);

CREATE TABLE orders (
    orderNumber INT PRIMARY KEY,
    orderDate DATE,
    requiredDate DATE,
    shippedDate DATE,
    status VARCHAR(15),
    comments TEXT,
    customerNumber INT,

    FOREIGN KEY (customerNumber)
        REFERENCES customers(customerNumber)
);

CREATE TABLE orderdetails (
    orderNumber INT,
    productCode VARCHAR(15),
    quantityOrdered INT,
    priceEach DECIMAL(10,2),
    orderLineNumber SMALLINT,

    PRIMARY KEY (orderNumber, productCode),

    FOREIGN KEY (orderNumber)
        REFERENCES orders(orderNumber),

    FOREIGN KEY (productCode)
        REFERENCES products(productCode)
);

CREATE TABLE payments (
    customerNumber INT,
    checkNumber VARCHAR(50),
    paymentDate DATE,
    amount DECIMAL(10,2),

    PRIMARY KEY (customerNumber, checkNumber),

    FOREIGN KEY (customerNumber)
        REFERENCES customers(customerNumber)
);

SHOW TABLES;

DESCRIBE offices;
DESCRIBE productlines;
DESCRIBE employees;
DESCRIBE customers;
DESCRIBE products;
DESCRIBE orders;
DESCRIBE orderdetails;
DESCRIBE payments;

SHOW CREATE TABLE employees;
SHOW CREATE TABLE customers;
SHOW CREATE TABLE products;
SHOW CREATE TABLE orders;
SHOW CREATE TABLE orderdetails;
SHOW CREATE TABLE payments;

INSERT INTO offices (
    officeCode,
    city,
    phone,
    addressLine1,
    addressLine2,
    state,
    country,
    postalCode,
    territory
)
VALUES
('1', 'Chennai', '+91-44-12345678', 'T Nagar', NULL,
 'Tamil Nadu', 'India', '600017', 'APAC'),

('2', 'Bangalore', '+91-80-87654321', 'MG Road', NULL,
 'Karnataka', 'India', '560001', 'APAC');
 
SELECT * FROM offices;

INSERT INTO productlines (
    productLine,
    textDescription,
    htmlDescription,
    image
)
VALUES
(
    'Classic Cars',
    'Vintage and classic model cars',
    NULL,
    NULL
),
(
    'Motorcycles',
    'Racing and sports bikes',
    NULL,
    NULL
);

SELECT * FROM productlines;

INSERT INTO employees (
    employeeNumber, lastName, firstName, extension,
    email, officeCode, reportsTo, jobTitle
)
VALUES (
    1002, 'Kumar', 'Arun', 'x101',
    'arun.kumar@classic.com', '1', NULL, 'Sales Manager'
);

INSERT INTO employees (
    employeeNumber, lastName, firstName, extension,
    email, officeCode, reportsTo, jobTitle
)
VALUES
(
    1056, 'Ravi', 'Suresh', 'x102',
    'suresh.ravi@classic.com', '1', 1002, 'Sales Rep'
),
(
    1076, 'Sharma', 'Neha', 'x103',
    'neha.sharma@classic.com', '2', 1002, 'Sales Rep'
);

SELECT * FROM employees;

INSERT INTO customers (
    customerNumber,
    customerName,
    contactLastName,
    contactFirstName,
    phone,
    addressLine1,
    addressLine2,
    city,
    state,
    postalCode,
    country,
    salesRepEmployeeNumber,
    creditLimit
)
VALUES
(
    2001, 'ABC Traders', 'Rao', 'Vikram',
    '+91-9876543210', 'Anna Nagar', NULL,
    'Chennai', 'Tamil Nadu', '600040', 'India',
    1056, 150000
),
(
    2002, 'XYZ Electronics', 'Patel', 'Amit',
    '+91-9123456789', 'Indiranagar', NULL,
    'Bangalore', 'Karnataka', '560038', 'India',
    1076, 200000
);

SELECT * FROM customers;

INSERT INTO products (
    productCode,
    productName,
    productLine,
    productScale,
    productVendor,
    productDescription,
    quantityInStock,
    buyPrice,
    MSRP
)
VALUES
(
    'S10_1678',
    '1969 Harley Davidson',
    'Motorcycles',
    '1:10',
    'Min Lin Diecast',
    'Classic Harley Davidson bike model',
    100,
    4800,
    6500
),
(
    'S12_1099',
    '1968 Ford Mustang',
    'Classic Cars',
    '1:12',
    'Autoart Studio',
    'Classic Ford Mustang model',
    50,
    9500,
    12000
);

SELECT * FROM products;

INSERT INTO orders (
    orderNumber,
    orderDate,
    requiredDate,
    shippedDate,
    status,
    comments,
    customerNumber
)
VALUES
(
    30001,
    '2026-01-10',
    '2026-01-15',
    '2026-01-13',
    'Shipped',
    'Delivered on time',
    2001
),
(
    30002,
    '2026-01-12',
    '2026-01-18',
    NULL,
    'In Process',
    NULL,
    2002
);

SELECT * FROM orders;

INSERT INTO orderdetails (
    orderNumber,
    productCode,
    quantityOrdered,
    priceEach,
    orderLineNumber
)
VALUES
(
    30001,
    'S10_1678',
    2,
    6500,
    1
),
(
    30002,
    'S12_1099',
    1,
    12000,
    1
);

SELECT * FROM orderdetails;

INSERT INTO payments (
    customerNumber,
    checkNumber,
    paymentDate,
    amount
)
VALUES
(
    2001,
    'CHK1001',
    '2026-01-16',
    13000
),
(
    2002,
    'CHK1002',
    '2026-01-17',
    12000
);

SELECT * FROM payments;

SELECT COUNT(*) AS total_offices FROM offices;
SELECT COUNT(*) AS total_productlines FROM productlines;
SELECT COUNT(*) AS total_employees FROM employees;
SELECT COUNT(*) AS total_customers FROM customers;
SELECT COUNT(*) AS total_products FROM products;
SELECT COUNT(*) AS total_orders FROM orders;
SELECT COUNT(*) AS total_orderdetails FROM orderdetails;
SELECT COUNT(*) AS total_payments FROM payments;

-- Task 4: Aggregate functions & Subqueries

-- Problem 1: Total number of customers
SELECT COUNT(*) AS total_customers
FROM customers;
-- Problem 2: Total amount received from payments
SELECT SUM(amount) AS total_payments
FROM payments;
-- Problem 3: Highest and lowest product purchase prices
SELECT
    MAX(buyPrice) AS highest_buy_price,
    MIN(buyPrice) AS lowest_buy_price
FROM products;

-- Problem 1: Count products with stock greater than 50
SELECT COUNT(*) AS total_products
FROM products
WHERE quantityInStock > 50;
-- Problem 2: Total payments made by customer 2001
SELECT SUM(amount) AS total_payment
FROM payments
WHERE customerNumber = 2001;
-- Problem 3: Average purchase price of Classic Cars
SELECT AVG(buyPrice) AS average_buy_price
FROM products
WHERE productLine = 'Classic Cars';

-- Problem 1: Total customers in each city
SELECT
    city,
    COUNT(*) AS total_customers
FROM customers
GROUP BY city;
-- Problem 2: Total payment amount for each customer
SELECT
    customerNumber,
    SUM(amount) AS total_payment
FROM payments
GROUP BY customerNumber;
-- Problem 3: Average purchase price for each product line
SELECT
    productLine,
    AVG(buyPrice) AS average_buy_price
FROM products
GROUP BY productLine;

-- Subqueries:
SELECT
    productName,
    buyPrice
FROM products
WHERE buyPrice > (
    SELECT AVG(buyPrice)
    FROM products
);