
-- =====================================================
-- PROJECT: Russia-Ukraine War Economic Impact Analysis
-- SECTION: Advanced SQL Analysis
-- =====================================================

-- Analysis 1: Annual Oil Price Changes
-- Purpose: Calculate year-over-year changes in average
-- oil prices for each benchmark.
-- Technique: Common Table Expressions (CTEs) and LAG().
USE russia_ukraine_energy;
WITH Annual_Oil_Prices AS (
    SELECT
        YEAR(Date) AS Year,
        Benchmark,
        AVG(Price) AS Average_Price
    FROM oil_prices
    GROUP BY YEAR(Date), Benchmark
),
Price_Changes AS (
    SELECT
        Year,
        Benchmark,
        Average_Price,
        LAG(Average_Price) OVER (
            PARTITION BY Benchmark
            ORDER BY Year
        ) AS Previous_Year_Price
    FROM Annual_Oil_Prices
)
SELECT
    Year,
    Benchmark,
    ROUND(Average_Price, 2) AS Average_Price,
    ROUND(Previous_Year_Price, 2) AS Previous_Year_Price,
    ROUND(
        (Average_Price - Previous_Year_Price)
        / NULLIF(Previous_Year_Price, 0) * 100,
        2
    ) AS YoY_Change_Percent
FROM Price_Changes
ORDER BY Benchmark, Year;

-- =====================================================
-- Analysis 2: GDP Growth and Inflation Comparison
-- Purpose: Combine GDP growth and inflation data
-- Method: INNER JOIN using Country and Year
-- Expected records: 16
-- =====================================================

SELECT
    g.Country,
    g.Year,
    g.GDP_Growth,
    i.Inflation_Rate
FROM gdp_data AS g
INNER JOIN inflation_data AS i
    ON g.Country = i.Country
    AND g.Year = i.Year
ORDER BY g.Country, g.Year;


-- =====================================================
-- Analysis 3: Three-Month Rolling Oil Price Average
-- Purpose: Smooth short-term oil price fluctuations
-- Method: AVG() OVER with a rolling window
-- Expected records: 192
-- =====================================================

SELECT
    Date,
    Benchmark,
    Price,
    ROUND(
        AVG(Price) OVER (
            PARTITION BY Benchmark
            ORDER BY Date
            ROWS BETWEEN 2 PRECEDING AND CURRENT ROW
        ),
        2
    ) AS Three_Month_Rolling_Average
FROM oil_prices
ORDER BY Benchmark, Date;


-- =====================================================
-- Analysis 4: Three-Month Rolling Natural Gas Price Average
-- Purpose: Smooth short-term natural gas price fluctuations
-- Method: AVG() OVER with a rolling window
-- Expected records: 192
-- =====================================================

SELECT
    Date,
    Benchmark,
    Price,
    ROUND(
        AVG(Price) OVER (
            PARTITION BY Benchmark
            ORDER BY Date
            ROWS BETWEEN 2 PRECEDING AND CURRENT ROW
        ),
        2
    ) AS Three_Month_Rolling_Average
FROM natural_gas_prices
ORDER BY Benchmark, Date;


-- =====================================================
-- Analysis 5: Ranking Annual Oil Prices
-- Purpose: Identify the highest and lowest oil-price years
-- Method: CTE + RANK() window function
-- Expected records: 16
-- =====================================================

WITH Annual_Oil_Prices AS (
    SELECT
        YEAR(Date) AS Year,
        Benchmark,
        AVG(Price) AS Average_Price
    FROM oil_prices
    GROUP BY YEAR(Date), Benchmark
)
SELECT
    Year,
    Benchmark,
    ROUND(Average_Price, 2) AS Average_Price,
    RANK() OVER (
        PARTITION BY Benchmark
        ORDER BY Average_Price DESC
    ) AS Price_Rank
FROM Annual_Oil_Prices
ORDER BY Benchmark, Price_Rank;


-- =====================================================
-- Analysis 6: Year-over-Year Changes in EU Energy Imports
-- Purpose: Measure annual changes in EU imports from Russia
-- Method: CTE + LAG() + percentage change
-- Expected records: 16
-- Note: Natural gas totals exclude missing observations.
-- =====================================================

