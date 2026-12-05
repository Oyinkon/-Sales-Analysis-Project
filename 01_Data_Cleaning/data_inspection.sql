
USE workfirst;

/*
=================================================
PROJECT: SALES PERFORMANCE ANALYSIS
FILE: DATA INSPECTION

BUSINESS QUESTION:
What does the original dataset look like,
and how can we prepare a separate table for cleaning?

OBJECTIVE:
Inspect the original dataset and create a copy
to preserve the original data during cleaning.
=================================================
*/

-- 1. Disable safe update restrictions for this session.
SET SQL_SAFE_UPDATES = 0;

-- 2. Inspect the original dataset.
SELECT *
FROM train1;

-- 3. Create a separate table with the same structure.
CREATE TABLE train_cleaning
LIKE train1;

-- 4. Copy all records into the cleaning table.
INSERT INTO train_cleaning
SELECT *
FROM train1;

-- 5. Inspect the newly created cleaning table.
SELECT *
FROM train_cleaning;


-- INSIGHT:
-- The original dataset (`train1`) was inspected to understand its structure,
-- column types, and record volume before cleaning.
-- A separate copy (`train_cleaning`) was created to preserve the original
-- dataset and support safe data cleaning and validation.
-- Specific observations from the initial data inspection should be added
-- after reviewing the query results.

