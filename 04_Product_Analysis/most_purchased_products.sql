
USE workfirst;

/*
=================================================
PROJECT: SALES PERFORMANCE ANALYSIS
FILE: MOST PURCHASED PRODUCTS

BUSINESS QUESTIONS:
1. Which products appear most frequently in orders?
2. How many unique orders contain each product?
3. How much revenue does each product generate?

OBJECTIVE:
Identify frequently purchased products based
on the number of distinct orders containing them.
=================================================
*/

-- 1. Identify the 10 most frequently purchased products.
SELECT
    `Product ID`,
    `Product Name`,
    `Category`,
    `Sub-Category`,
    COUNT(DISTINCT `Order ID`) AS total_orders,
    COUNT(*) AS total_records,
    ROUND(SUM(`Sales`), 2) AS total_sales
FROM train_cleaning
GROUP BY
    `Product ID`,
    `Product Name`,
    `Category`,
    `Sub-Category`
ORDER BY total_orders DESC, total_records DESC
LIMIT 10;

-- INSIGHT:
-- To be completed after reviewing the query results.
