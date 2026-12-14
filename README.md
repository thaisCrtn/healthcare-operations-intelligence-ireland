# Healthcare Operations Intelligence Ireland

![Python](https://img.shields.io/badge/Python-Data%20Analysis-blue)
![Public Data](https://img.shields.io/badge/Data-Public%20Sources-green)
![Status](https://img.shields.io/badge/Status-In%20Progress-orange)

## Project Overview

This project investigates Ireland's long-term care system using publicly available data, with a focus on **Home Care, Nursing Homes, and Unpaid Family Carers**. It also examines the physical health and wellbeing of people involved in providing care, including paid care workers and unpaid family carers.

The project brings together operational, demographic, workforce, and government-support information to explore how care needs and service provision are changing in Ireland.

The repository contains analysis notebooks, source documentation, a processed-data inventory, and preliminary findings. The integrated analysis and final reporting are still in development.

## Business Problem

Ireland's ageing population creates increasing demand for long-term care. Understanding this demand requires more than looking at population growth alone: service waiting lists, hours delivered, residential care capacity, unpaid caregiving, and caregiver wellbeing provide different perspectives on the care system.

The project explores how available public data can describe the relationship between demand for care, service delivery, and the people who provide care.

## Main Research Question

**How does Ireland's long-term care system respond to growing demand through Home Support, Nursing Homes, and unpaid family caregiving?**

## Key Research Questions

- How are Home Support waiting lists and hours delivered changing over time?
- Are people waiting for a new Home Support package experiencing the same trend as people waiting for additional hours?
- How is the population aged 65 and over changing across age groups?
- What do public indicators show about functional limitations among older people?
- What information is available about Nursing Home capacity and distribution?
- What are the demographic and economic characteristics of unpaid family carers?
- What health, wellbeing, and working-condition challenges are reported by paid and unpaid caregivers?

## Analysis Areas

| Area | Focus |
|---|---|
| Home Care Operations | Home Support hours delivered, waiting lists, and regional variation |
| Demographic Analysis | Population ageing and functional limitations |
| Nursing Home Intelligence | Registered facilities, bed capacity, and geographic distribution |
| Unpaid Family Carers | Number of carers, demographic profiles, and caring intensity |
| Caregiver Health & Wellbeing | Physical and mental health indicators and reported working conditions |
| Government Support | Public expenditure, schemes, policy, and regulation |

## Tools & Technologies

**Used in the current analysis**

- **Programming:** Python
- **Data manipulation:** Pandas, NumPy
- **Visualization:** Matplotlib, Seaborn, Plotly
- **Data extraction:** pdfplumber
- **Analysis environment:** Jupyter Notebook

**Planned for data integration and reporting**

- SQL and PostgreSQL
- Power BI

The implementation status of each tool varies by analysis area; SQL/PostgreSQL and Power BI are part of the planned integration and reporting work.

## Data Sources

The project prioritises official Irish and European sources, supplemented by published research and workforce surveys.

| Source | Use in the project |
|---|---|
| Health Service Executive (HSE) | Home Support waiting lists and hours delivered |
| Central Statistics Office (CSO) | Population estimates, Census data, and Irish Health Survey indicators |
| Eurostat | Self-reported functional limitations (GALI) |
| Health Information and Quality Authority (HIQA) | Nursing Home registration and residential care information |
| SIPTU | Published survey evidence on Nursing Home workers' conditions |
| Published academic research | Context on the experiences of paid Home Care workers |

Detailed source definitions, time periods, formats, and limitations are documented in [docs/data_sources.md](docs/data_sources.md).

## Methodology

1. **Business understanding** — define the care-system questions and the population groups being analysed.
2. **Data collection** — obtain public datasets, official reports, and published research.
3. **Source evaluation** — record publication periods, geographic coverage, definitions, and limitations.
4. **Data preparation** — extract tables, standardise fields, assess missing values, and validate records.
5. **Exploratory analysis** — examine trends, distributions, demographic differences, and operational indicators.
6. **Data integration** — assess which sources can be compared or related based on their definitions and granularity.
7. **Visualization and communication** — prepare charts and, in a later stage, consolidated reporting.
8. **Interpretation** — distinguish descriptive patterns from causal claims and document analytical limitations.

## Preliminary Findings

The findings below are preliminary and relate to the analysis documented in the current notebooks and working report.

### Home Support — Ireland, 2025

A comparison of January and December 2025 shows different rates of change across service delivery and waiting-list indicators:

| Indicator | Change between January and December 2025 |
|---|---:|
| Total Home Support hours delivered | +8.22% |
| People waiting for a new Home Support package | +7.08% |
| People waiting for additional Home Support hours | +23.92% |

The waiting list for additional hours increased more sharply than the total hours delivered. These indicators describe different dimensions of the system and should not be interpreted as a direct measure of individual unmet need.

The HSE source provides waiting-list figures by health region, while the selected hours-delivered figures are available at national level. This limits direct regional comparisons.

### Demographic Analysis — 2020–2025

The CSO population analysis shows growth across the older age groups studied. The population aged **85 and over increased by approximately 27%** between 2020 and 2025.

Population ageing is relevant to long-term care planning, but age alone does not determine an individual's need for care. The project therefore also examines Eurostat indicators of self-reported functional limitations.

### Caregiver Health & Wellbeing

An initial comparison using the CSO Irish Health Survey 2019 found:

- 82% of carers reported good or very good health, compared with 85% of non-carers.
- Long-standing health conditions were reported by 30% of carers and 25% of non-carers.
- 81% of carers reported none to minimal depression, compared with 87% of non-carers.

A separate SIPTU survey of 760 Nursing Home workers, primarily Healthcare Assistants, reported that 80% identified understaffing as a cause of stress or burnout, and 54% said staffing shortages significantly affected care quality.

These results come from different sources, populations, and methods. They are descriptive and must not be interpreted as proof that caregiving causes poorer health or wellbeing.

## Selected Visualizations

The repository includes exploratory charts related to unpaid care intensity:

![Unpaid care intensity by economic status](notebooks/unpaid_care_intensity_by_economic_status.png)

![Unpaid care intensity by gender and economic status](notebooks/unpaid_care_intensity_by_gender_and_economic_status.png)

## Current Project Status

**In progress.** The repository contains notebooks for demographic analysis, Home Care operations, Nursing Home operations, government support, unpaid family carers, and caregiver health and wellbeing. The workstreams are at different stages, and the final integrated report and dashboard are not yet complete.

| Workstream | Current status |
|---|---|
| Demographic analysis | Initial CSO and Eurostat analysis documented |
| Home Care operations | HSE extraction, regional validation, and preliminary trend analysis documented |
| Nursing Home operations | Analysis notebook created; further consolidation required |
| Government support | Analysis notebook created; further consolidation required |
| Unpaid family carers | Analysis notebook and visual outputs available |
| Caregiver health & wellbeing | Initial descriptive comparisons documented |
| Integrated reporting and dashboard | In progress |

## Repository Structure

```text
healthcare-operations-intelligence-ireland/
├── docs/
│   ├── data_sources.md
│   ├── final_report.md
│   └── processed_data_inventory.md
├── notebooks/
│   ├── 01_demographic_analysis.ipynb
│   ├── 02_home_care_operations.ipynb
│   ├── 03_nursing_home_operations.ipynb
│   ├── 04_government_support.ipynb
│   ├── 05_unpaid_family_carers.ipynb
│   ├── 06_caregiver_health_and_wellbeing.ipynb
│   ├── 06_csv_inventory.ipynb
│   ├── unpaid_care_intensity_by_economic_status.png
│   └── unpaid_care_intensity_by_gender_and_economic_status.png
├── requirements.txt
├── .gitignore
└── README.md
```

Raw and processed data files are kept outside the public repository and are not included in the committed file structure.

## How to Run

1. Clone the repository.
2. Create and activate a Python virtual environment.
3. Install the project dependencies:

   ```bash
   pip install -r requirements.txt
   ```

4. Obtain the source datasets listed in [docs/data_sources.md](docs/data_sources.md) and place them in the expected local `data/raw/` structure.
5. Open the relevant notebook from the `notebooks/` directory.
6. Run the cells in order. Some notebooks depend on local source files that are not committed to GitHub; update file paths if your local setup differs.

## Limitations

- Public sources use different definitions, populations, geographic coverage, and reporting periods.
- Waiting-list counts do not provide individual waiting times or quantify all unmet care needs.
- The selected HSE source provides regional waiting-list data but national-level hours-delivered data.
- Functional limitation indicators are self-reported and do not directly measure the need for Home Care or Nursing Home services.
- The CSO caregiver health indicators relate to the 2019 survey and should not be presented as current estimates.
- Workforce surveys and qualitative studies describe their own samples; their findings should not be generalised automatically to every care worker in Ireland.
- Descriptive associations do not establish causality.

## Project Documentation

- [Data Sources](docs/data_sources.md)
- [Final Report — working document](docs/final_report.md)
- [Processed Data Inventory](docs/processed_data_inventory.md)

## Author

**Thais Cristina da Costa**

[LinkedIn](https://www.linkedin.com/in/th%C3%A1is-cristina-6a3a4b212/) · [GitHub](https://github.com/thaisCrtn)
