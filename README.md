# Healthcare Operations Intelligence Ireland

## Project Overview

This project explores Ireland's long-term care system using publicly available data, with a focus on Home Care, Nursing Homes and Unpaid Family Carers.

The objective is to understand how care services are provided, how the demand for care is changing and what challenges may affect people receiving and providing care.

Government policy, funding and regulation are considered cross-cutting dimensions throughout the project.

## Research Question

**How does Ireland's long-term care system respond to the growing demand for care through home support, nursing homes and unpaid family caregiving?**

## Analysis Areas

1. **Home Care Operations** — Home Support hours delivered, waiting lists, people receiving support and geographic distribution, depending on data availability.
2. **Nursing Home Intelligence** — Registered nursing homes, bed capacity and geographic distribution.
3. **Unpaid Family Carers** — Number of unpaid carers, demographic profiles and caregiving responsibilities.
4. **Long-term Care Demand** — Population ageing and demographic indicators related to potential care needs.
5. **Caregiver Health & Wellbeing** — Available indicators on the physical and mental health and wellbeing of paid home care workers and unpaid family carers.

Government policy, funding and regulation will provide context across all five areas.

## Tools & Technologies

- Python
- Pandas and NumPy
- Jupyter Notebook
- Matplotlib, Seaborn and Plotly
- SQL and PostgreSQL
- Power BI
- Git and GitHub

## Methodology

The project follows a structured data analysis workflow:

1. Business understanding
2. Data collection and source evaluation
3. Data cleaning and preparation
4. Exploratory Data Analysis (EDA)
5. Descriptive and statistical analysis, where appropriate
6. Data visualization
7. Interpretation of findings and recommendations

## Project Structure

```text
healthcare-operations-intelligence-ireland/
│
├── data/
│   ├── raw/
│   └── processed/
│
├── notebooks/
├── sql/
├── dashboards/
├── docs/
│
├── .gitignore
├── README.md
└── requirements.txt
```

## Data Sources and References

This project uses publicly available data and research from Irish public institutions, official statistical agencies, and peer-reviewed studies. Sources are documented by analysis area so that findings can be traced back to the original publications.

### Official Statistics and Government Data

| Analysis area | Source | Data / publication | Link |
|---|---|---|---|
| Demographic Analysis | Central Statistics Office (CSO) | Population Estimates by Age Group, Sex and Year (PEA01) | [CSO PxStat](https://data.cso.ie/) |
| Demographic Analysis | Eurostat | Population and health-related statistical datasets | [Eurostat Data Browser](https://ec.europa.eu/eurostat/databrowser/) |
| Home Care Operations | Health Service Executive (HSE) | Parliamentary Questions 15085/26 and 15086/26 on Home Support waiting lists and hours | [HSE](https://www.hse.ie/) |
| Home Care Operations / Government Support | Health Service Executive (HSE) | Home Support service and expenditure information, including parliamentary question responses | [HSE](https://www.hse.ie/) |
| Nursing Home Intelligence | Health Information and Quality Authority (HIQA) | Registered nursing homes and residential care regulation information | [HIQA](https://www.hiqa.ie/) |
| Unpaid Family Carers | Central Statistics Office (CSO) | Census 2022 Profile 4 — Disability, Health and Carers; Table F4030, Carers (Number) | [CSO — Census 2022 Profile 4 data](https://www.cso.ie/en/releasesandpublications/ep/p-cpp4/censusofpopulation2022profile4-disabilityhealthandcarers/data/) |
| Caregiver Health & Wellbeing | Central Statistics Office (CSO) | Irish Health Survey 2019 — Carers and Social Supports, Table 3.3: Health indicators of carers and non-carers | [CSO — Carers and Social Supports](https://www.cso.ie/en/releasesandpublications/ep/p-ihsc/irishhealthsurvey2019-carersandsocialsupports/carers/) |

### Research on Paid Care Workers

| Population | Reference | Evidence type | Link |
|---|---|---|---|
| Paid Home Care Workers | Cullen-Smith, S., McKeown, A., McKenna, K. and Giggins, O. M. (2025). *Coping Together: A Qualitative Study Exploring the Work of Home Health Care Assistants in Ireland*. Geriatrics, 10(5), 128. | Qualitative interviews with 10 Home Health Care Assistants | [Read the study](https://pmc.ncbi.nlm.nih.gov/articles/PMC12564881/) |
| Nursing Home Workers | SIPTU (2026). *Care at the Breaking Point: SIPTU Nursing Home Workers Survey 2025*. | Survey of 760 nursing home workers, primarily Healthcare Assistants | [Read the report (PDF)](https://www.siptu.ie/wp-content/uploads/2026/05/Nursing-Home-Survey.pdf) |

### Source Evaluation and Use

- Official statistics are prioritised for quantitative analysis wherever suitable data are available.
- Research studies and workforce surveys are used to provide context on working conditions, health and wellbeing.
- Qualitative findings are treated as reported experiences, not as estimates of prevalence across the entire workforce.
- Survey findings are interpreted in the context of their sample, data collection period and methodology.
- Definitions may differ between sources. For this reason, populations and indicators are not combined unless they are sufficiently comparable.
- Each notebook should document the specific dataset, table or report used, its relevant time period, and any limitations affecting interpretation.

## Project Status

**In progress**

- [x] Demographic Population Analysis — CSO and Eurostat
- [x] Home Care Operations
- [ ] Nursing Home Intelligence
- [ ] Unpaid Family Carers
- [ ] Caregiver Health & Wellbeing
- [ ] Final analysis and dashboard

