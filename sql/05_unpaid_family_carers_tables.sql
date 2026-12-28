/*
Project: Healthcare Operations Intelligence — Ireland
Area: Unpaid Family Carers
Purpose: Final DDL for the Census carers table and the two reporting views.
Notes:
- Census dimensions represent separate breakdowns; do not add overlapping
  categories (for example, All carers and care-hour categories) together.
- The intensive-care view is scoped to 2022 and Both sexes, matching UC04.
*/

-- 1. Schema
CREATE SCHEMA IF NOT EXISTS unpaid_family_carers;

-- 2. Source table
CREATE TABLE IF NOT EXISTS unpaid_family_carers.unpaid_family_carers (
    statistic_label TEXT NOT NULL,
    census_year INTEGER NOT NULL,
    sex TEXT NOT NULL,
    regular_unpaid_help TEXT NOT NULL,
    principal_economic_status TEXT NOT NULL,
    unit TEXT NOT NULL,
    value INTEGER NOT NULL CHECK (value >= 0),
    PRIMARY KEY (
        statistic_label,
        census_year,
        sex,
        regular_unpaid_help,
        principal_economic_status
    )
);

-- 3. UC05 reporting view: distribution by weekly unpaid-care hours
-- Includes "Not stated" and excludes the overlapping "All carers" total.
CREATE OR REPLACE VIEW unpaid_family_carers.vw_care_hours_distribution AS
SELECT
    census_year,
    regular_unpaid_help AS care_hours_category,
    value AS carers_count
FROM unpaid_family_carers.unpaid_family_carers
WHERE statistic_label = 'Carers'
  AND sex = 'Both sexes'
  AND principal_economic_status = 'All persons aged 15 years and over'
  AND regular_unpaid_help <> 'All carers';

-- 4. UC04 reporting view: share of carers providing 43+ hours of care
-- by principal economic status in the 2022 Census.
CREATE OR REPLACE VIEW unpaid_family_carers.vw_intensive_care_by_economic_status AS
SELECT
    total.census_year,
    total.sex,
    total.principal_economic_status,
    total.value AS total_carers,
    intensive.value AS intensive_carers,
    ROUND(
        intensive.value::NUMERIC / NULLIF(total.value, 0) * 100,
        2
    ) AS intensive_care_percentage
FROM unpaid_family_carers.unpaid_family_carers AS total
INNER JOIN unpaid_family_carers.unpaid_family_carers AS intensive
    ON total.census_year = intensive.census_year
   AND total.sex = intensive.sex
   AND total.principal_economic_status = intensive.principal_economic_status
WHERE total.statistic_label = 'Carers'
  AND total.census_year = 2022
  AND total.sex = 'Both sexes'
  AND total.regular_unpaid_help = 'All carers'
  AND intensive.statistic_label = 'Carers'
  AND intensive.regular_unpaid_help = '43 or more hours unpaid help per week'
  AND total.principal_economic_status <> 'All persons aged 15 years and over';

-- 5. Basic row-count validation (source table and reporting views)
SELECT 'unpaid_family_carers' AS object_name, COUNT(*) AS total_records
FROM unpaid_family_carers.unpaid_family_carers
UNION ALL
SELECT 'vw_care_hours_distribution', COUNT(*)
FROM unpaid_family_carers.vw_care_hours_distribution
UNION ALL
SELECT 'vw_intensive_care_by_economic_status', COUNT(*)
FROM unpaid_family_carers.vw_intensive_care_by_economic_status
ORDER BY object_name;
