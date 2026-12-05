
USE workfirst;

/*
=================================================
PROJECT: SALES PERFORMANCE ANALYSIS
FILE: TOP 10 CUSTOMERS BY ORDERS

BUSINESS QUESTIONS:
1. Which 10 customers place the highest number of orders?
2. How much revenue does each customer generate?
3. What is the average order value for each customer?

OBJECTIVE:
Identify the most frequent customers based
on their total number of orders.
=================================================
*/

-- 1. Identify the top 10 customers by number of orders.
SELECT
    `Customer ID`,
    `Customer Name`,
    `Segment`,
    COUNT(DISTINCT `Order ID`) AS total_orders,
    ROUND(SUM(`Sales`), 2) AS total_sales,
    ROUND(
        SUM(`Sales`) / COUNT(DISTINCT `Order ID`), 2
    ) AS average_order_value
FROM train_cleaning
GROUP BY
    `Customer ID`,
    `Customer Name`,
    `Segment`
ORDER BY total_orders DESC, total_sales DESC
LIMIT 10;

-- INSIGHT:
-- To be completed after reviewing the query results.
