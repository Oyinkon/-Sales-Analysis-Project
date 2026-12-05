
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

SELECT
    `Category`,
    COUNT(DISTINCT `Customer ID`) AS unique_customers,
    COUNT(DISTINCT `Order ID`) AS total_orders,
    ROUND(SUM(`Sales`), 2) AS total_revenue,
    ROUND(AVG(`Sales`), 2) AS average_sales_per_item
FROM train_cleaning
GROUP BY `Category`
ORDER BY total_revenue DESC;

-- INSIGHT:
-- Sales were grouped by `Category` and ranked by total revenue
-- in descending order to compare customer reach, order volume,
-- revenue contribution, and average sales per line-item record.
--
-- `Furniture` generated the highest revenue at 13,811.01,
-- representing 48.27% of total revenue. It recorded 27 orders
-- from 26 unique customers and the highest average sales per
-- line-item record at 406.21.
--
-- `Office Supplies` had the widest customer and order reach,
-- with 51 unique customers and 52 category-level order counts.
-- This category accounted for 8,322.77 (29.09%) of total revenue,
-- with average sales per line-item record of 95.66.
--
-- `Technology` ranked third, generating 6,476.15 (22.64%)
-- from 21 category-level orders and 21 unique customers.
-- Its average sales per line-item record was 269.84.
--
-- The category-level order counts sum to 100 rather than 72
-- because some orders contain products from more than one category.
-- Therefore, the same order can be counted under multiple categories.
--
-- Overall, Furniture contributed the most revenue, while Office
-- Supplies reached the largest number of customers.
