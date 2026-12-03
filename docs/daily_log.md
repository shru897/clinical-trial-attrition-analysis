# Daily Log

## 30-11-2026
Done:
- Installed Git for Windows (version 2.56.1) and verified it with git --version
- Set up the Git name and email
- Created the public GitHub repo clinical-trial-attrition-analysis and cloned it to Documents
- Created the project folder structure (data, notebooks, src, sql, excel, dashboard, docs/evidence)
Next: create the virtual environment, install the libraries, make the first commit
Blockers: the first clone attempts failed (a space in the repo link, and hidden characters added when pasting into the terminal). Fixed by copying the link from the Code button on GitHub and typing commands by hand

## 01-12-2026
Done:
- Added .gitignore and requirements.txt; created the .venv virtual environment
- Recorded the Tool Path in the README (SQLite and Power BI)
- First commit "chore: initial repo structure and tool path" pushed to GitHub
- Selected the .venv interpreter in VS Code and created notebooks/01_extract.ipynb
- Installed the project libraries into .venv (pandas, numpy, requests, sqlalchemy, matplotlib, openpyxl, jupyter)
- Ran the 10-record test API call: 95,804 matching trials, 10 records returned, next page available
- Ran the paginated extraction: 12,000 records downloaded as 12 page files in data/raw (not committed, excluded by .gitignore)
- Added the Data Source section to the README and created the assumptions log
- Created notebooks/02_clean_transform.ipynb: flattened the JSON into a trial table, profiled it and applied cleaning rules C-01 to C-05, C-09 and median imputation
- Cleaning summary: 12,000 rows before, 10,278 after; columns 16 before, 26 after; no columns dropped (C-01); 0 duplicates (C-09); 1,722 rows removed because the phase was outside Phase 2, Phase 3 or Phase 2/3 (C-05)
- Invalid durations set to null: 8 trial durations, 4 enrollment durations (C-03); values imputed with the phase median: 98 trial durations, 6 enrollment durations, 5 enrollments (C-04), each flagged in an *_imputed column
- Took evidence screenshots: w1_api_totalcount, w1_regex_examples, w1_cleaning_summary
Next: conditions, therapeutic areas, stop reasons, sites and participant flow tables
Blockers: ModuleNotFoundError for requests because the libraries were not installed in .venv (fixed by reinstalling from requirements.txt with the .venv Python); an imputation cell run twice gave zero counts (fixed with a guard and a clean Run All)

## 03-12-2026
Done:
- Cleaned and split conditions (C-06) and mapped them to therapeutic areas with a keyword dictionary (C-07): 90.4% of trials mapped (83.9% of conditions), above the 85% target; fixed a wrong keyword that put premature ejaculation under Pediatrics
- Grouped stop reasons into categories (C-08): 1,340 stopped trials with a reason; Enrollment/Accrual 450, Other 366, Business/Strategic 203, Safety 113, Efficacy/Futility 110, Funding 98
- Built the sites table: 200,496 site rows across 9,462 trials
- Built the participant-flow table and dropout rate (C-10): 2,920 trials with usable data; mean dropout 0.275, median 0.133
- Saved five processed tables to data/processed (trials_clean, trial_conditions, termination_reasons, sites, participant_flow); largest file is sites.csv at 16.2 MB
- Completed docs/data_dictionary.md for all five tables
- Took evidence screenshot: w1_ta_coverage
- Cleared stale error outputs from both notebooks and pushed everything to GitHub
- Completed the README (data source, results, evidence) and this log
Next: Week 2, create sql/schema.sql, build the SQLite database, draw the ERD, check row counts, then queries q01 to q03
Blockers: none now. Earlier today: NameError for df after the kernel restarted (fixed by Restart then Run All)
Pending: verify Excel Analysis ToolPak, DB Browser for SQLite and Power BI Desktop; confirm the submission deadline and method with the mentor