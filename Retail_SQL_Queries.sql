-- =========================================
-- RETAIL SALES ANALYSIS PROJECT
-- MYSQL QUERIES PRACTICE
-- =========================================


-- =========================================
-- DATABASE SELECTION
-- =========================================

USE retail_sales_analysis;


-- =========================================
-- BASIC DATA VIEWING QUERIES
-- =========================================

-- View first 10 rows
SELECT * FROM retail_data
LIMIT 10;

-- Count total rows/orders
SELECT COUNT(*) FROM retail_data;

-- View complete table
SELECT * FROM retail_data;


-- =========================================
-- FILTERING DATA USING WHERE
-- =========================================

-- Customers with sales greater than 500
SELECT `Customer Name`, Sales, Profit
FROM retail_data
WHERE Sales > 500;

-- Sales between 100 and 500
SELECT `Customer Name`, Sales
FROM retail_data
WHERE Sales BETWEEN 100 AND 500;

-- Profit between 50 and 200
SELECT `Customer Name`, Profit
FROM retail_data
WHERE Profit BETWEEN 50 AND 200;


-- =========================================
-- SORTING DATA USING ORDER BY
-- =========================================

-- Sort customers by highest sales
SELECT `Customer Name`, Sales
FROM retail_data
ORDER BY Sales DESC;

-- Top 1 highest sales order
SELECT `Customer Name`, Sales
FROM retail_data
ORDER BY Sales DESC
LIMIT 1;

-- Top 5 highest sales orders
SELECT `Customer Name`, Sales
FROM retail_data
ORDER BY Sales DESC
LIMIT 5;


-- =========================================
-- AGGREGATE FUNCTIONS
-- =========================================

-- Total sales by category
SELECT Category,
SUM(Sales) AS total_sales
FROM retail_data
GROUP BY Category;

-- Total orders by category
SELECT Category,
COUNT(*) AS total_orders
FROM retail_data
GROUP BY Category;

-- Total customers/orders by segment
SELECT Segment,
COUNT(*) AS customer_count
FROM retail_data
GROUP BY Segment;

-- Highest and lowest sales
SELECT 
MAX(Sales) AS highest_sales,
MIN(Sales) AS lowest_sales
FROM retail_data;

-- Highest profit
SELECT MAX(Profit) AS highest_profit
FROM retail_data;

-- Biggest loss
SELECT MIN(Profit) AS biggest_loss
FROM retail_data;

-- Average sales
SELECT AVG(Sales) AS average_sales
FROM retail_data;


-- Total sales and total profit KPI
SELECT
SUM(Sales) AS total_sales,
SUM(Profit) AS total_profit
FROM retail_data;


-- =========================================
-- GROUP BY + HAVING
-- =========================================

-- Categories with sales greater than 6000
SELECT Category,
SUM(Sales) AS total_sales
FROM retail_data
GROUP BY Category
HAVING total_sales > 6000;


-- =========================================
-- LIKE OPERATOR
-- =========================================

-- Customer names starting with A
SELECT `Customer Name`
FROM retail_data
WHERE `Customer Name` LIKE 'A%';

-- Customer names ending with n
SELECT `Customer Name`
FROM retail_data
WHERE `Customer Name` LIKE '%n';

-- Product names containing Phone
SELECT `Product Name`
FROM retail_data
WHERE `Product Name` LIKE '%Phone%';


-- =========================================
-- AND / OR CONDITIONS
-- =========================================

-- Technology sales greater than 200
SELECT Category, Sales
FROM retail_data
WHERE Category = 'Technology'
AND Sales > 200;

-- Furniture or Technology category sales
SELECT Category, Sales
FROM retail_data
WHERE Category = 'Furniture'
OR Category = 'Technology';


-- =========================================
-- CASE WHEN STATEMENTS
-- =========================================

-- Sales category classification
SELECT `Customer Name`,
Sales,

CASE
    WHEN Sales > 500 THEN 'High Sales'
    WHEN Sales BETWEEN 200 AND 500 THEN 'Medium Sales'
    ELSE 'Low Sales'
END AS sales_category

FROM retail_data;


-- Profit or loss classification
SELECT `Customer Name`,
Profit,

