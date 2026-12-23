-- =====================================================
-- PROJECT: Russia-Ukraine War Economic Impact Analysis
-- SECTION: Data Quality and Validation
-- FILE: 03_data_quality_checks.sql
-- PERIOD: 2018-2025
-- Purpose: Validate data completeness, consistency,
-- uniqueness, accuracy and reporting coverage.
-- =====================================================

USE russia_ukraine_energy;

-- =====================================================
-- Quality Check 1: Record Count Validation
-- Purpose: Verify record counts across all main datasets
-- Method: COUNT(*) + UNION ALL
-- Expected records: 10
-- =====================================================

SELECT 'gdp_data' AS Dataset, COUNT(*) AS Record_Count
FROM gdp_data

UNION ALL

SELECT 'inflation_data', COUNT(*)
FROM inflation_data

UNION ALL

SELECT 'exchange_rates', COUNT(*)
FROM exchange_rates

UNION ALL

SELECT 'oil_production', COUNT(*)
FROM oil_production

UNION ALL

SELECT 'gas_production', COUNT(*)
FROM gas_production

UNION ALL

SELECT 'oil_prices', COUNT(*)
FROM oil_prices

UNION ALL

SELECT 'natural_gas_prices', COUNT(*)
FROM natural_gas_prices

UNION ALL

SELECT 'international_trade', COUNT(*)
FROM international_trade

UNION ALL

SELECT 'eu_energy_imports', COUNT(*)
FROM eu_energy_imports

UNION ALL

SELECT 'lng_imports', COUNT(*)
FROM lng_imports;

-- =====================================================
-- Quality Check 2: Annual Data Coverage
-- Purpose: Verify the temporal coverage of annual datasets
-- Method: MIN() + MAX() + COUNT(DISTINCT) + UNION ALL
-- Expected records: 5
-- Expected coverage: 2018-2025
-- =====================================================

SELECT
    'gdp_data' AS Dataset,
    MIN(Year) AS First_Year,
    MAX(Year) AS Last_Year,
    COUNT(DISTINCT Year) AS Unique_Years
FROM gdp_data

UNION ALL

SELECT
    'inflation_data',
    MIN(Year),
    MAX(Year),
    COUNT(DISTINCT Year)
FROM inflation_data

UNION ALL

SELECT
    'exchange_rates',
    MIN(Year),
    MAX(Year),
    COUNT(DISTINCT Year)
FROM exchange_rates

UNION ALL

SELECT
    'oil_production',
    MIN(Year),
    MAX(Year),
    COUNT(DISTINCT Year)
FROM oil_production

UNION ALL

SELECT
    'gas_production',
    MIN(Year),
    MAX(Year),
    COUNT(DISTINCT Year)
FROM gas_production;

-- =====================================================
-- Quality Check 3: Monthly Data Coverage
-- Purpose: Verify temporal coverage of monthly datasets
-- Method: MIN() + MAX() + COUNT(DISTINCT) + UNION ALL
-- Expected records: 4
-- Expected coverage: January 2018 - December 2025
-- =====================================================

SELECT
    'oil_prices' AS Dataset,
    MIN(Date) AS First_Date,
    MAX(Date) AS Last_Date,
    COUNT(DISTINCT Date) AS Unique_Months
FROM oil_prices

UNION ALL

SELECT
    'natural_gas_prices',
    MIN(Date),
    MAX(Date),
    COUNT(DISTINCT Date)
FROM natural_gas_prices

UNION ALL

SELECT
    'eu_energy_imports',
    MIN(Date),
    MAX(Date),
    COUNT(DISTINCT Date)
FROM eu_energy_imports

UNION ALL

SELECT
    'lng_imports',
    MIN(Date),
    MAX(Date),
    COUNT(DISTINCT Date)
FROM lng_imports;

-- =====================================================
-- Quality Check 4: Country-Level Coverage
-- Purpose: Verify annual coverage for each country
-- Method: COUNT(DISTINCT) + GROUP BY + UNION ALL
-- Expected records: 10
-- Expected years per country: 8
-- =====================================================

