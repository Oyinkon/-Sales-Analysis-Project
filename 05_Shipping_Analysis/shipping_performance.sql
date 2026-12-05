
USE workfirst;

/*
=================================================
PROJECT: SALES PERFORMANCE ANALYSIS
FILE: SHIPPING PERFORMANCE ANALYSIS

BUSINESS QUESTIONS:
1. How many orders use each shipping mode?
2. What is the average shipping duration?
3. Which shipping mode has the shortest average
   shipping duration?
4. What is the average shipping duration by category?

OBJECTIVE:
Evaluate shipping performance using order counts
and the time taken to ship products.
=================================================
*/

-- 1. Analyse the number of orders by shipping mode.
SELECT
    `Ship Mode`,
    COUNT(DISTINCT `Order ID`) AS total_orders
FROM train_cleaning
GROUP BY `Ship Mode`
ORDER BY total_orders DESC;


-- 2. Calculate shipping duration for each order record.
SELECT
    `Order ID`,
    `Order Date`,
    `Ship Date`,
    DATEDIFF(`Ship Date`, `Order Date`) AS shipping_days
FROM train_cleaning
WHERE `Order Date` IS NOT NULL
  AND `Ship Date` IS NOT NULL
ORDER BY shipping_days DESC;


-- 3. Identify the longest shipping duration.
SELECT
    MAX(DATEDIFF(`Ship Date`, `Order Date`)) AS longest_shipping_days
FROM train_cleaning
WHERE `Order Date` IS NOT NULL
  AND `Ship Date` IS NOT NULL;


-- 4. Calculate average shipping duration by shipping mode.
SELECT
    `Ship Mode`,
    COUNT(DISTINCT `Order ID`) AS total_orders,
    ROUND(
        AVG(DATEDIFF(`Ship Date`, `Order Date`)), 2
    ) AS average_shipping_days
FROM train_cleaning
WHERE `Order Date` IS NOT NULL
  AND `Ship Date` IS NOT NULL
GROUP BY `Ship Mode`
ORDER BY average_shipping_days;


-- 5. Calculate average shipping duration by product category.
SELECT
    `Category`,
    ROUND(
        AVG(DATEDIFF(`Ship Date`, `Order Date`)), 2
    ) AS average_shipping_days
FROM train_cleaning
WHERE `Order Date` IS NOT NULL
  AND `Ship Date` IS NOT NULL
GROUP BY `Category`
ORDER BY average_shipping_days;


-- INSIGHT:
-- To be completed after reviewing the query results.
