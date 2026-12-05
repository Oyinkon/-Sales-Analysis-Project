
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
-- Revenue across the 26 active states is concentrated among a few
-- leading states. California generated the highest revenue at 6,019.33
-- (21.04%), followed by Pennsylvania at 3,476.75 (12.15%) and
-- Texas at 3,424.96 (11.97%).
--
-- Together, these three states contributed 45.16% of total revenue.
-- The top five states, including New York (1,843.41) and Illinois
-- (1,710.71), accounted for 57.58% of total revenue.
--
-- California recorded the highest order volume with 13 orders
-- and an AOV of 463.03. Pennsylvania ranked second in revenue
-- despite having only 3 orders, recording the highest state AOV
-- at 1,158.92. Kentucky (993.90) and Missouri (839.43) also
-- recorded high average order values.
--
-- In contrast, Minnesota generated 290.65 from 5 orders,
-- with an AOV of 58.13, while Oregon recorded the lowest revenue
-- at 5.68 (0.02% of total revenue).
--
-- These results show that high revenue can be driven by either
-- a larger number of orders or a higher average order value.
