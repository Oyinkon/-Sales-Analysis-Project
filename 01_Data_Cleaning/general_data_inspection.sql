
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
-- To be completed after reviewing the query results.
