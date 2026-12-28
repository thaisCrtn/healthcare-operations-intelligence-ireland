/*
Project: Healthcare Operations Intelligence — Ireland
Area: Nursing Homes
Purpose: Final DDL for Nursing Homes tables and the county-capacity view.
Notes:
- centre_id is INTEGER in the final table definition.
- maximum_occupancy is registered capacity, not actual occupancy.
- Population values are stored in thousands; dividing registered beds by
  population_65_plus therefore gives beds per 1,000 older people.
*/

-- 1. Schema
CREATE SCHEMA IF NOT EXISTS nursing_homes;

-- 2. Tables

CREATE TABLE IF NOT EXISTS nursing_homes.nursing_beds (
    year INTEGER PRIMARY KEY,
    value BIGINT NOT NULL CHECK (value >= 0),
    flag_code TEXT,
    flag_description TEXT
);

CREATE TABLE IF NOT EXISTS nursing_homes.population_65_plus_by_county (
    county TEXT NOT NULL,
    year INTEGER NOT NULL,
    population_65_plus NUMERIC(10,1) NOT NULL
        CHECK (population_65_plus >= 0),
    PRIMARY KEY (county, year)
);

CREATE TABLE IF NOT EXISTS nursing_homes.nursing_homes (
    centre_id INTEGER PRIMARY KEY,
    centre_title TEXT NOT NULL,
    county TEXT NOT NULL,
    maximum_occupancy INTEGER NOT NULL CHECK (maximum_occupancy >= 0)
);

-- 3. Data dictionary comments
COMMENT ON TABLE nursing_homes.nursing_beds
IS 'National long-term care nursing bed series, 1987–2025.';

COMMENT ON COLUMN nursing_homes.population_65_plus_by_county.population_65_plus
IS 'Population aged 65 and over, in thousands of persons.';

COMMENT ON TABLE nursing_homes.nursing_homes
IS 'HIQA registered nursing home centres and their maximum registered occupancy.';

COMMENT ON COLUMN nursing_homes.nursing_homes.maximum_occupancy
IS 'Maximum registered accommodation capacity, not actual occupancy.';

-- 4. Analytical view used by the Nursing Homes analysis / Power BI
-- The population comparison uses 2025, the reference year in the project analysis.
-- County labels in the population table use the prefix "Co."; it is removed
-- before matching to the HIQA county names.
CREATE OR REPLACE VIEW nursing_homes.vw_county_capacity_65_plus AS
WITH county_capacity AS (
    SELECT
        TRIM(county) AS county,
        COUNT(*) AS total_nursing_homes,
        SUM(maximum_occupancy) AS total_registered_beds
    FROM nursing_homes.nursing_homes
    GROUP BY TRIM(county)
),
latest_population AS (
    SELECT
        TRIM(REGEXP_REPLACE(county, '^Co\.\s*', '')) AS county,
        population_65_plus,
        year AS population_year
    FROM nursing_homes.population_65_plus_by_county
    WHERE year = 2025
)
SELECT
    c.county,
    c.total_nursing_homes,
    c.total_registered_beds,
    p.population_65_plus,
    p.population_year,
    ROUND(
        c.total_registered_beds::NUMERIC / NULLIF(p.population_65_plus, 0),
        2
    ) AS beds_per_1000_older_people
FROM county_capacity AS c
INNER JOIN latest_population AS p
    ON LOWER(c.county) = LOWER(p.county);

-- 5. Basic row-count validation (includes the view)
SELECT 'nursing_beds' AS object_name, COUNT(*) AS total_records
FROM nursing_homes.nursing_beds
UNION ALL
SELECT 'population_65_plus_by_county', COUNT(*)
FROM nursing_homes.population_65_plus_by_county
UNION ALL
SELECT 'nursing_homes', COUNT(*)
FROM nursing_homes.nursing_homes
UNION ALL
SELECT 'vw_county_capacity_65_plus', COUNT(*)
FROM nursing_homes.vw_county_capacity_65_plus
ORDER BY object_name;
