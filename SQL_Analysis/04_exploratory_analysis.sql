-- =====================================================
-- PROJECT: Russia-Ukraine War Economic Impact Analysis
-- SECTION: Exploratory Data Analysis
-- FILE: 04_exploratory_analysis.sql
-- PERIOD: 2018-2025
-- =====================================================

USE russia_ukraine_energy;

-- =====================================================
-- Analysis 1: GDP Data Overview
-- Purpose: Examine annual GDP values and GDP growth
-- for Russia and Ukraine.
-- Method: SELECT + ORDER BY
-- Period: 2018-2025
-- Expected records: 16
-- =====================================================

SELECT
    Country,
    Year,
    GDP_Value,
    GDP_Growth
FROM gdp_data
ORDER BY Country, Year;

-- =====================================================
-- Analysis 2: GDP Growth Comparison
-- Purpose: Compare annual GDP growth in Russia and Ukraine
-- Method: Conditional aggregation using CASE
-- Period: 2018-2025
-- Expected records: 8
-- =====================================================

SELECT
    Year,
    MAX(CASE
        WHEN Country = 'Russia' THEN GDP_Growth
    END) AS Russia_GDP_Growth,
    MAX(CASE
        WHEN Country = 'Ukraine' THEN GDP_Growth
    END) AS Ukraine_GDP_Growth
FROM gdp_data
GROUP BY Year
ORDER BY Year;

-- =====================================================
-- Analysis 3: Inflation Comparison
-- Purpose: Compare annual inflation rates in Russia
-- and Ukraine side by side
-- Method: Conditional aggregation using CASE
-- Period: 2018-2025
-- Expected records: 8
-- =====================================================

SELECT
    Year,
    MAX(CASE
        WHEN Country = 'Russia' THEN Inflation_Rate
    END) AS Russia_Inflation,
    MAX(CASE
        WHEN Country = 'Ukraine' THEN Inflation_Rate
    END) AS Ukraine_Inflation
FROM inflation_data
GROUP BY Year
ORDER BY Year;

-- =====================================================
-- Analysis 4: Exchange Rate Comparison
-- Purpose: Compare annual exchange rates for Russia
-- and Ukraine side by side
-- Method: Conditional aggregation using CASE
-- Period: 2018-2025
-- Expected records: 8
-- =====================================================

SELECT
    Year,
    MAX(CASE
        WHEN Country = 'Russia' THEN Exchange_Rate
    END) AS Russia_Exchange_Rate,
    MAX(CASE
        WHEN Country = 'Ukraine' THEN Exchange_Rate
    END) AS Ukraine_Exchange_Rate
FROM exchange_rates
GROUP BY Year
ORDER BY Year;

-- =====================================================
-- Analysis 5: Oil Production Comparison
-- Purpose: Compare annual oil production in Russia
-- and Ukraine side by side
-- Method: Conditional aggregation using CASE
-- Period: 2018-2025
-- Expected records: 8
-- =====================================================

SELECT
    Year,
    Unit,
    MAX(CASE
        WHEN Country = 'Russia' THEN Production_Value
    END) AS Russia_Oil_Production,
    MAX(CASE
        WHEN Country = 'Ukraine' THEN Production_Value
    END) AS Ukraine_Oil_Production
FROM oil_production
GROUP BY Year, Unit
ORDER BY Year, Unit;

-- =====================================================
-- Analysis 6: Natural Gas Production Comparison
-- Purpose: Compare annual natural gas production
-- in Russia and Ukraine side by side
-- Method: Conditional aggregation using CASE
-- Period: 2018-2025
-- Expected records: 8
-- =====================================================

SELECT
    Year,
    Unit,
    MAX(CASE
        WHEN Country = 'Russia' THEN Production_Value
    END) AS Russia_Gas_Production,
    MAX(CASE
        WHEN Country = 'Ukraine' THEN Production_Value
    END) AS Ukraine_Gas_Production
FROM gas_production
GROUP BY Year, Unit
ORDER BY Year, Unit;

-- =====================================================
-- Analysis 7: International Trade Data Overview
-- Purpose: Identify available trade indicators,
-- trade scopes and measurement scales
-- Method: SELECT DISTINCT
-- Period: 2018-2025
-- =====================================================

SELECT DISTINCT
    Indicator,
    Trade_Scope,
    Scale
FROM international_trade
ORDER BY Indicator, Trade_Scope, Scale;

-- =====================================================
-- Analysis 8: International Trade Data Breakdown
-- Purpose: Examine the distribution of trade records
-- by indicator, trade scope and measurement scale
-- Method: COUNT() + GROUP BY
-- Period: 2018-2025
-- =====================================================

