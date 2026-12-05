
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
-- Sales were grouped by `Ship Mode` and ranked by total revenue
-- in descending order. A window function was used to calculate
-- each shipping mode's percentage contribution to total revenue.
--
-- `Standard Class` recorded the strongest performance, accounting
-- for 43 of the 72 orders (59.72%) and generating 21,699.97 in revenue,
-- representing 75.85% of total revenue. It also recorded the highest
-- average order value (AOV) at 504.65.
--
-- `Second Class` ranked second in revenue, generating 3,644.79
-- (12.74%) from 19 orders, with an AOV of 191.83.
--
-- `First Class` ranked third in revenue, generating 3,265.18
-- (11.41%) from 10 orders, with an AOV of 326.52.
--
-- Although `Second Class` handled more orders than `First Class`,
-- `First Class` recorded a higher average order value.
-- Overall, `Standard Class` generated the largest revenue contribution
-- and had the highest AOV among the shipping modes.
