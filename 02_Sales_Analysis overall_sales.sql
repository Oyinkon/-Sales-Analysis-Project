
USE workfirst;

/*
=================================================
PROJECT: SALES PERFORMANCE ANALYSIS
FILE: OVERALL SALES ANALYSIS

BUSINESS QUESTIONS:
1. What is the total revenue generated?
2. How many orders were placed?
3. How many customers made purchases?
4. What is the average sales value per order?

OBJECTIVE:
Evaluate the overall sales performance
using key business metrics.
=================================================
*/

-- 1. Calculate key overall sales metrics.
SELECT
    COUNT(DISTINCT `Order ID`) AS total_orders,
    COUNT(DISTINCT `Customer ID`) AS total_customers,
    ROUND(SUM(`Sales`), 2) AS total_revenue,
    ROUND(AVG(`Sales`), 2) AS average_sales_per_record,
    ROUND(
        SUM(`Sales`) / COUNT(DISTINCT `Order ID`), 2
    ) AS average_order_value
FROM train_cleaning;

-- INSIGHT:
-- To be completed after reviewing the query results.

