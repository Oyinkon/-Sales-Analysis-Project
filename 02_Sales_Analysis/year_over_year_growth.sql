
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
-- To be completed after reviewing the query results.
