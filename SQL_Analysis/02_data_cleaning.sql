-- =====================================================
-- PROJECT: Russia-Ukraine War Economic Impact Analysis
-- SECTION: Data Cleaning and Preparation
-- FILE: 02_data_cleaning.sql
-- PERIOD: 2018-2025
-- Purpose: Document data cleaning and transformation
-- =====================================================

USE russia_ukraine_energy;

-- =====================================================
-- SECTION 1: Data Preparation Overview
-- =====================================================

-- Analysis period: 2018-2025.
-- Primary countries: Russia and Ukraine.
-- Dataset-specific geographic coverage is retained
-- for international trade and energy imports.

-- Missing EU natural gas import values are retained
-- as NULL rather than replaced with zero.

-- Zero LNG import values are retained.

-- Staging tables support data preparation and validation.

-- The original international trade table is preserved
-- as a backup containing 4,818 records.

-- International trade staging records: 6,492.
-- Final cleaned international trade records: 6,484.
-- Final duplicate business-key groups: 0.

-- =====================================================
-- SECTION 2: International Trade Cleaning
-- =====================================================

-- Step 2.1: Count staging records
SELECT COUNT(*) AS Staging_Records
FROM international_trade_staging;

-- Expected result: 6492


-- Step 2.2: Identify exact duplicate records
SELECT
    Reporter,
    Indicator,
    Partner,
    Trade_Flow,
    Trade_Scope,
    Scale,
    Year,
    Trade_Value,
    COUNT(*) AS Duplicate_Count
FROM international_trade_staging
GROUP BY
    Reporter,
    Indicator,
    Partner,
    Trade_Flow,
    Trade_Scope,
    Scale,
    Year,
    Trade_Value
HAVING COUNT(*) > 1;


-- Step 2.3: Preview deduplicated dataset
SELECT DISTINCT
    Reporter,
    Indicator,
    Partner,
    Trade_Flow,
    Trade_Scope,
    Scale,
    Year,
    Trade_Value
FROM international_trade_staging;

-- Expected unique records: 6484

-- Step 2.4: Transfer unique records to the final table
-- Reconstructed cleaning procedure.
-- Execute only when the destination table is empty.

/*
INSERT INTO international_trade (
    Reporter,
    Indicator,
    Partner,
    Trade_Flow,
    Trade_Scope,
    Scale,
    Year,
    Trade_Value
)
SELECT DISTINCT
    Reporter,
    Indicator,
    Partner,
    Trade_Flow,
    Trade_Scope,
    Scale,
    Year,
    Trade_Value
FROM international_trade_staging;
*/

-- Step 2.5: Validate final record count
SELECT COUNT(*) AS Cleaned_Records
FROM international_trade;

-- Expected result: 6484

-- =====================================================
-- SECTION 3: EU Energy Imports Cleaning
-- =====================================================

-- Step 3.1: Inspect staging records
SELECT COUNT(*) AS Staging_Records
FROM eu_energy_imports_staging;


-- Step 3.2: Identify missing import volumes
SELECT
    Product,
    COUNT(*) AS Total_Records,
    COUNT(Import_Volume) AS Available_Records,
    COUNT(*) - COUNT(Import_Volume) AS Missing_Records
FROM eu_energy_imports
GROUP BY Product;


-- Step 3.3: Inspect records with missing values
SELECT *
FROM eu_energy_imports
WHERE Import_Volume IS NULL
ORDER BY Date;


-- Cleaning decision:
-- Missing natural gas import volumes are retained
-- as NULL to avoid misrepresenting missing data
-- as zero imports.

-- Step 3.4: Validate final record count
SELECT COUNT(*) AS Cleaned_Records
FROM eu_energy_imports;

-- Expected result: 192

-- =====================================================
-- SECTION 4: LNG Imports Cleaning
-- =====================================================

-- Step 4.1: Inspect staging records
SELECT COUNT(*) AS Staging_Records
FROM lng_imports_staging;


-- Step 4.2: Validate missing and zero values
SELECT
    COUNT(*) AS Total_Records,
    COUNT(*) - COUNT(Import_Volume) AS Missing_Values,
    SUM(CASE
        WHEN Import_Volume = 0 THEN 1
        ELSE 0
    END) AS Zero_Values
FROM lng_imports;