WITH Annual_Imports AS (
    SELECT
        YEAR(Date) AS Year,
        Product,
        SUM(Import_Volume) AS Total_Import_Volume,
        COUNT(Import_Volume) AS Records_With_Values
    FROM eu_energy_imports
    GROUP BY YEAR(Date), Product
),
Import_Changes AS (
    SELECT
        Year,
        Product,
        Total_Import_Volume,
        Records_With_Values,
        LAG(Total_Import_Volume) OVER (
            PARTITION BY Product
            ORDER BY Year
        ) AS Previous_Year_Imports
    FROM Annual_Imports
)
SELECT
    Year,
    Product,
    ROUND(Total_Import_Volume, 2) AS Total_Import_Volume,
    Records_With_Values,
    ROUND(Previous_Year_Imports, 2) AS Previous_Year_Imports,
    ROUND(
        (Total_Import_Volume - Previous_Year_Imports)
        / NULLIF(Previous_Year_Imports, 0) * 100,
        2
    ) AS YoY_Change_Percent
FROM Import_Changes
ORDER BY Product, Year;


-- =====================================================
-- Analysis 7: Russian LNG Importers Ranking
-- Purpose: Identify the largest Russian LNG importers
-- Method: CTE + RANK() + SUM() OVER()
-- Expected records: 40
-- Period: 2018-2025
-- Limitation: Reporting coverage varies across years.
-- Interpret cumulative rankings with this limitation in mind.
-- =====================================================

WITH Country_LNG_Imports AS (
    SELECT
        Reporter,
        SUM(Import_Volume) AS Total_LNG_Imports
    FROM lng_imports
    GROUP BY Reporter
)
SELECT
    Reporter,
    ROUND(Total_LNG_Imports, 2) AS Total_LNG_Imports,
    ROUND(
        100 * Total_LNG_Imports /
        SUM(Total_LNG_Imports) OVER (),
        2
    ) AS Share_Percent,
    RANK() OVER (
        ORDER BY Total_LNG_Imports DESC
    ) AS Import_Rank
FROM Country_LNG_Imports
ORDER BY Import_Rank;


-- =====================================================
-- Analysis 8: Oil Production and Global Oil Prices
-- Purpose: Compare annual oil production with oil prices
-- Method: CTE + INNER JOIN
-- Period: 2018-2025
-- Expected records: 32
-- Note: This comparison does not establish causation.
-- =====================================================

WITH Annual_Oil_Prices AS (
    SELECT
        YEAR(Date) AS Year,
        Benchmark,
        AVG(Price) AS Average_Oil_Price
    FROM oil_prices
    GROUP BY YEAR(Date), Benchmark
)
SELECT
    p.Country,
    p.Year,
    p.Production_Value,
    p.Unit AS Production_Unit,
    a.Benchmark,
    ROUND(a.Average_Oil_Price, 2) AS Average_Oil_Price
FROM oil_production AS p
INNER JOIN Annual_Oil_Prices AS a
    ON p.Year = a.Year
ORDER BY p.Country, p.Year, a.Benchmark;

-- =====================================================
-- Analysis 9: Natural Gas Production and Global Gas Prices
-- Purpose: Compare annual gas production with natural gas prices
-- Method: CTE + INNER JOIN
-- Period: 2018-2025
-- Expected records: 32
-- Note: This comparison does not establish causation.
-- =====================================================

WITH Annual_Gas_Prices AS (
    SELECT
        YEAR(Date) AS Year,
        Benchmark,
        Unit,
        AVG(Price) AS Average_Gas_Price
    FROM natural_gas_prices
    GROUP BY YEAR(Date), Benchmark, Unit
)
SELECT
    p.Country,
    p.Year,
    p.Production_Value,
    p.Unit AS Production_Unit,
    p.Product,
    p.Activity,
    a.Benchmark,
    ROUND(a.Average_Gas_Price, 2) AS Average_Gas_Price,
    a.Unit AS Price_Unit
FROM gas_production AS p
INNER JOIN Annual_Gas_Prices AS a
    ON p.Year = a.Year
ORDER BY p.Country, p.Year, a.Benchmark;

-- =====================================================
-- Analysis 10: Oil Production and GDP Growth
-- Purpose: Compare annual oil production with GDP growth
-- Method: INNER JOIN on Country and Year
-- Period: 2018-2025
-- Expected records: 16
-- Note: This comparison does not establish causation.
-- =====================================================

SELECT
    p.Country,
    p.Year,
    p.Production_Value AS Oil_Production,
    g.GDP_Growth
FROM oil_production AS p
INNER JOIN gdp_data AS g
    ON p.Country = g.Country
    AND p.Year = g.Year
ORDER BY p.Country, p.Year;


-- =====================================================
-- Analysis 11: Natural Gas Production and GDP Growth
-- Purpose: Compare annual natural gas production with GDP growth
-- Method: INNER JOIN on Country and Year
-- Period: 2018-2025
-- Expected records: 16
-- Note: This comparison does not establish causation.
-- =====================================================

