
USE workfirst;

/*
=================================================
PROJECT: SALES PERFORMANCE ANALYSIS
FILE: SALES BY STATE

BUSINESS QUESTIONS:
1. Which states generate the highest revenue?
2. How many orders are placed in each state?
3. How many customers purchase from each state?
4. What percentage of total revenue comes from each state?

OBJECTIVE:
Evaluate sales performance across different
states and identify the strongest markets.
=================================================
*/

-- 1. Analyse sales performance by state.
SELECT
    `State`,
    COUNT(DISTINCT `Customer ID`) AS unique_customers,
    COUNT(DISTINCT `Order ID`) AS total_orders,
    ROUND(SUM(`Sales`), 2) AS total_revenue,
    ROUND(
        100.0 * SUM(`Sales`) / SUM(SUM(`Sales`)) OVER (),
        2
    ) AS percentage_of_total_revenue,
    ROUND(
        SUM(`Sales`) / COUNT(DISTINCT `Order ID`), 2
    ) AS average_order_value
FROM train_cleaning
GROUP BY `State`
ORDER BY total_revenue DESC;

-- INSIGHT:
-- To be completed after reviewing the query results.
