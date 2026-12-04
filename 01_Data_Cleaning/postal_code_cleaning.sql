
USE workfirst;

/*
=================================================
PROJECT: SALES PERFORMANCE ANALYSIS
FILE: POSTAL CODE CLEANING

BUSINESS QUESTIONS:
1. Are there missing or blank values in the Segment column?
2. Are there missing postal codes?
3. Are United States postal codes consistently formatted?

OBJECTIVE:
Standardise postal codes, correct a known missing
postal code, and inspect missing Segment values.
=================================================
*/

-- 1. Change Postal Code to VARCHAR.
-- This preserves leading zeros in postal codes.
ALTER TABLE train_cleaning
MODIFY COLUMN `Postal Code` VARCHAR(10);

-- 2. Check for missing or blank Segment values.
SELECT *
FROM train_cleaning
WHERE `Segment` IS NULL
   OR TRIM(`Segment`) = '';

-- 3. Correct the known missing postal code for Burlington, Vermont.
UPDATE train_cleaning
SET `Postal Code` = '05401'
WHERE `City` = 'Burlington'
  AND `State` = 'Vermont'
  AND (`Postal Code` IS NULL OR TRIM(`Postal Code`) = '');

-- 4. Add leading zeros to four-digit United States postal codes.
UPDATE train_cleaning
SET `Postal Code` = LPAD(`Postal Code`, 5, '0')
WHERE `Country` = 'United States'
  AND LENGTH(`Postal Code`) = 4;

-- INSIGHT:
-- To be completed after reviewing the query results.
