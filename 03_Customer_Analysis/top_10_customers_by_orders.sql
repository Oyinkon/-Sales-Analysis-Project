
USE workfirst;

/*
=================================================
PROJECT: SALES PERFORMANCE ANALYSIS
FILE: TOP 10 CUSTOMERS BY ORDERS

BUSINESS QUESTIONS:
1. Which 10 customers place the highest number of orders?
2. How much revenue does each customer generate?
3. What is the average order value for each customer?

OBJECTIVE:
Identify the most frequent customers based
on their total number of orders.
=================================================
*/

-- 1. Identify the top 10 customers by number of orders.
SELECT
    `Customer ID`,
    `Customer Name`,
    `Segment`,
    COUNT(DISTINCT `Order ID`) AS total_orders,
    ROUND(SUM(`Sales`), 2) AS total_sales,
    ROUND(
        SUM(`Sales`) / COUNT(DISTINCT `Order ID`), 2
    ) AS average_order_value
FROM train_cleaning
GROUP BY
    `Customer ID`,
    `Customer Name`,
    `Segment`
ORDER BY total_orders DESC, total_sales DESC
LIMIT 10;

-- INSIGHT:
-- The top 10 customers were ranked by total orders in descending
-- order, with total sales used as the secondary ranking criterion.
--
-- Only 3 customers placed multiple orders, with 2 orders each.
-- All three belonged to the Consumer segment:
-- Tracy Blumstein (TB-21520) generated 3,341.63 in sales,
-- Joel Eaton (JE-15745) generated 1,021.06, and
-- Patrick O'Donnell (PO-18865) generated 513.92.
-- Together, these customers accounted for all 3 repeat orders
-- beyond the first order placed by each customer.
--
-- However, the highest individual customer revenue came from
-- Brosina Hoffman (BH-11710), a one-time Consumer customer,
-- who generated 3,714.30 from a single order.
--
-- Other high-revenue customers included Corporate customers
-- Gene Hale (1,288.46) and Brendan Sweed (1,280.99),
-- as well as Home Office customer Steve Nguyen (1,228.95).
--
-- The top 10 customers represented approximately 14.49%
-- of the 69 unique customers but generated 15,473.05,
-- accounting for 54.08% of total revenue (28,609.94).
--
-- Overall, the results show that a relatively small group
-- of customers contributed more than half of total revenue,
-- while repeat purchasing was limited to three Consumer customers.
