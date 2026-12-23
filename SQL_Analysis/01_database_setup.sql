-- =====================================================
-- PROJECT: Russia-Ukraine War Economic Impact Analysis
-- SECTION: Database Setup
-- FILE: 01_database_setup.sql
-- PERIOD: 2018-2025
-- Purpose: Recreate the database structure
-- =====================================================

CREATE DATABASE IF NOT EXISTS russia_ukraine_energy;

USE russia_ukraine_energy;

-- =====================================================
-- Table 1: GDP Data
-- =====================================================

CREATE TABLE IF NOT EXISTS `gdp_data` (
    `Country` varchar(100) NOT NULL,
    `Year` int NOT NULL,
    `GDP_Value` decimal(20,2) DEFAULT NULL,
    `GDP_Growth` decimal(10,6) DEFAULT NULL,
    PRIMARY KEY (`Country`,`Year`)
) ENGINE=InnoDB
DEFAULT CHARSET=utf8mb4
COLLATE=utf8mb4_0900_ai_ci;

-- =====================================================
-- Table 2: Inflation Data
-- =====================================================

CREATE TABLE IF NOT EXISTS `inflation_data` (
    `Country` varchar(100) NOT NULL,
    `Country_Code` varchar(10) DEFAULT NULL,
    `Year` int NOT NULL,
    `Inflation_Rate` decimal(10,6) DEFAULT NULL,
    PRIMARY KEY (`Country`,`Year`)
) ENGINE=InnoDB
DEFAULT CHARSET=utf8mb4
COLLATE=utf8mb4_0900_ai_ci;

-- =====================================================
-- Table 3: Exchange Rates
-- =====================================================

CREATE TABLE IF NOT EXISTS `exchange_rates` (
    `Country` varchar(100) NOT NULL,
    `Year` int NOT NULL,
    `Exchange_Rate` decimal(18,6) DEFAULT NULL,
    PRIMARY KEY (`Country`,`Year`)
) ENGINE=InnoDB
DEFAULT CHARSET=utf8mb4
COLLATE=utf8mb4_0900_ai_ci;

-- =====================================================
-- Table 4: Oil Production
-- =====================================================

CREATE TABLE IF NOT EXISTS `oil_production` (
    `Country` varchar(100) NOT NULL,
    `Product` varchar(150) DEFAULT NULL,
    `Activity` varchar(50) DEFAULT NULL,
    `Unit` varchar(20) DEFAULT NULL,
    `Year` int NOT NULL,
    `Production_Value` decimal(18,6) DEFAULT NULL,
    PRIMARY KEY (`Country`,`Year`)
) ENGINE=InnoDB
DEFAULT CHARSET=utf8mb4
COLLATE=utf8mb4_0900_ai_ci;

-- =====================================================
-- Table 5: Natural Gas Production
-- =====================================================

CREATE TABLE IF NOT EXISTS `gas_production` (
    `Country` varchar(100) NOT NULL,
    `Product` varchar(150) DEFAULT NULL,
    `Activity` varchar(50) DEFAULT NULL,
    `Unit` varchar(20) DEFAULT NULL,
    `Year` int NOT NULL,
    `Production_Value` decimal(18,6) DEFAULT NULL,
    PRIMARY KEY (`Country`,`Year`)
) ENGINE=InnoDB
DEFAULT CHARSET=utf8mb4
COLLATE=utf8mb4_0900_ai_ci;

-- =====================================================
-- Table 6: Oil Prices
-- =====================================================

CREATE TABLE IF NOT EXISTS `oil_prices` (
    `Date` date NOT NULL,
    `Benchmark` varchar(50) NOT NULL,
    `Price` decimal(12,4) DEFAULT NULL,
    `Unit` varchar(30) DEFAULT NULL,
    PRIMARY KEY (`Date`,`Benchmark`)
) ENGINE=InnoDB
DEFAULT CHARSET=utf8mb4
COLLATE=utf8mb4_0900_ai_ci;

-- =====================================================
-- Table 7: Natural Gas Prices
-- =====================================================

CREATE TABLE IF NOT EXISTS `natural_gas_prices` (
    `Date` date NOT NULL,
    `Benchmark` varchar(50) NOT NULL,
    `Price` decimal(12,4) DEFAULT NULL,
    `Unit` varchar(30) DEFAULT NULL,
    PRIMARY KEY (`Date`,`Benchmark`)
) ENGINE=InnoDB
DEFAULT CHARSET=utf8mb4
COLLATE=utf8mb4_0900_ai_ci;

-- =====================================================
-- Table 8: International Trade
-- =====================================================

CREATE TABLE IF NOT EXISTS `international_trade` (
    `Reporter` varchar(100) NOT NULL,
    `Indicator` varchar(150) NOT NULL,
    `Partner` varchar(100) NOT NULL,
    `Trade_Flow` varchar(20) NOT NULL,
    `Trade_Scope` varchar(30) NOT NULL,
    `Scale` varchar(30) NOT NULL,
    `Year` int NOT NULL,
    `Trade_Value` decimal(20,4) DEFAULT NULL
) ENGINE=InnoDB
DEFAULT CHARSET=utf8mb4
COLLATE=utf8mb4_0900_ai_ci;