SELECT
    'gdp_data' AS Dataset,
    Country,
    COUNT(DISTINCT Year) AS Unique_Years
FROM gdp_data
GROUP BY Country

UNION ALL

SELECT
    'inflation_data',
    Country,
    COUNT(DISTINCT Year)
FROM inflation_data
GROUP BY Country

UNION ALL

SELECT
    'exchange_rates',
    Country,
    COUNT(DISTINCT Year)
FROM exchange_rates
GROUP BY Country

UNION ALL

SELECT
    'oil_production',
    Country,
    COUNT(DISTINCT Year)
FROM oil_production
GROUP BY Country

UNION ALL

SELECT
    'gas_production',
    Country,
    COUNT(DISTINCT Year)
FROM gas_production
GROUP BY Country

ORDER BY Dataset, Country;

-- =====================================================
-- Quality Check 5: Missing Value Validation
-- Purpose: Identify missing numerical indicator values
-- Method: COUNT(*) - COUNT(Column) + UNION ALL
-- Expected records: 11
-- Known limitation: 21 missing EU energy import values
-- =====================================================

SELECT
    'gdp_data' AS Dataset,
    'GDP_Value' AS Column_Name,
    COUNT(*) - COUNT(GDP_Value) AS Missing_Values
FROM gdp_data

UNION ALL

SELECT 'gdp_data', 'GDP_Growth',
    COUNT(*) - COUNT(GDP_Growth)
FROM gdp_data

UNION ALL

SELECT 'inflation_data', 'Inflation_Rate',
    COUNT(*) - COUNT(Inflation_Rate)
FROM inflation_data

UNION ALL

SELECT 'exchange_rates', 'Exchange_Rate',
    COUNT(*) - COUNT(Exchange_Rate)
FROM exchange_rates

UNION ALL

SELECT 'oil_production', 'Production_Value',
    COUNT(*) - COUNT(Production_Value)
FROM oil_production

UNION ALL

SELECT 'gas_production', 'Production_Value',
    COUNT(*) - COUNT(Production_Value)
FROM gas_production

UNION ALL

SELECT 'oil_prices', 'Price',
    COUNT(*) - COUNT(Price)
FROM oil_prices

UNION ALL

SELECT 'natural_gas_prices', 'Price',
    COUNT(*) - COUNT(Price)
FROM natural_gas_prices

UNION ALL

SELECT 'international_trade', 'Trade_Value',
    COUNT(*) - COUNT(Trade_Value)
FROM international_trade

UNION ALL

SELECT 'eu_energy_imports', 'Import_Volume',
    COUNT(*) - COUNT(Import_Volume)
FROM eu_energy_imports

UNION ALL

SELECT 'lng_imports', 'Import_Volume',
    COUNT(*) - COUNT(Import_Volume)
FROM lng_imports;

-- =====================================================
-- Quality Check 6: Negative Value Validation
-- Purpose: Identify unexpected negative numerical values
-- Method: COUNT(*) + WHERE + UNION ALL
-- Expected records: 9
-- Expected negative values: 0
-- =====================================================

SELECT
    'gdp_data' AS Dataset,
    'GDP_Value' AS Column_Name,
    COUNT(*) AS Negative_Values
FROM gdp_data
WHERE GDP_Value < 0

UNION ALL

SELECT 'exchange_rates', 'Exchange_Rate', COUNT(*)
FROM exchange_rates
WHERE Exchange_Rate < 0

UNION ALL

SELECT 'oil_production', 'Production_Value', COUNT(*)
FROM oil_production
WHERE Production_Value < 0

UNION ALL

SELECT 'gas_production', 'Production_Value', COUNT(*)
FROM gas_production
WHERE Production_Value < 0

UNION ALL

SELECT 'oil_prices', 'Price', COUNT(*)
FROM oil_prices
WHERE Price < 0

