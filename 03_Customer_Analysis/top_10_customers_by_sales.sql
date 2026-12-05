
USE workfirst;

/*
=================================================
PROJECT: SALES PERFORMANCE ANALYSIS
FILE: TOP 10 CUSTOMERS BY SALES

BUSINESS QUESTIONS:
1. Who are the top 10 customers by total sales?
2. How many orders did each customer place?
3. What is the average order value for each customer?

OBJECTIVE:
Identify the highest-value customers based
on their total sales contribution.
=================================================
*/

-- 1. Identify the top 10 customers by total sales.
SELECT
    `Customer ID`,
    `Customer Name`,
    `Segment`,
    COUNT(DISTINCT `Order ID`) AS total_orders,
    COUNT(*) AS items_purchased,
    ROUND(SUM(`Sales`), 2) AS total_sales,
    ROUND(
        SUM(`Sales`) / COUNT(DISTINCT `Order ID`), 2
    ) AS average_order_value
FROM train_cleaning
GROUP BY
    `Customer ID`,
    `Customer Name`,
    `Segment`
ORDER BY total_sales DESC
LIMIT 10;

-- INSIGHT:
-- To be completed after reviewing the query results.
