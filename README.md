# Healthcare Operations Intelligence Ireland

![Python](https://img.shields.io/badge/Python-Analysis-blue)
![PostgreSQL](https://img.shields.io/badge/SQL-PostgreSQL-336791)
![Dashboard](https://img.shields.io/badge/Dashboard-GitHub%20Pages-222222)
![Data](https://img.shields.io/badge/Data-Public%20Sources-2E8B57)
![Status](https://img.shields.io/badge/Status-Active%20Development-orange)

**An end-to-end data analytics portfolio project exploring Ireland's long-term care system.**

## Live dashboard

Explore the interactive dashboard:

**[Open Healthcare Operations Intelligence Ireland](https://thaiscrtn.github.io/healthcare-operations-intelligence-ireland/)**

The dashboard is published as a static website using GitHub Pages. It presents five analytical sections:

- **Home Care** — Home Support waiting lists, hours delivered and demand indicators.
- **Nursing Homes** — registered facilities, residential bed capacity and county-level distribution.
- **Government Support** — public expenditure and selected support schemes.
- **Family Carers** — unpaid family caregiving, demographics and caring intensity.
- **Caregiver Wellbeing** — available health indicators for unpaid carers and reported working conditions among paid care workers.

The website is a presentation layer built for public access. It does not connect directly to the private PostgreSQL database; the dashboard uses data made available to the static site.\n\n**Dashboard report (PDF):** [View the five-page Power BI dashboard](docs/healthcare-operations-intelligence-dashboard.pdf.pdf).

## Project overview

Ireland's ageing population and the growing complexity of care needs create challenges for the long-term care system. This project brings together public data on home support, residential care capacity, unpaid family caregiving, government expenditure and caregiver wellbeing to examine different dimensions of care provision.

### Main research question

**How does Ireland's long-term care system respond to growing demand through Home Support, Nursing Homes and unpaid family caregiving?**

The analysis considers service activity, waiting-list indicators, demographic change, residential capacity, public funding and the people who provide care. The project is descriptive: associations between indicators are not treated as evidence of causation.

## Analytical scope

| Workstream | Main topics |
|---|---|
| Home Care | Monthly Home Support hours, new and additional waiting-list categories, regional variation and older population context |
| Nursing Homes | Registered nursing homes, registered bed capacity and county-level capacity indicators |
| Government Support | Home Support expenditure and activity, Fair Deal expenditure and carer support schemes |
| Family Carers | Census 2022 counts, demographic and economic characteristics, and hours of unpaid care |
| Caregiver Wellbeing | CSO health indicators for carers and non-carers, plus SIPTU survey findings on nursing home workers |
| Demographic context | Population aged 65+ by age group and county, and Eurostat functional limitation indicators |

## Selected findings

The following are descriptive findings from the project's analysis and should be interpreted alongside the source definitions and limitations documented in the repository.

### Home Support — 2025

Between January and December 2025:

- Total Home Support hours delivered increased by approximately **8.2%**.
- The number waiting for a new Home Support package increased by approximately **7.1%**.
- The number waiting for additional Home Support hours increased by approximately **23.9%**.

New-package and additional-hours waiting-list categories represent different service situations and should not be treated as a count of unique individuals without evidence that the categories do not overlap.

### Demographic context — 2020–2025

The population aged 85 and over increased by approximately **27%** in the CSO analysis. Age is relevant to long-term care planning, but does not by itself determine an individual's need for care.

### Nursing home capacity

The HIQA nursing home register used in the analysis contains **548 facility records**. The nursing home capacity analysis covers **26 counties** and reports registered capacity; it should not be interpreted as actual occupancy or available vacancies.

### Family carers — Census 2022

The analysis identifies **294,369 unpaid family carers** in the selected CSO Census 2022 total. The high-intensity group (43 or more hours of care per week) contains **86,407 carers**. The intensity distribution includes a separate "Not stated" category, which is excluded when calculating the share among carers who stated their hours.

### Caregiver wellbeing

The CSO Irish Health Survey 2019 comparison and the SIPTU nursing home workers survey are separate sources covering different populations and periods. For example, the SIPTU survey reports that 80% of surveyed workers identified understaffing as a cause of stress or burnout. This is a survey result, not an estimate for every care worker in Ireland.

## Data sources

The project uses public data and published research from:

- **Health Service Executive (HSE):** Home Support waiting lists, hours delivered and service activity.
- **Central Statistics Office (CSO):** population estimates, Census 2022 unpaid carers, nursing bed statistics and Irish Health Survey 2019.
- **Eurostat:** self-reported limitations in usual activities (GALI).
- **Health Information and Quality Authority (HIQA):** registered nursing home information.
- **Parliamentary Budget Office (PBO):** carer support grant expenditure information.
- **SIPTU:** Nursing Home Workers Survey 2025.
- **Published academic research:** qualitative evidence on the experiences of paid Home Care workers.

Detailed dataset descriptions, periods, definitions and caveats are recorded in [Data Sources](docs/data_sources.md).

## Tools and technologies

| Layer | Tools |
|---|---|
| Data collection and preparation | Python, Pandas, NumPy |
| Exploratory analysis | Jupyter Notebook |
| Data visualisation and exploration | Matplotlib, Seaborn, Plotly |
| Relational data layer | SQL, PostgreSQL |
| Interactive public dashboard | HTML, CSS, JavaScript, Chart.js |
| Version control and publication | Git, GitHub, GitHub Pages |

## Methodology

1. **Business understanding** — define the care-system questions and relevant populations.
2. **Data collection** — retrieve public datasets, official reports and published research.
3. **Source evaluation** — record definitions, time periods, geographic coverage and limitations.
4. **Data preparation** — extract, clean and standardise source data while preserving original files.
5. **Exploratory analysis** — examine trends, distributions and demographic differences in Python.
6. **Relational modelling** — organise selected datasets in PostgreSQL and use SQL for reusable analytical queries.
7. **Visualisation** — communicate key indicators through the public interactive dashboard.
8. **Interpretation** — distinguish descriptive patterns from causal claims and document data limitations.

Python analysis is retained as the basis for data preparation and exploratory work. SQL is used to structure and query the analytical data; the intention is not to repeat the completed Python cleaning and exploratory analysis in SQL.

## Repository structure

```text
healthcare-operations-intelligence-ireland/
├── docs/
│   ├── index.html                         # GitHub Pages dashboard
│   ├── data_sources.md                    # Source definitions and limitations
│   ├── final_report.md                    # Working project report
│   └── processed_data_inventory.md        # Processed dataset inventory
├── notebooks/
│   ├── 01_demographic_analysis.ipynb
│   ├── 02_home_care_operations.ipynb
│   ├── 03_nursing_home_operations.ipynb
│   ├── 04_government_support.ipynb
│   ├── 05_unpaid_family_carers.ipynb
│   ├── 06_caregiver_health_and_wellbeing.ipynb
│   └── 07_csv_inventory.ipynb
├── sql/
│   ├── 02_home_care_tables.sql
│   ├── 03_nursing_homes_tables.sql
│   ├── 04_government_support_tables.sql
│   ├── 05_unpaid_family_carers_tables.sql
│   └── 06_caregiver_health_and_wellbeing_tables.sql
├── data/
│   ├── raw/                                # Local source files; not for public commit
│   └── processed/                          # Local prepared datasets; not for public commit
├── .gitignore
├── README.md
└── requirements.txt
```

The repository's `.gitignore` excludes local data files and virtual environments. Notebooks may therefore require the original datasets in the expected local `data/raw/` or `data/processed/` paths to run from a fresh clone.

## Running the analysis locally

1. Clone the repository:

   ```bash
   git clone https://github.com/thaisCrtn/healthcare-operations-intelligence-ireland.git
   cd healthcare-operations-intelligence-ireland
   ```

2. Create and activate a virtual environment:

   ```bash
   python -m venv .venv
   source .venv/bin/activate
   ```

   On Windows PowerShell, activate it with:

   ```powershell
   .venv\Scripts\Activate.ps1
   ```

3. Install dependencies:

   ```bash
   pip install -r requirements.txt
   ```

4. Obtain the source datasets listed in [docs/data_sources.md](docs/data_sources.md) and place them in the appropriate local data folders.
5. Open the notebooks in Jupyter and run the relevant cells in order. Some notebooks depend on local source files and environment-specific paths.
6. For the SQL layer, create or connect to a PostgreSQL database and review the scripts in `sql/` before running them.

## Limitations and responsible interpretation

- Sources differ in definitions, populations, geographic coverage and reporting periods; they should not be combined unless their granularity and meaning are compatible.
- Waiting-list counts do not provide individual waiting times and do not capture every form of unmet care need.
- The selected HSE hours-delivered series is national, while selected waiting-list comparisons include regional detail; this limits like-for-like geographic comparison.
- Registered nursing home capacity is not the same as occupancy, vacancies or the number of beds immediately available.
- Population ageing and functional limitation indicators provide context; they are not direct counts of people who need Home Support or Nursing Home care.
- CSO Irish Health Survey caregiver indicators refer to 2019 and should not be presented as current estimates.
- SIPTU survey findings describe the survey respondents and should not automatically be generalised to the entire workforce.
- Descriptive associations do not establish causality.
- The public dashboard is a static website and does not provide live database connectivity.

## Project documentation

- [Data Sources and definitions](docs/data_sources.md)
- [Working final report](docs/final_report.md)
- [Processed data inventory](docs/processed_data_inventory.md)

## Author

**Thais Cristina da Costa**

[LinkedIn](https://www.linkedin.com/in/th%C3%A1is-cristina-6a3a4b212/) · [GitHub](https://github.com/thaisCrtn)
