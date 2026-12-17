# Clinical Trial Attrition Analysis

## Tool Path
- Database: SQLite
- BI tool: Power BI Desktop
- Data source: ClinicalTrials.gov (U.S. National Library of Medicine)
## Data Source
- Source: ClinicalTrials.gov API v2 (https://clinicaltrials.gov/api/v2/studies)
- Filter: Interventional studies, Phase 2 or Phase 3, start date from 2010-01-01
- Total matching trials at test pull: 95,804
- Download date: 01-12-2026
- Records downloaded: (fill in after the extraction finishes)

## Project Logs
- Daily progress: docs/daily_log.md
- Assumptions: docs/assumptions_log.md
## Evidence
- Week 1 API pull: ![API pull](docs/evidence/w1_api_totalcount.png)
- Week 1 therapeutic-area coverage: ![TA coverage](docs/evidence/w1_ta_coverage.png)# Clinical Trial Attrition Analysis

Analysis of Phase II and Phase III interventional clinical trials from ClinicalTrials.gov, focused on how often trials stop early and how many participants drop out. The pipeline pulls the data from the public API, cleans it, loads it into a relational database, analyses it with SQL and Excel, and presents it in a dashboard.

## Tool Path
- Database: SQLite
- BI tool: Power BI Desktop
- Data source: ClinicalTrials.gov (U.S. National Library of Medicine)

## Data Source
- Source: ClinicalTrials.gov API v2 (https://clinicaltrials.gov/api/v2/studies)
- Filter: Interventional studies, Phase 2 or Phase 3, start date from 2010-01-01
- Total matching trials at test pull: 95,804
- Download date: 01-12-2026
- Records downloaded: 12,000 (12 pages of 1,000)
- Records after cleaning: 10,278 trials

## Project Structure
```
clinical-trial-attrition-analysis/
├── data/
│   ├── raw/         API JSON pages (not committed, excluded by .gitignore)
│   ├── processed/   Cleaned tables (CSV)
│   └── exports/     Query results for Excel
├── notebooks/       01_extract, 02_clean_transform, 03_load_database
├── sql/             schema.sql and analytical queries
├── excel/           Statistical analysis workbook
├── dashboard/       BI dashboard file
└── docs/            data_dictionary.md, assumptions_log.md, daily_log.md, erd.png, evidence/
```

## How to Reproduce
1. Create and activate a virtual environment: `python -m venv .venv`
2. Install the libraries: `.venv\Scripts\python.exe -m pip install -r requirements.txt`
3. Run `notebooks/01_extract.ipynb` to download the raw data (about 12,000 records, around 470 MB)
4. Run `notebooks/02_clean_transform.ipynb` to produce the five tables in `data/processed/`
5. Run `notebooks/03_load_database.ipynb` to build `data/trials.db` from `sql/schema.sql`

The raw files and the database file are not in the repository. They are rebuilt by steps 3 to 5.

## Week 1 Results
- 10,278 unique Phase 2, Phase 3 or Phase 2/3 trials after cleaning
- Therapeutic-area mapping covers 90.4% of trials (83.9% of conditions); target was 85%
- 1,340 stopped trials with a stated reason, grouped into six categories
- 200,496 site rows across 9,462 trials
- 2,920 trials with usable participant-flow data (mean dropout rate 0.275, median 0.133)

## Evidence
- Week 1 API pull: ![API pull](docs/evidence/w1_api_totalcount.png)
- Week 1 cleaning summary: ![Cleaning summary](docs/evidence/w1_cleaning_summary.png)
- Week 1 regex examples: ![Regex examples](docs/evidence/w1_regex_examples.png)
- Week 1 therapeutic-area coverage: ![TA coverage](docs/evidence/w1_ta_coverage.png)

## Project Logs
- Daily progress: docs/daily_log.md
- Assumptions: docs/assumptions_log.md
- Data dictionary: docs/data_dictionary.md

## Tools and AI Use

## Tool Path

- **Database (Week 2):** SQLite (`data/trials.db`), chosen because it needs no server setup and lets me spend more time on the SQL logic.
- **BI tool (Week 4):** Power BI Desktop, loading the CSV exports in `data/exports/` (the recommended connection for the SQLite + Power BI path).
- Both choices were made on Day 1 and kept for the whole sprint. No second version was built.


- Python, pandas, SQLAlchemy, SQLite, VS Code, Git and GitHub
- Claude (Anthropic) was used as a learning and debugging assistant. I have run, checked and can explain every step of the code and every number in this project.
- ERD: ![ERD](docs/erd.png)
98 trials excluded from Duration (imputed or missing trial duration)
### Statistical validation (Week 3)
- Trial duration is right-skewed (mean 1,198 days vs median 957; skewness 1.70), so medians are the better summary.
- Mean dropout does not differ significantly between Phase 2 (27.0%) and Phase 3 (27.9%): Welch t-test p = 0.494 (F-test p = 0.179).
- Details: `excel/statistical_analysis.xlsx` and `docs/findings_memo.md`.