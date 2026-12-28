/*
Project: Healthcare Operations Intelligence — Ireland
Area: Caregiver Health & Wellbeing
Purpose: Final DDL for the two separate caregiver-population datasets.
Notes:
- The CSO 2019 table describes unpaid carers and non-carers.
- The SIPTU 2025 table describes professional nursing-home workers.
- These populations, sources and survey periods are different; do not join
  the tables or compare their percentages as if they shared a denominator.
- "responses" is the number of people answering the question, not the number
  choosing a particular response option.
*/

-- 1. Schema
CREATE SCHEMA IF NOT EXISTS caregiver_wellbeing;

-- 2. Unpaid family carers: CSO Irish Health Survey 2019
CREATE TABLE IF NOT EXISTS caregiver_wellbeing.unpaid_carer_health_2019 (
    dimension TEXT NOT NULL,
    indicator TEXT NOT NULL,
    carers NUMERIC(5,2) NOT NULL CHECK (carers BETWEEN 0 AND 100),
    non_carers NUMERIC(5,2) NOT NULL CHECK (non_carers BETWEEN 0 AND 100),
    difference_pp NUMERIC(5,2) NOT NULL,
    PRIMARY KEY (dimension, indicator),
    CHECK (difference_pp = carers - non_carers)
);

-- 3. Professional care workers: SIPTU Nursing Home Workers Survey 2025
CREATE TABLE IF NOT EXISTS caregiver_wellbeing.professional_care_workers_siptu_2025 (
    indicator TEXT PRIMARY KEY,
    percentage NUMERIC(5,2) NOT NULL CHECK (percentage BETWEEN 0 AND 100),
    responses INTEGER NOT NULL CHECK (responses >= 0),
    question TEXT NOT NULL,
    population TEXT NOT NULL,
    source TEXT NOT NULL,
    survey_year INTEGER NOT NULL,
    category TEXT NOT NULL
);

-- 4. Basic row-count validation
SELECT 'unpaid_carer_health_2019' AS table_name, COUNT(*) AS total_records
FROM caregiver_wellbeing.unpaid_carer_health_2019
UNION ALL
SELECT 'professional_care_workers_siptu_2025', COUNT(*)
FROM caregiver_wellbeing.professional_care_workers_siptu_2025
ORDER BY table_name;
