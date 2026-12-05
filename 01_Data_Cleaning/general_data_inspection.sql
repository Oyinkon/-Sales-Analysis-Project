
USE workfirst;

/*
=================================================
PROJECT: SALES PERFORMANCE ANALYSIS
FILE: GENERAL DATA INSPECTION

BUSINESS QUESTIONS:
1. What records belong to California?
2. What values are stored in the Order Date column?

OBJECTIVE:
Explore specific records and inspect the Order Date
column before performing data cleaning.
=================================================
*/

-- 1. Inspect records belonging to California.
SELECT *
FROM train_cleaning
WHERE state = 'california';

-- 2. Inspect the Order Date column.
SELECT `Order Date`
FROM train_cleaning;


-- INSIGHT:
-- Filtering the dataset by California returned records from cities
-- including Los Angeles, San Francisco, Roseville, and Pasadena.
-- The records include Consumer, Corporate, and Home Office customers
-- across different years, from 2015 to 2018.
-- The Order Date and Ship Date columns display dates in YYYY-MM-DD format,
-- confirming the expected date representation after conversion.
-- This inspection confirmed that regional filtering works and that
-- the dataset contains useful information for further geographical
-- and sales performance analysis.
