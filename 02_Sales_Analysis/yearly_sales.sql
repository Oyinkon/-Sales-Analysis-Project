
USE workfirst;

/*
=================================================
PROJECT: SALES PERFORMANCE ANALYSIS
FILE: YEARLY SALES ANALYSIS

BUSINESS QUESTIONS:
1. What is the total revenue generated each year?
2. How many orders were placed each year?
3. How many customers made purchases each year?
4. What is the average order value each year?

OBJECTIVE:
Evaluate annual sales performance and identify
changes in revenue and customer activity over time.
=================================================
*/

-- 1. Analyse overall sales performance by year.
SELECT
    YEAR(`Order Date`) AS order_year,
    COUNT(DISTINCT `Order ID`) AS total_orders,
    COUNT(DISTINCT `Customer ID`) AS unique_customers,
    ROUND(SUM(`Sales`), 2) AS total_revenue,
    ROUND(
        SUM(`Sales`) / COUNT(DISTINCT `Order ID`), 2
    ) AS average_order_value
FROM train_cleaning
WHERE `Order Date` IS NOT NULL
GROUP BY YEAR(`Order Date`)
ORDER BY order_year;

-- INSIGHT:
-- Annual sales performance from 2015 to 2018 was analysed using
-- total orders, unique customers, total revenue, and average
-- order value (AOV).
--
-- Revenue peaked in 2016 at 10,936.89, generated from 16 orders,
-- with an AOV of 683.56.
--
-- In 2017, order volume increased by 56.25% to 25 orders,
-- representing the highest order volume during the period.
-- However, revenue declined to 7,257.64 as AOV fell to 290.31,
-- less than half of its 2016 value.
--
-- In 2018, the business recorded 19 orders, more than the
-- 12 orders in 2015 and 16 orders in 2016. However, AOV
-- declined further to 140.79, representing a 79.40% decrease
-- compared with 2016. Consequently, annual revenue fell to 2,675.02.
--
-- Additionally, unique_customers equalled total_orders in every
-- year, indicating that each customer placed one order per year
-- within the dataset.
--
-- Overall, the results show that declining average order value,
-- rather than declining order volume alone, contributed to the
-- reduction in annual revenue after 2016.