CASE
    WHEN Profit > 0 THEN 'Profit'
    WHEN Profit < 0 THEN 'Loss'
    ELSE 'No Profit No Loss'
END AS profit_status

FROM retail_data;


-- Discount level classification
SELECT `Customer Name`,
Discount,

CASE
    WHEN Discount = 0 THEN 'No Discount'
    WHEN Discount < 0.2 THEN 'Low Discount'
    ELSE 'High Discount'
END AS discount_level

FROM retail_data;


SET SQL_SAFE_UPDATES = 0;

UPDATE retail_data
SET `Order Date` = STR_TO_DATE(`Order Date`, '%m/%d/%Y');


-- =========================================
-- DATE FUNCTIONS
-- =========================================

-- Extract order year
SELECT `Order Date`,
YEAR(`Order Date`) AS order_year
FROM retail_data;


-- Extract order month number
SELECT `Order Date`,
MONTH(`Order Date`) AS order_month
FROM retail_data;


-- Extract month name
SELECT `Order Date`,
MONTHNAME(`Order Date`) AS month_name
FROM retail_data;


-- Year-wise sales analysis
SELECT YEAR(`Order Date`) AS order_year,
SUM(Sales) AS total_sales
FROM retail_data
GROUP BY order_year;


-- Month-wise sales analysis
SELECT MONTHNAME(`Order Date`) AS month_name,
SUM(Sales) AS total_sales
FROM retail_data
GROUP BY month_name;


-- Proper month-wise sales analysis with correct month order
SELECT 
MONTH(`Order Date`) AS month_number,
MONTHNAME(`Order Date`) AS month_name,
SUM(Sales) AS total_sales
FROM retail_data
GROUP BY month_number, month_name
ORDER BY month_number;




-- =========================================
-- CREATE CUSTOMER TABLE
-- =========================================

CREATE TABLE customer_data AS
SELECT DISTINCT
`Customer ID`,
`Customer Name`,
Segment,
Country
FROM retail_data;

SELECT * FROM customer_data;


-- =========================================
-- INNER JOIN
-- =========================================

SELECT 
r.`Customer ID`,
r.`Customer Name`,
r.Sales,
c.Segment,
c.Country

FROM retail_data r

INNER JOIN customer_data c
ON r.`Customer ID` = c.`Customer ID`;


-- =========================================
-- LEFT JOIN
-- =========================================

SELECT
r.`Customer ID`,
r.`Customer Name`,
r.Sales,
c.Segment,
c.Country

FROM retail_data r

LEFT JOIN customer_data c
ON r.`Customer ID` = c.`Customer ID`;


-- =========================================
-- RIGHT JOIN
-- =========================================

SELECT
r.`Customer ID`,
r.`Customer Name`,
r.Sales,
c.Segment,
c.Country

FROM retail_data r

RIGHT JOIN customer_data c
ON r.`Customer ID` = c.`Customer ID`;

-- =========================================
-- JOIN BUSINESS ANALYSIS
-- =========================================

SELECT
c.Segment,
SUM(r.Sales) AS total_sales

FROM retail_data r

INNER JOIN customer_data c
ON r.`Customer ID` = c.`Customer ID`

GROUP BY c.Segment;


SELECT
c.Country,
COUNT(*) AS total_orders

FROM retail_data r

INNER JOIN customer_data c
ON r.`Customer ID` = c.`Customer ID`

GROUP BY c.Country;


SELECT
c.Segment,
MAX(r.Sales) AS highest_sales

FROM retail_data r

INNER JOIN customer_data c
ON r.`Customer ID` = c.`Customer ID`

GROUP BY c.Segment;


-- =========================================
-- SUBQUERIES
-- =========================================

SELECT `Customer Name`,
Sales

FROM retail_data

WHERE Sales > (
    SELECT AVG(Sales)
    FROM retail_data
);


SELECT `Customer Name`,
Profit

FROM retail_data

WHERE Profit = (
    SELECT MAX(Profit)
    FROM retail_data
);

SELECT `Product Name`,
Sales

FROM retail_data

WHERE Sales < (
    SELECT AVG(Sales)
    FROM retail_data
);


