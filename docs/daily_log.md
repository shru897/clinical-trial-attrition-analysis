# Daily Log

## 30-11-2026
Done:
- Installed Git for Windows (version 2.56.1) and verified it
- Set up Git name and email
- Created the public GitHub repo clinical-trial-attrition-analysis and cloned it to Documents
- Created the project folder structure (data, notebooks, src, sql, excel, dashboard, docs/evidence)
Next: create the virtual environment, install libraries, make the first commit
Blockers: the first clone attempts failed (a space in the repo link, and hidden characters added when pasting into the terminal). Fixed by copying the link from GitHub's Code button and typing commands by hand

## 01-12-2026
Done:
- Added .gitignore and requirements.txt; created the .venv virtual environment
- Recorded the Tool Path in the README (SQLite + Power BI)
- First commit "chore: initial repo structure and tool path" pushed to GitHub
- Selected the .venv interpreter in VS Code and created notebooks/01_extract.ipynb
- Installed the project libraries into .venv (pandas, numpy, requests, sqlalchemy, matplotlib, openpyxl, jupyter)
- Ran the 10-record test API call: 95,804 matching trials, 10 records returned, next page available
- Second commit "feat: test API call for 10 records" pushed to GitHub
Next: run the full paginated extraction (about 12,000 records), save raw files, record the download date
Blockers: ModuleNotFoundError for requests because the libraries were not installed in .venv; fixed by reinstalling from requirements.txt
Pending: verify Excel Analysis ToolPak, DB Browser for SQLite and Power BI; mentor kick-off