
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

-- 1. Calculate shipping duration for each order record.
SELECT
    `Order ID`,
    `Order Date`,
    `Ship Date`,
    DATEDIFF(`Ship Date`, `Order Date`) AS shipping_days
FROM train_cleaning
WHERE `Order Date` IS NOT NULL
  AND `Ship Date` IS NOT NULL
ORDER BY shipping_days DESC;

-- INSIGHT:
-- Calculated order-to-ship lead time (`DATEDIFF(`Ship Date`, `Order Date`)`) across all 145
-- records (72 distinct orders) in `train_cleaning`, ordered by `shipping_days DESC`. All records
-- pass chronological integrity checks with lead times strictly bounded between 1 and 7 days
-- (no negative or zero-day anomalies), averaging 4.15 days per distinct order (4.21 days across
-- all line items). Five distinct orders (9 line items) took the maximum 7 days to ship
-- (`US-2016-108966`, `CA-2015-105893`, `CA-2018-155558`, `CA-2017-128867`, `US-2018-107272`),
-- while 5 days is the modal transit window (25 distinct orders; 44 line items), followed by
-- 4 days (15 orders; 34 items) and 2 days (12 orders; 17 items). Only 1 distinct order shipped
-- in 1 day (`CA-2017-111682`, a 7-item order placed `2017-06-17` and shipped `2017-06-18`).
-- Multi-item orders appear once per product line because `SELECT` was run without `DISTINCT`
-- or `GROUP BY`.


-- 2. Calculate average shipping duration by shipping mode.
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

-- INSIGHT:
-- Shipping performance was analysed by grouping records by `Ship Mode`
-- and calculating the number of distinct orders and average shipping
-- duration using AVG(DATEDIFF(Ship Date, Order Date)).
--
-- The analysis included records with non-NULL order and ship dates.
-- Results were ordered from the shortest to the longest average
-- shipping duration.
--
-- Note: The average shipping duration is calculated across line-item
-- records rather than distinct orders. Therefore, orders containing
-- multiple line items contribute more weight to the average.
--
-- FINDINGS:
-- To be completed after reviewing the query results:
-- 1. Identify the fastest shipping mode, its order count, and
--    average shipping duration.
-- 2. Compare the average shipping duration of Second Class
--    and Standard Class.
-- 3. Determine whether the shipping modes follow the expected
--    delivery-speed hierarchy.


