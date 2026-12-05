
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
     COUNT(*) AS `total_id`,
    COUNT(DISTINCT `Order ID`) AS total_orders,
    COUNT(DISTINCT `Customer ID`) AS total_customers,
    ROUND(SUM(`Sales`), 2) AS total_revenue,
    ROUND(AVG(`Sales`), 2) AS average_sales_per_record,
    ROUND(
        SUM(`Sales`) / COUNT(DISTINCT `Order ID`), 2
    ) AS average_order_value
FROM train_cleaning;

-- INSIGHT:
-- The `train_cleaning` table contains 145 line-item records,
-- representing 72 distinct orders and 69 unique customers.
-- These transactions generated total revenue of 28,609.94.
--
-- Average sales per line-item record was 197.31, while the
-- average order value (AOV) was 397.36. The higher AOV reflects
-- the fact that each order contained approximately 2.01 line items
-- on average.
--
-- The number of unique customers (69) was close to the number
-- of orders (72), suggesting that most customers placed only
-- one order during the period covered by the dataset.
