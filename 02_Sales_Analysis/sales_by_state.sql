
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
-- Across all 26 active states in `train_cleaning`, revenue is heavily concentrated: the top 3
-- states—California (6,019.33; 21.04%), Pennsylvania (3,476.75; 12.15%), and Texas (3,424.96;
-- 11.97%)—account for 45.16% of total revenue, while the top 5 (adding New York at 1,843.41 and
-- Illinois at 1,710.71) generate 57.58%. California leads on order volume (13 orders, 463.03 AOV),
-- whereas Pennsylvania ranks #2 on just 3 orders due to the dataset's highest state AOV (1,158.92),
-- followed by Kentucky (993.90 AOV) and Missouri (839.43 AOV). Conversely, Minnesota records 5
-- orders yet generates only 290.65 (58.13 AOV), and Oregon sits at the bottom with 5.68 (0.02%).
