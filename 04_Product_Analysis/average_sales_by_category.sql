
USE workfirst;

/*
=================================================
PROJECT: SALES PERFORMANCE ANALYSIS
FILE: AVERAGE SALES BY CATEGORY

BUSINESS QUESTIONS:
1. What is the average sales value per record
   in each product category?
2. How many transaction records are in each category?
3. Which category has the highest average sales value?

OBJECTIVE:
Compare average sales values across product categories
to understand their transaction-level performance.
=================================================
*/

-- 1. Calculate average sales by product category.
SELECT
    `Category`,
    COUNT(*) AS total_records,
    ROUND(AVG(`Sales`), 2) AS average_sales_per_record,
    ROUND(SUM(`Sales`), 2) AS total_revenue
FROM train_cleaning
GROUP BY `Category`
ORDER BY average_sales_per_record DESC;

-- INSIGHT:
-- To be completed after reviewing the query results.
