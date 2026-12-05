
USE workfirst;

/*
=================================================
PROJECT: SALES PERFORMANCE ANALYSIS
FILE: MONTHLY SALES ANALYSIS

BUSINESS QUESTIONS:
1. What is the total revenue generated each month?
2. How many orders are placed each month?
3. Which months record the highest and lowest sales?
4. How does customer activity change monthly?

OBJECTIVE:
Analyse monthly sales trends and identify
patterns in revenue and customer activity.
=================================================
*/

-- 1. Analyse sales performance by month and year.
SELECT
    YEAR(`Order Date`) AS order_year,
    MONTH(`Order Date`) AS order_month,
    MONTHNAME(`Order Date`) AS month_name,
    COUNT(DISTINCT `Order ID`) AS total_orders,
    COUNT(DISTINCT `Customer ID`) AS unique_customers,
    ROUND(SUM(`Sales`), 2) AS total_revenue
FROM train_cleaning
WHERE `Order Date` IS NOT NULL
GROUP BY
    YEAR(`Order Date`),
    MONTH(`Order Date`),
    MONTHNAME(`Order Date`)
ORDER BY
    order_year,
    order_month;

-- INSIGHT:
-- To be completed after reviewing the query results.
