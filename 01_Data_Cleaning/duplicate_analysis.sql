
USE workfirst;

/*
=================================================
PROJECT: SALES PERFORMANCE ANALYSIS
FILE: DUPLICATE ANALYSIS

BUSINESS QUESTION:
Are there duplicate records in the dataset?

OBJECTIVE:
Identify duplicate rows using ROW_NUMBER().
Records with row_num greater than 1 are duplicates.
=================================================
*/

-- 1. Identify duplicate records using a CTE.

WITH duplicate_cte AS (
    SELECT *,
        ROW_NUMBER() OVER (
            PARTITION BY
                `order id`,
                `order date`,
                `ship date`,
                `ship mode`,
                `customer id`,
                `customer name`,
                `segment`,
                `country`,
                `city`,
                `state`,
                `postal code`,
                `region`,
                `product id`,
                `category`,
                `sub-category`,
                `product name`,
                `sales`
        ) AS row_num
    FROM train_cleaning
)

-- 2. Display records identified as duplicates.
SELECT *
FROM duplicate_cte
WHERE row_num > 1;


-- INSIGHT:
-- The `Row ID` column was initially included in the PARTITION BY clause.
-- However, it was removed because each record has its own row identifier,
-- which could prevent the detection of duplicate business transactions.
-- Duplicate analysis was then performed using the remaining transaction
-- attributes, from `Order ID` to `Sales`.
-- The query returned no duplicate records, indicating that no duplicates
-- were found at the selected transaction level.

