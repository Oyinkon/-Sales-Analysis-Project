
USE workfirst;

/*
=================================================
PROJECT: SALES PERFORMANCE ANALYSIS
FILE: DATE CONVERSION

BUSINESS QUESTIONS:
1. Are Order Date values stored in a format SQL recognises?
2. Are Ship Date values stored in a format SQL recognises?

OBJECTIVE:
Convert Order Date and Ship Date into proper SQL DATE
formats to support accurate date-based analysis.
=================================================
*/

-- 1. Preview Order Date and its converted format.
SELECT
    `Order Date` AS raw_date,
    STR_TO_DATE(`Order Date`, '%d/%m/%Y') AS sql_date
FROM train_cleaning;

-- 2. Convert Order Date values.
UPDATE train_cleaning
SET `Order Date` = STR_TO_DATE(`Order Date`, '%d/%m/%Y');

-- 3. Change Order Date data type to DATE.
ALTER TABLE train_cleaning
MODIFY COLUMN `Order Date` DATE;

-- 4. Preview Ship Date and its converted format.
SELECT
    `Ship Date` AS raw_date,
    STR_TO_DATE(`Ship Date`, '%d/%m/%Y') AS sql_date
FROM train_cleaning;

-- 5. Convert Ship Date values.
UPDATE train_cleaning
SET `Ship Date` = STR_TO_DATE(`Ship Date`, '%d/%m/%Y');

-- 6. Change Ship Date data type to DATE.
ALTER TABLE train_cleaning
MODIFY COLUMN `Ship Date` DATE;

-- 7. Inspect the dataset after date conversion.
SELECT *
FROM train_cleaning;


-- INSIGHT:
-- The `Order Date` and `Ship Date` columns were initially stored as text
-- rather than native SQL DATE values.
-- The STR_TO_DATE() function was used to convert the day-first date format
-- (%d/%m/%Y) into valid SQL dates.
-- Both columns were then changed to the DATE data type to support accurate
-- date calculations, chronological sorting, and time-based sales analysis.
-- This also allows the calculation of shipping duration.
-- Any values that failed conversion should be identified and investigated.

