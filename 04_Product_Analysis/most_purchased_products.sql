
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
-- The top 10 products were ranked by purchase frequency
-- (`times_purchased`) in descending order, with total sales
-- used as the secondary ranking criterion.
--
-- Product demand was distributed across the catalogue.
-- Only 7 products appeared more than once, with each appearing
-- in 2 distinct orders. Additionally, `times_purchased` equalled
-- `unique_orders` for every product, indicating that no product
-- appeared more than once within the same order.
--
-- Among the repeat-purchased products, `Bretford CR4500 Series
-- Slim Rectangular Table` (FUR-TA-10000577) generated the highest
-- revenue at 2,002.21 from 2 orders. It was followed by
-- `Safco Industrial Wire Shelving` (OFF-ST-10003656),
-- which generated 902.31 from 2 orders.
--
-- Lower-value products, including `DXL Angle-View Binders`
-- (49.34) and `Longer-Life Soft White Bulbs` (49.28),
-- also appeared in 2 orders each.
--
-- Since purchase frequency was the primary ranking criterion,
-- some high-revenue products purchased only once appeared
-- at ranks 8–10. These included `Riverside Palais Royal
-- Lawyers Bookcase` (3,083.43), `Chromcraft Rectangular
-- Conference Tables` (1,706.18), and `Hunt BOSTON Model 1606
-- High-Volume Electric Pencil Sharpener` (1,113.02).
--
-- Collectively, the top 10 products generated 9,408.52,
-- representing 32.89% of total revenue.
--
-- Overall, the results show that purchase frequency and revenue
-- are different measures of product performance. Some products
-- were purchased repeatedly, while others generated substantial
-- revenue from a single order.
