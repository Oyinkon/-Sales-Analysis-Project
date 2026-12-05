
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
-- Calculated annual revenue and year-over-year (YoY) growth from 2015 to 2018 using the `yearly_sales`
-- CTE and `LAG()` window function (with `NULLIF` protecting against division by zero). Starting from
-- a 2015 baseline of 7,740.39 (`NULL` prior-year comparison), revenue surged +41.30% (+3,196.50) to
-- a 4-year peak of 10,936.89 in 2016. Performance then reversed sharply, falling -33.64% (-3,679.25)
-- to 7,257.64 in 2017 and plunging -63.14% (-4,582.63) to 2,675.02 in 2018—representing an overall
-- 75.54% decline from the 2016 peak.
