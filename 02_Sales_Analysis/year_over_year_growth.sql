
USE workfirst;

/*
=================================================
PROJECT: SALES PERFORMANCE ANALYSIS
FILE: YEAR-OVER-YEAR SALES GROWTH

BUSINESS QUESTIONS:
1. What was the revenue generated each year?
2. How much did revenue increase or decrease?
3. What was the percentage growth compared
   with the previous year?

OBJECTIVE:
Evaluate annual revenue growth and identify
changes in business performance over time.
=================================================
*/

-- 1. Calculate yearly revenue and year-over-year growth.
WITH yearly_sales AS (
    SELECT
        YEAR(`Order Date`) AS order_year,
        SUM(`Sales`) AS total_revenue
    FROM train_cleaning
    WHERE `Order Date` IS NOT NULL
    GROUP BY YEAR(`Order Date`)
)

SELECT
    order_year,
    ROUND(total_revenue, 2) AS current_year_sales,
    ROUND(
        LAG(total_revenue) OVER (ORDER BY order_year), 2
    ) AS previous_year_sales,
    ROUND(
        total_revenue - LAG(total_revenue) OVER (ORDER BY order_year),
        2
    ) AS revenue_change,
    ROUND(
        100.0 * (
            total_revenue - LAG(total_revenue) OVER (ORDER BY order_year)
        ) / NULLIF(
            LAG(total_revenue) OVER (ORDER BY order_year), 0
        ),
        2
    ) AS percentage_growth
FROM yearly_sales
ORDER BY order_year;

-- INSIGHT:
-- Annual revenue and year-over-year (YoY) growth were calculated
-- from 2015 to 2018 using a CTE and the LAG() window function.
-- NULLIF() was used to prevent division-by-zero errors when
-- calculating percentage growth.
--
-- Revenue increased from 7,740.39 in 2015 to 10,936.89 in 2016,
-- representing a growth of 41.30% (3,196.50). The year 2016
-- recorded the highest annual revenue during the period analysed.
--
-- Revenue declined by 33.64% (3,679.25) in 2017 to 7,257.64.
-- The decline continued in 2018, with revenue falling by 63.14%
-- (4,582.63) to 2,675.02.
--
-- Overall, annual revenue decreased by approximately 75.54%
-- from its 2016 peak to 2018, indicating a significant decline
-- in sales performance over the final two years analysed.
