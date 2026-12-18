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
## 07-12-2026 (Week 2, Tue to Thu: SQL queries)

**Done**
- Wrote and ran q04 (average days to termination by phase and therapeutic area, using CTEs) and q05 (termination reasons with percentage by phase, using a join and SUM() OVER). Checked q04 output: 45 rows, all values positive (about 800 to 2,085 days).
- Wrote q06: RANK() of the top 10 therapeutic areas by average dropout rate, with a minimum of 20 trials per area. Oncology ranked first (0.4244, 828 trials), then Neurology (0.3093) and Immunology/Dermatology (0.2735).
- Wrote q07: trials started per year with a running total (SUM() OVER). 19 rows (2010 to 2030). Final running total is 10,278, which matches the trial count.
- Wrote q08: NTILE(4) dropout quartiles within each phase. 12 rows, 4 quartiles per phase, values increase from quartile 1 to 4.
- Exported q04 to q08 results to data/exports as CSV files through the run_sql() helper in notebooks/04_run_queries.ipynb.

**Problems and fixes**
- NameError: SQL_DIR not defined after a kernel restart. The setup cell must be run first (Restart, then Run All).
- Accidentally deleted the notebook cells. Rebuilt the setup cell and run_sql() helper. The .sql files in sql/ were not affected, because the queries are stored there.
- FileNotFoundError for q06: the file had not been written yet. Ran the cell that writes q06 to q08 first.
- A locked, empty notebooks/notebooks folder is still left over. Git does not track empty folders, so it is ignored for now.

**Pending**

- Friday: pandas cross-check of two results (w2_crosscheck.png), screenshots w2_q04_result.png and w2_q06_result.png, comments check in every .sql file, demo.
## 08-12-2026 (Week 2, Fri: cross-check and exports)

**Done**
- Cross-checked two SQL results in pandas using the raw database tables: q06 (top 10 areas by dropout, minimum 20 trials) and q07 (trials started per year and running total). Both matched the SQL output exactly; q07 final running total is 10,278.
- Saved evidence as docs/evidence/w2_crosscheck.png.
- Moved ERD to docs/erd.png and added README links for the ERD and row counts.
- Checked that every .sql file has a comment header.

**Pending**
- Week 2 demo.
- Week 3: Excel statistics.
## 09-12-2026
Descriptive statistics and t-test exclude trials with imputed duration (duration_imputed = 1) (Duration 10,180, Dropout 2,801) and an assumptions row
## 12-12-2026 (Week 3, descriptive statistics in Excel)

**Done**
- Enabled the Analysis ToolPak in Excel (File > Options > Add-ins).
- Ran Descriptive Statistics on trial_duration_days in excel/statistical_analysis.xlsx (Descriptives sheet). Imputed durations are excluded (n = 10,180; 98 trials excluded).
- Overall results: mean 1,198 days, median 957, SD 951, skewness 1.70, kurtosis 4.10, min 0, max 7,031.
- Built a by-phase summary table with dynamic arrays (SORT, UNIQUE) and FILTER formulas:
  - PHASE2: n 5,978, mean 1,209, median 995.5, skewness 1.69
  - PHASE2_3: n 717, mean 1,077, median 851, skewness 1.72
  - PHASE3: n 3,485, mean 1,204, median 931, skewness 1.70
- Checked that phase counts add up to 10,180.
- Saved evidence as docs/evidence/w3_descriptives.png.

**Findings**
- Mean is well above median in every phase and skewness is about 1.7, so trial durations are right-skewed (a few very long trials).
- PHASE2_3 trials are the shortest (median 851 days) but this group is small.
- Minimum duration is 0 days, which may be a data quirk and is worth a note in the findings memo.

**Problems and fixes**
- Data Analysis button was missing: Analysis ToolPak was inactive and had to be enabled in Excel Add-ins.
- Descriptive Statistics dialog asked for at least one statistical option: the "Summary statistics" box was not ticked.
- Excel lock file (~$statistical_analysis.xlsx) was committed by mistake; removed it from Git and added ~$* to .gitignore.
- VS Code shows an .xlsx file as garbled text; open it in Excel instead.

**Pending**
- Normality sheet: histogram with titled axes and interpretation (mean vs median, skewness, kurtosis); optional log(duration) version.
- Thursday task: F-test and Welch two-sample t-test on dropout rate, PHASE2 vs PHASE3.
- Friday task: docs/findings_memo.md (max 2 pages) and Week 3 demo.
## 16-12-2026 (Week 3, Wed: normality check and t-test setup)