SELECT
    p.Country,
    p.Year,
    p.Production_Value AS Gas_Production,
    p.Unit AS Production_Unit,
    p.Product,
    p.Activity,
    g.GDP_Growth
FROM gas_production AS p
INNER JOIN gdp_data AS g
    ON p.Country = g.Country
    AND p.Year = g.Year
ORDER BY p.Country, p.Year;

-- =====================================================
-- Analysis 12: Oil Prices and Inflation
-- Purpose: Compare annual oil prices with inflation rates
-- Method: CTE + INNER JOIN on Year
-- Period: 2018-2025
-- Expected records: 32
-- Note: This comparison does not establish causation.
-- =====================================================

WITH Annual_Oil_Prices AS (
    SELECT
        YEAR(Date) AS Year,
        Benchmark,
        AVG(Price) AS Average_Oil_Price
    FROM oil_prices
    GROUP BY YEAR(Date), Benchmark
)
SELECT
    i.Country,
    i.Year,
    i.Inflation_Rate,
    a.Benchmark,
    ROUND(a.Average_Oil_Price, 2) AS Average_Oil_Price
FROM inflation_data AS i
INNER JOIN Annual_Oil_Prices AS a
    ON i.Year = a.Year
ORDER BY i.Country, i.Year, a.Benchmark;

-- =====================================================
-- Analysis 13: Monthly EU Imports of Russian Energy
-- Purpose: Track monthly EU imports of Russian oil and natural gas
-- Method: CTE + LAG() window function
-- Period: 2018-2025
-- Expected records: 192
-- Note: Missing natural gas observations are not treated as zero.
-- =====================================================

WITH Monthly_Imports AS (
    SELECT
        Date,
        Product,
        Unit,
        SUM(Import_Volume) AS Monthly_Import_Volume,
        COUNT(Import_Volume) AS Available_Observations,
        COUNT(*) AS Total_Observations
    FROM eu_energy_imports
    GROUP BY Date, Product, Unit
),
Monthly_Changes AS (
    SELECT
        Date,
        Product,
        Unit,
        Monthly_Import_Volume,
        Available_Observations,
        Total_Observations,
        LAG(Monthly_Import_Volume) OVER (
            PARTITION BY Product
            ORDER BY Date
        ) AS Previous_Month_Volume
    FROM Monthly_Imports
)
SELECT
    Date,
    Product,
    Unit,
    Monthly_Import_Volume,
    Previous_Month_Volume,
    ROUND(
        (Monthly_Import_Volume - Previous_Month_Volume)
        / NULLIF(Previous_Month_Volume, 0) * 100,
        2
    ) AS Month_Over_Month_Change_Pct,
    Available_Observations,
    Total_Observations
FROM Monthly_Changes
ORDER BY Product, Date;

-- =====================================================
-- Analysis 14: Monthly LNG Imports from Russia
-- Purpose: Track monthly LNG imports and reporting coverage
-- Method: CTE + LAG() window function
-- Period: 2018-2025
-- Expected records: 96
-- Note: Changes in reporting coverage may affect monthly totals.
-- =====================================================

WITH Monthly_LNG AS (
    SELECT
        Date,
        Partner,
        Product,
        Unit,
        SUM(Import_Volume) AS Monthly_Import_Volume,
        COUNT(DISTINCT Reporter) AS Reporting_Countries,
        COUNT(*) AS Number_of_Records
    FROM lng_imports
    GROUP BY Date, Partner, Product, Unit
),
Monthly_Changes AS (
    SELECT
        Date,
        Partner,
        Product,
        Unit,
        Monthly_Import_Volume,
        Reporting_Countries,
        Number_of_Records,
        LAG(Monthly_Import_Volume) OVER (
            PARTITION BY Partner, Product
            ORDER BY Date
        ) AS Previous_Month_Volume
    FROM Monthly_LNG
)
SELECT
    Date,
    Partner,
    Product,
    Unit,
    Monthly_Import_Volume,
    Previous_Month_Volume,
    ROUND(
        (Monthly_Import_Volume - Previous_Month_Volume)
        / NULLIF(Previous_Month_Volume, 0) * 100,
        2
    ) AS Month_Over_Month_Change_Pct,
    Reporting_Countries,
    Number_of_Records
FROM Monthly_Changes
ORDER BY Date;

-- =====================================================
-- Analysis 15: Annual Oil Price Volatility
-- Purpose: Measure annual oil price fluctuations by benchmark
-- Method: GROUP BY + aggregate statistical functions
-- Period: 2018-2025
-- Expected records: 16
-- Note: Standard deviation measures price dispersion,
-- not the causes of price volatility.
-- =====================================================