-- =====================================================
-- Table 9: EU Energy Imports
-- =====================================================

CREATE TABLE IF NOT EXISTS `eu_energy_imports` (
    `Date` date NOT NULL,
    `Reporter` varchar(100) NOT NULL,
    `Partner` varchar(100) NOT NULL,
    `Import_Volume` decimal(18,6) DEFAULT NULL,
    `Unit` varchar(30) DEFAULT NULL,
    `Product` varchar(30) NOT NULL,
    PRIMARY KEY (`Date`,`Reporter`,`Partner`,`Product`)
) ENGINE=InnoDB
DEFAULT CHARSET=utf8mb4
COLLATE=utf8mb4_0900_ai_ci;

-- =====================================================
-- Table 10: LNG Imports
-- =====================================================

CREATE TABLE IF NOT EXISTS `lng_imports` (
    `Date` date NOT NULL,
    `Reporter` varchar(100) NOT NULL,
    `Partner` varchar(100) NOT NULL,
    `Import_Volume` decimal(18,6) DEFAULT NULL,
    `Unit` varchar(30) DEFAULT NULL,
    `Product` varchar(30) NOT NULL,
    PRIMARY KEY (`Date`,`Reporter`,`Partner`)
) ENGINE=InnoDB
DEFAULT CHARSET=utf8mb4
COLLATE=utf8mb4_0900_ai_ci;

-- =====================================================
-- SECTION: Staging and Backup Tables
-- Purpose: Support data preparation and cleaning
-- =====================================================

-- =====================================================
-- Table 11: EU Energy Imports Staging
-- =====================================================

CREATE TABLE IF NOT EXISTS `eu_energy_imports_staging` (
    `Date` date NOT NULL,
    `Reporter` varchar(100) NOT NULL,
    `Partner` varchar(100) NOT NULL,
    `Import_Volume` decimal(18,6) DEFAULT NULL,
    `Unit` varchar(30) DEFAULT NULL,
    `Product` varchar(30) NOT NULL,
    PRIMARY KEY (`Date`,`Reporter`,`Partner`,`Product`)
) ENGINE=InnoDB
DEFAULT CHARSET=utf8mb4
COLLATE=utf8mb4_0900_ai_ci;

-- =====================================================
-- Table 12: International Trade Staging
-- =====================================================

CREATE TABLE IF NOT EXISTS `international_trade_staging` (
    `Reporter` varchar(100) NOT NULL,
    `Indicator` varchar(150) NOT NULL,
    `Partner` varchar(100) NOT NULL,
    `Trade_Flow` varchar(20) NOT NULL,
    `Trade_Scope` varchar(30) NOT NULL,
    `Scale` varchar(30) NOT NULL,
    `Year` int NOT NULL,
    `Trade_Value` decimal(20,4) DEFAULT NULL
) ENGINE=InnoDB
DEFAULT CHARSET=utf8mb4
COLLATE=utf8mb4_0900_ai_ci;

-- =====================================================
-- Table 13: International Trade Backup
-- =====================================================

CREATE TABLE IF NOT EXISTS `international_trade_backup` (
    `Reporter` varchar(100) NOT NULL,
    `Indicator` varchar(150) NOT NULL,
    `Partner` varchar(100) NOT NULL,
    `Trade_Flow` varchar(20) NOT NULL,
    `Trade_Scope` varchar(30) NOT NULL,
    `Scale` varchar(30) NOT NULL,
    `Year` int NOT NULL,
    `Trade_Value` decimal(20,4) DEFAULT NULL,
    PRIMARY KEY (
        `Reporter`,
        `Partner`,
        `Trade_Flow`,
        `Trade_Scope`,
        `Indicator`,
        `Scale`,
        `Year`
    )
) ENGINE=InnoDB
DEFAULT CHARSET=utf8mb4
COLLATE=utf8mb4_0900_ai_ci;

-- =====================================================
-- Table 14: LNG Imports Staging
-- =====================================================

CREATE TABLE IF NOT EXISTS `lng_imports_staging` (
    `Date` date NOT NULL,
    `Reporter` varchar(100) NOT NULL,
    `Partner` varchar(100) NOT NULL,
    `Import_Volume` decimal(18,6) DEFAULT NULL,
    `Unit` varchar(30) DEFAULT NULL,
    `Product` varchar(30) NOT NULL,
    PRIMARY KEY (`Date`,`Reporter`,`Partner`)
) ENGINE=InnoDB
DEFAULT CHARSET=utf8mb4
COLLATE=utf8mb4_0900_ai_ci;

-- =====================================================
-- END OF DATABASE SETUP SCRIPT
-- Total tables: 14
-- Main analytical tables: 10
-- Staging tables: 3
-- Backup tables: 1
-- =====================================================