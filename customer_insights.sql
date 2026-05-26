-- =========================================
-- CUSTOMER INSIGHTS ANALYSIS PROJECT
-- USING MYSQL
-- =========================================

-- =========================================
-- 1. CREATE DATABASE
-- =========================================

CREATE DATABASE customer_insights_db;

USE customer_insights_db;

-- =========================================
-- 2. CREATE TABLE
-- =========================================

CREATE TABLE customer_data (
    customer_id VARCHAR(20),
    gender VARCHAR(10),
    age INT,
    city VARCHAR(50),
    product_category VARCHAR(50),
    purchase_amount DECIMAL(10,2),
    purchase_date DATE,
    payment_method VARCHAR(30),
    satisfaction_score INT,
    membership_status VARCHAR(20)
);

-- =========================================
-- 3. IMPORT CSV
-- =========================================

-- Use Table Data Import Wizard in MySQL Workbench

-- Right Click Table
-- Table Data Import Wizard
-- Select CSV File
-- Import Data

-- =========================================
-- 4. CHECK DATA
-- =========================================

SELECT * FROM customer_data;

-- =========================================
-- 5. DATA CLEANING
-- =========================================

-- Remove Null Values

DELETE FROM customer_data
WHERE customer_id IS NULL;

-- Standardize Gender

UPDATE customer_data
SET gender = UPPER(gender);

-- Remove Duplicate Customers

DELETE c1
FROM customer_data c1
JOIN customer_data c2
ON c1.customer_id = c2.customer_id
AND c1.purchase_date = c2.purchase_date
AND c1.purchase_amount = c2.purchase_amount
WHERE c1.age > c2.age;

-- =========================================
-- 6. CREATE AGE GROUP COLUMN
-- =========================================

ALTER TABLE customer_data
ADD COLUMN age_group VARCHAR(20);

UPDATE customer_data
SET age_group =
CASE
    WHEN age BETWEEN 18 AND 25 THEN '18-25'
    WHEN age BETWEEN 26 AND 35 THEN '26-35'
    WHEN age BETWEEN 36 AND 50 THEN '36-50'
    ELSE '50+'
END;

-- =========================================
-- 7. BASIC ANALYSIS
-- =========================================

-- Total Revenue

SELECT
SUM(purchase_amount) AS total_revenue
FROM customer_data;

-- Total Customers

SELECT
COUNT(DISTINCT customer_id) AS total_customers
FROM customer_data;

-- Average Spending

SELECT
AVG(purchase_amount) AS avg_spending
FROM customer_data;

-- =========================================
-- 8. TOP CUSTOMERS
-- =========================================

SELECT
customer_id,
SUM(purchase_amount) AS total_spent
FROM customer_data
GROUP BY customer_id
ORDER BY total_spent DESC
LIMIT 10;

-- =========================================
-- 9. PRODUCT CATEGORY ANALYSIS
-- =========================================

SELECT
product_category,
SUM(purchase_amount) AS revenue
FROM customer_data
GROUP BY product_category
ORDER BY revenue DESC;

-- =========================================
-- 10. PAYMENT METHOD ANALYSIS
-- =========================================

SELECT
payment_method,
COUNT(*) AS total_transactions
FROM customer_data
GROUP BY payment_method
ORDER BY total_transactions DESC;

-- =========================================
-- 11. CUSTOMER SEGMENTATION
-- =========================================

SELECT
membership_status,
COUNT(customer_id) AS total_customers,
AVG(purchase_amount) AS avg_spending
FROM customer_data
GROUP BY membership_status;

-- =========================================
-- 12. CITY-WISE REVENUE
-- =========================================

SELECT
city,
SUM(purchase_amount) AS total_revenue
FROM customer_data
GROUP BY city
ORDER BY total_revenue DESC;

-- =========================================
-- 13. SATISFACTION ANALYSIS
-- =========================================

SELECT
satisfaction_score,
COUNT(*) AS customers
FROM customer_data
GROUP BY satisfaction_score
ORDER BY satisfaction_score DESC;