SELECT
    YEAR(Date) AS Year,
    Benchmark,
    COUNT(Price) AS Monthly_Observations,
    ROUND(AVG(Price), 2) AS Average_Price,
    ROUND(MIN(Price), 2) AS Minimum_Price,
    ROUND(MAX(Price), 2) AS Maximum_Price,
    ROUND(STDDEV_POP(Price), 2) AS Price_Std_Deviation
FROM oil_prices
GROUP BY YEAR(Date), Benchmark
ORDER BY Benchmark, Year;

-- =====================================================
-- Analysis 16: Annual Natural Gas Price Volatility
-- Purpose: Measure annual natural gas price fluctuations by benchmark
-- Method: GROUP BY + aggregate statistical functions
-- Period: 2018-2025
-- Expected records: 16
-- Note: Compare standard deviations within each benchmark,
-- as benchmarks may use different units or pricing conventions.
-- =====================================================

SELECT
    YEAR(Date) AS Year,
    Benchmark,
    COUNT(Price) AS Daily_Observations,
    ROUND(AVG(Price), 2) AS Average_Price,
    ROUND(MIN(Price), 2) AS Minimum_Price,
    ROUND(MAX(Price), 2) AS Maximum_Price,
    ROUND(STDDEV_POP(Price), 2) AS Price_Std_Deviation
FROM natural_gas_prices
GROUP BY YEAR(Date), Benchmark
ORDER BY Benchmark, Year;

-- =====================================================
-- Analysis 17: Oil and Natural Gas Price Comparison
-- Purpose: Compare monthly oil and natural gas prices
-- Method: CTEs + INNER JOIN on Date
-- Period: 2018-2025
-- Expected records: 384
-- Note: Benchmark units may differ; compare movements over time,
-- not absolute price levels. This analysis does not establish causation.
-- =====================================================

WITH Monthly_Oil_Prices AS (
    SELECT
        Date,
        Benchmark,
        AVG(Price) AS Average_Oil_Price
    FROM oil_prices
    GROUP BY Date, Benchmark
),
Monthly_Gas_Prices AS (
    SELECT
        Date,
        Benchmark,
        AVG(Price) AS Average_Gas_Price
    FROM natural_gas_prices
    GROUP BY Date, Benchmark
)
SELECT
    o.Date,
    o.Benchmark AS Oil_Benchmark,
    ROUND(o.Average_Oil_Price, 2) AS Average_Oil_Price,
    g.Benchmark AS Gas_Benchmark,
    ROUND(g.Average_Gas_Price, 2) AS Average_Gas_Price
FROM Monthly_Oil_Prices AS o
INNER JOIN Monthly_Gas_Prices AS g
    ON o.Date = g.Date
ORDER BY o.Date, o.Benchmark, g.Benchmark;

-- =====================================================
-- Analysis 18: Correlation Between Oil and Gas Prices
-- Purpose: Measure the linear relationship between
-- monthly oil and natural gas prices
-- Method: CTEs + INNER JOIN + Pearson correlation
-- Period: 2018-2025
-- Expected records: 4
-- Limitations:
-- Correlation does not establish causation.
-- Shared time trends may influence the correlation coefficient.
-- Correlation is calculated on price levels, not price changes.
-- =====================================================

WITH Monthly_Oil_Prices AS (
    SELECT
        Date,
        Benchmark,
        AVG(Price) AS Average_Oil_Price
    FROM oil_prices
    GROUP BY Date, Benchmark
),
Monthly_Gas_Prices AS (
    SELECT
        Date,
        Benchmark,
        AVG(Price) AS Average_Gas_Price
    FROM natural_gas_prices
    GROUP BY Date, Benchmark
),
Matched_Prices AS (
    SELECT
        o.Date,
        o.Benchmark AS Oil_Benchmark,
        g.Benchmark AS Gas_Benchmark,
        o.Average_Oil_Price,
        g.Average_Gas_Price
    FROM Monthly_Oil_Prices AS o
    INNER JOIN Monthly_Gas_Prices AS g
        ON o.Date = g.Date
)
SELECT
    Oil_Benchmark,
    Gas_Benchmark,
    COUNT(*) AS Monthly_Observations,
    ROUND(
        (
            AVG(Average_Oil_Price * Average_Gas_Price)
            - AVG(Average_Oil_Price) * AVG(Average_Gas_Price)
        )
        /
        NULLIF(
            STDDEV_POP(Average_Oil_Price)
            * STDDEV_POP(Average_Gas_Price),
            0
        ),
        4
    ) AS Pearson_Correlation
FROM Matched_Prices
GROUP BY Oil_Benchmark, Gas_Benchmark
ORDER BY Oil_Benchmark, Gas_Benchmark;


