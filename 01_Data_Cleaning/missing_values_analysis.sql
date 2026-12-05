
USE workfirst;

/*
=================================================
PROJECT: SALES PERFORMANCE ANALYSIS
FILE: MISSING VALUES ANALYSIS

BUSINESS QUESTIONS:
1. Are there missing values in important columns?
2. Are there blank or whitespace-only values in text columns?

OBJECTIVE:
Identify missing and blank values in the
cleaning table before proceeding with analysis.
=================================================
*/

-- 1. Count missing and blank values in important columns.
SELECT
    SUM(CASE WHEN `Row ID` IS NULL THEN 1 ELSE 0 END) AS missing_row_id,
    SUM(CASE WHEN `Order ID` IS NULL OR TRIM(`Order ID`) = '' THEN 1 ELSE 0 END) AS missing_order_id,
    SUM(CASE WHEN `Order Date` IS NULL THEN 1 ELSE 0 END) AS missing_order_date,
    SUM(CASE WHEN `Ship Date` IS NULL THEN 1 ELSE 0 END) AS missing_ship_date,
    SUM(CASE WHEN `Ship Mode` IS NULL OR TRIM(`Ship Mode`) = '' THEN 1 ELSE 0 END) AS missing_ship_mode,
    SUM(CASE WHEN `Customer ID` IS NULL OR TRIM(`Customer ID`) = '' THEN 1 ELSE 0 END) AS missing_customer_id,
    SUM(CASE WHEN `Customer Name` IS NULL OR TRIM(`Customer Name`) = '' THEN 1 ELSE 0 END) AS missing_customer_name,
    SUM(CASE WHEN `Segment` IS NULL OR TRIM(`Segment`) = '' THEN 1 ELSE 0 END) AS missing_segment,
    SUM(CASE WHEN `Country` IS NULL OR TRIM(`Country`) = '' THEN 1 ELSE 0 END) AS missing_country,
    SUM(CASE WHEN `City` IS NULL OR TRIM(`City`) = '' THEN 1 ELSE 0 END) AS missing_city,
    SUM(CASE WHEN `State` IS NULL OR TRIM(`State`) = '' THEN 1 ELSE 0 END) AS missing_state,
    SUM(CASE WHEN `Postal Code` IS NULL OR TRIM(`Postal Code`) = '' THEN 1 ELSE 0 END) AS missing_postal_code,
    SUM(CASE WHEN `Region` IS NULL OR TRIM(`Region`) = '' THEN 1 ELSE 0 END) AS missing_region,
    SUM(CASE WHEN `Product ID` IS NULL OR TRIM(`Product ID`) = '' THEN 1 ELSE 0 END) AS missing_product_id,
    SUM(CASE WHEN `Category` IS NULL OR TRIM(`Category`) = '' THEN 1 ELSE 0 END) AS missing_category,
    SUM(CASE WHEN `Sub-Category` IS NULL OR TRIM(`Sub-Category`) = '' THEN 1 ELSE 0 END) AS missing_sub_category,
    SUM(CASE WHEN `Product Name` IS NULL OR TRIM(`Product Name`) = '' THEN 1 ELSE 0 END) AS missing_product_name,
    SUM(CASE WHEN `Sales` IS NULL THEN 1 ELSE 0 END) AS missing_sales
FROM train_cleaning;

-- INSIGHT:
-- All 18 columns in `train_cleaning` were checked for missing values
-- using a summary query with SUM(CASE WHEN ...).
-- The checks included IS NULL and TRIM(column) = '' to identify
-- NULL values and blank or whitespace-only entries.
-- Every missing-value count returned 0, confirming that no missing
-- or blank values were found in the columns examined.
-- Therefore, no missing-value imputation or removal of rows due
-- to missing data is required before further analysis.
