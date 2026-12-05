
USE workfirst;

/*
=================================================
PROJECT: SALES PERFORMANCE ANALYSIS
FILE: MONTHLY SALES ANALYSIS

BUSINESS QUESTIONS:
1. What is the total revenue generated each month?
2. How many orders are placed each month?
3. Which months record the highest and lowest sales?
4. How does customer activity change monthly?

OBJECTIVE:
Analyse monthly sales trends and identify
patterns in revenue and customer activity.
=================================================
*/

-- 1. Analyse sales performance by month and year.
SELECT
    YEAR(`Order Date`) AS order_year,
    MONTH(`Order Date`) AS order_month,
    COUNT(DISTINCT `Order ID`) AS total_orders,
     COUNT(DISTINCT `Customer ID`) AS unique_customers,
    ROUND(SUM(`Sales`), 2) AS total_sales,
    ROUND(SUM(`Sales`) / COUNT(DISTINCT `Order ID`), 2) AS avg_order_value
FROM train_cleaning
GROUP BY order_year, order_month
ORDER BY order_year, order_month;

-- INSIGHT:
-- The analysis covered 33 active year-month periods between 2015 and 2018.
-- September 2016 recorded the highest monthly revenue at 5,240.12,
-- with 4 orders and an average order value (AOV) of 1,310.03.
-- This was followed by June 2015 with 3,714.30 from 1 order,
-- and December 2017 with 3,229.82 from 6 orders.
--
-- April 2018 recorded the lowest monthly revenue at 15.55,
-- followed by June 2018 (51.31), May 2015 (55.50),
-- and October 2018 (55.62).
--
-- The results show that high monthly revenue was not always driven
-- by a high number of orders. For example, June 2015 generated
-- substantial revenue from a single order, while December 2017
-- recorded strong revenue across 6 orders.
--
-- Additionally, total_orders equalled unique_customers in every
-- active month, indicating that each customer placed one order
-- per month within the periods analysed.
