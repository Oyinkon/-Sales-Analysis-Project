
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
-- Sales were grouped by `Segment` and ranked by total revenue
-- in descending order. A window function was used to calculate
-- each segment's percentage contribution to total revenue.
--
-- The `Consumer` segment generated the highest revenue at 19,343.59,
-- representing 67.61% of total sales. It recorded 39 orders from
-- 36 unique customers and the highest average order value (AOV)
-- at 495.99.
--
-- `Corporate` ranked second, generating 5,715.72 (19.98%)
-- from 20 orders and 20 unique customers, with an AOV of 285.79.
--
-- `Home Office` ranked third, generating 3,550.63 (12.41%)
-- from 13 orders and 13 unique customers, with an AOV of 273.13.
--
-- The Consumer segment was the only segment with more orders
-- than unique customers, indicating repeat purchases by some
-- customers. Corporate and Home Office each recorded a one-to-one
-- relationship between orders and unique customers.
--
-- Overall, the Consumer segment contributed the largest share
-- of revenue and recorded the highest average order value.