**Done**
- Completed the README sheet in excel/statistical_analysis.xlsx (sheet descriptions and notes on the 98 excluded trials).
- Built the Normality sheet: histogram of trial duration (500-day bins) with titled axes and a written interpretation. Mean 1,198 vs median 957, skewness 1.70, kurtosis 4.10: right-skewed, not normal. Evidence: docs/evidence/w3_normality.png.
- Created the T-Test sheet with hypotheses (H0: equal mean dropout, PHASE2 vs PHASE3; alpha 0.05) and the two dropout columns (PHASE2 n = 1,686; PHASE3 n = 1,115) using FILTER, then pasted as values for the ToolPak.

**Problems and fixes**
- Histogram dialog: "Bin range cannot be empty" because the bin range pointed at an empty column. Corrected the range.
- Chart plotted the Bin column as a data series and showed wrong axis labels. Cleared the top-left header cell and rebuilt the chart so the bins became category labels.

## 17-12-2026 (Week 3, Thu: F-test, t-tests and findings memo)

**Done**
- F-test (two-sample for variances): F = 1.077, one-tail p = 0.089 (two-tailed 0.179). Variances are not significantly different.
- Two-sample t-test assuming equal variances: t = -0.680, df = 2,799, two-tailed p = 0.497.
- Welch t-test (unequal variances) as a check: t = -0.685, df = 2,445, two-tailed p = 0.494.
- Decision: fail to reject H0 at alpha = 0.05. Mean dropout PHASE2 = 27.0%, PHASE3 = 27.9%; no significant difference between phases.
- Wrote the decision summary and limitation on the T-Test sheet. Evidence: docs/evidence/w3_ftest_ttest.png and docs/evidence/w3_welch.png.
- Drafted docs/findings_memo.md (question, method, results, business meaning, limitations).

**Problems and fixes**
- Welch test error "Input range contains non-numeric data": the Labels box was not ticked while the ranges included the header row. Ticked Labels and reran.
- Hypotheses text was cut off by the decision text. Moved the decision block two columns to the right.

**Pending**
- Week 3 demo (explain the p-value in one sentence and one limitation of the test).
- Update README (Week 3 results and evidence links).
- Week 4: check Power BI Desktop is installed; build the dashboard.

## 17-12-2026 to 18-12-2026 (Week 4, Mon: data model and KPIs)

**Done**
- Chose the tool path: SQLite + Power BI Desktop, loading CSV exports from data/exports/ (recorded in the README under "Tool Path").
- Exported all five database tables to CSV: tbl_trials (10,278 rows), tbl_trial_conditions (17,562), tbl_sites (200,496), tbl_participant_flow (2,920), tbl_termination_reasons (1,340).
- Installed Power BI Desktop, loaded the six CSVs (the five tables plus the q06 result), and saved dashboard/clinical_trials_dashboard.pbix.
- Built the data model: tbl_trials joined to tbl_trial_conditions, tbl_sites, tbl_participant_flow and tbl_termination_reasons on nct_id. The trials-conditions relationship filters in both directions so the therapeutic-area slicer works. q06 is kept as a standalone table.
- Created three DAX measures and reconciled them with SQL:
  - Total Active Trials = 2,140 (matches SQL)
  - Avg Enrollment Duration = 871.59 days (matches SQL)
  - Overall Termination Rate = 23.65% (matches SQL)
- Evidence: docs/evidence/w4_data_model.png and docs/evidence/w4_kpi_reconcile.png.

**Problems and fixes**
- Power BI treated the first row of tbl_trial_conditions as data, producing Column1, Column2 and Column3. Fixed with "Use First Row as Headers" in Power Query.
- I then applied the same step to tables that already had headers (tbl_sites, tbl_participant_flow, q06), which turned data into column names. Removed the extra "Promoted Headers" step on those tables.
- Wrong relationships created automatically on Column1; deleted them and recreated the correct ones on nct_id.
- A second measure with the same name was rejected ("name already used"); renamed the stray measure to Overall Termination Rate.
- Cards showed "2K" and 0.24 instead of 2,140 and 23.65%. Set Display units to None and formatted the measure as a percentage.

**Pending**
- Page 1 Executive Overview: trials by phase and status, trial starts by year, four slicers.
- Page 2 Attrition and Termination; Page 3 Global Sites.
- Screenshots (at least 3) in dashboard/screenshots/, final README,