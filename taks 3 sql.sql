
-- =====================================================
-- TASK 3: SQL FOR DATA ANALYSIS
-- DATASET: ONLINE RETAIL
-- DATABASE: online_retail
-- TABLE: retail_transactions
-- =====================================================


-- SECTION 1: DATABASE VERIFICATION

CREATE DATABASE IF NOT EXISTS online_retail;

USE online_retail;

SHOW TABLES;

DESCRIBE retail_transactions;

SELECT COUNT(*) AS total_records
FROM retail_transactions;

SELECT *
FROM retail_transactions
LIMIT 10;


-- =====================================================
-- SECTION 2: DATA RETRIEVAL AND FILTERING
-- =====================================================

-- 1. Retrieve all records

SELECT *
FROM retail_transactions;

-- 2. Display product descriptions and prices

SELECT Description, UnitPrice
FROM retail_transactions;

-- 3. Find transactions from the United Kingdom

SELECT *
FROM retail_transactions
WHERE Country = 'United Kingdom';

-- 4. Find transactions with quantity greater than 10

SELECT *
FROM retail_transactions
WHERE Quantity > 10;

-- 5. Find products with prices greater than 50

SELECT Description, UnitPrice
FROM retail_transactions
WHERE UnitPrice > 50;

-- 6. Display unique countries

SELECT DISTINCT Country
FROM retail_transactions;


-- =====================================================
-- SECTION 3: SORTING AND GROUPING
-- =====================================================

-- 1. Highest-priced products first

SELECT Description, UnitPrice
FROM retail_transactions
ORDER BY UnitPrice DESC;

-- 2. Lowest-priced products first

SELECT Description, UnitPrice
FROM retail_transactions
ORDER BY UnitPrice ASC;

-- 3. Count transactions for each country

SELECT Country, COUNT(*) AS total_transactions
FROM retail_transactions
GROUP BY Country
ORDER BY total_transactions DESC;

-- 4. Countries having more than 1000 transactions

SELECT Country, COUNT(*) AS total_transactions
FROM retail_transactions
GROUP BY Country
HAVING COUNT(*) > 1000;

-- 5. Total quantity sold for each country

SELECT Country, SUM(Quantity) AS total_quantity
FROM retail_transactions
GROUP BY Country
ORDER BY total_quantity DESC;

-- 6. Average product price for each country

SELECT Country, AVG(UnitPrice) AS average_price
FROM retail_transactions
GROUP BY Country
ORDER BY average_price DESC;

-- 7. Number of unique products in each country

SELECT Country, COUNT(DISTINCT StockCode) AS unique_products
FROM retail_transactions
GROUP BY Country
ORDER BY unique_products DESC;


-- =====================================================
-- SECTION 4: AGGREGATE FUNCTIONS
-- =====================================================

-- 1. Total number of records

SELECT COUNT(*) AS total_records
FROM retail_transactions;

-- 2. Total unique customers

SELECT COUNT(DISTINCT CustomerID) AS total_customers
FROM retail_transactions;

-- 3. Total quantity

SELECT SUM(Quantity) AS total_quantity
FROM retail_transactions;

-- 4. Average product price

SELECT AVG(UnitPrice) AS average_price
FROM retail_transactions;

-- 5. Highest product price

SELECT MAX(UnitPrice) AS highest_price
FROM retail_transactions;

-- 6. Lowest product price

SELECT MIN(UnitPrice) AS lowest_price
FROM retail_transactions;

-- 7. Calculate net revenue

SELECT SUM(Quantity * UnitPrice) AS total_revenue
FROM retail_transactions;

-- 8. Revenue by country

SELECT Country,
       SUM(Quantity * UnitPrice) AS total_revenue
FROM retail_transactions
GROUP BY Country
ORDER BY total_revenue DESC;

-- 9. Average quantity

SELECT AVG(Quantity) AS average_quantity
FROM retail_transactions;

-- 10. Total unique products

SELECT COUNT(DISTINCT StockCode) AS unique_products
FROM retail_transactions;


-- =====================================================
-- SECTION 5: JOINS
-- =====================================================

-- Create customers table

CREATE TABLE IF NOT EXISTS customers AS
SELECT CustomerID, MAX(Country) AS Country
FROM retail_transactions
WHERE CustomerID IS NOT NULL
GROUP BY CustomerID;

-- Create products table

CREATE TABLE IF NOT EXISTS products AS
SELECT StockCode, MAX(Description) AS Description
FROM retail_transactions
GROUP BY StockCode;

-- Check supporting tables

SELECT * FROM customers LIMIT 10;

SELECT * FROM products LIMIT 10;

-- 1. INNER JOIN: Transactions and customers

SELECT r.InvoiceNo, r.CustomerID, c.Country
FROM retail_transactions r
INNER JOIN customers c
ON r.CustomerID = c.CustomerID
LIMIT 20;

-- 2. INNER JOIN: Transactions and products

SELECT r.InvoiceNo, r.StockCode,
       p.Description, r.Quantity
