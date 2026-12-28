/*
Project: Healthcare Operations Intelligence — Ireland
Area: Home Care
Purpose: Final DDL for the Home Care tables.
Notes:
- Source data have already been prepared in Python and imported into PostgreSQL.
- This script contains schema/table definitions and a compact validation query only.
- It does not recreate analytical calculations already completed in Python.
*/

-- 1. Schema
CREATE SCHEMA IF NOT EXISTS home_care;

-- 2. Tables

CREATE TABLE IF NOT EXISTS home_care.home_support_waiting_lists (
    month_date DATE PRIMARY KEY,
    carers_new INTEGER NOT NULL CHECK (carers_new >= 0),
    carers_additional INTEGER NOT NULL CHECK (carers_additional >= 0)
);

CREATE TABLE IF NOT EXISTS home_care.home_support_hours (
    month_date DATE PRIMARY KEY,
    direct_hours BIGINT NOT NULL CHECK (direct_hours >= 0),
    indirect_hours BIGINT NOT NULL CHECK (indirect_hours >= 0),
    total_hours BIGINT NOT NULL CHECK (total_hours >= 0),
    CHECK (total_hours = direct_hours + indirect_hours)
);

CREATE TABLE IF NOT EXISTS home_care.home_support_regional_waiting_lists (
    health_region TEXT PRIMARY KEY,
    new_jan INTEGER NOT NULL,
    new_dec INTEGER NOT NULL,
    new_absolute_change INTEGER NOT NULL,
    new_percentage_change NUMERIC(10,6),
    additional_jan INTEGER NOT NULL,
    additional_dec INTEGER NOT NULL,
    additional_absolute_change INTEGER NOT NULL,
    additional_percentage_change NUMERIC(10,6),
    CHECK (new_jan >= 0 AND new_dec >= 0),
    CHECK (additional_jan >= 0 AND additional_dec >= 0)
);

CREATE TABLE IF NOT EXISTS home_care.population_65_plus (
    year INTEGER PRIMARY KEY,
    older_population NUMERIC(10,1) NOT NULL CHECK (older_population >= 0)
);

-- 3. Data dictionary comments
COMMENT ON COLUMN home_care.population_65_plus.older_population
IS 'Population aged 65 and over, in thousands of persons.';

-- 4. Basic row-count validation
SELECT 'home_support_waiting_lists' AS table_name, COUNT(*) AS total_records
FROM home_care.home_support_waiting_lists
UNION ALL
SELECT 'home_support_hours', COUNT(*)
FROM home_care.home_support_hours
UNION ALL
SELECT 'home_support_regional_waiting_lists', COUNT(*)
FROM home_care.home_support_regional_waiting_lists
UNION ALL
SELECT 'population_65_plus', COUNT(*)
FROM home_care.population_65_plus
ORDER BY table_name;
