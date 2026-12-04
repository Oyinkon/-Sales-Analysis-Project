
USE workfirst;

/*
=================================================
PROJECT: SALES PERFORMANCE ANALYSIS
FILE: SALES BY SHIPPING MODE

BUSINESS QUESTIONS:
1. How much revenue does each shipping mode generate?
2. How many orders use each shipping mode?
3. Which shipping mode contributes the most revenue?

OBJECTIVE:
Compare sales performance across different
shipping modes.
=================================================
*/

-- 1. Analyse sales performance by shipping mode.
SELECT
    `Ship Mode`,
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
GROUP BY `Ship Mode`
ORDER BY total_revenue DESC;

-- INSIGHT:
-- To be completed after reviewing the query results.