FROM retail_transactions r
INNER JOIN products p
ON r.StockCode = p.StockCode
LIMIT 20;

-- 3. LEFT JOIN

SELECT r.InvoiceNo, r.CustomerID, c.Country
FROM retail_transactions r
LEFT JOIN customers c
ON r.CustomerID = c.CustomerID
LIMIT 20;

-- 4. Find transactions without matching customers

SELECT r.InvoiceNo, r.CustomerID
FROM retail_transactions r
LEFT JOIN customers c
ON r.CustomerID = c.CustomerID
WHERE c.CustomerID IS NULL
LIMIT 20;

-- 5. RIGHT JOIN

SELECT r.InvoiceNo, p.StockCode, p.Description
FROM retail_transactions r
RIGHT JOIN products p
ON r.StockCode = p.StockCode
LIMIT 20;


-- =====================================================
-- SECTION 6: SUBQUERIES
-- =====================================================

-- 1. Products priced above average price

SELECT Description, UnitPrice
FROM retail_transactions
WHERE UnitPrice > (
    SELECT AVG(UnitPrice)
    FROM retail_transactions
);

-- 2. Transactions with quantity above average

SELECT InvoiceNo, StockCode, Quantity
FROM retail_transactions
WHERE Quantity > (
    SELECT AVG(Quantity)
    FROM retail_transactions
);

-- 3. Countries with above-average transaction counts

SELECT Country, COUNT(*) AS total_transactions
FROM retail_transactions
GROUP BY Country
HAVING COUNT(*) > (
    SELECT AVG(country_count)
    FROM (
        SELECT COUNT(*) AS country_count
        FROM retail_transactions
        GROUP BY Country
    ) AS country_data
);

-- 4. Customers with more than 50 net items

SELECT CustomerID, SUM(Quantity) AS total_quantity
FROM retail_transactions
WHERE CustomerID IS NOT NULL
GROUP BY CustomerID
HAVING SUM(Quantity) > 50;

-- 5. Products with revenue above average product revenue

SELECT StockCode,
       SUM(Quantity * UnitPrice) AS total_revenue
FROM retail_transactions
GROUP BY StockCode
HAVING SUM(Quantity * UnitPrice) > (
    SELECT AVG(product_revenue)
    FROM (
        SELECT SUM(Quantity * UnitPrice) AS product_revenue
        FROM retail_transactions
        GROUP BY StockCode
    ) AS product_data
);

-- 6. Customers with more than 5 invoices

SELECT CustomerID,
       COUNT(DISTINCT InvoiceNo) AS total_invoices
FROM retail_transactions
WHERE CustomerID IS NOT NULL
GROUP BY CustomerID
HAVING COUNT(DISTINCT InvoiceNo) > 5;


-- =====================================================
-- SECTION 7: VIEWS
-- =====================================================

-- 1. Create monthly sales view

CREATE OR REPLACE VIEW monthly_sales AS
SELECT YEAR(InvoiceDate) AS sales_year,
       MONTH(InvoiceDate) AS sales_month,
       SUM(Quantity * UnitPrice) AS total_revenue
FROM retail_transactions
GROUP BY YEAR(InvoiceDate), MONTH(InvoiceDate);

-- Display monthly sales

SELECT * FROM monthly_sales;

-- 2. Create country revenue view

CREATE OR REPLACE VIEW country_revenue AS
SELECT Country,
       SUM(Quantity * UnitPrice) AS total_revenue
FROM retail_transactions
GROUP BY Country;

-- Display country revenue

SELECT * FROM country_revenue
ORDER BY total_revenue DESC;

-- 3. Create product performance view

CREATE OR REPLACE VIEW product_performance AS
SELECT StockCode,
       MAX(Description) AS Description,
       SUM(Quantity) AS total_quantity,
       SUM(Quantity * UnitPrice) AS total_revenue
FROM retail_transactions
GROUP BY StockCode;

-- Display product performance

SELECT * FROM product_performance
ORDER BY total_revenue DESC;


-- =====================================================
-- SECTION 8: INDEXES
-- =====================================================

-- 1. Display existing indexes

SHOW INDEX FROM retail_transactions;

-- 2. Create index on Country

CREATE INDEX idx_country
ON retail_transactions(Country);

-- 3. Create index on CustomerID

CREATE INDEX idx_customer
ON retail_transactions(CustomerID);

-- 4. Create composite index on Country and Quantity

CREATE INDEX idx_country_quantity
ON retail_transactions(Country, Quantity);

-- 5. Check execution plan for Country

EXPLAIN
SELECT *
FROM retail_transactions
WHERE Country = 'Germany';

-- 6. Check execution plan for CustomerID

EXPLAIN
SELECT *
FROM retail_transactions
WHERE CustomerID = 17850;

-- 7. Check execution plan for Country and Quantity

EXPLAIN
SELECT *
FROM retail_transactions
WHERE Country = 'Germany'
AND Quantity > 10;

-- 8. Display indexes after creation

SHOW INDEX FROM retail_transactions;


-- =====================================================
-- END OF TASK 3
-- =====================================================