UNION ALL

SELECT 'natural_gas_prices', 'Price', COUNT(*)
FROM natural_gas_prices
WHERE Price < 0

UNION ALL

SELECT 'international_trade', 'Trade_Value', COUNT(*)
FROM international_trade
WHERE Trade_Value < 0

UNION ALL

SELECT 'eu_energy_imports', 'Import_Volume', COUNT(*)
FROM eu_energy_imports
WHERE Import_Volume < 0

UNION ALL

SELECT 'lng_imports', 'Import_Volume', COUNT(*)
FROM lng_imports
WHERE Import_Volume < 0;

-- =====================================================
-- Quality Check 7: Duplicate Records Validation
-- Purpose: Identify duplicate business keys
-- Method: GROUP BY + HAVING + COUNT(*) + UNION ALL
-- Expected records: 10
-- Expected duplicate groups: 0
-- =====================================================

SELECT 'gdp_data' AS Dataset,
    COUNT(*) AS Duplicate_Groups
FROM (
    SELECT Country, Year
    FROM gdp_data
    GROUP BY Country, Year
    HAVING COUNT(*) > 1
) AS d

UNION ALL

SELECT 'inflation_data', COUNT(*)
FROM (
    SELECT Country, Year
    FROM inflation_data
    GROUP BY Country, Year
    HAVING COUNT(*) > 1
) AS d

UNION ALL

SELECT 'exchange_rates', COUNT(*)
FROM (
    SELECT Country, Year
    FROM exchange_rates
    GROUP BY Country, Year
    HAVING COUNT(*) > 1
) AS d

UNION ALL

SELECT 'oil_production', COUNT(*)
FROM (
    SELECT Country, Year
    FROM oil_production
    GROUP BY Country, Year
    HAVING COUNT(*) > 1
) AS d

UNION ALL

SELECT 'gas_production', COUNT(*)
FROM (
    SELECT Country, Year
    FROM gas_production
    GROUP BY Country, Year
    HAVING COUNT(*) > 1
) AS d

UNION ALL

SELECT 'oil_prices', COUNT(*)
FROM (
    SELECT Date, Benchmark
    FROM oil_prices
    GROUP BY Date, Benchmark
    HAVING COUNT(*) > 1
) AS d

UNION ALL

SELECT 'natural_gas_prices', COUNT(*)
FROM (
    SELECT Date, Benchmark
    FROM natural_gas_prices
    GROUP BY Date, Benchmark
    HAVING COUNT(*) > 1
) AS d

UNION ALL

SELECT 'international_trade', COUNT(*)
FROM (
    SELECT Reporter, Partner, Year, Trade_Flow,
           Indicator, Trade_Scope, Scale
    FROM international_trade
    GROUP BY Reporter, Partner, Year, Trade_Flow,
             Indicator, Trade_Scope, Scale
    HAVING COUNT(*) > 1
) AS d

UNION ALL
SELECT 'eu_energy_imports', COUNT(*)
FROM (
    SELECT Date, Reporter, Partner, Product
    FROM eu_energy_imports
    GROUP BY Date, Reporter, Partner, Product
    HAVING COUNT(*) > 1
) AS d

UNION ALL

SELECT 'lng_imports', COUNT(*)
FROM (
    SELECT Date, Reporter, Partner
    FROM lng_imports
    GROUP BY Date, Reporter, Partner
    HAVING COUNT(*) > 1
) AS d;

-- =====================================================
-- Quality Check 8: International Trade Coverage
-- Purpose: Validate annual coverage by country and flow
-- Method: MIN() + MAX() + COUNT(DISTINCT) + GROUP BY
-- Expected records: 4
-- =====================================================

SELECT
    Reporter,
    Trade_Flow,
    MIN(Year) AS First_Year,
    MAX(Year) AS Last_Year,
    COUNT(DISTINCT Year) AS Unique_Years,
    COUNT(*) AS Record_Count
