-- =====================================================
-- RETAIL SALES SQL ANALYSIS
-- Project: Retail-Sales-SQL-Analysis
-- Database: retail_sales_analysis
-- Author: Aarushi
-- =====================================================

USE retail_sales_analysis;

-- =====================================================
-- 1. OVERALL SALES PERFORMANCE
-- =====================================================
-- Business Question:
-- What is the overall sales performance?

SELECT
COUNT(*) AS total_transactions,
SUM(quantity) AS total_units_sold,
SUM(total_amount) AS total_revenue,
ROUND(AVG(total_amount), 2) AS average_transaction_value
FROM retail_sales;

-- =====================================================
-- 2. SALES BY PRODUCT CATEGORY
-- =====================================================
-- Business Question:
-- Which product categories generate the most revenue?

SELECT
product_category,
COUNT(*) AS total_transactions,
SUM(quantity) AS total_units_sold,
SUM(total_amount) AS total_revenue
FROM retail_sales
GROUP BY product_category
ORDER BY total_revenue DESC;

-- =====================================================
-- 3. SALES BY GENDER
-- =====================================================
-- Business Question:
-- How does sales performance differ by gender?

SELECT
gender,
COUNT(*) AS total_transactions,
SUM(quantity) AS total_units_sold,
SUM(total_amount) AS total_revenue
FROM retail_sales
GROUP BY gender
ORDER BY total_revenue DESC;

-- =====================================================
-- 4. SALES BY AGE GROUP
-- =====================================================
-- Business Question:
-- Which age groups contribute the most revenue?

SELECT
CASE
WHEN age BETWEEN 18 AND 25 THEN '18-25'
WHEN age BETWEEN 26 AND 35 THEN '26-35'
WHEN age BETWEEN 36 AND 45 THEN '36-45'
WHEN age BETWEEN 46 AND 55 THEN '46-55'
WHEN age BETWEEN 56 AND 64 THEN '56-64'
END AS age_group,
COUNT(*) AS total_transactions,
SUM(quantity) AS total_units_sold,
SUM(total_amount) AS total_revenue
FROM retail_sales
GROUP BY age_group
ORDER BY total_revenue DESC;

-- =====================================================
-- 5. MONTHLY SALES TREND
-- =====================================================
-- Business Question:
-- How does revenue change over time?

SELECT
YEAR(sale_date) AS sales_year,
MONTH(sale_date) AS sales_month,
SUM(total_amount) AS total_revenue,
COUNT(*) AS total_transactions,
SUM(quantity) AS total_units_sold
FROM retail_sales
GROUP BY YEAR(sale_date), MONTH(sale_date)
ORDER BY sales_year, sales_month;

-- =====================================================
-- 6. TOP 10 CUSTOMERS BY SPENDING
-- =====================================================
-- Business Question:
-- Who are the highest-value customers?

SELECT
customer_id,
COUNT(*) AS total_transactions,
SUM(quantity) AS total_units_purchased,
SUM(total_amount) AS total_spent
FROM retail_sales
GROUP BY customer_id
ORDER BY total_spent DESC
LIMIT 10;

-- =====================================================
-- 7. CATEGORY PERFORMANCE BY GENDER
-- =====================================================
-- Business Question:
-- How does category performance differ by gender?

SELECT
gender,
product_category,
COUNT(*) AS total_transactions,
SUM(quantity) AS total_units_sold,
SUM(total_amount) AS total_revenue
FROM retail_sales
GROUP BY gender, product_category
ORDER BY gender, total_revenue DESC;

-- =====================================================
-- 8. AVERAGE ORDER VALUE BY CATEGORY
-- =====================================================
-- Business Question:
-- Which product category has the highest average transaction value?

SELECT
product_category,
COUNT(*) AS total_transactions,
SUM(total_amount) AS total_revenue,
ROUND(AVG(total_amount), 2) AS average_order_value
FROM retail_sales
GROUP BY product_category
ORDER BY average_order_value DESC;

-- =====================================================
-- 9. REPEAT VS ONE-TIME CUSTOMERS
-- =====================================================
-- Business Question:
-- How many customers are repeat buyers?

SELECT
COUNT(*) AS total_customers,
SUM(CASE WHEN purchase_count > 1 THEN 1 ELSE 0 END) AS repeat_customers,
SUM(CASE WHEN purchase_count = 1 THEN 1 ELSE 0 END) AS one_time_customers
FROM (
SELECT
customer_id,
COUNT(*) AS purchase_count
FROM retail_sales
GROUP BY customer_id
) AS customer_purchases;

-- =====================================================
-- 10. CUSTOMER VALUE SEGMENTS
-- =====================================================
-- Business Question:
-- How can customers be segmented based on spending?

SELECT
customer_segment,
COUNT(*) AS number_of_customers,
ROUND(SUM(total_spent), 2) AS total_revenue,
ROUND(AVG(total_spent), 2) AS average_customer_spending
FROM (
SELECT
customer_id,
SUM(total_amount) AS total_spent,
CASE
WHEN SUM(total_amount) >= 1000 THEN 'High Value'
WHEN SUM(total_amount) >= 500 THEN 'Medium Value'
ELSE 'Low Value'
END AS customer_segment
FROM retail_sales
GROUP BY customer_id
) AS customer_segments
GROUP BY customer_segment
ORDER BY total_revenue DESC;
