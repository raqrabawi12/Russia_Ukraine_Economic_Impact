# Russia–Ukraine War | Economic, Energy & Trade Analytics

## Project Overview

An end-to-end data analytics project examining macroeconomic developments, global energy markets, international merchandise trade and European imports of Russian energy before and after the full-scale invasion of Ukraine in February 2022.

**Study period:** 2018–2025  
**Author:** Rand Aqrabawi  
**Status:** Completed and published.

## Live Interactive Dashboard

(https://app.powerbi.com/view?r=eyJrIjoiODNjYzVlY2ItOTEyMi00NGZjLTljM2ItNDljNTc4NjMyMjhlIiwidCI6Ijc2NWUxOWI5LWJjMmEtNGU1NC1iNzY5LWI2ZWY4ODQ2YWM5MyIsImMiOjEwfQ%3D%3D)

Explore the interactive report directly in your browser.
No download or sign-in required.

## Research Objectives

- Evaluate macroeconomic developments in Russia and Ukraine.
- Analyze oil and natural gas production trends.
- Examine global energy price fluctuations and market volatility.
- Investigate international trade patterns and export concentration.
- Assess changes in European imports of Russian energy.
- Visualize the geographic distribution of trade and energy imports.

## Technology Stack

| Tool | Application |
|---|---|
| Microsoft Excel | Data cleaning, preparation and standardization |
| MySQL | Database design, querying and analytical calculations |
| Power BI | Data modeling, DAX and interactive dashboards |
| Python | Statistical analysis, validation and visualization |
| QGIS | Spatial data processing and thematic mapping |
| GitHub | Version control and project documentation |

## Analytical Workflow

1. Data collection and source documentation.
2. Data cleaning and standardization.
3. Relational database development.
4. Exploratory and advanced SQL analysis.
5. Interactive business intelligence reporting.
6. Statistical analysis and sensitivity testing.
7. Geospatial analysis.
8. Quality assurance and documentation.

## Data Coverage

The project integrates ten analytical datasets covering:

- GDP growth
- Inflation
- Exchange rates
- Oil production
- Natural gas production
- Oil prices
- Natural gas prices
- International merchandise trade
- EU energy imports
- LNG imports

## Technical Skills Demonstrated

### SQL

- Relational database design
- Primary keys and business-key validation
- Common table expressions (CTEs)
- Window functions
- Conditional aggregation
- Multi-table joins
- Rolling averages
- Year-over-year calculations
- Ranking and data quality checks

### Power BI

- Power Query transformations
- Dimensional data modeling
- DAX measures and filter context
- Time-based comparisons
- Interactive dashboards
- Trade concentration indicators
- Data completeness measures
- Geographic visualization

### Python

- Data preparation with pandas and NumPy
- Descriptive statistical analysis
- Annualized and rolling volatility
- Pearson and Spearman correlations
- Pre- and post-invasion comparisons
- Missing-data assessment
- Sensitivity analysis
- Statistical visualization

### QGIS

- Attribute joins
- Geographic identifier standardization
- GeoPackage processing
- Geographic coverage assessment
- Choropleth mapping
- Comparative thematic classification
- Cartographic layout design

## Selected Key Findings

- Ukraine recorded a GDP contraction of approximately 28.76% in 2022, compared with 1.44% in Russia.
- European natural gas prices increased by approximately 133.6% between 2021 and 2022.
- Ukrainian merchandise exports declined by approximately 43.3% between 2021 and 2025.
- EU imports of Russian natural gas declined by approximately 67.3% between 2021 and 2025.

These findings reflect the available 2018–2025 data and should be interpreted in accordance with the documented methodological and data quality limitations.

## Project Deliverables

| Deliverable | Quantity |
|---|---:|
| Analytical datasets | 10 |
| SQL scripts | 5 |
| Power BI report pages | 8 |
| Python statistical figures | 16 |
| QGIS thematic maps | 3 |
| Power BI validation checks | 51 |
| Python validation checks | 55 |
| GIS validation checks | 10 |
| Documentation checks | 14 |

## Repository Navigation

- `SQL Ready/` — Prepared datasets for database import.
- `SQL_Analysis/` — Database setup, cleaning, validation and analytical SQL scripts.
- `Python_Analysis/` — Statistical analysis notebook, datasets, outputs and figures.
- `GIS_Analysis/` — Spatial datasets, geographic layers, QGIS project and maps.
- `Documentation/` — Project report, technical methodology and validation documentation.

## Data Quality and Limitations

The project distinguishes missing observations from genuine zero values and documents data quality decisions, geographic coverage and methodological limitations.

The analytical approach is descriptive and exploratory. Observed associations do not establish causality.

The analytical scope is limited to 2018–2025. Remaining verification limitations include full source-level reconciliation, cross-platform value consistency, regional aggregate handling and measurement definitions.

Some data preparation steps were performed manually in Excel. Full automated end-to-end reproducibility is therefore not claimed.
### Cross-platform Trade Data Coverage

The SQL dataset contains 6,484 international trade records, while the validated Python dataset contains 4,818 records. The difference of 1,666 records corresponds to Ukrainian import observations, which are absent from the Python dataset.

Power BI and SQL include Ukrainian import data. Python-based trade findings are therefore restricted to the available trade series. Matching record counts across the remaining trade categories do not independently establish full value-level equivalence.

### Measurement and Aggregation Limitations

- Energy import volumes retain the measurement units reported by the original data providers.
- Natural gas and LNG import volumes are presented separately and should not be added together without verifying their definitions and measurement basis.
- Regional aggregates may overlap with individual country observations and must not be combined when calculating country-level totals.
- Exchange rate indices are relative to the 2018 baseline.
- Pre- and post-2022 comparisons are descriptive and do not establish causality.
- Full record-level reconciliation across all analytical platforms has not been completed.

## Geospatial Analysis

The following maps illustrate the geographical distribution of merchandise exports and Russian LNG imports in 2025.

### Russian Merchandise Exports

![Russian Exports](GIS_Analysis/Maps/01_Russian_Exports_2025.png)

### Ukrainian Merchandise Exports

![Ukrainian Exports](GIS_Analysis/Maps/02_Ukrainian_Exports_2025.png)

### Russian LNG Imports by Destination

![Russian LNG Imports](GIS_Analysis/Maps/03_Russian_LNG_Imports_2025.png)

## Python Statistical Analysis

The statistical analysis includes descriptive statistics, energy price volatility, correlation analysis, and pre- and post-2022 economic comparisons.

### Rolling Energy Price Volatility

![Rolling Volatility](Python_Analysis/Figures/07_Rolling_Volatility.png)

### Macroeconomic Correlation Analysis — Ukraine

![Pearson Correlation](Python_Analysis/Figures/09_Ukraine_Pearson_Correlation.png)

### Pre- and Post-2022 Macroeconomic Comparison

![Macroeconomic Comparison](Python_Analysis/Figures/12_Macroeconomic_Period_Comparison.png)

All 16 statistical visualizations and supporting analytical outputs are available in the `Python_Analysis` directory.

## Power BI Interactive Dashboard

The Power BI report consists of eight analytical pages covering macroeconomic indicators, energy production, energy prices, international trade, European energy security, geospatial analysis, and key findings.

![Power BI Dashboard](Power_BI_Dashboard_Preview.png)

The report includes interactive filters, DAX measures, dynamic KPIs, historical trends, and data quality indicators.


## Author

**Rand Aqrabawi**

Data Analyst | Data Management | Business Intelligence | Geospatial Analytics

Professional interests include economic analysis, geopolitics, humanitarian data and evidence-based decision-making.
