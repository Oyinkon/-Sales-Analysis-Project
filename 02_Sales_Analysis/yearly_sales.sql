
USE workfirst;

/*
=================================================
PROJECT: SALES PERFORMANCE ANALYSIS
FILE: YEARLY SALES ANALYSIS

BUSINESS QUESTIONS:
1. What is the total revenue generated each year?
2. How many orders were placed each year?
3. How many customers made purchases each year?
4. What is the average order value each year?

OBJECTIVE:
Evaluate annual sales performance and identify
changes in revenue and customer activity over time.
=================================================
*/

-- 1. Analyse overall sales performance by year.
SELECT
    YEAR(`Order Date`) AS order_year,
    COUNT(DISTINCT `Order ID`) AS total_orders,
    COUNT(DISTINCT `Customer ID`) AS unique_customers,
    ROUND(SUM(`Sales`), 2) AS total_revenue,
    ROUND(
        SUM(`Sales`) / COUNT(DISTINCT `Order ID`), 2
    ) AS average_order_value
FROM train_cleaning
WHERE `Order Date` IS NOT NULL
GROUP BY YEAR(`Order Date`)
ORDER BY order_year;

-- INSIGHT:
-- To be completed after reviewing the query results.