-- Step 4.3: Validate measurement units
SELECT DISTINCT Unit, Product
FROM lng_imports;


-- Cleaning decision:
-- Zero import volumes are retained because
-- zero is distinct from missing data.


-- Step 4.4: Validate final dataset coverage
SELECT
    MIN(Date) AS Start_Date,
    MAX(Date) AS End_Date,
    COUNT(DISTINCT Reporter) AS Total_Reporters,
    COUNT(*) AS Total_Records
FROM lng_imports;

-- =====================================================
-- SECTION 5: Macroeconomic and Energy Data Preparation
-- =====================================================

-- Datasets:
-- 1. GDP
-- 2. Inflation
-- 3. Exchange Rates
-- 4. Oil Production
-- 5. Natural Gas Production
-- 6. Oil Prices
-- 7. Natural Gas Prices

-- Preparation requirements:
-- Standardized country names: Russia and Ukraine.
-- Restricted analysis period: 2018-2025.
-- Annual frequency for macroeconomic and production data.
-- Monthly frequency for oil and natural gas prices.
-- Numeric data types for economic and energy indicators.
-- Original measurement units retained for energy data.

-- Step 5.1: Validate prepared dataset record counts

SELECT 'GDP' AS Dataset, COUNT(*) AS Total_Records
FROM gdp_data

UNION ALL

SELECT 'Inflation', COUNT(*)
FROM inflation_data

UNION ALL

SELECT 'Exchange Rates', COUNT(*)
FROM exchange_rates

UNION ALL

SELECT 'Oil Production', COUNT(*)
FROM oil_production

UNION ALL

SELECT 'Natural Gas Production', COUNT(*)
FROM gas_production

UNION ALL

SELECT 'Oil Prices', COUNT(*)
FROM oil_prices

UNION ALL

SELECT 'Natural Gas Prices', COUNT(*)
FROM natural_gas_prices;

-- =====================================================
-- SECTION 6: Final Preparation Summary
-- =====================================================

-- Total analytical datasets: 10
-- Total analytical records: 10,250
-- Analysis period: 2018-2025

-- Data quality decisions:
-- 1. Remove exact international trade duplicates.
-- 2. Preserve missing values as NULL.
-- 3. Retain valid zero values.
-- 4. Preserve original measurement units.
-- 5. Maintain staging and backup tables.

-- Reproducibility note:
-- Some preparation steps were performed in Excel
-- before importing data into MySQL.
-- This script documents confirmed cleaning decisions,
-- validation queries and reconstructed SQL procedures.
-- It is not a complete raw-to-clean ETL pipeline.

-- Next file: 03_data_quality_checks.sql

-- =====================================================
-- END OF DATA CLEANING SCRIPT
-- =====================================================

-- =====================================================
-- SECTION 7: MONTHLY DATE FORMAT CORRECTION
-- =====================================================

-- Issue:
-- Month and day were reversed during the original import
-- of three monthly datasets.

-- Example:
-- Incorrect: 2022-01-02
-- Correct:   2022-02-01

-- Original records were backed up and validated
-- before applying the following corrections.

UPDATE russia_ukraine_energy.oil_prices
SET Date = STR_TO_DATE(
    DATE_FORMAT(Date, '%Y-%d-%m'),
    '%Y-%m-%d'
)
WHERE MONTH(Date) = 1
    AND DAY(Date) BETWEEN 2 AND 12;


UPDATE russia_ukraine_energy.natural_gas_prices
SET Date = STR_TO_DATE(
    DATE_FORMAT(Date, '%Y-%d-%m'),
    '%Y-%m-%d'
)
WHERE MONTH(Date) = 1
    AND DAY(Date) BETWEEN 2 AND 12;


UPDATE russia_ukraine_energy.eu_energy_imports
SET Date = STR_TO_DATE(
    DATE_FORMAT(Date, '%Y-%d-%m'),
    '%Y-%m-%d'
)
WHERE MONTH(Date) = 1
    AND DAY(Date) BETWEEN 2 AND 12;

-- Correction summary:
-- Tables corrected: 3
-- Records validated: 576
-- Dates changed: 528
-- Missing import volumes preserved: 21
-- Unmatched records after correction: 0

-- LNG imports required no date correction.
-- EU energy imports staging table preserved unchanged.

-- Apply these updates only to datasets confirmed
-- to contain the original month/day reversal.