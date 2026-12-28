/*
Project: Healthcare Operations Intelligence — Ireland
Area: Government Support
Purpose: Final DDL for the five Government Support tables.
Notes:
- The final Carer's Support Grant table name is pbo_carers_support_grant.
- carer_support_expenditure is stored in long format (one scheme/year per row).
- Monetary values use the units expressed in each column name (EUR millions
  or EUR thousands). No analytical outputs are recalculated here.
*/

-- 1. Schema
CREATE SCHEMA IF NOT EXISTS government_support;

-- 2. Tables

CREATE TABLE IF NOT EXISTS government_support.home_support_expenditure (
    year INTEGER PRIMARY KEY,
    expenditure_million NUMERIC(12,2) NOT NULL,
    annual_change NUMERIC(12,2),
    annual_change_percentage NUMERIC(10,4)
);

CREATE TABLE IF NOT EXISTS government_support.home_support_activity_2024 (
    year INTEGER PRIMARY KEY,
    hours_delivered_million NUMERIC(12,3) NOT NULL,
    people_supported INTEGER NOT NULL,
    hours_growth_pct NUMERIC(10,2),
    average_cost_per_hour NUMERIC(10,2),
    direct_provision_pct NUMERIC(5,2),
    indirect_provision_pct NUMERIC(5,2),
    average_hours_per_person NUMERIC(12,4),
    estimated_expenditure_million NUMERIC(12,3)
);

CREATE TABLE IF NOT EXISTS government_support.fair_deal_expenditure (
    category TEXT PRIMARY KEY,
    expenditure_2024_thousand NUMERIC(14,2),
    expenditure_2023_thousand NUMERIC(14,2),
    expenditure_2024_million NUMERIC(14,3),
    expenditure_2023_million NUMERIC(14,3),
    category_type TEXT NOT NULL,
    absolute_change_million NUMERIC(14,3),
    percentage_change NUMERIC(14,5)
);

CREATE TABLE IF NOT EXISTS government_support.carer_support_expenditure (
    scheme TEXT NOT NULL,
    year INTEGER NOT NULL,
    expenditure_million NUMERIC(12,2) NOT NULL CHECK (expenditure_million >= 0),
    PRIMARY KEY (scheme, year)
);

CREATE TABLE IF NOT EXISTS government_support.pbo_carers_support_grant (
    year INTEGER PRIMARY KEY,
    expenditure_million NUMERIC(12,3) NOT NULL CHECK (expenditure_million >= 0),
    recipients INTEGER NOT NULL CHECK (recipients >= 0),
    payment_rate INTEGER NOT NULL CHECK (payment_rate >= 0),
    estimated_payments INTEGER NOT NULL CHECK (estimated_payments >= 0)
);

-- 3. Basic row-count validation
SELECT 'home_support_expenditure' AS table_name, COUNT(*) AS total_records
FROM government_support.home_support_expenditure
UNION ALL
SELECT 'home_support_activity_2024', COUNT(*)
FROM government_support.home_support_activity_2024
UNION ALL
SELECT 'fair_deal_expenditure', COUNT(*)
FROM government_support.fair_deal_expenditure
UNION ALL
SELECT 'carer_support_expenditure', COUNT(*)
FROM government_support.carer_support_expenditure
UNION ALL
SELECT 'pbo_carers_support_grant', COUNT(*)
FROM government_support.pbo_carers_support_grant
ORDER BY table_name;