SELECT
    Indicator,
    Trade_Scope,
    Scale,
    COUNT(*) AS Number_of_Records
FROM international_trade
GROUP BY
    Indicator,
    Trade_Scope,
    Scale
ORDER BY Number_of_Records DESC;

-- =====================================================
-- Analysis 9: International Trade Flow Breakdown
-- Purpose: Examine the distribution of import and export
-- records for Russia and Ukraine
-- Method: COUNT() + GROUP BY + MIN() + MAX()
-- Period: 2018-2025
-- Expected records: 4
-- =====================================================

SELECT
    Reporter,
    Trade_Flow,
    COUNT(*) AS Number_of_Records,
    MIN(Year) AS First_Year,
    MAX(Year) AS Last_Year
FROM international_trade
GROUP BY Reporter, Trade_Flow
ORDER BY Reporter, Trade_Flow;

-- =====================================================
-- Analysis 10: Annual International Trade Aggregation
-- Purpose: Summarize annual trade values by reporter,
-- trade flow, indicator, scope and measurement scale
-- Method: SUM() + COUNT() + GROUP BY
-- Period: 2018-2025
-- =====================================================

SELECT
    Reporter,
    Year,
    Trade_Flow,
    Indicator,
    Trade_Scope,
    Scale,
    ROUND(SUM(Trade_Value), 2) AS Total_Trade_Value,
    COUNT(*) AS Number_of_Records
FROM international_trade
GROUP BY
    Reporter,
    Year,
    Trade_Flow,
    Indicator,
    Trade_Scope,
    Scale
ORDER BY
    Reporter,
    Year,
    Trade_Flow,
    Indicator,
    Trade_Scope,
    Scale;

    -- =====================================================
-- Analysis 11: Annual EU Energy Imports from Russia
-- Purpose: Summarize annual oil and natural gas imports
-- Method: SUM() + COUNT() + GROUP BY
-- Period: 2018-2025
-- Expected records: 16
-- Note: Missing import volumes are not treated as zero.
-- Incomplete annual totals must be interpreted cautiously.
-- =====================================================

SELECT
    YEAR(Date) AS Year,
    Product,
    Unit,
    ROUND(SUM(Import_Volume), 2) AS Annual_Import_Volume,
    COUNT(Import_Volume) AS Available_Observations,
    COUNT(*) AS Total_Observations,
    COUNT(*) - COUNT(Import_Volume) AS Missing_Observations
FROM eu_energy_imports
GROUP BY YEAR(Date), Product, Unit
ORDER BY Product, Year;

-- =====================================================
-- Analysis 12: Annual LNG Imports from Russia
-- Purpose: Summarize annual LNG imports and reporting coverage
-- Method: SUM() + COUNT(DISTINCT) + GROUP BY
-- Period: 2018-2025
-- Expected records: 8
-- Limitation: Reporting coverage varies across years,
-- particularly in 2020.
-- =====================================================

SELECT
    YEAR(Date) AS Year,
    Unit,
    ROUND(SUM(Import_Volume), 2) AS Annual_LNG_Imports,
    COUNT(DISTINCT Reporter) AS Reporting_Countries,
    COUNT(*) AS Number_of_Records,
    COUNT(DISTINCT MONTH(Date)) AS Months_Covered
FROM lng_imports
GROUP BY YEAR(Date), Unit
ORDER BY Year;

-- =====================================================
-- Analysis 13: Annual Oil Prices by Benchmark
-- Purpose: Calculate annual average oil prices
-- for each benchmark
-- Method: AVG() + COUNT() + GROUP BY
-- Period: 2018-2025
-- Expected records: 16
-- =====================================================

SELECT
    YEAR(Date) AS Year,
    Benchmark,
    Unit,
    ROUND(AVG(Price), 2) AS Average_Oil_Price,
    COUNT(Price) AS Monthly_Observations
FROM oil_prices
GROUP BY YEAR(Date), Benchmark, Unit
ORDER BY Benchmark, Year;

-- =====================================================
-- Analysis 14: Annual Natural Gas Prices by Benchmark
-- Purpose: Calculate annual average natural gas prices
-- for each benchmark
-- Method: AVG() + COUNT() + GROUP BY
-- Period: 2018-2025
-- Expected records: 16
-- =====================================================

SELECT
    YEAR(Date) AS Year,
    Benchmark,
    Unit,
    ROUND(AVG(Price), 2) AS Average_Gas_Price,
    COUNT(Price) AS Monthly_Observations
FROM natural_gas_prices
GROUP BY YEAR(Date), Benchmark, Unit
ORDER BY Benchmark, Year;