FROM international_trade
GROUP BY Reporter, Trade_Flow
ORDER BY Reporter, Trade_Flow;

-- =====================================================
-- Quality Check 9: EU Energy Import Completeness
-- Purpose: Assess data completeness by energy product
-- Method: COUNT() + GROUP BY + Percentage Calculation
-- Expected records: 2
-- Known limitation: 21 missing natural gas observations
-- =====================================================

SELECT
    Product,
    Unit,
    COUNT(*) AS Total_Observations,
    COUNT(Import_Volume) AS Available_Observations,
    COUNT(*) - COUNT(Import_Volume) AS Missing_Observations,
    ROUND(
        COUNT(Import_Volume) * 100.0
        / NULLIF(COUNT(*), 0),
        2
    ) AS Completeness_Percent
FROM eu_energy_imports
GROUP BY Product, Unit
ORDER BY Product;

-- =====================================================
-- Quality Check 10: LNG Reporting Coverage
-- Purpose: Identify variations in annual reporting
-- coverage and zero-value observations
-- Method: COUNT() + SUM() + CASE WHEN + GROUP BY
-- Expected records: 8
-- Known limitation: Reduced reporting coverage in 2020
-- =====================================================

SELECT
    YEAR(Date) AS Year,
    COUNT(DISTINCT Reporter) AS Reporting_Countries,
    COUNT(*) AS Record_Count,
    COUNT(DISTINCT MONTH(Date)) AS Months_Covered,
    SUM(
        CASE WHEN Import_Volume = 0 THEN 1 ELSE 0 END
    ) AS Zero_Values,
    COUNT(*) - COUNT(Import_Volume) AS Missing_Values
FROM lng_imports
GROUP BY YEAR(Date)
ORDER BY Year;

-- =====================================================
-- CHECK 11: MONTHLY DATE INTEGRITY
-- =====================================================

SELECT
    'oil_prices' AS Table_Name,
    COUNT(DISTINCT MONTH(Date)) AS Distinct_Months,
    SUM(CASE WHEN DAY(Date) <> 1 THEN 1 ELSE 0 END)
        AS Invalid_Dates
FROM oil_prices

UNION ALL

SELECT
    'natural_gas_prices',
    COUNT(DISTINCT MONTH(Date)),
    SUM(CASE WHEN DAY(Date) <> 1 THEN 1 ELSE 0 END)
FROM natural_gas_prices

UNION ALL

SELECT
    'eu_energy_imports',
    COUNT(DISTINCT MONTH(Date)),
    SUM(CASE WHEN DAY(Date) <> 1 THEN 1 ELSE 0 END)
FROM eu_energy_imports

UNION ALL

SELECT
    'lng_imports',
    COUNT(DISTINCT MONTH(Date)),
    SUM(CASE WHEN DAY(Date) <> 1 THEN 1 ELSE 0 END)
FROM lng_imports;

-- =====================================================
-- CHECK 12: ANNUAL MONTHLY COVERAGE BY SERIES
-- =====================================================

SELECT
    'oil_prices' AS Table_Name,
    YEAR(Date) AS Year,
    Benchmark AS Series,
    COUNT(DISTINCT MONTH(Date)) AS Months_Covered
FROM oil_prices
GROUP BY YEAR(Date), Benchmark
HAVING COUNT(DISTINCT MONTH(Date)) <> 12

UNION ALL

SELECT
    'natural_gas_prices',
    YEAR(Date),
    Benchmark,
    COUNT(DISTINCT MONTH(Date))
FROM natural_gas_prices
GROUP BY YEAR(Date), Benchmark
HAVING COUNT(DISTINCT MONTH(Date)) <> 12

UNION ALL

SELECT
    'eu_energy_imports',
    YEAR(Date),
    Product,
    COUNT(DISTINCT MONTH(Date))
FROM eu_energy_imports
GROUP BY YEAR(Date), Product
HAVING COUNT(DISTINCT MONTH(Date)) <> 12

ORDER BY Table_Name, Year, Series;