
USE workfirst;

/*
=================================================
PROJECT: SALES PERFORMANCE ANALYSIS
FILE: CATEGORY ANALYSIS

BUSINESS QUESTIONS:
1. Which product category generates the highest revenue?
2. How many orders does each category receive?
3. What percentage of total revenue comes from each category?
4. What is the average sales value per transaction record?

OBJECTIVE:
Evaluate sales performance across product categories
and identify the strongest revenue contributors.
=================================================
*/

-- 1. Analyse sales performance by product category.
SELECT
    `Category`,
    COUNT(DISTINCT `Order ID`) AS total_orders,
    COUNT(*) AS total_records,
    ROUND(SUM(`Sales`), 2) AS total_revenue,
    ROUND(
        100.0 * SUM(`Sales`) / SUM(SUM(`Sales`)) OVER (),
        2
    ) AS percentage_of_total_revenue,
    ROUND(AVG(`Sales`), 2) AS avg_sales_per_record
FROM train_cleaning
GROUP BY `Category`
ORDER BY total_revenue DESC;

-- INSIGHT:
-- To be completed after reviewing the query results.