-- =========================================
-- 14. MONTHLY SALES TREND
-- =========================================

SELECT
MONTH(purchase_date) AS month_no,
SUM(purchase_amount) AS monthly_revenue
FROM customer_data
GROUP BY MONTH(purchase_date)
ORDER BY month_no;

-- =========================================
-- 15. ADVANCED CUSTOMER ANALYSIS
-- =========================================

-- High Value Customers

SELECT
customer_id,
SUM(purchase_amount) AS total_spending
FROM customer_data
GROUP BY customer_id
HAVING total_spending > 5000
ORDER BY total_spending DESC;

-- Loyal Customers

SELECT
customer_id,
COUNT(*) AS total_orders
FROM customer_data
GROUP BY customer_id
HAVING total_orders >= 5
ORDER BY total_orders DESC;

-- Best Age Group

SELECT
age_group,
SUM(purchase_amount) AS revenue
FROM customer_data
GROUP BY age_group
ORDER BY revenue DESC;

-- =========================================
-- 16. CREATE VIEW FOR POWER BI
-- =========================================

CREATE VIEW customer_dashboard_view AS
SELECT
customer_id,
gender,
age,
age_group,
city,
product_category,
purchase_amount,
purchase_date,
payment_method,
satisfaction_score,
membership_status
FROM customer_data;

USE customer_insights_db;
SELECT COUNT(*) FROM customer_data;

USE customer_insights_db;
DROP TABLE customer_data;

USE customer_insights_db;
SELECT COUNT(*) FROM customer_data;

-- Create Age Group
ALTER TABLE customer_data
ADD COLUMN age_group VARCHAR(20);

-- Fill Age Groups

UPDATE customer_data
SET age_group =
CASE
    WHEN age BETWEEN 18 AND 25 THEN '18-25'
    WHEN age BETWEEN 26 AND 35 THEN '26-35'
    WHEN age BETWEEN 36 AND 50 THEN '36-50'
    ELSE '50+'
END;


-- Total Revenue

SELECT
SUM(Sales_Amount) AS total_revenue
FROM customer_data;

DESCRIBE customer_data;

-- total customers
SELECT
COUNT(DISTINCT Customer_ID) AS total_customers
FROM customer_data;
-- Top 10 CUSTOMR 
SELECT
Customer_Name,
SUM(Sales_Amount) AS total_spent
FROM customer_data
GROUP BY Customer_Name
ORDER BY total_spent DESC
LIMIT 10;

-- product category revenue 
SELECT
Product,
SUM(Sales_Amount) AS revenue
FROM customer_data
GROUP BY Product
ORDER BY revenue DESC;

-- Monthly Revenue Trend

SELECT
MONTHNAME(STR_TO_DATE(Purchase_Date,'%d-%m-%Y')) AS month_name,
SUM(Sales_Amount) AS monthly_revenue
FROM customer_data
GROUP BY month_name
ORDER BY MIN(STR_TO_DATE(Purchase_Date,'%d-%m-%Y'));

SELECT * FROM customer_data
LIMIT 10;

UPDATE customer_data
SET gender = UPPER(gender);

SELECT
city,
SUM(Sales_amount) AS total_revenue
FROM customer_data
GROUP BY city
ORDER BY total_revenue DESC;

SELECT
Payment_Mode,
COUNT(*) AS total_transactions
FROM customer_data
GROUP BY Payment_Mode
ORDER BY total_transactions DESC;


SELECT
Customer_Rating,
COUNT(*) AS customers
FROM customer_data
GROUP BY Customer_Rating
ORDER BY Customer_Rating DESC;

CREATE VIEW customer_dashboard_view AS
SELECT
Gender,
City,
Product,
Quantity,
Price,
Discount_Percent,
Sales_Amount,
Payment_Mode,
Customer_Segment,
Purchase_Date,
Customer_Rating,
age_group
FROM customer_data;

SELECT * FROM customer_dashboard_view;

DESCRIBE customer_data;
-- =========================================
-- PROJECT COMPLETED
-- =========================================