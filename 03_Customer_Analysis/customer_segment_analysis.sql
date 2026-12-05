
USE workfirst;

/*
=================================================
PROJECT: SALES PERFORMANCE ANALYSIS
FILE: CUSTOMER SEGMENT ANALYSIS

BUSINESS QUESTIONS:
1. How many unique customers belong to each segment?
2. How many orders does each segment place?
3. How much revenue does each segment generate?
4. What is the average order value for each segment?

OBJECTIVE:
Understand customer distribution and sales
contribution across different customer segments.
=================================================
*/

-- 1. Analyse customer activity and sales by segment.
SELECT
    `Segment`,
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
GROUP BY `Segment`
ORDER BY total_revenue DESC;

-- INSIGHT:
-- To be completed after reviewing the query results.
