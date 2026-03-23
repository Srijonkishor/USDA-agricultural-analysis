-- ============================================================
-- USDA AGRICULTURAL PRODUCTION ANALYSIS
-- Dataset: milk_production, cheese_production, coffee_production,
--          honey_production, yogurt_production, egg_production,
--          state_lookup
-- Author: Srijon
-- ============================================================


-- ============================================================
-- TABLE EXPLORATION
-- Always run SELECT * LIMIT 10 on new tables before analysis
-- ============================================================

SELECT * FROM milk_production LIMIT 10;
SELECT * FROM cheese_production LIMIT 10;
SELECT * FROM coffee_production LIMIT 10;
SELECT * FROM honey_production LIMIT 10;
SELECT * FROM yogurt_production LIMIT 10;
SELECT * FROM egg_production LIMIT 10;
SELECT * FROM state_lookup LIMIT 10;

-- Check distinct years available per table
SELECT DISTINCT year FROM milk_production ORDER BY year;
SELECT DISTINCT year FROM honey_production ORDER BY year;
SELECT DISTINCT year FROM cheese_production ORDER BY year;

-- Check data types
SELECT
    typeof(year) AS year_type,
    typeof(value) AS value_type
FROM milk_production
LIMIT 1;


-- ============================================================
-- QUESTION 1
-- Find the total milk production for 2023
-- ============================================================

SELECT
    SUM(mp.value) AS total_milk_production
FROM milk_production mp
WHERE mp.year = 2023;


-- ============================================================
-- QUESTION 2
-- Which states had cheese production greater than 100 million
-- in April 2023?
-- ============================================================

SELECT
    sl.state,
    cp.value
FROM cheese_production cp
LEFT JOIN state_lookup sl
    ON cp.state_ansi = sl.state_ansi
WHERE cp.year = 2023
    AND cp.period = 'APR'
    AND cp.value > 100000000
    AND sl.state IS NOT NULL;

-- Count of qualifying states
SELECT
    COUNT(DISTINCT sl.state) AS state_count
FROM cheese_production cp
LEFT JOIN state_lookup sl
    ON cp.state_ansi = sl.state_ansi
WHERE cp.year = 2023
    AND cp.period = 'APR'
    AND cp.value > 100000000
    AND sl.state IS NOT NULL;


-- ============================================================
-- QUESTION 3
-- Find states where both honey and milk were produced in 2022
-- Did State_ANSI 35 produce both?
-- ============================================================

SELECT
    hp.state_ansi,
    hp.year
FROM honey_production hp
INNER JOIN milk_production mp
    ON hp.state_ansi = mp.state_ansi
WHERE hp.year = 2022
    AND mp.year = 2022
GROUP BY hp.state_ansi;

-- Verify State_ANSI 35
SELECT DISTINCT state_ansi
FROM honey_production
WHERE year = 2022
    AND state_ansi = 35;

SELECT DISTINCT state_ansi
FROM milk_production
WHERE year = 2022
    AND state_ansi = 35;


-- ============================================================
-- QUESTION 4
-- Find the average honey production for 2022
-- ============================================================

SELECT
    AVG(hp.value) AS average_honey_production
FROM honey_production hp
WHERE hp.year = 2022;


-- ============================================================
-- QUESTION 5
-- List all states with their ANSI codes
-- What is the State_ANSI code for Florida?
-- ============================================================

-- Full list
SELECT
    sl.state,
    sl.state_ansi
FROM state_lookup sl
ORDER BY sl.state;

-- Florida specifically
SELECT *
FROM state_lookup sl
WHERE LOWER(sl.state) = 'florida';


-- ============================================================
-- QUESTION 6
-- List all states with their cheese production values
-- including states that did not produce cheese in April 2023
-- What is the total for New Jersey?
-- ============================================================

SELECT
    sl.state,
    cp.value
FROM state_lookup sl
LEFT JOIN cheese_production cp
    ON sl.state_ansi = cp.state_ansi
    AND cp.year = 2023
    AND cp.period = 'APR';

-- New Jersey specifically
SELECT
    sl.state,
    cp.value
FROM state_lookup sl
LEFT JOIN cheese_production cp
    ON sl.state_ansi = cp.state_ansi
    AND cp.year = 2023
    AND cp.period = 'APR'
WHERE LOWER(sl.state) = 'new jersey';


-- ============================================================
-- QUESTION 7
-- Find total yogurt production for states in 2022
-- that also have cheese production data from 2023
-- ============================================================

SELECT
    SUM(yp.value) AS total_yogurt_production
FROM yogurt_production yp
WHERE yp.year = 2022
    AND yp.state_ansi IN (
        SELECT DISTINCT cp.state_ansi
        FROM cheese_production cp
        WHERE cp.year = 2023
    );


-- ============================================================
-- QUESTION 8
-- List all states from state_lookup missing from
-- milk_production in 2023
-- ============================================================

SELECT
    sl.state
FROM state_lookup sl
LEFT JOIN milk_production mp
    ON sl.state_ansi = mp.state_ansi
    AND mp.year = 2023
WHERE mp.state_ansi IS NULL;


-- ============================================================
-- QUESTION 9
-- Find the total yogurt production for states that also
-- produced cheese in 2022 (per state breakdown)
-- ============================================================

SELECT
    sl.state,
    SUM(yp.value) AS total_yogurt_production
FROM yogurt_production yp
INNER JOIN state_lookup sl
    ON yp.state_ansi = sl.state_ansi
WHERE yp.year = 2022
    AND yp.state_ansi IN (
        SELECT DISTINCT cp.state_ansi
        FROM cheese_production cp
        WHERE cp.year = 2022
    )
GROUP BY sl.state
ORDER BY total_yogurt_production DESC;


-- ============================================================
-- QUESTION 10
-- Find average coffee production for all years where
-- honey production exceeded 1 million
-- ============================================================

SELECT
    AVG(cp.value) AS avg_coffee_production
FROM coffee_production cp
WHERE cp.year IN (
    SELECT DISTINCT hp.year
    FROM honey_production hp
    WHERE hp.value > 1000000
);


-- ============================================================
-- ADDITIONAL PRACTICE QUERIES
-- ============================================================

-- Top 5 honey producing states in 2022
SELECT
    sl.state,
    SUM(hp.value) AS total_honey_production
FROM honey_production hp
LEFT JOIN state_lookup sl
    ON hp.state_ansi = sl.state_ansi
WHERE hp.year = 2022
GROUP BY sl.state
ORDER BY total_honey_production DESC
LIMIT 5;

-- Top 3 states with highest average yearly honey production
SELECT
    sl.state,
    AVG(hp.value) AS average_honey_production
FROM honey_production hp
LEFT JOIN state_lookup sl
    ON hp.state_ansi = sl.state_ansi
GROUP BY sl.state
ORDER BY average_honey_production DESC
LIMIT 3;

-- Total honey production for states that also produced milk in 2022
SELECT
    SUM(hp.value) AS total_honey_production
FROM honey_production hp
WHERE hp.year = 2022
    AND hp.state_ansi IN (
        SELECT DISTINCT state_ansi
        FROM milk_production
        WHERE year = 2022
    );
